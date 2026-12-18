import React, { useState, useEffect, useCallback } from 'react';
import {
  View,
  Text,
  FlatList,
  StyleSheet,
  TouchableOpacity,
  Image,
  ActivityIndicator,
  Alert,
  Dimensions,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useFocusEffect, useRouter } from 'expo-router';
import { useTranslation } from 'react-i18next';
import { Star, Heart, Lock, Eye } from 'lucide-react-native';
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
import { MatchRequest, Profile, Like, ProfileView } from '../../src/types/database';
import { calculateAge } from '../../src/utils/age';
import { Button } from '../../src/components/Button';
import { EmptyState } from '../../src/components/EmptyState';
import { ProfileDetailModal } from '../../src/components/ProfileDetailModal';
import { PremiumUpsellModal } from '../../src/components/PremiumUpsellModal';
import { sendPushNotification } from '../../src/hooks/usePushNotifications';
import { NotificationBell } from '../../src/components/NotificationBell';

type Tab = 'likes' | 'viewers' | 'incoming' | 'sent';

interface RequestWithProfile extends MatchRequest {
  profile: Profile;
}

interface LikeWithProfile extends Like {
  profile: Profile;
}

interface ViewerWithProfile extends ProfileView {
  profile: Profile;
}

const SCREEN_WIDTH = Dimensions.get('window').width;
const LIKE_CARD_SIZE = (SCREEN_WIDTH - Spacing.lg * 2 - Spacing.md) / 2;

