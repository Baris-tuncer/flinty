import React, { useState, useEffect } from 'react';
import {
  Modal,
  View,
  Text,
  ScrollView,
  Image,
  TouchableOpacity,
  StyleSheet,
  Dimensions,
  Alert,
  FlatList,
} from 'react-native';
import { X, MapPin, Flag, Ban } from 'lucide-react-native';
import { useTranslation } from 'react-i18next';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
} from '../constants/theme';
import { Profile, ReportReason } from '../types/database';
import { calculateAge } from '../utils/age';
import { getTranslatedBio } from '../utils/profile';
import { Button } from './Button';
import { PremiumUpsellModal } from './PremiumUpsellModal';
import { supabase } from '../lib/supabase';
import { useAuth } from '../contexts/AuthContext';
import { useProfileViews } from '../hooks/useProfileViews';
import { sendPushNotification } from '../hooks/usePushNotifications';

const SCREEN_WIDTH = Dimensions.get('window').width;

interface ProfileDetailModalProps {
  profile: Profile | null;
  visible: boolean;
  onClose: () => void;
  onRequestSent?: () => void;
  hideActions?: boolean;
}

const REPORT_REASONS: { key: ReportReason; label: string }[] = [
  { key: 'inappropriate_content', label: 'reportReasons.inappropriate_content' },
  { key: 'fake_profile', label: 'reportReasons.fake_profile' },
  { key: 'harassment', label: 'reportReasons.harassment' },
  { key: 'spam', label: 'reportReasons.spam' },
  { key: 'commercial_solicitation', label: 'reportReasons.commercial_solicitation' },
  { key: 'underage', label: 'reportReasons.underage' },
  { key: 'other', label: 'reportReasons.other' },
];

