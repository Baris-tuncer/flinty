import React, { useState, useEffect, useCallback } from 'react';
import {
  View,
  Text,
  FlatList,
  StyleSheet,
  TouchableOpacity,
  Image,
  ActivityIndicator,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter, useFocusEffect } from 'expo-router';
import { useTranslation } from 'react-i18next';
import { MessageCircle } from 'lucide-react-native';
import { NotificationBell } from '../../src/components/NotificationBell';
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
import { Conversation, Profile, Message } from '../../src/types/database';
import { EmptyState } from '../../src/components/EmptyState';

interface ConversationItem extends Conversation {
  otherProfile: Profile;
  lastMessage: Message | null;
  unreadCount: number;
}

export default function ChatsScreen() {
  const { t } = useTranslation();
  const { user } = useAuth();
  const router = useRouter();
  const [conversations, setConversations] = useState<ConversationItem[]>([]);
  const [loading, setLoading] = useState(true);

  const fetchConversations = useCallback(async () => {
    if (!user) return;

    // Fetch blocked user IDs (bidirectional)
    const { data: blockedData } = await supabase
      .from('user_blocks_reports')
      .select('reported_id, reporter_id')
      .or(`reporter_id.eq.${user.id},reported_id.eq.${user.id}`)
      .eq('action_type', 'block');

    const blockedIds = new Set<string>();
    (blockedData ?? []).forEach((b: any) => {
      if (b.reporter_id === user.id) blockedIds.add(b.reported_id);
      if (b.reported_id === user.id) blockedIds.add(b.reporter_id);
    });

    const { data: convos } = await supabase
      .from('conversations')
      .select('*')
      .or(`participant_1.eq.${user.id},participant_2.eq.${user.id}`)
      .order('last_message_at', { ascending: false, nullsFirst: false });

    if (!convos) {
      setConversations([]);
      return;
    }

    const items: ConversationItem[] = [];

    for (const convo of convos) {
      const otherUserId =
        convo.participant_1 === user.id
          ? convo.participant_2
          : convo.participant_1;

      // Skip blocked users
      if (blockedIds.has(otherUserId)) continue;

      // Fetch other user's profile
      const { data: otherProfile } = await supabase
        .from('profiles')
        .select('*')
        .eq('id', otherUserId)
        .single();

      // Fetch last message
      const { data: lastMessages } = await supabase
        .from('messages')
        .select('*')
        .eq('conversation_id', convo.id)
        .order('created_at', { ascending: false })
        .limit(1);

      // Count unread
      const { count: unreadCount } = await supabase
        .from('messages')
        .select('*', { count: 'exact', head: true })
        .eq('conversation_id', convo.id)
        .neq('sender_id', user.id)
        .eq('is_read', false);

      items.push({
        ...convo,
        otherProfile: otherProfile as Profile,
        lastMessage: (lastMessages?.[0] as Message) ?? null,
        unreadCount: unreadCount ?? 0,
      });
    }

    setConversations(items);
  }, [user]);

  useEffect(() => {
    setLoading(true);
    fetchConversations().finally(() => setLoading(false));
  }, [fetchConversations]);

  // Re-fetch when tab gains focus (so read status updates)
  useFocusEffect(
    useCallback(() => {
      fetchConversations();
    }, [fetchConversations])
  );

  // Realtime subscription for new messages
  useEffect(() => {
    if (!user) return;

    const channel = supabase
      .channel(`messages_${user.id}_${Date.now()}`)
      .on(
        'postgres_changes',
        {
          event: 'INSERT',
          schema: 'public',
          table: 'messages',
        },
        () => {
          fetchConversations();
        }
      )
      .subscribe();

    return () => {
      supabase.removeChannel(channel);
    };
  }, [user?.id]);

  const formatTime = (dateStr: string) => {
    const date = new Date(dateStr);
    const now = new Date();
    const diffMs = now.getTime() - date.getTime();
    const diffDays = Math.floor(diffMs / (1000 * 60 * 60 * 24));

    if (diffDays === 0) {
      return date.toLocaleTimeString([], {
        hour: '2-digit',
        minute: '2-digit',
      });
    } else if (diffDays === 1) {
      return t('chats.yesterday');
    } else if (diffDays < 7) {
      return date.toLocaleDateString([], { weekday: 'short' });
    }
    return date.toLocaleDateString([], { month: 'short', day: 'numeric' });
  };

  const renderConversation = ({ item }: { item: ConversationItem }) => {
    const { otherProfile, lastMessage, unreadCount } = item;
    if (!otherProfile) return null;

    return (
      <TouchableOpacity
        style={styles.card}
        onPress={() =>
          router.push({
            pathname: '/chat/[id]',
            params: {
              id: item.id,
              name: otherProfile.full_name,
              photo: otherProfile.photo_urls[0] ?? '',
              otherId: otherProfile.id,
            },
          })
        }
        activeOpacity={0.7}
      >
        <Image
          source={{ uri: otherProfile.photo_urls[0] }}
          style={styles.avatar}
        />
        <View style={styles.cardContent}>
          <View style={styles.cardTopRow}>
            <Text style={[styles.cardName, unreadCount > 0 && styles.cardNameUnread]} numberOfLines={1}>
              {otherProfile.full_name}
            </Text>
            {lastMessage && (
              <Text style={[styles.cardTime, unreadCount > 0 && styles.cardTimeUnread]}>
                {formatTime(lastMessage.created_at)}
              </Text>
            )}
          </View>
          <View style={styles.cardBottomRow}>
            <Text style={[styles.cardPreview, unreadCount > 0 && styles.cardPreviewUnread]} numberOfLines={1}>
              {lastMessage
                ? lastMessage.sender_id === user?.id
                  ? `${t('chats.you')}: ${lastMessage.content}`
                  : lastMessage.content
                : ''}
            </Text>
            {unreadCount > 0 && (
              <View style={styles.unreadBadge}>
                <Text style={styles.unreadText}>{unreadCount}</Text>
              </View>
            )}
          </View>
        </View>
      </TouchableOpacity>
    );
  };

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.title}>{t('chats.title')}</Text>
        <NotificationBell />
      </View>

      {loading ? (
        <View style={styles.loadingContainer}>
          <ActivityIndicator size="large" color={Colors.accent} />
        </View>
      ) : (
        <FlatList
          data={conversations}
          keyExtractor={(item) => item.id}
          renderItem={renderConversation}
          contentContainerStyle={styles.listContent}
          showsVerticalScrollIndicator={false}
          ListEmptyComponent={
            <EmptyState
              icon={
                <MessageCircle
                  size={48}
                  color={Colors.textTertiary}
                  strokeWidth={1}
                />
              }
              title={t('chats.noChats')}
              subtitle={t('chats.noChatsSubtitle')}
            />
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
  header: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingHorizontal: Spacing.lg,
    paddingTop: Spacing.md,
    paddingBottom: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  title: {
    fontSize: FontSize.xxl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
  },
  loadingContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  listContent: {
    flexGrow: 1,
  },
  card: {
    flexDirection: 'row',
    padding: Spacing.lg,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  avatar: {
    width: 56,
    height: 56,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surface,
    marginRight: Spacing.md,
  },
  cardContent: {
    flex: 1,
    justifyContent: 'center',
  },
  cardTopRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: Spacing.xs,
  },
  cardName: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    flex: 1,
  },
  cardTime: {
    fontSize: FontSize.xs,
    color: Colors.textTertiary,
    marginLeft: Spacing.sm,
  },
  cardBottomRow: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  cardPreview: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    flex: 1,
  },
  unreadBadge: {
    backgroundColor: Colors.accent,
    borderRadius: BorderRadius.full,
    minWidth: 20,
    height: 20,
    alignItems: 'center',
    justifyContent: 'center',
    paddingHorizontal: 6,
    marginLeft: Spacing.sm,
  },
  unreadText: {
    fontSize: FontSize.xs,
    color: Colors.white,
    fontWeight: FontWeight.bold,
  },
  cardNameUnread: {
    fontWeight: FontWeight.bold,
  },
  cardPreviewUnread: {
    color: Colors.textPrimary,
    fontWeight: FontWeight.semibold,
  },
  cardTimeUnread: {
    color: Colors.accent,
    fontWeight: FontWeight.semibold,
  },
});
