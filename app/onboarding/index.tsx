import React, { useState, useEffect } from 'react';
import {
  View,
  Text,
  StyleSheet,
  ScrollView,
  TouchableOpacity,
  Image,
  Alert,
  Platform,
  KeyboardAvoidingView,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import { useTranslation } from 'react-i18next';
import * as ImagePicker from 'expo-image-picker';
import { Camera, Plus, Check, Square, CheckSquare, ExternalLink, X, ArrowLeft } from 'lucide-react-native';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
} from '../../src/constants/theme';
import { Button } from '../../src/components/Button';
import { Input } from '../../src/components/Input';
import { Dropdown } from '../../src/components/Dropdown';
import { supabase } from '../../src/lib/supabase';
import { useAuth } from '../../src/contexts/AuthContext';
import { useLocation } from '../../src/hooks/useLocation';
import { validateBio } from '../../src/utils/bioValidation';
import { isAtLeast18 } from '../../src/utils/age';
import { GENDER_OPTIONS, ORIENTATION_OPTIONS } from '../../src/constants/profileOptions';
import { useReferral } from '../../src/hooks/useReferral';

export default function OnboardingScreen() {
  const { t } = useTranslation();
  const router = useRouter();
  const { user, profile: existingProfile, refreshProfile } = useAuth();
  const location = useLocation();
  const { applyReferralCode, completeReferral, applyingCode } = useReferral();
  const isEditing = !!existingProfile?.is_onboarded;

  const [step, setStep] = useState(1); // 1: info, 2: photos, 3: consent
  const [referralCodeInput, setReferralCodeInput] = useState('');
  const [referralApplied, setReferralApplied] = useState(false);
  const [referralError, setReferralError] = useState('');
  const [fullName, setFullName] = useState('');
  const [dateOfBirth, setDateOfBirth] = useState('');
  const [gender, setGender] = useState<string | null>(null);
  const [orientation, setOrientation] = useState<string | null>(null);
  const [bio, setBio] = useState('');
  const [bioError, setBioError] = useState('');
  const [photos, setPhotos] = useState<string[]>([]);
  const [ageVerified, setAgeVerified] = useState(false);
  const [eulaAccepted, setEulaAccepted] = useState(false);
  const [privacyAccepted, setPrivacyAccepted] = useState(false);
  const [loading, setLoading] = useState(false);

  // Pre-fill form when editing existing profile
  useEffect(() => {
    if (existingProfile && isEditing) {
      setFullName(existingProfile.full_name || '');
      setDateOfBirth(existingProfile.date_of_birth || '');
      setGender(existingProfile.gender || null);
      setOrientation(existingProfile.orientation || null);
      setBio(existingProfile.bio || '');
      if (existingProfile.photo_urls.length > 0) {
        setPhotos(existingProfile.photo_urls);
      }
      setAgeVerified(existingProfile.age_verified);
      setEulaAccepted(!!existingProfile.eula_accepted_at);
      setPrivacyAccepted(!!existingProfile.privacy_consent_at);
    }
  }, [existingProfile?.id]);

  useEffect(() => {
    if (bio) {
      const result = validateBio(bio);
      setBioError(result.isValid ? '' : t('onboarding.bioError'));
    } else {
      setBioError('');
    }
  }, [bio]);

  // Request photo permissions early when step 2 appears
  useEffect(() => {
    if (step === 2) {
      ImagePicker.requestMediaLibraryPermissionsAsync();
    }
  }, [step]);

  const handlePickPhoto = async () => {
    if (photos.length >= 6) return;

    const { status } = await ImagePicker.requestMediaLibraryPermissionsAsync();
    if (status !== 'granted') {
      Alert.alert('', t('onboarding.photoPermissionDenied') || 'Please allow photo access in Settings');
      return;
    }

    const result = await ImagePicker.launchImageLibraryAsync({
      mediaTypes: ['images'],
      quality: 0.8,
    });

    if (!result.canceled && result.assets[0]) {
      setPhotos((prev) => [...prev, result.assets[0].uri]);
    }
  };

  const removePhoto = (index: number) => {
    setPhotos((prev) => prev.filter((_, i) => i !== index));
  };

  const uploadPhotos = async (): Promise<string[]> => {
    if (!user) return [];
    const urls: string[] = [];

    for (let i = 0; i < photos.length; i++) {
      const uri = photos[i];

      // Skip already-uploaded URLs (from existing profile)
      if (uri.startsWith('http://') || uri.startsWith('https://')) {
        urls.push(uri);
        continue;
      }

      const ext = uri.split('.').pop()?.toLowerCase() ?? 'jpg';
      const contentType = ext === 'png' ? 'image/png' : ext === 'webp' ? 'image/webp' : 'image/jpeg';
      const fileName = `${user.id}/${Date.now()}_${i}.${ext}`;

      try {
        const response = await fetch(uri);
        const arrayBuffer = await response.arrayBuffer();

        const { error } = await supabase.storage
          .from('profile-photos')
          .upload(fileName, arrayBuffer, {
            contentType,
          });

        if (error) {
          console.warn('Photo upload error:', error.message);
          Alert.alert(t('common.error'), `Photo ${i + 1}: ${error.message}`);
        } else {
          const {
            data: { publicUrl },
          } = supabase.storage.from('profile-photos').getPublicUrl(fileName);
          urls.push(publicUrl);
        }
      } catch (e: any) {
        console.warn('Photo upload exception:', e);
        Alert.alert(t('common.error'), `Photo ${i + 1}: ${e?.message ?? 'Upload failed'}`);
      }
    }

    return urls;
  };

  const handleStep1Continue = () => {
    if (!fullName.trim()) {
      Alert.alert('', t('onboarding.enterFullName'));
      return;
    }
    if (!dateOfBirth.match(/^\d{4}-\d{2}-\d{2}$/)) {
      Alert.alert('', t('onboarding.enterDateOfBirth'));
      return;
    }
    if (!isAtLeast18(dateOfBirth)) {
      Alert.alert('', t('onboarding.ageError'));
      return;
    }
    if (!gender) {
      Alert.alert('', t('onboarding.selectGenderRequired'));
      return;
    }
    if (bioError) {
      Alert.alert('', t('onboarding.bioError'));
      return;
    }
    setStep(2);
  };

  const handleStep2Continue = () => {
    if (photos.length < 3) {
      Alert.alert('', t('onboarding.minPhotosRequired'));
      return;
    }
    if (isEditing) {
      handleSave();
    } else {
      setStep(3);
    }
  };

  const handleSave = async () => {
    setLoading(true);
    try {
      const photoUrls = await uploadPhotos();
      const { error } = await supabase
        .from('profiles')
        .update({
          full_name: fullName.trim(),
          date_of_birth: dateOfBirth,
          gender,
          orientation,
          bio: bio.trim(),
          photo_urls: photoUrls,
        })
        .eq('id', user!.id);

      if (error) {
        Alert.alert(t('common.error'), error.message);
      } else {
        await refreshProfile();
        router.replace('/(tabs)/profile');
      }
    } catch {
      Alert.alert(t('common.error'));
    } finally {
      setLoading(false);
    }
  };

  const handleComplete = async () => {
    if (!ageVerified || !eulaAccepted || !privacyAccepted) {
      Alert.alert('', t('onboarding.acceptAgreements'));
      return;
    }

    setLoading(true);
    try {
      // Upload photos
      const photoUrls = await uploadPhotos();

      // Update profile
      const { error } = await supabase
        .from('profiles')
        .update({
          full_name: fullName.trim(),
          date_of_birth: dateOfBirth,
          gender,
          orientation,
          bio: bio.trim(),
          photo_urls: photoUrls,
          country_code: location.countryCode,
          city_id: location.cityId,
          city_name: location.cityName,
          current_country_code: location.countryCode,
          current_city_id: location.cityId,
          current_city_name: location.cityName,
          age_verified: true,
          eula_accepted_at: new Date().toISOString(),
          privacy_consent_at: new Date().toISOString(),
          is_onboarded: true,
          is_active: true,
        })
        .eq('id', user!.id);

      if (error) {
        Alert.alert(t('common.error'), error.message);
      } else {
        if (referralApplied) {
          await completeReferral();
        }
        await refreshProfile();
        router.replace('/(tabs)');
      }
    } catch {
      Alert.alert(t('common.error'));
    } finally {
      setLoading(false);
    }
  };

  const Checkbox = ({
    checked,
    onPress,
    label,
    linkHref,
  }: {
    checked: boolean;
    onPress: () => void;
    label: string;
    linkHref?: string;
  }) => (
    <View style={styles.checkbox}>
      <TouchableOpacity onPress={onPress} style={styles.checkboxTap}>
        {checked ? (
          <CheckSquare size={22} color={Colors.accent} strokeWidth={1.5} />
        ) : (
          <Square size={22} color={Colors.textTertiary} strokeWidth={1.5} />
        )}
        <Text style={styles.checkboxLabel}>{label}</Text>
      </TouchableOpacity>
      {linkHref && (
        <TouchableOpacity
          onPress={() => router.push(linkHref as any)}
          style={styles.checkboxLink}
        >
          <ExternalLink size={16} color={Colors.accent} strokeWidth={1.5} />
        </TouchableOpacity>
      )}
    </View>
  );

  return (
    <SafeAreaView style={styles.container}>
      <KeyboardAvoidingView
        style={{ flex: 1 }}
        behavior={Platform.OS === 'ios' ? 'padding' : 'height'}
      >
      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
        keyboardShouldPersistTaps="handled"
        bounces={true}
      >
        {isEditing && (
          <TouchableOpacity onPress={() => router.replace('/(tabs)/profile')} style={styles.backButton}>
            <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
          </TouchableOpacity>
        )}
        <Text style={styles.title}>
          {isEditing ? t('profile.editProfile') : t('onboarding.title')}
        </Text>
        <Text style={styles.stepIndicator}>
          {step} / 3
        </Text>

        {step === 1 && (
          <View style={styles.form}>
            <Input
              label={t('onboarding.fullName')}
              placeholder="Jane Doe"
              value={fullName}
              onChangeText={setFullName}
              autoCapitalize="words"
            />
            <Input
              label={t('onboarding.dateOfBirth')}
              placeholder="1995-06-15"
              value={dateOfBirth}
              onChangeText={setDateOfBirth}
              keyboardType="numbers-and-punctuation"
            />

            <Dropdown
              label={t('onboarding.gender')}
              placeholder={t('onboarding.selectGender')}
              options={GENDER_OPTIONS}
              value={gender}
              onSelect={setGender}
            />
            <Dropdown
              label={t('onboarding.orientation')}
              placeholder={t('onboarding.selectOrientation')}
              options={ORIENTATION_OPTIONS}
              value={orientation}
              onSelect={setOrientation}
            />

            <Input
              label={t('onboarding.bio')}
              placeholder={t('onboarding.bioPlaceholder')}
              value={bio}
              onChangeText={setBio}
              multiline
              numberOfLines={4}
              style={styles.bioInput}
              error={bioError}
            />

            {!location.loading && location.cityName && (
              <Text style={styles.locationInfo}>
                {t('onboarding.locationDetected', {
                  city: location.cityName,
                  country: location.countryCode,
                })}
              </Text>
            )}

            <Button
              title={t('onboarding.continue')}
              onPress={handleStep1Continue}
              fullWidth
              size="lg"
            />
          </View>
        )}

        {step === 2 && (
          <View style={styles.form}>
            <Text style={styles.photoTitle}>{t('onboarding.photos')}</Text>
            <Text style={styles.fieldHint}>{t('onboarding.photosSubtitle')}</Text>

            <View style={styles.photoGrid}>
              {Array.from({ length: 6 }).map((_, i) => {
                const uri = photos[i];
                return (
                  <TouchableOpacity
                    key={i}
                    style={[
                      styles.photoSlot,
                      !uri && styles.photoEmpty,
                    ]}
                    onPress={() => (uri ? removePhoto(i) : handlePickPhoto())}
                    activeOpacity={0.7}
                  >
                    {uri ? (
                      <View style={{ flex: 1 }}>
                        <Image source={{ uri }} style={styles.photoImage} resizeMode="cover" />
                        <View style={styles.photoRemove}>
                          <X size={14} color={Colors.white} strokeWidth={2.5} />
                        </View>
                      </View>
                    ) : (
                      <View style={styles.photoPlaceholder}>
                        <Camera size={22} color={Colors.accent} strokeWidth={1.5} />
                      </View>
                    )}
                  </TouchableOpacity>
                );
              })}
            </View>

            <Text style={styles.photoCount}>
              {photos.length}/6 {t('onboarding.photos').toLowerCase()} · {t('onboarding.minPhotos')}
            </Text>

            <Button
              title={isEditing ? t('profile.save') : t('onboarding.continue')}
              onPress={handleStep2Continue}
              disabled={photos.length < 3}
              loading={loading}
              fullWidth
              size="lg"
            />
          </View>
        )}

        {step === 3 && (
          <View style={styles.form}>
            {!isEditing && (
              <View style={styles.referralSection}>
                <Text style={styles.referralLabel}>{t('referral.enterCode')}</Text>
                <View style={styles.referralRow}>
                  <Input
                    placeholder={t('referral.enterCodePlaceholder')}
                    value={referralCodeInput}
                    onChangeText={(text: string) => {
                      setReferralCodeInput(text.toUpperCase());
                      setReferralError('');
                    }}
                    autoCapitalize="characters"
                    maxLength={8}
                    editable={!referralApplied}
                    style={styles.referralInput}
                  />
                  {!referralApplied && (
                    <Button
                      title={t('referral.apply')}
                      onPress={async () => {
                        if (!referralCodeInput.trim()) return;
                        const result = await applyReferralCode(referralCodeInput);
                        if (result.success) {
                          setReferralApplied(true);
                          setReferralError('');
                        } else {
                          const errorKey = result.error === 'invalid_code'
                            ? 'referral.invalidCode'
                            : result.error === 'self_referral'
                            ? 'referral.selfReferral'
                            : result.error === 'already_referred'
                            ? 'referral.alreadyReferred'
                            : 'common.error';
                          setReferralError(t(errorKey));
                        }
                      }}
                      variant="outline"
                      loading={applyingCode}
                      disabled={!referralCodeInput.trim()}
                    />
                  )}
                </View>
                {referralApplied && (
                  <Text style={styles.referralSuccess}>{t('referral.applied')}</Text>
                )}
                {referralError !== '' && (
                  <Text style={styles.referralErrorText}>{referralError}</Text>
                )}
              </View>
            )}

            <View style={styles.consentSection}>
              <Checkbox
                checked={ageVerified}
                onPress={() => setAgeVerified(!ageVerified)}
                label={t('onboarding.ageVerification')}
              />
              <Checkbox
                checked={eulaAccepted}
                onPress={() => setEulaAccepted(!eulaAccepted)}
                label={t('onboarding.eula')}
                linkHref="/legal/terms"
              />
              <Checkbox
                checked={privacyAccepted}
                onPress={() => setPrivacyAccepted(!privacyAccepted)}
                label={t('onboarding.privacy')}
                linkHref="/legal/privacy-policy"
              />
            </View>

            <Button
              title={t('onboarding.complete')}
              onPress={handleComplete}
              loading={loading}
              disabled={!ageVerified || !eulaAccepted || !privacyAccepted}
              fullWidth
              size="lg"
            />
          </View>
        )}
      </ScrollView>
      </KeyboardAvoidingView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: Colors.background,
  },
  scroll: {
    flex: 1,
  },
  scrollContent: {
    padding: Spacing.xxl,
    paddingBottom: Spacing.section * 2,
  },
  backButton: {
    marginBottom: Spacing.md,
    width: 40,
    height: 40,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surface,
    alignItems: 'center',
    justifyContent: 'center',
  },
  title: {
    fontSize: FontSize.xxxl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginBottom: Spacing.sm,
  },
  stepIndicator: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginBottom: Spacing.xxxl,
  },
  form: {
    gap: Spacing.xs,
  },
  fieldLabel: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    color: Colors.textSecondary,
    marginBottom: Spacing.sm,
  },
  fieldHint: {
    fontSize: FontSize.sm,
    color: Colors.textTertiary,
    marginBottom: Spacing.lg,
  },
  photoTitle: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    marginBottom: Spacing.xs,
  },
  bioInput: {
    height: 100,
    textAlignVertical: 'top',
    paddingTop: Spacing.md,
  },
  locationInfo: {
    fontSize: FontSize.sm,
    color: Colors.success,
    marginVertical: Spacing.md,
  },
  photoGrid: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    justifyContent: 'space-between',
    rowGap: 10,
    marginBottom: Spacing.md,
  },
  photoSlot: {
    width: '31%',
    aspectRatio: 1,
    borderRadius: BorderRadius.lg,
    overflow: 'hidden',
  },
  photoEmpty: {
    backgroundColor: Colors.accentLight,
    borderWidth: 1.5,
    borderColor: Colors.accent,
    borderStyle: 'dashed',
  },
  photoImage: {
    width: '100%',
    height: '100%',
    backgroundColor: Colors.surface,
  },
  photoPlaceholder: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  photoRemove: {
    position: 'absolute',
    top: 6,
    right: 6,
    width: 24,
    height: 24,
    borderRadius: 12,
    backgroundColor: 'rgba(0,0,0,0.6)',
    alignItems: 'center',
    justifyContent: 'center',
  },
  photoCount: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    textAlign: 'center',
    marginBottom: Spacing.lg,
  },
  referralSection: {
    marginBottom: Spacing.xxl,
  },
  referralLabel: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    color: Colors.textSecondary,
    marginBottom: Spacing.sm,
  },
  referralRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  referralInput: {
    flex: 1,
    letterSpacing: 2,
  },
  referralSuccess: {
    fontSize: FontSize.sm,
    color: Colors.success,
    marginTop: Spacing.xs,
  },
  referralErrorText: {
    fontSize: FontSize.sm,
    color: Colors.destructive,
    marginTop: Spacing.xs,
  },
  consentSection: {
    gap: Spacing.lg,
    marginBottom: Spacing.xxxl,
  },
  checkbox: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  checkboxTap: {
    flexDirection: 'row',
    alignItems: 'flex-start',
    gap: Spacing.md,
    flex: 1,
  },
  checkboxLabel: {
    flex: 1,
    fontSize: FontSize.md,
    color: Colors.textPrimary,
    lineHeight: 22,
  },
  checkboxLink: {
    padding: Spacing.sm,
  },
});