export function ProfileDetailModal({
  profile,
  visible,
  onClose,
  onRequestSent,
  hideActions = false,
}: ProfileDetailModalProps) {
  const { t, i18n } = useTranslation();
  const { user, profile: myProfile } = useAuth();
  const { recordView } = useProfileViews();
  const [sendingRequest, setSendingRequest] = useState(false);
  const [requestSent, setRequestSent] = useState(false);
  const [showReportModal, setShowReportModal] = useState(false);
  const [showPremiumUpsell, setShowPremiumUpsell] = useState(false);

  useEffect(() => {
    if (visible && profile?.id) {
      recordView(profile.id);
    }
  }, [visible, profile?.id]);

  if (!profile) return null;

  const age = calculateAge(profile.date_of_birth);

  const handleSendRequest = async () => {
    if (!user || !myProfile) return;

    // Check daily limit
    if (!myProfile.is_premium && myProfile.daily_requests_sent >= 3) {
      setShowPremiumUpsell(true);
      return;
    }

    setSendingRequest(true);
    try {
      const { error } = await supabase.from('match_requests').insert({
        sender_id: user.id,
        receiver_id: profile.id,
        is_premium_request: myProfile.is_premium,
      });

      if (!error) {
        // Increment daily requests
        const newCount = myProfile.daily_requests_sent + 1;
        await supabase
          .from('profiles')
          .update({ daily_requests_sent: newCount })
          .eq('id', user.id);

        // Update local state so limit check works
        myProfile.daily_requests_sent = newCount;

        sendPushNotification('match_request', {
          sender_id: user.id,
          receiver_id: profile.id,
        });

        setRequestSent(true);
        onRequestSent?.();
      }
    } catch {
      // Handle error silently
    } finally {
      setSendingRequest(false);
    }
  };

  const handleBlock = () => {
    Alert.alert(t('profile.block'), t('profile.blockConfirm'), [
      { text: t('profile.cancel'), style: 'cancel' },
      {
        text: t('profile.block'),
        style: 'destructive',
        onPress: async () => {
          if (!user) return;
          await supabase.from('user_blocks_reports').insert({
            reporter_id: user.id,
            reported_id: profile.id,
            action_type: 'block',
          });
          onClose();
        },
      },
    ]);
  };

  const handleReport = async (reason: ReportReason) => {
    if (!user) return;
    await supabase.from('user_blocks_reports').insert({
      reporter_id: user.id,
      reported_id: profile.id,
      action_type: 'report',
      reason,
    });
    setShowReportModal(false);
    Alert.alert('', t('profile.reportSubmitted'));
  };

  return (
    <Modal visible={visible} animationType="slide" presentationStyle="pageSheet">
      <View style={styles.container}>
        <View style={styles.header}>
          <TouchableOpacity onPress={onClose} style={styles.closeButton}>
            <X size={24} color={Colors.textPrimary} strokeWidth={1.5} />
          </TouchableOpacity>
          {!hideActions && (
            <View style={styles.headerActions}>
              <TouchableOpacity
                onPress={() => setShowReportModal(true)}
                style={styles.headerAction}
              >
                <Flag size={20} color={Colors.textSecondary} strokeWidth={1.5} />
              </TouchableOpacity>
              <TouchableOpacity onPress={handleBlock} style={styles.headerAction}>
                <Ban size={20} color={Colors.textSecondary} strokeWidth={1.5} />
              </TouchableOpacity>
            </View>
          )}
        </View>

        <ScrollView
          style={styles.scroll}
          contentContainerStyle={styles.scrollContent}
          showsVerticalScrollIndicator={false}
        >
          {/* Photo Gallery */}
          <FlatList
            data={profile.photo_urls}
            horizontal
            pagingEnabled
            showsHorizontalScrollIndicator={false}
            keyExtractor={(_, i) => i.toString()}
            renderItem={({ item }) => (
              <Image source={{ uri: item }} style={styles.photo} resizeMode="cover" />
            )}
            style={styles.gallery}
          />

          {/* Info */}
          <View style={styles.infoSection}>
            <Text style={styles.name}>
              {profile.full_name}, {age}
            </Text>
            <View style={styles.locationRow}>
              <MapPin size={16} color={Colors.textSecondary} strokeWidth={1.5} />
              <Text style={styles.locationText}>
                {profile.current_city_name}, {profile.current_country_code}
              </Text>
            </View>
          </View>

          {/* Bio */}
          {(() => {
            const bio = getTranslatedBio(profile, i18n.language);
            return bio ? (
              <View style={styles.bioSection}>
                <Text style={styles.sectionTitle}>{t('profile.about')}</Text>
                <Text style={styles.bioText}>{bio}</Text>
              </View>
            ) : null;
          })()}
        </ScrollView>

        {/* Send Request Button */}
        {!hideActions && (
          <View style={styles.footer}>
            <Button
              title={requestSent ? t('discover.requestSent') : t('discover.sendRequest')}
              onPress={handleSendRequest}
              loading={sendingRequest}
              disabled={requestSent}
              fullWidth
              size="lg"
            />
          </View>
        )}

        {/* Report Modal */}
        <Modal visible={showReportModal} transparent animationType="fade">
          <View style={styles.reportOverlay}>
            <View style={styles.reportModal}>
              <Text style={styles.reportTitle}>{t('profile.reportTitle')}</Text>
              {REPORT_REASONS.map((reason) => (
                <TouchableOpacity
                  key={reason.key}
                  style={styles.reportOption}
                  onPress={() => handleReport(reason.key)}
                >
                  <Text style={styles.reportOptionText}>
                    {t(`profile.${reason.label}`)}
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
      </View>

      <PremiumUpsellModal
        visible={showPremiumUpsell}
        onClose={() => setShowPremiumUpsell(false)}
        trigger="request_limit"
      />
    </Modal>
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
    paddingTop: Spacing.lg,
    paddingBottom: Spacing.md,
  },
  closeButton: {
    width: 40,
    height: 40,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surface,
    alignItems: 'center',
    justifyContent: 'center',
  },
  headerActions: {
    flexDirection: 'row',
    gap: Spacing.sm,
  },
  headerAction: {
    width: 40,
    height: 40,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surface,
    alignItems: 'center',
    justifyContent: 'center',
  },
  scroll: {
    flex: 1,
  },
  scrollContent: {
    paddingBottom: Spacing.xxxl,
  },
  gallery: {
    height: SCREEN_WIDTH * 1.1,
  },
  photo: {
    width: SCREEN_WIDTH,
    height: SCREEN_WIDTH * 1.1,
    backgroundColor: Colors.surface,
  },
  infoSection: {
    padding: Spacing.xl,
  },
  name: {
    fontSize: FontSize.xxl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginBottom: Spacing.sm,
  },
  locationRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  locationText: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
  },
  bioSection: {
    paddingHorizontal: Spacing.xl,
  },
  sectionTitle: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.semibold,
    color: Colors.textSecondary,
    textTransform: 'uppercase',
    letterSpacing: 0.5,
    marginBottom: Spacing.sm,
  },
  bioText: {
    fontSize: FontSize.md,
    color: Colors.textPrimary,
    lineHeight: 24,
  },
  footer: {
    paddingHorizontal: Spacing.xl,
    paddingVertical: Spacing.lg,
    borderTopWidth: 1,
    borderTopColor: Colors.border,
    backgroundColor: Colors.background,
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
