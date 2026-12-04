import React, { useState, useEffect, useCallback } from 'react';
import {
  View,
  Text,
  FlatList,
  StyleSheet,
  TouchableOpacity,
  ActivityIndicator,
  RefreshControl,
  Alert,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useTranslation } from 'react-i18next';
import { MapPin, ChevronDown, SlidersHorizontal } from 'lucide-react-native';
import {
  Colors,
  FontSize,
  FontWeight,
  Spacing,
  BorderRadius,
} from '../../src/constants/theme';
import { supabase } from '../../src/lib/supabase';
import { useAuth } from '../../src/contexts/AuthContext';
import { Profile } from '../../src/types/database';
import { ProfileCard } from '../../src/components/ProfileCard';
import { ProfileDetailModal } from '../../src/components/ProfileDetailModal';
import { LocationPicker } from '../../src/components/LocationPicker';
import { EmptyState } from '../../src/components/EmptyState';
import { FilterModal, DiscoverFilters } from '../../src/components/FilterModal';
import { PremiumUpsellModal } from '../../src/components/PremiumUpsellModal';
import { getCountryByCode } from '../../src/constants/locations';
import { sendPushNotification } from '../../src/hooks/usePushNotifications';

const MIN_PROFILES_THRESHOLD = 10;

export default function DiscoverScreen() {
  const { t } = useTranslation();
  const { user, profile: myProfile } = useAuth();

  const [profiles, setProfiles] = useState<Profile[]>([]);
  const [countryProfiles, setCountryProfiles] = useState<Profile[]>([]);
  const [otherProfiles, setOtherProfiles] = useState<Profile[]>([]);
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);
  const [selectedProfile, setSelectedProfile] = useState<Profile | null>(null);
  const [showLocationPicker, setShowLocationPicker] = useState(false);
  const [showFilterModal, setShowFilterModal] = useState(false);
  const [searchCountry, setSearchCountry] = useState(
    myProfile?.search_country_code ?? myProfile?.country_code ?? 'US'
  );
  const [searchCity, setSearchCity] = useState(
    myProfile?.search_city_id ?? myProfile?.city_id ?? ''
  );
  const [searchCityName, setSearchCityName] = useState(
    myProfile?.search_city_name ?? myProfile?.city_name ?? ''
  );
  const [likedIds, setLikedIds] = useState<Set<string>>(new Set());
  const [showPremiumUpsell, setShowPremiumUpsell] = useState(false);
  const [filters, setFilters] = useState<DiscoverFilters>({
    genders: myProfile?.filter_genders ?? [],
    minAge: myProfile?.filter_min_age ?? 18,
    maxAge: myProfile?.filter_max_age ?? 99,
    orientations: myProfile?.filter_orientations ?? [],
    searchCountry: myProfile?.search_country_code ?? myProfile?.country_code ?? 'US',
    searchCity: myProfile?.search_city_id ?? myProfile?.city_id ?? '',
    searchCityName: myProfile?.search_city_name ?? myProfile?.city_name ?? '',
  });

  const activeFilterCount =
    (filters.genders.length > 0 ? 1 : 0) +
    (filters.orientations.length > 0 ? 1 : 0) +
    (filters.minAge !== 18 || filters.maxAge !== 99 ? 1 : 0);
  const hasActiveFilters = activeFilterCount > 0;

  const applyFiltersToQuery = useCallback((query: any) => {
    let q = query;
    if (filters.genders.length > 0) {
      q = q.in('gender', filters.genders);
    }
    if (filters.orientations.length > 0) {
      q = q.in('orientation', filters.orientations);
    }
    const today = new Date();
    const maxDob = new Date(today.getFullYear() - filters.minAge, today.getMonth(), today.getDate());
    const minDob = new Date(today.getFullYear() - filters.maxAge - 1, today.getMonth(), today.getDate() + 1);
    q = q.lte('date_of_birth', maxDob.toISOString().split('T')[0]);
    q = q.gte('date_of_birth', minDob.toISOString().split('T')[0]);
    return q;
  }, [filters]);

  const fetchProfiles = useCallback(async () => {
    if (!user) return;

    // Fetch blocked user IDs
    const { data: blocks } = await supabase
      .from('user_blocks_reports')
      .select('reported_id')
      .eq('reporter_id', user.id)
      .eq('action_type', 'block');

    const blockedIds = (blocks ?? []).map((b) => b.reported_id);

    // Fetch sent request receiver IDs
    const { data: sentRequests } = await supabase
      .from('match_requests')
      .select('receiver_id')
      .eq('sender_id', user.id);

    const sentIds = (sentRequests ?? []).map((r) => r.receiver_id);

    // Fetch received request sender IDs
    const { data: receivedRequests } = await supabase
      .from('match_requests')
      .select('sender_id')
      .eq('receiver_id', user.id);

    const receivedIds = (receivedRequests ?? []).map((r) => r.sender_id);

    // Fetch liked user IDs
    const { data: sentLikes } = await supabase
      .from('likes')
      .select('liked_id')
      .eq('liker_id', user.id);

    const likedUserIds = (sentLikes ?? []).map((l) => l.liked_id);

    const excludeIds = [user.id, ...blockedIds, ...sentIds, ...receivedIds, ...likedUserIds];
    setLikedIds(new Set(likedUserIds));

    // Fetch city profiles
    let query = supabase
      .from('profiles')
      .select('*')
      .eq('is_active', true)
      .eq('is_onboarded', true)
      .eq('country_code', searchCountry);

    if (searchCity) {
      query = query.eq('city_id', searchCity);
    }

    if (excludeIds.length > 0) {
      query = query.not('id', 'in', `(${excludeIds.join(',')})`);
    }

    query = applyFiltersToQuery(query);

    const { data: cityData } = await query
      .order('created_at', { ascending: false })
      .limit(50);
    const cityResults = (cityData ?? []) as Profile[];
    setProfiles(cityResults);

    // If fewer than threshold, fetch country-level
    if (cityResults.length < MIN_PROFILES_THRESHOLD && searchCity) {
      let countryQuery = supabase
        .from('profiles')
        .select('*')
        .eq('is_active', true)
        .eq('is_onboarded', true)
        .eq('country_code', searchCountry)
        .neq('city_id', searchCity)
        .not('id', 'in', `(${excludeIds.join(',')})`);
      countryQuery = applyFiltersToQuery(countryQuery);
      const { data: countryData } = await countryQuery
        .order('created_at', { ascending: false })
        .limit(20);
      setCountryProfiles((countryData ?? []) as Profile[]);
    } else {
      setCountryProfiles([]);
    }

    // If still few, fetch other regions
    if (cityResults.length < MIN_PROFILES_THRESHOLD) {
      let otherQuery = supabase
        .from('profiles')
        .select('*')
        .eq('is_active', true)
        .eq('is_onboarded', true)
        .neq('country_code', searchCountry)
        .not('id', 'in', `(${excludeIds.join(',')})`);
      otherQuery = applyFiltersToQuery(otherQuery);
      const { data: otherData } = await otherQuery
        .order('created_at', { ascending: false })
        .limit(50);
      setOtherProfiles((otherData ?? []) as Profile[]);
    } else {
      setOtherProfiles([]);
    }
  }, [user, searchCountry, searchCity, applyFiltersToQuery]);

  useEffect(() => {
    setLoading(true);
    fetchProfiles().finally(() => setLoading(false));
  }, [fetchProfiles]);

  const onRefresh = async () => {
    setRefreshing(true);
    await fetchProfiles();
    setRefreshing(false);
  };

  const handleLocationSelect = async (
    countryCode: string,
    cityId: string,
    cityName: string
  ) => {
    setSearchCountry(countryCode);
    setSearchCity(cityId);
    setSearchCityName(cityName);

    if (user) {
      await supabase
        .from('profiles')
        .update({
          search_country_code: countryCode,
          search_city_id: cityId,
          search_city_name: cityName,
        })
        .eq('id', user.id);
    }
  };

  const handleFilterApply = async (newFilters: DiscoverFilters) => {
    setFilters(newFilters);
    // Update location state from filters
    if (newFilters.searchCountry !== searchCountry || newFilters.searchCity !== searchCity) {
      setSearchCountry(newFilters.searchCountry);
      setSearchCity(newFilters.searchCity);
      setSearchCityName(newFilters.searchCityName);
    }
    if (user) {
      await supabase
        .from('profiles')
        .update({
          filter_genders: newFilters.genders,
          filter_min_age: newFilters.minAge,
          filter_max_age: newFilters.maxAge,
          filter_orientations: newFilters.orientations,
          search_country_code: newFilters.searchCountry,
          search_city_id: newFilters.searchCity,
          search_city_name: newFilters.searchCityName,
        })
        .eq('id', user.id);
    }
  };

  const countryName = getCountryByCode(searchCountry)?.name ?? searchCountry;

  const handleLike = async (profile: Profile) => {
    if (!user || !myProfile || likedIds.has(profile.id)) return;

    // Check daily limit: free users get 5 likes/day
    if (!myProfile.is_premium && myProfile.daily_likes_sent >= 5) {
      setShowPremiumUpsell(true);
      return;
    }

    // Optimistic UI update
    setLikedIds((prev) => new Set(prev).add(profile.id));

    const { error } = await supabase
      .from('likes')
      .insert({ liker_id: user.id, liked_id: profile.id });

    if (error) {
      setLikedIds((prev) => {
        const next = new Set(prev);
        next.delete(profile.id);
        return next;
      });
      if (!error.message.includes('duplicate')) {
        Alert.alert(t('common.error'), error.message);
      }
    } else {
      // Increment daily likes count
      await supabase
        .from('profiles')
        .update({ daily_likes_sent: myProfile.daily_likes_sent + 1 })
        .eq('id', user.id);

      sendPushNotification('new_like', {
        liker_id: user.id,
        liked_id: profile.id,
      });
    }
  };

  const renderSectionHeader = (title: string) => (
    <View style={styles.sectionHeader}>
      <Text style={styles.sectionTitle}>{title}</Text>
    </View>
  );

  const renderCards = (data: Profile[]) => (
    <View style={styles.cardList}>
      {data.map((item) => (
        <ProfileCard
          key={item.id}
          profile={item}
          onPress={() => setSelectedProfile(item)}
          onLike={() => handleLike(item)}
          isLiked={likedIds.has(item.id)}
        />
      ))}
    </View>
  );

  return (
    <SafeAreaView style={styles.container} edges={['top']}>
      <View style={styles.header}>
        <Text style={styles.title}>{t('discover.title')}</Text>
        <View style={styles.headerRight}>
          <TouchableOpacity
            style={styles.locationButton}
            onPress={() => setShowLocationPicker(true)}
          >
            <MapPin size={16} color={Colors.accent} strokeWidth={1.5} />
            <Text style={styles.locationText}>
              {searchCityName || countryName}
            </Text>
            <ChevronDown
              size={14}
              color={Colors.textSecondary}
              strokeWidth={1.5}
            />
          </TouchableOpacity>
          <TouchableOpacity
            style={[styles.filterButton, hasActiveFilters && styles.filterButtonActive]}
            onPress={() => setShowFilterModal(true)}
            activeOpacity={0.7}
          >
            <SlidersHorizontal
              size={16}
              color={hasActiveFilters ? Colors.white : Colors.accent}
              strokeWidth={1.5}
            />
            <Text style={[
              styles.filterButtonText,
              hasActiveFilters && styles.filterButtonTextActive,
            ]}>
              {t('discover.filterButton')}
              {activeFilterCount > 0 ? ` (${activeFilterCount})` : ''}
            </Text>
          </TouchableOpacity>
        </View>
      </View>

      {loading ? (
        <View style={styles.loadingContainer}>
          <ActivityIndicator size="large" color={Colors.accent} />
        </View>
      ) : (
        <FlatList
          data={[1]}
          keyExtractor={() => 'main'}
          renderItem={() => (
            <View>
              {profiles.length > 0 ? (
                renderCards(profiles)
              ) : (
                <EmptyState
                  title={
                    searchCityName
                      ? t('discover.emptyCity', { city: searchCityName })
                      : t('discover.noProfiles')
                  }
                />
              )}

              {countryProfiles.length > 0 && (
                <>
                  {renderSectionHeader(
                    t('discover.otherInCountry', { country: countryName })
                  )}
                  {renderCards(countryProfiles)}
                </>
              )}

              {otherProfiles.length > 0 && (
                <>
                  {renderSectionHeader(t('discover.otherRegions'))}
                  {renderCards(otherProfiles)}
                </>
              )}
            </View>
          )}
          contentContainerStyle={styles.listContent}
          refreshControl={
            <RefreshControl refreshing={refreshing} onRefresh={onRefresh} />
          }
          showsVerticalScrollIndicator={false}
        />
      )}

      <ProfileDetailModal
        profile={selectedProfile}
        visible={!!selectedProfile}
        onClose={() => setSelectedProfile(null)}
        onRequestSent={() => fetchProfiles()}
      />

      <LocationPicker
        visible={showLocationPicker}
        onClose={() => setShowLocationPicker(false)}
        onSelect={handleLocationSelect}
        selectedCountryCode={searchCountry}
        selectedCityId={searchCity}
      />

      <FilterModal
        visible={showFilterModal}
        onClose={() => setShowFilterModal(false)}
        onApply={handleFilterApply}
        initialFilters={filters}
      />

      <PremiumUpsellModal
        visible={showPremiumUpsell}
        onClose={() => setShowPremiumUpsell(false)}
        trigger="like_limit"
      />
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
  headerRight: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  locationButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.xs,
    backgroundColor: Colors.surface,
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.sm,
    borderRadius: 20,
  },
  filterButton: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.sm,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surface,
    borderWidth: 1,
    borderColor: Colors.border,
  },
  filterButtonActive: {
    backgroundColor: Colors.accent,
    borderColor: Colors.accent,
  },
  filterButtonText: {
    fontSize: FontSize.sm,
    color: Colors.accent,
    fontWeight: FontWeight.medium,
  },
  filterButtonTextActive: {
    color: Colors.white,
  },
  locationText: {
    fontSize: FontSize.sm,
    color: Colors.accent,
    fontWeight: FontWeight.medium,
  },
  loadingContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  listContent: {
    padding: Spacing.lg,
  },
  cardList: {
    alignItems: 'center',
  },
  sectionHeader: {
    marginTop: Spacing.xxl,
    marginBottom: Spacing.lg,
    paddingBottom: Spacing.sm,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  sectionTitle: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textSecondary,
  },
});
