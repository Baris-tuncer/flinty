import React, { useState, useEffect } from 'react';
import {
  View,
  Text,
  ScrollView,
  StyleSheet,
  TouchableOpacity,
  Alert,
  Modal,
  Switch,
  Linking,
  Platform,
  TextInput,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import { useTranslation } from 'react-i18next';
import * as Notifications from 'expo-notifications';
import i18n from '../../src/i18n';
import {
  ChevronRight,
  Globe,
  Crown,
  Trash2,
  LogOut,
  FileText,
  Bell,
  Shield,
  MessageCircle,
  Gift,
  Copy,
  Share2,
  Lock,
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
import { useSubscription } from '../../src/hooks/useSubscription';
import { useReferral } from '../../src/hooks/useReferral';
import { Button } from '../../src/components/Button';
import { Input } from '../../src/components/Input';
import { NotificationBell } from '../../src/components/NotificationBell';

const LANGUAGES = [
  { code: 'en', name: 'English' },
  { code: 'tr', name: 'Turkce' },
  { code: 'de', name: 'Deutsch' },
  { code: 'fr', name: 'Francais' },
  { code: 'es', name: 'Espanol' },
];

const SettingsRow = ({
  icon,
  label,
  value,
  onPress,
  destructive,
}: {
  icon: React.ReactNode;
  label: string;
  value?: string;
  onPress: () => void;
  destructive?: boolean;
}) => (
  <TouchableOpacity style={styles.settingsRow} onPress={onPress}>
    <View style={styles.settingsRowLeft}>
      {icon}
      <Text
        style={[
          styles.settingsRowLabel,
          destructive && { color: Colors.destructive },
        ]}
      >
        {label}
      </Text>
    </View>
    <View style={styles.settingsRowRight}>
      {value && <Text style={styles.settingsRowValue}>{value}</Text>}
      <ChevronRight
        size={16}
        color={Colors.textTertiary}
        strokeWidth={1.5}
      />
    </View>
  </TouchableOpacity>
);

export default function SettingsScreen() {
  const { t, i18n } = useTranslation();
  const router = useRouter();
  const { user, profile, signOut, refreshProfile } = useAuth();
  const { packages, isPremium, purchasePackage, restorePurchases, loading: subLoading } =
    useSubscription();
  const { referralCode, stats, shareReferralCode } = useReferral();
  const [showLanguagePicker, setShowLanguagePicker] = useState(false);
  const [showPremium, setShowPremium] = useState(false);
  const [showReferral, setShowReferral] = useState(false);
  const [deleting, setDeleting] = useState(false);
  const [notificationsEnabled, setNotificationsEnabled] = useState<boolean | null>(null);
  const [showChangePassword, setShowChangePassword] = useState(false);
  const [changePasswordStep, setChangePasswordStep] = useState<1 | 2>(1);
  const [cpOtp, setCpOtp] = useState('');
  const [cpNewPassword, setCpNewPassword] = useState('');
  const [cpConfirmPassword, setCpConfirmPassword] = useState('');
  const [cpLoading, setCpLoading] = useState(false);
  const [showReportProblem, setShowReportProblem] = useState(false);
  const [rpCategory, setRpCategory] = useState<'bug' | 'account_issue' | 'feature_request' | 'other'>('bug');
  const [rpTitle, setRpTitle] = useState('');
  const [rpDescription, setRpDescription] = useState('');
  const [rpLoading, setRpLoading] = useState(false);

  useEffect(() => {
    checkNotificationStatus();
  }, []);

  const checkNotificationStatus = async () => {
    const { status } = await Notifications.getPermissionsAsync();
    setNotificationsEnabled(status === 'granted');
  };

  const handleToggleNotifications = async () => {
    if (notificationsEnabled) {
      Linking.openSettings();
    } else {
      const { status } = await Notifications.requestPermissionsAsync();
      if (status === 'granted') {
        setNotificationsEnabled(true);
      } else {
        Linking.openSettings();
      }
    }
  };

  const handleLanguageChange = async (langCode: string) => {
    i18n.changeLanguage(langCode);
    if (user) {
      await supabase
        .from('profiles')
        .update({ interface_language: langCode })
        .eq('id', user.id);
      await supabase.auth.updateUser({
        data: { interface_language: langCode },
      });
      await refreshProfile();
    }
    setShowLanguagePicker(false);
  };

  const handleDeleteAccount = () => {
    Alert.alert(
      t('profile.deleteAccount'),
      t('profile.deleteAccountConfirm'),
      [
        { text: t('profile.cancel'), style: 'cancel' },
        {
          text: t('profile.deleteAccountButton'),
          style: 'destructive',
          onPress: async () => {
            setDeleting(true);
            try {
              const { error } = await supabase.functions.invoke(
                'delete-account'
              );
              if (!error) {
                await signOut();
              } else {
                Alert.alert(t('common.error'));
              }
            } catch {
              Alert.alert(t('common.error'));
            } finally {
              setDeleting(false);
            }
          },
        },
      ]
    );
  };

  const handleChangePasswordOpen = () => {
    setChangePasswordStep(1);
    setCpOtp('');
    setCpNewPassword('');
    setCpConfirmPassword('');
    setShowChangePassword(true);
  };

  const handleSendChangePasswordCode = async () => {
    if (!user?.email) return;
    setCpLoading(true);
    try {
      const { error } = await supabase.auth.signInWithOtp({
        email: user.email,
        options: { data: { interface_language: i18n.language } },
      });
      if (error) {
        Alert.alert(t('common.error'), error.message);
      } else {
        setChangePasswordStep(2);
      }
    } catch {
      Alert.alert(t('common.error'));
    } finally {
      setCpLoading(false);
    }
  };

  const handleChangePassword = async () => {
    if (!cpOtp.trim() || !cpNewPassword || !cpConfirmPassword) return;
    if (!user?.email) return;

    if (cpNewPassword !== cpConfirmPassword) {
      Alert.alert(t('common.error'), t('auth.passwordMismatch'));
      return;
    }
    if (cpNewPassword.length < 6) {
      Alert.alert(t('common.error'), t('auth.passwordTooShort'));
      return;
    }

    setCpLoading(true);
    try {
      const { error: otpError } = await supabase.auth.verifyOtp({
        email: user.email,
        token: cpOtp.trim(),
        type: 'email',
      });
      if (otpError) {
        Alert.alert(t('common.error'), otpError.message);
        setCpLoading(false);
        return;
      }

      const { error: updateError } = await supabase.auth.updateUser({
        password: cpNewPassword,
      });
      if (updateError) {
        Alert.alert(t('common.error'), updateError.message);
        setCpLoading(false);
        return;
      }

      Alert.alert(t('common.success'), t('profile.passwordChanged'));
      setShowChangePassword(false);
    } catch {
      Alert.alert(t('common.error'));
    } finally {
      setCpLoading(false);
    }
  };

  const handleReportProblemOpen = () => {
    setRpCategory('bug');
    setRpTitle('');
    setRpDescription('');
    setShowReportProblem(true);
  };

  const handleSubmitReport = async () => {
    if (!rpTitle.trim() || !rpDescription.trim()) return;
    if (!user) return;
    setRpLoading(true);
    try {
      const { error } = await supabase.from('problem_reports').insert({
        reporter_id: user.id,
        category: rpCategory,
        title: rpTitle.trim(),
        description: rpDescription.trim(),
      });
      if (error) {
        Alert.alert(t('common.error'), error.message);
      } else {
        Alert.alert(t('common.success'), t('profile.reportSubmitted'));
        setShowReportProblem(false);
      }
    } catch {
      Alert.alert(t('common.error'));
    } finally {
      setRpLoading(false);
    }
  };

  const handleSignOut = () => {
    Alert.alert('', t('auth.signOut') + '?', [
      { text: t('profile.cancel'), style: 'cancel' },
      {
        text: t('auth.signOut'),
        style: 'destructive',
        onPress: signOut,
      },
    ]);
  };

  if (!profile) return null;

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.title}>{t('profile.settings')}</Text>
        <NotificationBell />
      </View>

      <ScrollView style={styles.settingsList}>
        <SettingsRow
          icon={<Globe size={20} color={Colors.textSecondary} strokeWidth={1.5} />}
          label={t('profile.language')}
          value={LANGUAGES.find((l) => l.code === i18n.language)?.name ?? 'English'}
          onPress={() => setShowLanguagePicker(true)}
        />
        <View style={styles.settingsRow}>
          <View style={styles.settingsRowLeft}>
            <Bell size={20} color={Colors.textSecondary} strokeWidth={1.5} />
            <Text style={styles.settingsRowLabel}>{t('profile.notifications')}</Text>
          </View>
          {notificationsEnabled !== null && (
            <Switch
              value={notificationsEnabled}
              onValueChange={handleToggleNotifications}
              trackColor={{ false: Colors.border, true: Colors.accent }}
              thumbColor={Colors.white}
            />
          )}
        </View>
        <SettingsRow
          icon={<Lock size={20} color={Colors.textSecondary} strokeWidth={1.5} />}
          label={t('profile.changePassword')}
          onPress={handleChangePasswordOpen}
        />
        {/* Referral disabled for now — will be re-enabled with RevenueCat promo integration */}
        {false && (
        <SettingsRow
          icon={<Gift size={20} color={Colors.accent} strokeWidth={1.5} />}
          label={t('referral.title')}
          onPress={() => setShowReferral(true)}
        />
        )}
        <SettingsRow
          icon={<Crown size={20} color={Colors.textSecondary} strokeWidth={1.5} />}
          label={t('profile.subscription')}
          value={isPremium ? 'Premium' : 'Free'}
          onPress={() => setShowPremium(true)}
        />
        <SettingsRow
          icon={<FileText size={20} color={Colors.textSecondary} strokeWidth={1.5} />}
          label={t('legal.privacyPolicy')}
          onPress={() => router.push('/legal/privacy-policy' as any)}
        />
        <SettingsRow
          icon={<FileText size={20} color={Colors.textSecondary} strokeWidth={1.5} />}
          label={t('legal.terms')}
          onPress={() => router.push('/legal/terms' as any)}
        />
        <SettingsRow
          icon={<FileText size={20} color={Colors.textSecondary} strokeWidth={1.5} />}
          label={t('legal.communityGuidelines')}
          onPress={() => router.push('/legal/community-guidelines' as any)}
        />
        <SettingsRow
          icon={<FileText size={20} color={Colors.textSecondary} strokeWidth={1.5} />}
          label={t('legal.safetyTips')}
          onPress={() => router.push('/legal/safety-tips' as any)}
        />
        <SettingsRow
          icon={<MessageCircle size={20} color={Colors.textSecondary} strokeWidth={1.5} />}
          label={t('profile.reportProblem')}
          onPress={handleReportProblemOpen}
        />
        {profile.is_admin && (
          <SettingsRow
            icon={<Shield size={20} color={Colors.accent} strokeWidth={1.5} />}
            label={t('profile.adminPanel')}
            onPress={() => router.push('/admin' as any)}
          />
        )}
        <SettingsRow
          icon={<LogOut size={20} color={Colors.textSecondary} strokeWidth={1.5} />}
          label={t('auth.signOut')}
          onPress={handleSignOut}
        />
        <View style={styles.settingsDivider} />
        <SettingsRow
          icon={<Trash2 size={20} color={Colors.destructive} strokeWidth={1.5} />}
          label={t('profile.deleteAccount')}
          onPress={handleDeleteAccount}
          destructive
        />
      </ScrollView>

      {/* Language Picker Modal */}
      <Modal visible={showLanguagePicker} transparent animationType="fade">
        <View style={styles.pickerOverlay}>
          <View style={styles.pickerModal}>
            <Text style={styles.pickerTitle}>{t('profile.language')}</Text>
            {LANGUAGES.map((lang) => (
              <TouchableOpacity
                key={lang.code}
                style={styles.pickerOption}
                onPress={() => handleLanguageChange(lang.code)}
              >
                <Text
                  style={[
                    styles.pickerOptionText,
                    i18n.language === lang.code && styles.pickerOptionActive,
                  ]}
                >
                  {lang.name}
                </Text>
              </TouchableOpacity>
            ))}
            <TouchableOpacity
              style={styles.pickerCancel}
              onPress={() => setShowLanguagePicker(false)}
            >
              <Text style={styles.pickerCancelText}>{t('profile.cancel')}</Text>
            </TouchableOpacity>
          </View>
        </View>
      </Modal>

      {/* Referral Modal */}
      <Modal visible={showReferral} animationType="slide" presentationStyle="pageSheet">
        <SafeAreaView style={styles.premiumContainer}>
          <View style={styles.premiumHeader}>
            <Text style={styles.premiumHeaderTitle}>{t('referral.title')}</Text>
            <TouchableOpacity onPress={() => setShowReferral(false)}>
              <Text style={styles.doneText}>{t('common.close')}</Text>
            </TouchableOpacity>
          </View>

          <View style={styles.referralContent}>
            <Gift size={48} color={Colors.accent} strokeWidth={1} />
            <Text style={styles.referralTitle}>{t('referral.title')}</Text>
            <Text style={styles.referralSubtitle}>{t('referral.subtitle')}</Text>

            <Text style={styles.referralCodeLabel}>{t('referral.yourCode')}</Text>
            <View style={styles.referralCodeBox}>
              <Text style={styles.referralCodeText}>{referralCode ?? '...'}</Text>
            </View>

            <TouchableOpacity style={styles.referralShareButton} onPress={shareReferralCode}>
              <Share2 size={18} color={Colors.white} strokeWidth={1.5} />
              <Text style={styles.referralShareButtonText}>{t('referral.share')}</Text>
            </TouchableOpacity>

            <Text style={styles.referralStats}>
              {t('referral.stats', {
                invited: stats.totalInvited,
                joined: stats.totalCompleted,
              })}
            </Text>
          </View>
        </SafeAreaView>
      </Modal>

      {/* Report Problem Modal */}
      <Modal visible={showReportProblem} animationType="slide" presentationStyle="pageSheet">
        <SafeAreaView style={styles.premiumContainer}>
          <View style={styles.premiumHeader}>
            <Text style={styles.premiumHeaderTitle}>{t('profile.reportProblem')}</Text>
            <TouchableOpacity onPress={() => setShowReportProblem(false)}>
              <Text style={styles.doneText}>{t('common.close')}</Text>
            </TouchableOpacity>
          </View>

          <ScrollView
            style={{ flex: 1 }}
            contentContainerStyle={styles.reportFormContent}
            keyboardShouldPersistTaps="handled"
          >
            <Text style={styles.reportFormInfo}>{t('profile.reportProblemInfo')}</Text>

            <Text style={styles.reportFormLabel}>{t('profile.problemCategory')}</Text>
            <View style={styles.categoryPicker}>
              {(['bug', 'account_issue', 'feature_request', 'other'] as const).map((cat) => (
                <TouchableOpacity
                  key={cat}
                  style={[
                    styles.categoryOption,
                    rpCategory === cat && styles.categoryOptionActive,
                  ]}
                  onPress={() => setRpCategory(cat)}
                >
                  <Text
                    style={[
                      styles.categoryOptionText,
                      rpCategory === cat && styles.categoryOptionTextActive,
                    ]}
                  >
                    {t(`profile.problemCategory${cat === 'bug' ? 'Bug' : cat === 'account_issue' ? 'Account' : cat === 'feature_request' ? 'Feature' : 'Other'}`)}
                  </Text>
                </TouchableOpacity>
              ))}
            </View>

            <Input
              label={t('profile.problemTitle')}
              placeholder={t('profile.problemTitlePlaceholder')}
              value={rpTitle}
              onChangeText={setRpTitle}
            />

            <Text style={styles.reportFormLabel}>{t('profile.problemDescription')}</Text>
            <TextInput
              style={styles.reportTextArea}
              placeholder={t('profile.problemDescriptionPlaceholder')}
              placeholderTextColor={Colors.textTertiary}
              value={rpDescription}
              onChangeText={setRpDescription}
              multiline
              numberOfLines={4}
              textAlignVertical="top"
            />

            <Button
              title={t('profile.submitReport')}
              onPress={handleSubmitReport}
              loading={rpLoading}
              fullWidth
              size="lg"
            />
          </ScrollView>
        </SafeAreaView>
      </Modal>

      {/* Change Password Modal */}
      <Modal visible={showChangePassword} animationType="slide" presentationStyle="pageSheet">
        <SafeAreaView style={styles.premiumContainer}>
          <View style={styles.premiumHeader}>
            <Text style={styles.premiumHeaderTitle}>{t('profile.changePassword')}</Text>
            <TouchableOpacity onPress={() => setShowChangePassword(false)}>
              <Text style={styles.doneText}>{t('common.close')}</Text>
            </TouchableOpacity>
          </View>

          <View style={styles.changePasswordContent}>
            {changePasswordStep === 1 && (
              <>
                <Lock size={48} color={Colors.accent} strokeWidth={1} />
                <Text style={styles.changePasswordTitle}>{t('profile.changePassword')}</Text>
                <Text style={styles.changePasswordDesc}>
                  {t('profile.changePasswordInfo', { email: user?.email })}
                </Text>
                <Button
                  title={t('profile.sendVerificationCode')}
                  onPress={handleSendChangePasswordCode}
                  loading={cpLoading}
                  fullWidth
                  size="lg"
                />
              </>
            )}

            {changePasswordStep === 2 && (
              <>
                <Text style={styles.changePasswordDesc}>{t('auth.otpSent')}</Text>
                <Input
                  label=""
                  placeholder={t('auth.otpPlaceholder')}
                  value={cpOtp}
                  onChangeText={setCpOtp}
                  keyboardType="number-pad"
                  maxLength={6}
                />
                <Input
                  label={t('auth.newPassword')}
                  placeholder={t('auth.newPasswordPlaceholder')}
                  value={cpNewPassword}
                  onChangeText={setCpNewPassword}
                  secureTextEntry
                />
                <Input
                  label={t('auth.confirmPassword')}
                  placeholder={t('auth.confirmPasswordPlaceholder')}
                  value={cpConfirmPassword}
                  onChangeText={setCpConfirmPassword}
                  secureTextEntry
                />
                <Button
                  title={t('profile.changePasswordButton')}
                  onPress={handleChangePassword}
                  loading={cpLoading}
                  fullWidth
                  size="lg"
                />
              </>
            )}
          </View>
        </SafeAreaView>
      </Modal>

      {/* Premium Modal */}
      <Modal visible={showPremium} animationType="slide" presentationStyle="pageSheet">
        <SafeAreaView style={styles.premiumContainer}>
          <View style={styles.premiumHeader}>
            <Text style={styles.premiumHeaderTitle}>Premium</Text>
            <TouchableOpacity onPress={() => setShowPremium(false)}>
              <Text style={styles.doneText}>{t('common.close')}</Text>
            </TouchableOpacity>
          </View>

          <View style={styles.premiumContent}>
            <Crown size={48} color={Colors.warning} strokeWidth={1} />
            <Text style={styles.premiumTitle}>{t('profile.upgradeToPremium')}</Text>
            <Text style={styles.premiumDesc}>{t('profile.premiumFeatures')}</Text>

            <View style={styles.premiumPackages}>
              {packages.map((pkg) => (
                <TouchableOpacity
                  key={pkg.identifier}
                  style={styles.premiumPackage}
                  onPress={() => purchasePackage(pkg)}
                >
                  <Text style={styles.premiumPackageTitle}>{pkg.product.title}</Text>
                  <Text style={styles.premiumPackagePrice}>{pkg.product.priceString}</Text>
                </TouchableOpacity>
              ))}

              {packages.length === 0 && (
                <Text style={styles.premiumNoPackages}>
                  Subscription packages will be available after configuring RevenueCat.
                </Text>
              )}
            </View>

            <Button
              title={t('profile.restorePurchases')}
              onPress={restorePurchases}
              variant="ghost"
              loading={subLoading}
            />

            <View style={styles.premiumTerms}>
              <Text style={styles.premiumTermsText}>
                {t('premium.trialTerms')}
              </Text>
              <Text style={styles.premiumTermsText}>
                {t('premium.subscriptionTerms')}
              </Text>
              <View style={styles.premiumTermsLinks}>
                <TouchableOpacity onPress={() => { setShowPremium(false); router.push('/legal/terms' as any); }}>
                  <Text style={styles.premiumTermsLink}>{t('legal.terms')}</Text>
                </TouchableOpacity>
                <Text style={styles.premiumTermsText}> · </Text>
                <TouchableOpacity onPress={() => { setShowPremium(false); router.push('/legal/privacy-policy' as any); }}>
                  <Text style={styles.premiumTermsLink}>{t('legal.privacyPolicy')}</Text>
                </TouchableOpacity>
              </View>
            </View>
          </View>
        </SafeAreaView>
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
  settingsList: {
    flex: 1,
    paddingTop: Spacing.md,
  },
  settingsRow: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingVertical: Spacing.lg,
    paddingHorizontal: Spacing.lg,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  settingsRowLeft: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.md,
  },
  settingsRowLabel: {
    fontSize: FontSize.md,
    color: Colors.textPrimary,
  },
  settingsRowRight: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  settingsRowValue: {
    fontSize: FontSize.md,
    color: Colors.textTertiary,
  },
  settingsDivider: {
    height: Spacing.xxxl,
  },
  doneText: {
    fontSize: FontSize.md,
    color: Colors.accent,
    fontWeight: FontWeight.semibold,
  },
  // Language Picker
  pickerOverlay: {
    flex: 1,
    backgroundColor: Colors.overlay,
    justifyContent: 'flex-end',
  },
  pickerModal: {
    backgroundColor: Colors.background,
    borderTopLeftRadius: BorderRadius.xl,
    borderTopRightRadius: BorderRadius.xl,
    padding: Spacing.xl,
    paddingBottom: Spacing.section,
  },
  pickerTitle: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginBottom: Spacing.lg,
  },
  pickerOption: {
    paddingVertical: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  pickerOptionText: {
    fontSize: FontSize.md,
    color: Colors.textPrimary,
  },
  pickerOptionActive: {
    color: Colors.accent,
    fontWeight: FontWeight.semibold,
  },
  pickerCancel: {
    marginTop: Spacing.lg,
    alignItems: 'center',
  },
  pickerCancelText: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
  },
  // Premium Modal
  premiumContainer: {
    flex: 1,
    backgroundColor: Colors.background,
  },
  premiumHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingHorizontal: Spacing.lg,
    paddingVertical: Spacing.lg,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  premiumHeaderTitle: {
    fontSize: FontSize.xl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
  },
  premiumContent: {
    flex: 1,
    alignItems: 'center',
    padding: Spacing.xxxl,
    paddingTop: Spacing.section,
  },
  premiumTitle: {
    fontSize: FontSize.xxl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginTop: Spacing.xl,
    marginBottom: Spacing.sm,
  },
  premiumDesc: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    textAlign: 'center',
    lineHeight: 22,
    marginBottom: Spacing.xxxl,
  },
  premiumPackages: {
    width: '100%',
    gap: Spacing.md,
    marginBottom: Spacing.xxl,
  },
  premiumPackage: {
    padding: Spacing.lg,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  premiumPackageTitle: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  premiumPackagePrice: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.bold,
    color: Colors.accent,
  },
  premiumNoPackages: {
    fontSize: FontSize.sm,
    color: Colors.textTertiary,
    textAlign: 'center',
    lineHeight: 20,
  },
  premiumTerms: {
    marginTop: Spacing.lg,
    gap: Spacing.sm,
  },
  premiumTermsText: {
    fontSize: 11,
    color: Colors.textTertiary,
    textAlign: 'center',
    lineHeight: 16,
  },
  premiumTermsLinks: {
    flexDirection: 'row',
    justifyContent: 'center',
    alignItems: 'center',
    marginTop: Spacing.xs,
  },
  premiumTermsLink: {
    fontSize: 11,
    color: Colors.accent,
    textAlign: 'center',
  },
  // Referral Modal
  referralContent: {
    flex: 1,
    alignItems: 'center',
    padding: Spacing.xxxl,
    paddingTop: Spacing.section,
  },
  referralTitle: {
    fontSize: FontSize.xxl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginTop: Spacing.xl,
    marginBottom: Spacing.sm,
  },
  referralSubtitle: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    textAlign: 'center',
    lineHeight: 22,
    marginBottom: Spacing.xxxl,
  },
  referralCodeLabel: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginBottom: Spacing.sm,
  },
  referralCodeBox: {
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    paddingHorizontal: Spacing.xxxl,
    paddingVertical: Spacing.lg,
    marginBottom: Spacing.xl,
  },
  referralCodeText: {
    fontSize: FontSize.title,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    letterSpacing: 3,
  },
  referralShareButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
    backgroundColor: Colors.accent,
    borderRadius: BorderRadius.lg,
    paddingHorizontal: Spacing.xxxl,
    paddingVertical: Spacing.md,
    marginBottom: Spacing.xxl,
  },
  referralShareButtonText: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.white,
  },
  referralStats: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
  },
  // Change Password Modal
  // Report Problem Modal
  reportFormContent: {
    padding: Spacing.xxl,
  },
  reportFormInfo: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    lineHeight: 22,
    marginBottom: Spacing.xxl,
  },
  reportFormLabel: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    color: Colors.textSecondary,
    marginBottom: Spacing.sm,
  },
  categoryPicker: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: Spacing.sm,
    marginBottom: Spacing.lg,
  },
  categoryOption: {
    paddingHorizontal: Spacing.lg,
    paddingVertical: Spacing.sm,
    borderRadius: BorderRadius.full,
    borderWidth: 1,
    borderColor: Colors.border,
    backgroundColor: Colors.surface,
  },
  categoryOptionActive: {
    borderColor: Colors.accent,
    backgroundColor: Colors.accentLight,
  },
  categoryOptionText: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
  },
  categoryOptionTextActive: {
    color: Colors.accent,
    fontWeight: FontWeight.semibold,
  },
  reportTextArea: {
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.md,
    paddingHorizontal: Spacing.lg,
    paddingVertical: Spacing.md,
    fontSize: FontSize.md,
    color: Colors.textPrimary,
    borderWidth: 1,
    borderColor: Colors.border,
    minHeight: 120,
    marginBottom: Spacing.lg,
  },
  changePasswordContent: {
    flex: 1,
    alignItems: 'center',
    padding: Spacing.xxxl,
    paddingTop: Spacing.section,
  },
  changePasswordTitle: {
    fontSize: FontSize.xxl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginTop: Spacing.xl,
    marginBottom: Spacing.sm,
  },
  changePasswordDesc: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    textAlign: 'center',
    lineHeight: 22,
    marginBottom: Spacing.xxxl,
    width: '100%',
  },
});
