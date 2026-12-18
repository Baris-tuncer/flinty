import React, { useState, useEffect, useRef, useCallback } from 'react';
import {
  View,
  Text,
  FlatList,
  TextInput,
  StyleSheet,
  TouchableOpacity,
  KeyboardAvoidingView,
  Platform,
  Image,
  Alert,
  ActivityIndicator,
  Modal,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useLocalSearchParams, useRouter } from 'expo-router';
import { useTranslation } from 'react-i18next';
import {
  ArrowLeft,
  Send,
  Languages,
  Flag,
  Ban,
  MoreVertical,
} from 'lucide-react-native';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
} from '../../src/constants/theme';
import { supabase } from '../../src/lib/supabase';
import { useAuth } from '../../src/contexts/AuthContext';
import { Message, ReportReason } from '../../src/types/database';
import { sendPushNotification } from '../../src/hooks/usePushNotifications';

export default function ChatScreen() {
  const { id, name, photo, otherId } = useLocalSearchParams<{
    id: string;
    name: string;
    photo: string;
    otherId: string;
  }>();
  const { t } = useTranslation();
  const { user, profile: myProfile } = useAuth();
  const router = useRouter();
  const flatListRef = useRef<FlatList>(null);

  const [messages, setMessages] = useState<Message[]>([]);
  const [inputText, setInputText] = useState('');
  const [loading, setLoading] = useState(true);
  const [sending, setSending] = useState(false);
  const [translatingId, setTranslatingId] = useState<string | null>(null);
  const [showMenu, setShowMenu] = useState(false);
  const [showReportModal, setShowReportModal] = useState(false);

  const fetchMessages = useCallback(async () => {
    if (!id) return;

    const { data } = await supabase
      .from('messages')
      .select('*')
      .eq('conversation_id', id)
      .order('created_at', { ascending: true });

    setMessages((data ?? []) as Message[]);

    // Mark messages as read
    if (user) {
      await supabase
        .from('messages')
        .update({ is_read: true })
        .eq('conversation_id', id)
        .neq('sender_id', user.id)
        .eq('is_read', false);
    }
  }, [id, user]);

  useEffect(() => {
    setLoading(true);
    fetchMessages().finally(() => setLoading(false));
  }, [fetchMessages]);

  // Realtime subscription
  useEffect(() => {
    if (!id) return;

    const channel = supabase
      .channel(`chat_${id}_${Date.now()}`)
      .on(
        'postgres_changes',
        {
          event: 'INSERT',
          schema: 'public',
          table: 'messages',
          filter: `conversation_id=eq.${id}`,
        },
        (payload) => {
          const newMessage = payload.new as Message;
          setMessages((prev) => [...prev, newMessage]);

          // Mark as read if from other user
          if (newMessage.sender_id !== user?.id) {
            supabase
              .from('messages')
              .update({ is_read: true })
              .eq('id', newMessage.id);
          }
        }
      )
      .subscribe();

    return () => {
      supabase.removeChannel(channel);
    };
  }, [id, user]);

  const handleSend = async () => {
    if (!inputText.trim() || !user || !id) return;

    setSending(true);
    const content = inputText.trim();
    setInputText('');

    const { error } = await supabase.from('messages').insert({
      conversation_id: id,
      sender_id: user.id,
      content,
    });

    if (error) {
      setInputText(content);
    } else {
      sendPushNotification('new_message', {
        conversation_id: id,
        sender_id: user.id,
        content,
      });
    }
    setSending(false);
  };

  const handleTranslate = async (message: Message) => {
    const targetLang = myProfile?.interface_language ?? 'en';

    // Check if already translated
    if (message.translations?.[targetLang]) {
      return; // Already cached
    }

    setTranslatingId(message.id);

    try {
      const { data, error } = await supabase.functions.invoke(
        'translate-message',
        {
          body: { messageId: message.id, targetLanguage: targetLang },
        }
      );

      if (!error && data?.translation) {
        setMessages((prev) =>
          prev.map((m) =>
            m.id === message.id
              ? {
                  ...m,
                  translations: {
                    ...m.translations,
                    [targetLang]: data.translation,
                  },
                }
              : m
          )
        );
      }
    } catch {
      // Translation failed silently
    } finally {
      setTranslatingId(null);
    }
  };

  const handleBlock = () => {
    Alert.alert(t('profile.block'), t('profile.blockConfirm'), [
      { text: t('profile.cancel'), style: 'cancel' },
      {
        text: t('profile.block'),
        style: 'destructive',
        onPress: async () => {
          if (!user || !otherId) return;
          await supabase.from('user_blocks_reports').insert({
            reporter_id: user.id,
            reported_id: otherId,
            action_type: 'block',
          });
          router.back();
        },
      },
    ]);
  };

  const handleReport = (reason: ReportReason) => {
    if (!user || !otherId) return;
    setShowReportModal(false);
    supabase
      .from('user_blocks_reports')
      .insert({
        reporter_id: user.id,
        reported_id: otherId,
        action_type: 'report',
        reason,
      })
      .then(() => {
        Alert.alert('', t('profile.reportSubmitted'));
      });
  };

  const targetLang = myProfile?.interface_language ?? 'en';

  const renderMessage = ({ item }: { item: Message }) => {
    const isMe = item.sender_id === user?.id;
    const translation = item.translations?.[targetLang];

    return (
      <View
        style={[
          styles.messageBubbleContainer,
          isMe ? styles.messageBubbleRight : styles.messageBubbleLeft,
        ]}
      >
        <View
          style={[
            styles.messageBubble,
            isMe ? styles.myBubble : styles.theirBubble,
          ]}
        >
          <Text
            style={[
              styles.messageText,
              isMe ? styles.myMessageText : styles.theirMessageText,
            ]}
          >
            {item.content}
          </Text>

          {translation && (
            <View style={styles.translationContainer}>
              <Text style={styles.translationLabel}>
                {t('chats.translated')}
              </Text>
              <Text
                style={[
                  styles.messageText,
                  isMe ? styles.myMessageText : styles.theirMessageText,
                  styles.translationText,
                ]}
              >
                {translation}
              </Text>
            </View>
          )}

          <Text
            style={[
              styles.messageTime,
              isMe ? styles.myMessageTime : styles.theirMessageTime,
            ]}
          >
            {new Date(item.created_at).toLocaleTimeString([], {
              hour: '2-digit',
              minute: '2-digit',
            })}
          </Text>
        </View>

        {/* Translate button (only for other's messages) */}
        {!isMe && !translation && (
          <TouchableOpacity
            style={styles.translateButton}
            onPress={() => handleTranslate(item)}
            disabled={translatingId === item.id}
          >
            {translatingId === item.id ? (
              <ActivityIndicator size="small" color={Colors.textTertiary} />
            ) : (
              <Languages
                size={14}
                color={Colors.textTertiary}
                strokeWidth={1.5}
              />
            )}
          </TouchableOpacity>
        )}
      </View>
    );
  };

  return (
    <SafeAreaView style={styles.container}>
      {/* Header */}
      <View style={styles.header}>
        <TouchableOpacity onPress={() => router.back()} style={styles.backBtn}>
          <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
        </TouchableOpacity>
        {photo ? (
          <Image source={{ uri: photo }} style={styles.headerAvatar} />
        ) : (
          <View style={[styles.headerAvatar, { backgroundColor: Colors.surface }]} />
        )}
        <Text style={styles.headerName} numberOfLines={1}>
          {name || ''}
        </Text>
        <TouchableOpacity
          onPress={() => setShowMenu(!showMenu)}
          style={styles.menuBtn}
        >
          <MoreVertical
            size={20}
            color={Colors.textSecondary}
            strokeWidth={1.5}
          />
        </TouchableOpacity>
      </View>

      {/* Menu Dropdown */}
      {showMenu && (
        <View style={styles.menuDropdown}>
          <TouchableOpacity
            style={styles.menuItem}
            onPress={handleBlock}
          >
            <Ban size={16} color={Colors.destructive} strokeWidth={1.5} />
            <Text style={[styles.menuItemText, { color: Colors.destructive }]}>
              {t('profile.block')}
            </Text>
          </TouchableOpacity>
          <TouchableOpacity
            style={styles.menuItem}
            onPress={() => {
              setShowMenu(false);
              setShowReportModal(true);
            }}
          >
            <Flag size={16} color={Colors.textSecondary} strokeWidth={1.5} />
            <Text style={styles.menuItemText}>{t('profile.report')}</Text>
          </TouchableOpacity>
        </View>
      )}

      {/* Messages */}
      <KeyboardAvoidingView
        style={styles.keyboardView}
        behavior={Platform.OS === 'ios' ? 'padding' : undefined}
        keyboardVerticalOffset={0}
      >
        {loading ? (
          <View style={styles.loadingContainer}>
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
          />
        )}

        {/* Input Bar */}
        <View style={styles.inputBar}>
          <TextInput
            style={styles.textInput}
            placeholder={t('chats.typeMessage')}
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
            <Send
              size={20}
              color={inputText.trim() ? Colors.white : Colors.textTertiary}
              strokeWidth={1.5}
            />
          </TouchableOpacity>
        </View>
      </KeyboardAvoidingView>

      {/* Report Reason Picker */}
      <Modal visible={showReportModal} transparent animationType="fade">
        <View style={styles.reportOverlay}>
          <View style={styles.reportModal}>
            <Text style={styles.reportTitle}>{t('profile.reportTitle')}</Text>
            {(['inappropriate_content', 'fake_profile', 'harassment', 'spam', 'commercial_solicitation', 'underage', 'other'] as ReportReason[]).map((reason) => (
              <TouchableOpacity
                key={reason}
                style={styles.reportOption}
                onPress={() => handleReport(reason)}
              >
                <Text style={styles.reportOptionText}>
                  {t(`profile.reportReasons.${reason}`)}
                </Text>
              </TouchableOpacity>
            ))}
            <TouchableOpacity
              style={styles.reportCancel}
              onPress={() => setShowReportModal(false)}
            >
              <Text style={styles.reportCancelText}>{t('profile.cancel')}</Text>
            </TouchableOpacity>
          </View>
        </View>
      </Modal>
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
    alignItems: 'center',
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
    gap: Spacing.sm,
  },
  backBtn: {
    padding: Spacing.xs,
  },
  headerAvatar: {
    width: 36,
    height: 36,
    borderRadius: BorderRadius.full,
  },
  headerName: {
    flex: 1,
    fontSize: FontSize.lg,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  menuBtn: {
    padding: Spacing.xs,
  },
  menuDropdown: {
    position: 'absolute',
    top: 70,
    right: Spacing.lg,
    backgroundColor: Colors.white,
    borderRadius: BorderRadius.md,
    borderWidth: 1,
    borderColor: Colors.border,
    paddingVertical: Spacing.sm,
    zIndex: 100,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.1,
    shadowRadius: 12,
    elevation: 5,
  },
  menuItem: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
    paddingVertical: Spacing.sm,
    paddingHorizontal: Spacing.lg,
  },
  menuItemText: {
    fontSize: FontSize.md,
    color: Colors.textPrimary,
  },
  keyboardView: {
    flex: 1,
  },
  loadingContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  messagesContent: {
    padding: Spacing.lg,
    paddingBottom: Spacing.md,
  },
  messageBubbleContainer: {
    marginBottom: Spacing.sm,
    flexDirection: 'row',
    alignItems: 'flex-end',
    gap: Spacing.xs,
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
  translationContainer: {
    marginTop: Spacing.sm,
    paddingTop: Spacing.sm,
    borderTopWidth: StyleSheet.hairlineWidth,
    borderTopColor: 'rgba(255,255,255,0.3)',
  },
  translationLabel: {
    fontSize: FontSize.xs,
    color: 'rgba(255,255,255,0.6)',
    marginBottom: 2,
  },
  translationText: {
    fontStyle: 'italic',
  },
  translateButton: {
    padding: Spacing.xs,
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
  reportOverlay: {
    flex: 1,
    backgroundColor: Colors.overlay,
    justifyContent: 'flex-end',
  },
  reportModal: {
    backgroundColor: Colors.background,
    borderTopLeftRadius: BorderRadius.xl,
    borderTopRightRadius: BorderRadius.xl,
    padding: Spacing.xl,
    paddingBottom: Spacing.section,
  },
  reportTitle: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginBottom: Spacing.lg,
  },
  reportOption: {
    paddingVertical: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  reportOptionText: {
    fontSize: FontSize.md,
    color: Colors.textPrimary,
  },
  reportCancel: {
    marginTop: Spacing.lg,
    alignItems: 'center',
  },
  reportCancelText: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    fontWeight: FontWeight.medium,
  },
});