export default function RequestsScreen() {
  const { t } = useTranslation();
  const { user, profile: myProfile } = useAuth();
  const router = useRouter();
  const [activeTab, setActiveTab] = useState<Tab>('likes');
  const [likes, setLikes] = useState<LikeWithProfile[]>([]);
  const [viewers, setViewers] = useState<ViewerWithProfile[]>([]);
  const [incoming, setIncoming] = useState<RequestWithProfile[]>([]);
  const [sent, setSent] = useState<RequestWithProfile[]>([]);
  const [loading, setLoading] = useState(true);
  const [selectedProfile, setSelectedProfile] = useState<Profile | null>(null);
  const [showPremiumUpsell, setShowPremiumUpsell] = useState(false);
  const [premiumTrigger, setPremiumTrigger] = useState<'see_likes' | 'see_viewers'>('see_likes');

  const canSeeLikes = myProfile?.is_premium ?? false;
  const canSeeViewers = myProfile?.is_premium ?? false;

  const fetchRequests = useCallback(async () => {
    if (!user) return;

    // Fetch blocked user IDs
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

    // Fetch likes received
    const { data: likesData } = await supabase
      .from('likes')
      .select('*, liker:profiles!likes_liker_id_fkey(*)')
      .eq('liked_id', user.id)
      .order('created_at', { ascending: false });

    const likeItems: LikeWithProfile[] = (likesData ?? [])
      .filter((l: any) => !blockedIds.has(l.liker_id))
      .map((l: any) => ({
        ...l,
        profile: l.liker as Profile,
      }));
    setLikes(likeItems);

    // Fetch profile viewers (last 30 days)
    const thirtyDaysAgo = new Date(Date.now() - 30 * 24 * 60 * 60 * 1000)
      .toISOString()
      .split('T')[0];
    const { data: viewersData } = await supabase
      .from('profile_views')
      .select('*, viewer:profiles!profile_views_viewer_id_fkey(*)')
      .eq('viewed_id', user.id)
      .gte('viewed_date', thirtyDaysAgo)
      .order('viewed_date', { ascending: false })
      .order('updated_at', { ascending: false });

    const viewerItems: ViewerWithProfile[] = (viewersData ?? [])
      .filter((v: any) => !blockedIds.has(v.viewer_id))
      .map((v: any) => ({
        ...v,
        profile: v.viewer as Profile,
      }));
    setViewers(viewerItems);

    // Fetch incoming
    const { data: incomingData } = await supabase
      .from('match_requests')
      .select('*, sender:profiles!match_requests_sender_id_fkey(*)')
      .eq('receiver_id', user.id)
      .eq('status', 'pending')
      .order('is_premium_request', { ascending: false })
      .order('created_at', { ascending: false });

    const incomingItems: RequestWithProfile[] = (incomingData ?? [])
      .filter((r: any) => !blockedIds.has(r.sender_id))
      .map((r: any) => ({
        ...r,
        profile: r.sender as Profile,
      }));
    setIncoming(incomingItems);

    // Fetch sent
    const { data: sentData } = await supabase
      .from('match_requests')
      .select('*, receiver:profiles!match_requests_receiver_id_fkey(*)')
      .eq('sender_id', user.id)
      .order('created_at', { ascending: false });

    const sentItems: RequestWithProfile[] = (sentData ?? [])
      .filter((r: any) => !blockedIds.has(r.receiver_id))
      .map((r: any) => ({
        ...r,
        profile: r.receiver as Profile,
      }));
    setSent(sentItems);
  }, [user]);

  useEffect(() => {
    setLoading(true);
    fetchRequests().finally(() => setLoading(false));
  }, [fetchRequests]);

  // Re-fetch when tab gains focus
  useFocusEffect(
    useCallback(() => {
      fetchRequests();
    }, [fetchRequests])
  );

  // Realtime subscription for incoming requests
  useEffect(() => {
    if (!user) return;

    const channel = supabase
      .channel(`match_requests_${user.id}_${Date.now()}`)
      .on(
        'postgres_changes',
        {
          event: '*',
          schema: 'public',
          table: 'match_requests',
          filter: `receiver_id=eq.${user.id}`,
        },
        () => {
          fetchRequests();
        }
      )
      .subscribe();

    return () => {
      supabase.removeChannel(channel);
    };
  }, [user?.id]);

  // Realtime subscription for likes
  useEffect(() => {
    if (!user) return;

    const channel = supabase
      .channel(`likes_${user.id}_${Date.now()}`)
      .on(
        'postgres_changes',
        {
          event: '*',
          schema: 'public',
          table: 'likes',
          filter: `liked_id=eq.${user.id}`,
        },
        () => {
          fetchRequests();
        }
      )
      .subscribe();

    return () => {
      supabase.removeChannel(channel);
    };
  }, [user?.id]);

  const handleAccept = async (requestId: string) => {
    const request = incoming.find((r) => r.id === requestId);
    const { error } = await supabase
      .from('match_requests')
      .update({ status: 'accepted' })
      .eq('id', requestId);

    if (!error) {
      if (request) {
        sendPushNotification('match_accepted', {
          id: requestId,
          sender_id: request.profile.id,
          receiver_id: user!.id,
        });
      }
      fetchRequests();
    }
  };

  const handlePass = async (requestId: string) => {
    const { error } = await supabase
      .from('match_requests')
      .update({ status: 'declined' })
      .eq('id', requestId);

    if (!error) {
      fetchRequests();
    }
  };

  const showUpgradePrompt = (trigger: 'see_likes' | 'see_viewers' = 'see_likes') => {
    setPremiumTrigger(trigger);
    setShowPremiumUpsell(true);
  };

  const renderLikeCard = ({ item }: { item: LikeWithProfile }) => {
    const profile = item.profile;
    if (!profile) return null;
    const age = calculateAge(profile.date_of_birth);

    return (
      <TouchableOpacity
        style={styles.likeCard}
        onPress={() => canSeeLikes ? setSelectedProfile(profile) : showUpgradePrompt()}
        activeOpacity={0.7}
      >
        <Image
          source={{ uri: profile.photo_urls[0] }}
          style={styles.likeCardImage}
          blurRadius={canSeeLikes ? 0 : 20}
        />
        {!canSeeLikes && (
          <View style={styles.likeCardLock}>
            <Lock size={24} color={Colors.white} strokeWidth={2} />
          </View>
        )}
        <View style={styles.likeCardInfo}>
          {canSeeLikes ? (
            <>
              <Text style={styles.likeCardName} numberOfLines={1}>
                {profile.full_name}, {age}
              </Text>
              <Text style={styles.likeCardLocation} numberOfLines={1}>
                {profile.city_name}
              </Text>
            </>
          ) : (
            <>
              <Text style={styles.likeCardName} numberOfLines={1}>
                {t('requests.hiddenLike')}
              </Text>
              <Text style={styles.likeCardUpgrade} numberOfLines={1}>
                {t('requests.upgradeToSee')}
              </Text>
            </>
          )}
        </View>
      </TouchableOpacity>
    );
  };

  const renderViewerCard = ({ item }: { item: ViewerWithProfile }) => {
    const profile = item.profile;
    if (!profile) return null;
    const age = calculateAge(profile.date_of_birth);

    return (
      <TouchableOpacity
        style={styles.likeCard}
        onPress={() => canSeeViewers ? setSelectedProfile(profile) : showUpgradePrompt('see_viewers')}
        activeOpacity={0.7}
      >
        <Image
          source={{ uri: profile.photo_urls[0] }}
          style={styles.likeCardImage}
          blurRadius={canSeeViewers ? 0 : 20}
        />
        {!canSeeViewers && (
          <View style={styles.likeCardLock}>
            <Lock size={24} color={Colors.white} strokeWidth={2} />
          </View>
        )}
        <View style={styles.likeCardInfo}>
          {canSeeViewers ? (
            <>
              <Text style={styles.likeCardName} numberOfLines={1}>
                {profile.full_name}, {age}
              </Text>
              <Text style={styles.likeCardLocation} numberOfLines={1}>
                {profile.city_name}
              </Text>
            </>
          ) : (
            <>
              <Text style={styles.likeCardName} numberOfLines={1}>
                {t('requests.hiddenViewer')}
              </Text>
              <Text style={styles.likeCardUpgrade} numberOfLines={1}>
                {t('requests.upgradeToSeeViewers')}
              </Text>
            </>
          )}
        </View>
      </TouchableOpacity>
    );
  };

  const renderRequestCard = ({ item }: { item: RequestWithProfile }) => {
    const profile = item.profile;
    if (!profile) return null;
    const age = calculateAge(profile.date_of_birth);

    return (
      <TouchableOpacity
        style={styles.card}
        onPress={() => setSelectedProfile(profile)}
        activeOpacity={0.7}
      >
        <Image
          source={{ uri: profile.photo_urls[0] }}
          style={styles.cardImage}
        />
        <View style={styles.cardInfo}>
          <View style={styles.cardNameRow}>
            <Text style={styles.cardName} numberOfLines={1}>
              {profile.full_name}, {age}
            </Text>
            {item.is_premium_request && (
              <View style={styles.premiumBadge}>
                <Star size={12} color={Colors.warning} strokeWidth={2} />
                <Text style={styles.premiumText}>{t('requests.premium')}</Text>
              </View>
            )}
          </View>
          <Text style={styles.cardLocation} numberOfLines={1}>
            {profile.city_name}, {profile.country_code}
          </Text>

          {activeTab === 'incoming' && (
            <View style={styles.cardActions}>
              <Button
                title={t('requests.accept')}
                onPress={() => handleAccept(item.id)}
                size="sm"
                style={styles.acceptButton}
              />
              <Button
                title={t('requests.pass')}
                onPress={() => handlePass(item.id)}
                variant="outline"
                size="sm"
                style={styles.passButton}
              />
            </View>
          )}

          {activeTab === 'sent' && (
            <View style={styles.statusBadge}>
              <Text
                style={[
                  styles.statusText,
                  item.status === 'accepted' && styles.statusAccepted,
                  item.status === 'declined' && styles.statusDeclined,
                ]}
              >
                {t(`requests.${item.status}`)}
              </Text>
            </View>
          )}
        </View>
      </TouchableOpacity>
    );
  };

  const getEmptyMessage = () => {
    if (activeTab === 'likes') return t('requests.noLikes');
    if (activeTab === 'viewers') return t('requests.noViewers');
    if (activeTab === 'incoming') return t('requests.noIncoming');
    return t('requests.noSent');
  };

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.title}>{t('requests.title')}</Text>
        <NotificationBell />
      </View>

      {/* Tab Switcher */}
      <View style={styles.tabs}>
        <TouchableOpacity
          style={[styles.tab, activeTab === 'likes' && styles.tabActive]}
          onPress={() => setActiveTab('likes')}
        >
          <Heart
            size={14}
            color={activeTab === 'likes' ? Colors.white : Colors.textSecondary}
            fill={activeTab === 'likes' ? Colors.white : 'transparent'}
            strokeWidth={1.5}
          />
          <Text
            style={[
              styles.tabText,
              activeTab === 'likes' && styles.tabTextActive,
            ]}
          >
            {t('requests.likes')}
            {likes.length > 0 ? ` (${likes.length})` : ''}
          </Text>
        </TouchableOpacity>
        <TouchableOpacity
          style={[styles.tab, activeTab === 'viewers' && styles.tabActive]}
          onPress={() => setActiveTab('viewers')}
        >
          <Eye
            size={14}
            color={activeTab === 'viewers' ? Colors.white : Colors.textSecondary}
            strokeWidth={1.5}
          />
          <Text
            style={[
              styles.tabText,
              activeTab === 'viewers' && styles.tabTextActive,
            ]}
          >
            {t('requests.viewers')}
            {viewers.length > 0 ? ` (${viewers.length})` : ''}
          </Text>
        </TouchableOpacity>
        <TouchableOpacity
          style={[styles.tab, activeTab === 'incoming' && styles.tabActive]}
          onPress={() => setActiveTab('incoming')}
        >
          <Text
            style={[
              styles.tabText,
              activeTab === 'incoming' && styles.tabTextActive,
            ]}
          >
            {t('requests.incoming')}
            {incoming.length > 0 ? ` (${incoming.length})` : ''}
          </Text>
        </TouchableOpacity>
        <TouchableOpacity
          style={[styles.tab, activeTab === 'sent' && styles.tabActive]}
          onPress={() => setActiveTab('sent')}
        >
          <Text
            style={[
              styles.tabText,
              activeTab === 'sent' && styles.tabTextActive,
            ]}
          >
            {t('requests.sent')}
          </Text>
        </TouchableOpacity>
      </View>

      {loading ? (
        <View style={styles.loadingContainer}>
          <ActivityIndicator size="large" color={Colors.accent} />
        </View>
      ) : activeTab === 'likes' ? (
        <FlatList
          key="likes-grid"
          data={likes}
          keyExtractor={(item) => item.id}
          renderItem={renderLikeCard}
          numColumns={2}
          columnWrapperStyle={styles.likesRow}
          contentContainerStyle={styles.listContent}
          showsVerticalScrollIndicator={false}
          ListEmptyComponent={
            <EmptyState
              icon={<Heart size={48} color={Colors.textTertiary} strokeWidth={1} />}
              title={getEmptyMessage()}
            />
          }
        />
      ) : activeTab === 'viewers' ? (
        <FlatList
          key="viewers-grid"
          data={viewers}
          keyExtractor={(item) => item.id}
          renderItem={renderViewerCard}
          numColumns={2}
          columnWrapperStyle={styles.likesRow}
          contentContainerStyle={styles.listContent}
          showsVerticalScrollIndicator={false}
          ListEmptyComponent={
            <EmptyState
              icon={<Eye size={48} color={Colors.textTertiary} strokeWidth={1} />}
              title={getEmptyMessage()}
            />
          }
        />
      ) : (
        <FlatList
          key={activeTab}
          data={activeTab === 'incoming' ? incoming : sent}
          keyExtractor={(item) => item.id}
          renderItem={renderRequestCard}
          contentContainerStyle={styles.listContent}
          showsVerticalScrollIndicator={false}
          ListEmptyComponent={
            <EmptyState title={getEmptyMessage()} />
          }
        />
      )}

      <ProfileDetailModal
        profile={selectedProfile}
        visible={!!selectedProfile}
        onClose={() => setSelectedProfile(null)}
        onRequestSent={() => fetchRequests()}
        hideActions={activeTab === 'incoming' || activeTab === 'sent'}
      />

      <PremiumUpsellModal
        visible={showPremiumUpsell}
        onClose={() => setShowPremiumUpsell(false)}
        trigger={premiumTrigger}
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
  },
  title: {
    fontSize: FontSize.xxl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
  },
  tabs: {
    flexDirection: 'row',
    paddingHorizontal: Spacing.lg,
    gap: Spacing.xs,
    marginBottom: Spacing.md,
  },
  tab: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    paddingVertical: Spacing.sm,
    paddingHorizontal: Spacing.md,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surface,
  },
  tabActive: {
    backgroundColor: Colors.textPrimary,
  },
  tabText: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.medium,
    color: Colors.textSecondary,
  },
  tabTextActive: {
    color: Colors.white,
  },
  loadingContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  listContent: {
    padding: Spacing.lg,
    flexGrow: 1,
  },
  // Likes grid
  likesRow: {
    gap: Spacing.md,
  },
  likeCard: {
    width: LIKE_CARD_SIZE,
    borderRadius: BorderRadius.lg,
    overflow: 'hidden',
    marginBottom: Spacing.md,
    backgroundColor: Colors.surface,
    ...Shadow.sm,
  },
  likeCardImage: {
    width: LIKE_CARD_SIZE,
    height: LIKE_CARD_SIZE * 1.2,
    backgroundColor: Colors.surface,
  },
  likeCardLock: {
    position: 'absolute',
    top: 0,
    left: 0,
    right: 0,
    height: LIKE_CARD_SIZE * 1.2,
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: 'rgba(0,0,0,0.15)',
  },
  likeCardInfo: {
    padding: Spacing.sm,
  },
  likeCardName: {
    fontSize: FontSize.sm,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  likeCardLocation: {
    fontSize: FontSize.xs,
    color: Colors.textSecondary,
    marginTop: 2,
  },
  likeCardUpgrade: {
    fontSize: FontSize.xs,
    color: Colors.accent,
    marginTop: 2,
  },
  // Request cards
  card: {
    flexDirection: 'row',
    backgroundColor: Colors.white,
    borderRadius: BorderRadius.lg,
    overflow: 'hidden',
    marginBottom: Spacing.md,
    borderWidth: 1,
    borderColor: Colors.border,
    ...Shadow.sm,
  },
  cardImage: {
    width: 90,
    height: 110,
    backgroundColor: Colors.surface,
  },
  cardInfo: {
    flex: 1,
    padding: Spacing.md,
    justifyContent: 'center',
  },
  cardNameRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
    marginBottom: Spacing.xs,
  },
  cardName: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
    flex: 1,
  },
  premiumBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 2,
    backgroundColor: '#FFF8E1',
    paddingHorizontal: Spacing.sm,
    paddingVertical: 2,
    borderRadius: BorderRadius.sm,
  },
  premiumText: {
    fontSize: FontSize.xs,
    color: Colors.warning,
    fontWeight: FontWeight.medium,
  },
  cardLocation: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginBottom: Spacing.sm,
  },
  cardActions: {
    flexDirection: 'row',
    gap: Spacing.sm,
  },
  acceptButton: {
    flex: 1,
  },
  passButton: {
    flex: 1,
  },
  statusBadge: {
    marginTop: Spacing.xs,
  },
  statusText: {
    fontSize: FontSize.sm,
    color: Colors.textTertiary,
    fontWeight: FontWeight.medium,
  },
  statusAccepted: {
    color: Colors.success,
  },
  statusDeclined: {
    color: Colors.textTertiary,
  },
});
