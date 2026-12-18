import React, { useState, useEffect, useCallback, useRef } from 'react';
import {
  View,
  Text,
  FlatList,
  TextInput,
  StyleSheet,
  TouchableOpacity,
  Image,
  Alert,
  ActivityIndicator,
  RefreshControl,
  KeyboardAvoidingView,
  Platform,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import {
  ArrowLeft,
  Send,
  MessageCircle,
  Users,
  CheckCircle,
  Clock,
  ChevronRight,
} from 'lucide-react-native';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
  Shadow,
} from '../../src/constants/theme';
import { supabase } from '../../src/lib/supabase';
import { useAuth } from '../../src/contexts/AuthContext';
import { Profile, Message, MatchRequest } from '../../src/types/database';
import { sendPushNotification } from '../../src/hooks/usePushNotifications';

interface SeedConversation {
  id: string;
  seedProfile: Profile;
  realUser: Profile;
  lastMessage: Message | null;
  unreadCount: number;
}

interface PendingRequest extends MatchRequest {
  sender?: Profile;
  receiver?: Profile;
}

type ScreenView = 'list' | 'chat';

export default function AdminMessagesScreen() {
  const router = useRouter();
  const { profile: currentProfile, loading: authLoading } = useAuth();
  const flatListRef = useRef<FlatList>(null);

  const [view, setView] = useState<ScreenView>('list');
  const [conversations, setConversations] = useState<SeedConversation[]>([]);
  const [pendingRequests, setPendingRequests] = useState<PendingRequest[]>([]);
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);

  // Chat view state
  const [selectedConversation, setSelectedConversation] = useState<SeedConversation | null>(null);
  const [messages, setMessages] = useState<Message[]>([]);
  const [chatLoading, setChatLoading] = useState(false);
  const [inputText, setInputText] = useState('');
  const [sending, setSending] = useState(false);
  const [acceptingId, setAcceptingId] = useState<string | null>(null);

  // Seed profile cache
  const [seedProfileIds, setSeedProfileIds] = useState<Set<string>>(new Set());
  const [seedProfileMap, setSeedProfileMap] = useState<Map<string, Profile>>(new Map());

  const fetchSeedConversations = useCallback(async () => {
    // 1. Get all seed profiles
    const { data: seedProfiles } = await supabase
      .from('profiles')
      .select('*')
      .like('email', '%.test@flinty.app');

    if (!seedProfiles) return;

    const seedIds = new Set(seedProfiles.map((p: Profile) => p.id));
    const seedMap = new Map(seedProfiles.map((p: Profile) => [p.id, p]));
    setSeedProfileIds(seedIds);
    setSeedProfileMap(seedMap);

    // 2. Get all conversations (admin RLS policy filters to seed conversations)
    const { data: convos } = await supabase
      .from('conversations')
      .select('*')
      .order('last_message_at', { ascending: false, nullsFirst: false });

    if (!convos) {
      setConversations([]);
      return;
    }

    // Filter to seed conversations only
    const seedConvos = convos.filter(
      (c: any) => seedIds.has(c.participant_1) || seedIds.has(c.participant_2)
    );

    // 3. Get real user profiles + last messages + unread counts
    const realUserIds = seedConvos.map((c: any) => {
      return seedIds.has(c.participant_1) ? c.participant_2 : c.participant_1;
    });

    let profilesMap: Record<string, Profile> = {};
    if (realUserIds.length > 0) {
      const uniqueIds = [...new Set(realUserIds)];
      const { data: profiles } = await supabase
        .from('profiles')
        .select('*')
        .in('id', uniqueIds);

      if (profiles) {
        (profiles as Profile[]).forEach((p) => {
          profilesMap[p.id] = p;
        });
      }
    }

    const items: SeedConversation[] = [];
    for (const convo of seedConvos) {
      const seedId = seedIds.has(convo.participant_1)
        ? convo.participant_1
        : convo.participant_2;
      const realUserId = seedId === convo.participant_1
        ? convo.participant_2
        : convo.participant_1;

      const seedProfile = seedMap.get(seedId);
      const realUser = profilesMap[realUserId];
      if (!seedProfile || !realUser) continue;

      // Get last message
      const { data: lastMessages } = await supabase
        .from('messages')
        .select('*')
        .eq('conversation_id', convo.id)
        .order('created_at', { ascending: false })
        .limit(1);

      // Get unread count (messages from real user that are unread)
      const { count: unreadCount } = await supabase
        .from('messages')
        .select('*', { count: 'exact', head: true })
        .eq('conversation_id', convo.id)
        .eq('sender_id', realUserId)
        .eq('is_read', false);

      items.push({
        id: convo.id,
        seedProfile,
        realUser,
        lastMessage: (lastMessages?.[0] as Message) ?? null,
        unreadCount: unreadCount ?? 0,
      });
    }

    setConversations(items);

    // 4. Fetch pending match requests to seed profiles
    const seedIdArray = Array.from(seedIds);
    const { data: pendingReqs } = await supabase
      .from('match_requests')
      .select('*')
      .in('receiver_id', seedIdArray)
      .eq('status', 'pending')
      .order('created_at', { ascending: false });

    if (pendingReqs && pendingReqs.length > 0) {
      const senderIds = [...new Set(pendingReqs.map((r: any) => r.sender_id))];
      const { data: senderProfiles } = await supabase
        .from('profiles')
        .select('*')
        .in('id', senderIds);

      const senderMap: Record<string, Profile> = {};
      if (senderProfiles) {
        (senderProfiles as Profile[]).forEach((p) => {
          senderMap[p.id] = p;
        });
      }

      const enriched: PendingRequest[] = pendingReqs.map((r: any) => ({
        ...r,
        sender: senderMap[r.sender_id] ?? undefined,
        receiver: seedMap.get(r.receiver_id) ?? undefined,
      }));
      setPendingRequests(enriched);
    } else {
      setPendingRequests([]);
    }
  }, []);

  useEffect(() => {
    setLoading(true);
    fetchSeedConversations().finally(() => setLoading(false));
  }, [fetchSeedConversations]);

  // Real-time: listen for new messages and match requests
  useEffect(() => {
    const msgChannel = supabase
      .channel(`admin_seed_messages_${Date.now()}`)
      .on(
        'postgres_changes',
        { event: 'INSERT', schema: 'public', table: 'messages' },
        (payload) => {
          const newMsg = payload.new as Message;

          // If currently in chat view for this conversation, add message
          if (
            view === 'chat' &&
            selectedConversation?.id === newMsg.conversation_id
          ) {
            setMessages((prev) => [...prev, newMsg]);
            // Mark as read if from real user
            if (!seedProfileIds.has(newMsg.sender_id)) {
              supabase
                .from('messages')
                .update({ is_read: true })
                .eq('id', newMsg.id);
            }
          }

          // Refresh conversation list
          fetchSeedConversations();
        }
      )
      .subscribe();

    const reqChannel = supabase
      .channel(`admin_seed_requests_${Date.now()}`)
      .on(
        'postgres_changes',
        { event: 'INSERT', schema: 'public', table: 'match_requests' },
        () => {
          fetchSeedConversations();
        }
      )
      .subscribe();

    return () => {
      supabase.removeChannel(msgChannel);
      supabase.removeChannel(reqChannel);
    };
  }, [view, selectedConversation, seedProfileIds, fetchSeedConversations]);

  const handleRefresh = useCallback(async () => {
    setRefreshing(true);
    await fetchSeedConversations();
    setRefreshing(false);
  }, [fetchSeedConversations]);

  const handleAcceptRequest = async (request: PendingRequest) => {
    setAcceptingId(request.id);
    const { error } = await supabase.rpc('admin_accept_seed_match_request', {
      p_match_request_id: request.id,
    });

    if (error) {
      Alert.alert('Error', 'Failed to accept match request.');
    } else {
      // Send push notification to the sender
      sendPushNotification('match_accepted', {
        id: request.id,
        sender_id: request.sender_id,
        receiver_id: request.receiver_id,
      });
      await fetchSeedConversations();
    }
    setAcceptingId(null);
  };

  const openConversation = async (convo: SeedConversation) => {
    setSelectedConversation(convo);
    setView('chat');
    setChatLoading(true);

    // Fetch messages
    const { data } = await supabase
      .from('messages')
      .select('*')
      .eq('conversation_id', convo.id)
      .order('created_at', { ascending: true });

    setMessages((data ?? []) as Message[]);

    // Mark messages from real user as read
    await supabase
      .from('messages')
      .update({ is_read: true })
      .eq('conversation_id', convo.id)
      .eq('sender_id', convo.realUser.id)
      .eq('is_read', false);

    setChatLoading(false);
  };

  const handleSend = async () => {
    if (!inputText.trim() || !selectedConversation) return;

    setSending(true);
    const content = inputText.trim();
    setInputText('');

    const { error } = await supabase.rpc('admin_send_seed_message', {
      p_conversation_id: selectedConversation.id,
      p_seed_profile_id: selectedConversation.seedProfile.id,
      p_content: content,
    });

    if (error) {
      setInputText(content);
      Alert.alert('Error', 'Failed to send message.');
    } else {
      sendPushNotification('new_message', {
        conversation_id: selectedConversation.id,
        sender_id: selectedConversation.seedProfile.id,
        content,
      });
    }
    setSending(false);
  };

  const handleBack = () => {
    if (view === 'chat') {
      setView('list');
      setSelectedConversation(null);
      setMessages([]);
      setInputText('');
      fetchSeedConversations();
    } else {
      router.back();
    }
  };

  const formatTime = (dateStr: string): string => {
    const date = new Date(dateStr);
    const now = new Date();
    const diffMs = now.getTime() - date.getTime();
    const diffMin = Math.floor(diffMs / 60000);
    const diffHr = Math.floor(diffMs / 3600000);
    const diffDay = Math.floor(diffMs / 86400000);

    if (diffMin < 1) return 'now';
    if (diffMin < 60) return `${diffMin}m`;
    if (diffHr < 24) return `${diffHr}h`;
    if (diffDay < 7) return `${diffDay}d`;
    return date.toLocaleDateString();
  };

  // ===== AUTH CHECK =====
  if (authLoading) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.centeredContainer}>
          <ActivityIndicator size="large" color={Colors.accent} />
        </View>
      </SafeAreaView>
    );
  }

  if (!currentProfile?.is_admin) {
    return (
      <SafeAreaView style={styles.container}>
        <View style={styles.centeredContainer}>
          <Text style={styles.accessDeniedText}>Access Denied</Text>
        </View>
      </SafeAreaView>
    );
  }

  // ===== CHAT VIEW =====
  if (view === 'chat' && selectedConversation) {
    const { seedProfile, realUser } = selectedConversation;

    const renderMessage = ({ item }: { item: Message }) => {
      const isSeed = item.sender_id === seedProfile.id;

      return (
        <View
          style={[
            styles.messageBubbleContainer,
            isSeed ? styles.messageBubbleRight : styles.messageBubbleLeft,
          ]}
        >
          <View
            style={[
              styles.messageBubble,
              isSeed ? styles.myBubble : styles.theirBubble,
            ]}
          >
            <Text
              style={[
                styles.messageText,
                isSeed ? styles.myMessageText : styles.theirMessageText,
              ]}
            >
              {item.content}
            </Text>
            <Text
              style={[
                styles.messageTime,
                isSeed ? styles.myMessageTime : styles.theirMessageTime,
              ]}
            >
              {new Date(item.created_at).toLocaleTimeString([], {
                hour: '2-digit',
                minute: '2-digit',
              })}
            </Text>
          </View>
        </View>
      );
    };

    return (
      <SafeAreaView style={styles.container}>
        {/* Chat Header */}
        <View style={styles.header}>
          <TouchableOpacity onPress={handleBack} style={styles.backBtn}>
            <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
          </TouchableOpacity>
          {realUser.photo_urls?.[0] ? (
            <Image
              source={{ uri: realUser.photo_urls[0] }}
              style={styles.headerAvatar}
            />
          ) : (
            <View style={[styles.headerAvatar, styles.avatarPlaceholder]}>
              <Users size={14} color={Colors.textTertiary} strokeWidth={1.5} />
            </View>
          )}
          <View style={styles.headerInfo}>
            <Text style={styles.headerName} numberOfLines={1}>
              {realUser.full_name}
            </Text>
            <Text style={styles.headerSubtitle} numberOfLines={1}>
              as {seedProfile.full_name}
            </Text>
          </View>
        </View>

        <KeyboardAvoidingView
          style={styles.keyboardView}
          behavior={Platform.OS === 'ios' ? 'padding' : undefined}
          keyboardVerticalOffset={0}
        >
          {chatLoading ? (
            <View style={styles.centeredContainer}>
              <ActivityIndicator size="large" color={Colors.accent} />
            </View>
          ) : (
            <FlatList
              ref={flatListRef}
              data={messages}
              keyExtractor={(item) => item.id}
              renderItem={renderMessage}
              contentContainerStyle={styles.messagesContent}
              showsVerticalScrollIndicator={false}
              onContentSizeChange={() =>
                flatListRef.current?.scrollToEnd({ animated: false })
              }
              ListEmptyComponent={
                <View style={styles.emptyChatContainer}>
                  <MessageCircle
                    size={32}
                    color={Colors.textTertiary}
                    strokeWidth={1}
                  />
                  <Text style={styles.emptyChatText}>No messages yet</Text>
                </View>
              }
            />
          )}

          {/* Input Bar */}
          <View style={styles.inputBar}>
            <TextInput
              style={styles.textInput}
              placeholder={`Write as ${seedProfile.full_name}...`}
              placeholderTextColor={Colors.textTertiary}
              value={inputText}
              onChangeText={setInputText}
              multiline
              maxLength={2000}
            />
            <TouchableOpacity
              style={[
                styles.sendButton,
                !inputText.trim() && styles.sendButtonDisabled,
              ]}
              onPress={handleSend}
              disabled={!inputText.trim() || sending}
            >
              {sending ? (
                <ActivityIndicator size="small" color={Colors.white} />
              ) : (
                <Send
                  size={20}
                  color={inputText.trim() ? Colors.white : Colors.textTertiary}
                  strokeWidth={1.5}
                />
              )}
            </TouchableOpacity>
          </View>
        </KeyboardAvoidingView>
      </SafeAreaView>
    );
  }

  // ===== LIST VIEW =====
  const renderPendingRequest = ({ item }: { item: PendingRequest }) => {
    const isAccepting = acceptingId === item.id;
    const senderName = item.sender?.full_name ?? 'Unknown';
    const receiverName =
      seedProfileMap.get(item.receiver_id)?.full_name ?? 'Seed';
    const senderPhoto = item.sender?.photo_urls?.[0];

    return (
      <View style={styles.requestCard}>
        <View style={styles.requestRow}>
          {senderPhoto ? (
            <Image source={{ uri: senderPhoto }} style={styles.requestAvatar} />
          ) : (
            <View style={[styles.requestAvatar, styles.avatarPlaceholder]}>
              <Users size={12} color={Colors.textTertiary} strokeWidth={1.5} />
            </View>
          )}
          <View style={styles.requestInfo}>
            <Text style={styles.requestSender} numberOfLines={1}>
              {senderName}
            </Text>
            <Text style={styles.requestReceiver} numberOfLines={1}>
              → {receiverName}
            </Text>
          </View>
          <TouchableOpacity
            style={styles.acceptButton}
            onPress={() => handleAcceptRequest(item)}
            disabled={isAccepting}
          >
            {isAccepting ? (
              <ActivityIndicator size="small" color={Colors.success} />
            ) : (
              <>
                <CheckCircle
                  size={14}
                  color={Colors.success}
                  strokeWidth={1.5}
                />
                <Text style={styles.acceptButtonText}>Accept</Text>
              </>
            )}
          </TouchableOpacity>
        </View>
      </View>
    );
  };

  const renderConversation = ({ item }: { item: SeedConversation }) => {
    const lastMsgContent = item.lastMessage
      ? item.lastMessage.sender_id === item.seedProfile.id
        ? `You: ${item.lastMessage.content}`
        : item.lastMessage.content
      : 'No messages yet';
    const lastMsgTime = item.lastMessage
      ? formatTime(item.lastMessage.created_at)
      : '';

    return (
      <TouchableOpacity
        style={styles.convoCard}
        onPress={() => openConversation(item)}
        activeOpacity={0.7}
      >
        <View style={styles.convoRow}>
          {item.realUser.photo_urls?.[0] ? (
            <Image
              source={{ uri: item.realUser.photo_urls[0] }}
              style={styles.convoAvatar}
            />
          ) : (
            <View style={[styles.convoAvatar, styles.avatarPlaceholder]}>
              <Users size={16} color={Colors.textTertiary} strokeWidth={1.5} />
            </View>
          )}
          <View style={styles.convoInfo}>
            <View style={styles.convoTopRow}>
              <Text style={styles.convoName} numberOfLines={1}>
                {item.realUser.full_name}
              </Text>
              <Text style={styles.convoTime}>{lastMsgTime}</Text>
            </View>
            <Text style={styles.convoSeed} numberOfLines={1}>
              via {item.seedProfile.full_name}
            </Text>
            <View style={styles.convoBottomRow}>
              <Text style={styles.convoLastMsg} numberOfLines={1}>
                {lastMsgContent}
              </Text>
              {item.unreadCount > 0 && (
                <View style={styles.unreadBadge}>
                  <Text style={styles.unreadText}>{item.unreadCount}</Text>
                </View>
              )}
            </View>
          </View>
          <ChevronRight
            size={16}
            color={Colors.textTertiary}
            strokeWidth={1.5}
          />
        </View>
      </TouchableOpacity>
    );
  };

  return (
    <SafeAreaView style={styles.container}>
      {/* Header */}
      <View style={styles.header}>
        <TouchableOpacity onPress={handleBack} style={styles.backBtn}>
          <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
        </TouchableOpacity>
        <Text style={styles.headerTitle}>Seed Messages</Text>
        <View style={styles.headerSpacer} />
      </View>

      {loading ? (
        <View style={styles.centeredContainer}>
          <ActivityIndicator size="large" color={Colors.accent} />
        </View>
      ) : (
        <FlatList
          data={conversations}
          keyExtractor={(item) => item.id}
          renderItem={renderConversation}
          contentContainerStyle={styles.listContent}
          showsVerticalScrollIndicator={false}
          refreshControl={
            <RefreshControl
              refreshing={refreshing}
              onRefresh={handleRefresh}
              tintColor={Colors.accent}
            />
          }
          ListHeaderComponent={
            pendingRequests.length > 0 ? (
              <View style={styles.pendingSection}>
                <View style={styles.sectionHeader}>
                  <Clock
                    size={14}
                    color={Colors.warning}
                    strokeWidth={1.5}
                  />
                  <Text style={styles.sectionTitle}>
                    Pending Requests ({pendingRequests.length})
                  </Text>
                </View>
                {pendingRequests.map((req) => (
                  <View key={req.id}>
                    {renderPendingRequest({ item: req })}
                  </View>
                ))}
                <View style={styles.sectionDivider} />
                <View style={styles.sectionHeader}>
                  <MessageCircle
                    size={14}
                    color={Colors.accent}
                    strokeWidth={1.5}
                  />
                  <Text style={styles.sectionTitle}>
                    Conversations ({conversations.length})
                  </Text>
                </View>
              </View>
            ) : conversations.length > 0 ? (
              <View style={styles.sectionHeader}>
                <MessageCircle
                  size={14}
                  color={Colors.accent}
                  strokeWidth={1.5}
                />
                <Text style={styles.sectionTitle}>
                  Conversations ({conversations.length})
                </Text>
              </View>
            ) : undefined
          }
          ListEmptyComponent={
            pendingRequests.length === 0 ? (
              <View style={styles.emptyContainer}>
                <MessageCircle
                  size={40}
                  color={Colors.textTertiary}
                  strokeWidth={1}
                />
                <Text style={styles.emptyTitle}>No seed conversations</Text>
                <Text style={styles.emptySubtitle}>
                  When real users message seed profiles, they will appear here.
                </Text>
              </View>
            ) : undefined
          }
        />
      )}
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: Colors.background,
  },
  centeredContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    padding: Spacing.xxxl,
  },
  accessDeniedText: {
    fontSize: FontSize.lg,
    color: Colors.textSecondary,
  },
  header: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
    gap: Spacing.sm,
  },
  backBtn: {
    width: 40,
    height: 40,
    alignItems: 'center',
    justifyContent: 'center',
  },
  headerTitle: {
    flex: 1,
    fontSize: FontSize.xl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    textAlign: 'center',
  },
  headerSpacer: {
    width: 40,
  },
  headerAvatar: {
    width: 36,
    height: 36,
    borderRadius: BorderRadius.full,
  },
  headerInfo: {
    flex: 1,
  },
  headerName: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  headerSubtitle: {
    fontSize: FontSize.xs,
    color: Colors.accent,
    fontWeight: FontWeight.medium,
  },
  avatarPlaceholder: {
    backgroundColor: Colors.surface,
    alignItems: 'center',
    justifyContent: 'center',
  },
  listContent: {
    padding: Spacing.lg,
    paddingTop: Spacing.sm,
    flexGrow: 1,
  },

  // Pending requests
  pendingSection: {
    marginBottom: Spacing.sm,
  },
  sectionHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.xs,
    paddingVertical: Spacing.sm,
    marginBottom: Spacing.xs,
  },
  sectionTitle: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.semibold,
    color: Colors.textSecondary,
    textTransform: 'uppercase',
    letterSpacing: 0.5,
  },
  sectionDivider: {
    height: 1,
    backgroundColor: Colors.border,
    marginVertical: Spacing.lg,
  },
  requestCard: {
    backgroundColor: '#FFF7ED',
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: '#FED7AA',
    padding: Spacing.md,
    marginBottom: Spacing.sm,
  },
  requestRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.md,
  },
  requestAvatar: {
    width: 40,
    height: 40,
    borderRadius: BorderRadius.full,
  },
  requestInfo: {
    flex: 1,
  },
  requestSender: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  requestReceiver: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginTop: 1,
  },
  acceptButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.xs,
    backgroundColor: '#ECFDF5',
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.sm,
    borderRadius: BorderRadius.full,
  },
  acceptButtonText: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.semibold,
    color: Colors.success,
  },

  // Conversation list
  convoCard: {
    backgroundColor: Colors.white,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    padding: Spacing.md,
    marginBottom: Spacing.sm,
    ...Shadow.sm,
  },
  convoRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.md,
  },
  convoAvatar: {
    width: 48,
    height: 48,
    borderRadius: BorderRadius.full,
  },
  convoInfo: {
    flex: 1,
  },
  convoTopRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 1,
  },
  convoName: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    flex: 1,
    marginRight: Spacing.sm,
  },
  convoTime: {
    fontSize: FontSize.xs,
    color: Colors.textTertiary,
  },
  convoSeed: {
    fontSize: FontSize.xs,
    color: Colors.accent,
    fontWeight: FontWeight.medium,
    marginBottom: Spacing.xs,
  },
  convoBottomRow: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  convoLastMsg: {
    flex: 1,
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginRight: Spacing.sm,
  },
  unreadBadge: {
    backgroundColor: Colors.accent,
    borderRadius: BorderRadius.full,
    minWidth: 20,
    height: 20,
    alignItems: 'center',
    justifyContent: 'center',
    paddingHorizontal: Spacing.xs,
  },
  unreadText: {
    fontSize: FontSize.xs,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  },

  // Empty state
  emptyContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: Spacing.section * 2,
  },
  emptyTitle: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    marginTop: Spacing.lg,
  },
  emptySubtitle: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginTop: Spacing.xs,
    textAlign: 'center',
    paddingHorizontal: Spacing.xxxl,
  },

  // Chat view
  keyboardView: {
    flex: 1,
  },
  messagesContent: {
    padding: Spacing.lg,
    paddingBottom: Spacing.md,
    flexGrow: 1,
  },
  messageBubbleContainer: {
    marginBottom: Spacing.sm,
    flexDirection: 'row',
    alignItems: 'flex-end',
  },
  messageBubbleRight: {
    justifyContent: 'flex-end',
  },
  messageBubbleLeft: {
    justifyContent: 'flex-start',
  },
  messageBubble: {
    maxWidth: '75%',
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.sm,
    borderRadius: BorderRadius.lg,
  },
  myBubble: {
    backgroundColor: Colors.accent,
    borderBottomRightRadius: BorderRadius.sm,
  },
  theirBubble: {
    backgroundColor: Colors.surface,
    borderBottomLeftRadius: BorderRadius.sm,
  },
  messageText: {
    fontSize: FontSize.md,
    lineHeight: 22,
  },
  myMessageText: {
    color: Colors.white,
  },
  theirMessageText: {
    color: Colors.textPrimary,
  },
  messageTime: {
    fontSize: FontSize.xs,
    marginTop: Spacing.xs,
  },
  myMessageTime: {
    color: 'rgba(255,255,255,0.7)',
    textAlign: 'right',
  },
  theirMessageTime: {
    color: Colors.textTertiary,
  },
  emptyChatContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: Spacing.section * 2,
  },
  emptyChatText: {
    fontSize: FontSize.sm,
    color: Colors.textTertiary,
    marginTop: Spacing.sm,
  },
  inputBar: {
    flexDirection: 'row',
    alignItems: 'flex-end',
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.sm,
    borderTopWidth: 1,
    borderTopColor: Colors.border,
    backgroundColor: Colors.background,
    gap: Spacing.sm,
  },
  textInput: {
    flex: 1,
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.xl,
    paddingHorizontal: Spacing.lg,
    paddingVertical: Spacing.sm,
    paddingTop: Spacing.sm,
    fontSize: FontSize.md,
    color: Colors.textPrimary,
    maxHeight: 100,
    minHeight: 40,
  },
  sendButton: {
    width: 40,
    height: 40,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.accent,
    alignItems: 'center',
    justifyContent: 'center',
  },
  sendButtonDisabled: {
    backgroundColor: Colors.surface,
  },
});
