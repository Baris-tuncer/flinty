import React from 'react';
import {
  View,
  Text,
  ScrollView,
  StyleSheet,
  TouchableOpacity,
  Image,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import { useTranslation } from 'react-i18next';
import {
  MapPin,
  Crown,
  Edit3,
  Camera,
  ChevronRight,
  Eye,
} from 'lucide-react-native';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
  Shadow,
} from '../../src/constants/theme';
import { useAuth } from '../../src/contexts/AuthContext';
import { useSubscription } from '../../src/hooks/useSubscription';
import { useProfileViews } from '../../src/hooks/useProfileViews';
import { calculateAge } from '../../src/utils/age';
import { Button } from '../../src/components/Button';
import { NotificationBell } from '../../src/components/NotificationBell';

export default function ProfileScreen() {
  const { t } = useTranslation();
  const router = useRouter();
  const { profile } = useAuth();
  const { isPremium } = useSubscription();
  const { dailyViewCount } = useProfileViews();

  if (!profile) return null;

  const age = calculateAge(profile.date_of_birth);

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.scrollContent}
        showsVerticalScrollIndicator={false}
      >
        {/* Header */}
        <View style={styles.header}>
          <Text style={styles.title}>{t('profile.title')}</Text>
          <NotificationBell />
        </View>

        {/* Profile Card */}
        <View style={styles.profileCard}>
          <View style={styles.photoSection}>
            {profile.photo_urls[0] ? (
              <View style={styles.mainPhotoWrapper}>
                <Image
                  source={{ uri: profile.photo_urls[0] }}
                  style={styles.mainPhotoImage}
                  resizeMode="cover"
                />
              </View>
            ) : (
              <TouchableOpacity
                style={[styles.mainPhotoWrapper, { backgroundColor: Colors.accentLight }]}
                onPress={() => router.push('/onboarding')}
              >
                <Camera size={32} color={Colors.accent} strokeWidth={1.5} />
                <Text style={styles.addPhotoHint}>{t('profile.addPhotos') || 'Add Photos'}</Text>
              </TouchableOpacity>
            )}
            {profile.is_premium && (
              <View style={styles.premiumBadge}>
                <Crown size={14} color={Colors.warning} strokeWidth={2} />
                <Text style={styles.premiumBadgeText}>Premium</Text>
              </View>
            )}
          </View>

          <Text style={styles.profileName}>
            {profile.full_name}, {age}
          </Text>
          <View style={styles.locationRow}>
            <MapPin size={14} color={Colors.textSecondary} strokeWidth={1.5} />
            <Text style={styles.locationText}>
              {profile.city_name}, {profile.country_code}
            </Text>
          </View>

          <TouchableOpacity
            style={styles.viewCountRow}
            onPress={() => router.push('/(tabs)/requests')}
            activeOpacity={0.7}
          >
            <Eye size={14} color={Colors.accent} strokeWidth={1.5} />
            <Text style={styles.viewCountText}>
              {t('profile.viewedToday', { count: dailyViewCount })}
            </Text>
          </TouchableOpacity>

          {profile.bio ? (
            <Text style={styles.bio}>{profile.bio}</Text>
          ) : null}

          <Button
            title={t('profile.editProfile')}
            onPress={() => router.push('/onboarding')}
            variant="outline"
            fullWidth
            style={styles.editButton}
            icon={
              <Edit3 size={16} color={Colors.accent} strokeWidth={1.5} />
            }
          />
        </View>

        {/* Photo Gallery */}
        {profile.photo_urls.length > 1 && (
          <View style={styles.section}>
            <Text style={styles.sectionTitle}>{t('profile.photos')}</Text>
            <ScrollView
              horizontal
              showsHorizontalScrollIndicator={false}
              style={styles.photoGallery}
            >
              {profile.photo_urls.map((url, i) => (
                <Image key={i} source={{ uri: url }} style={styles.galleryPhoto} resizeMode="cover" />
              ))}
            </ScrollView>
          </View>
        )}

        {/* Premium Upgrade */}
        {!isPremium && (
          <TouchableOpacity
            style={styles.premiumCard}
            onPress={() => router.push('/(tabs)/settings' as any)}
          >
            <Crown size={24} color={Colors.warning} strokeWidth={1.5} />
            <View style={styles.premiumCardContent}>
              <Text style={styles.premiumCardTitle}>
                {t('profile.upgradeToPremium')}
              </Text>
              <Text style={styles.premiumCardSubtitle}>
                {t('profile.premiumFeatures')}
              </Text>
            </View>
            <ChevronRight
              size={20}
              color={Colors.textTertiary}
              strokeWidth={1.5}
            />
          </TouchableOpacity>
        )}
      </ScrollView>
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
    paddingBottom: Spacing.section * 2,
  },
  header: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingHorizontal: Spacing.lg,
    paddingTop: Spacing.md,
    paddingBottom: Spacing.md,
  },
  title: {
    fontSize: FontSize.xxl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
  },
  profileCard: {
    marginHorizontal: Spacing.lg,
    backgroundColor: Colors.white,
    borderRadius: BorderRadius.xl,
    padding: Spacing.xl,
    alignItems: 'center',
    borderWidth: 1,
    borderColor: Colors.border,
    ...Shadow.sm,
  },
  photoSection: {
    position: 'relative',
    marginBottom: Spacing.lg,
  },
  mainPhotoWrapper: {
    width: 160,
    height: 200,
    borderRadius: BorderRadius.lg,
    overflow: 'hidden',
    backgroundColor: Colors.surface,
    alignItems: 'center',
    justifyContent: 'center',
  },
  mainPhotoImage: {
    width: '100%',
    height: '100%',
  },
  addPhotoHint: {
    fontSize: FontSize.xs,
    color: Colors.accent,
    fontWeight: FontWeight.medium,
    marginTop: 4,
  },
  premiumBadge: {
    position: 'absolute',
    bottom: 0,
    right: -4,
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    backgroundColor: Colors.white,
    paddingHorizontal: Spacing.sm,
    paddingVertical: 4,
    borderRadius: BorderRadius.full,
    borderWidth: 1,
    borderColor: Colors.border,
  },
  premiumBadgeText: {
    fontSize: FontSize.xs,
    fontWeight: FontWeight.semibold,
    color: Colors.warning,
  },
  profileName: {
    fontSize: FontSize.xl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginBottom: Spacing.xs,
  },
  locationRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.xs,
    marginBottom: Spacing.md,
  },
  locationText: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
  },
  viewCountRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.xs,
    marginBottom: Spacing.md,
    backgroundColor: Colors.accentLight,
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.sm,
    borderRadius: BorderRadius.full,
  },
  viewCountText: {
    fontSize: FontSize.sm,
    color: Colors.accent,
    fontWeight: FontWeight.medium,
  },
  bio: {
    fontSize: FontSize.md,
    color: Colors.textPrimary,
    textAlign: 'center',
    lineHeight: 22,
    marginBottom: Spacing.lg,
  },
  editButton: {
    marginTop: Spacing.sm,
  },
  section: {
    marginTop: Spacing.xxl,
    paddingHorizontal: Spacing.lg,
  },
  sectionTitle: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.semibold,
    color: Colors.textSecondary,
    textTransform: 'uppercase',
    letterSpacing: 0.5,
    marginBottom: Spacing.md,
  },
  photoGallery: {
    flexDirection: 'row',
  },
  galleryPhoto: {
    width: 100,
    height: 130,
    borderRadius: BorderRadius.md,
    marginRight: Spacing.sm,
    backgroundColor: Colors.surface,
  },
  premiumCard: {
    flexDirection: 'row',
    alignItems: 'center',
    marginHorizontal: Spacing.lg,
    marginTop: Spacing.xxl,
    padding: Spacing.lg,
    backgroundColor: '#FFF8E1',
    borderRadius: BorderRadius.lg,
    gap: Spacing.md,
  },
  premiumCardContent: {
    flex: 1,
  },
  premiumCardTitle: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    marginBottom: 2,
  },
  premiumCardSubtitle: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
  },
});
