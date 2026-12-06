import React from 'react';
import {
  Modal,
  View,
  Text,
  TouchableOpacity,
  ScrollView,
  StyleSheet,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Crown, X, Heart, Eye, Send, Check, ExternalLink } from 'lucide-react-native';
import { useTranslation } from 'react-i18next';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
} from '../constants/theme';
import { useRouter } from 'expo-router';
import { useSubscription } from '../hooks/useSubscription';
import { Button } from './Button';

type UpsellTrigger = 'like_limit' | 'request_limit' | 'see_likes' | 'see_viewers';

interface PremiumUpsellModalProps {
  visible: boolean;
  onClose: () => void;
  trigger: UpsellTrigger;
}

const TRIGGER_ICONS: Record<UpsellTrigger, React.ReactNode> = {
  like_limit: <Heart size={28} color={Colors.accent} strokeWidth={1.5} />,
  request_limit: <Send size={28} color={Colors.accent} strokeWidth={1.5} />,
  see_likes: <Heart size={28} color={Colors.accent} fill={Colors.accent} strokeWidth={1.5} />,
  see_viewers: <Eye size={28} color={Colors.accent} strokeWidth={1.5} />,
};

const FEATURE_KEYS = [
  'unlimitedLikes',
  'unlimitedRequests',
  'seeWhoLikes',
  'seeWhoViewed',
  'priorityPlacement',
];

export function PremiumUpsellModal({
  visible,
  onClose,
  trigger,
}: PremiumUpsellModalProps) {
  const { t } = useTranslation();
  const router = useRouter();
  const { packages, loading, purchasePackage, restorePurchases } = useSubscription();

  return (
    <Modal visible={visible} animationType="slide" presentationStyle="pageSheet">
      <SafeAreaView style={styles.container}>
        <View style={styles.header}>
          <View style={{ width: 32 }} />
          <Text style={styles.headerTitle}>Premium</Text>
          <TouchableOpacity onPress={onClose} hitSlop={8}>
            <X size={24} color={Colors.textPrimary} strokeWidth={1.5} />
          </TouchableOpacity>
        </View>

        <ScrollView
          style={styles.content}
          contentContainerStyle={styles.contentContainer}
          showsVerticalScrollIndicator={false}
        >
          <View style={styles.iconContainer}>
            <View style={styles.crownCircle}>
              <Crown size={40} color={Colors.warning} strokeWidth={1.5} />
            </View>
          </View>

          <View style={styles.triggerSection}>
            {TRIGGER_ICONS[trigger]}
            <Text style={styles.triggerTitle}>
              {t(`premium.${trigger}Title`)}
            </Text>
            <Text style={styles.triggerSubtitle}>
              {t(`premium.${trigger}Subtitle`)}
            </Text>
          </View>

          <View style={styles.featuresSection}>
            {FEATURE_KEYS.map((key) => (
              <View key={key} style={styles.featureRow}>
                <Check size={18} color={Colors.success} strokeWidth={2} />
                <Text style={styles.featureText}>
                  {t(`premium.features.${key}`)}
                </Text>
              </View>
            ))}
          </View>

          <View style={styles.packagesSection}>
            {packages.map((pkg) => (
              <TouchableOpacity
                key={pkg.identifier}
                style={styles.packageCard}
                onPress={() => purchasePackage(pkg)}
                activeOpacity={0.7}
              >
                <Text style={styles.packageTitle}>{pkg.product.title}</Text>
                <Text style={styles.packagePrice}>{pkg.product.priceString}</Text>
              </TouchableOpacity>
            ))}

            {packages.length === 0 && (
              <View style={styles.noPackages}>
                <Text style={styles.noPackagesText}>
                  {t('premium.packagesLoading')}
                </Text>
              </View>
            )}
          </View>

          <Button
            title={t('premium.restore')}
            onPress={restorePurchases}
            variant="ghost"
            loading={loading}
          />

          <View style={styles.termsSection}>
            <Text style={styles.termsText}>
              {t('premium.trialTerms')}
            </Text>
            <Text style={styles.termsText}>
              {t('premium.subscriptionTerms')}
            </Text>
            <View style={styles.termsLinks}>
              <TouchableOpacity onPress={() => { onClose(); router.push('/legal/terms' as any); }}>
                <Text style={styles.termsLink}>{t('legal.terms')}</Text>
              </TouchableOpacity>
              <Text style={styles.termsText}> · </Text>
              <TouchableOpacity onPress={() => { onClose(); router.push('/legal/privacy-policy' as any); }}>
                <Text style={styles.termsLink}>{t('legal.privacyPolicy')}</Text>
              </TouchableOpacity>
            </View>
          </View>
        </ScrollView>
      </SafeAreaView>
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
    paddingVertical: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  headerTitle: {
    fontSize: FontSize.xl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
  },
  content: {
    flex: 1,
  },
  contentContainer: {
    padding: Spacing.xxl,
    paddingTop: Spacing.xxxl,
  },
  iconContainer: {
    alignItems: 'center',
    marginBottom: Spacing.xxl,
  },
  crownCircle: {
    width: 80,
    height: 80,
    borderRadius: 40,
    backgroundColor: '#FFF8E1',
    alignItems: 'center',
    justifyContent: 'center',
  },
  triggerSection: {
    alignItems: 'center',
    marginBottom: Spacing.xxxl,
  },
  triggerTitle: {
    fontSize: FontSize.xl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    textAlign: 'center',
    marginTop: Spacing.md,
    marginBottom: Spacing.sm,
  },
  triggerSubtitle: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    textAlign: 'center',
    lineHeight: 22,
  },
  featuresSection: {
    gap: Spacing.md,
    marginBottom: Spacing.xxxl,
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.lg,
    padding: Spacing.lg,
  },
  featureRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.md,
  },
  featureText: {
    fontSize: FontSize.md,
    color: Colors.textPrimary,
    flex: 1,
  },
  packagesSection: {
    gap: Spacing.md,
    marginBottom: Spacing.xxl,
  },
  packageCard: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    padding: Spacing.lg,
    borderRadius: BorderRadius.lg,
    borderWidth: 1.5,
    borderColor: Colors.accent,
    backgroundColor: Colors.accentLight,
  },
  packageTitle: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  packagePrice: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.bold,
    color: Colors.accent,
  },
  noPackages: {
    padding: Spacing.xl,
    alignItems: 'center',
  },
  noPackagesText: {
    fontSize: FontSize.sm,
    color: Colors.textTertiary,
    textAlign: 'center',
  },
  termsSection: {
    marginTop: Spacing.lg,
    gap: Spacing.sm,
    paddingHorizontal: Spacing.sm,
  },
  termsText: {
    fontSize: 11,
    color: Colors.textTertiary,
    textAlign: 'center',
    lineHeight: 16,
  },
  termsLinks: {
    flexDirection: 'row',
    justifyContent: 'center',
    alignItems: 'center',
    marginTop: Spacing.xs,
  },
  termsLink: {
    fontSize: 11,
    color: Colors.accent,
    textAlign: 'center',
  },
});
