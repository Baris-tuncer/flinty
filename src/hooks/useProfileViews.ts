import { useState, useEffect, useCallback } from 'react';
import { supabase } from '../lib/supabase';
import { useAuth } from '../contexts/AuthContext';
import { ProfileView } from '../types/database';

export function useProfileViews() {
  const { user } = useAuth();
  const [dailyViewCount, setDailyViewCount] = useState(0);
  const [weeklyViewCount, setWeeklyViewCount] = useState(0);
  const [loading, setLoading] = useState(false);

  const recordView = useCallback(async (viewedId: string) => {
    if (!user?.id || user.id === viewedId) return;

    await supabase.rpc('record_profile_view', {
      p_viewer_id: user.id,
      p_viewed_id: viewedId,
    });
  }, [user?.id]);

  const fetchViewCounts = useCallback(async () => {
    if (!user?.id) return;

    const [dailyResult, weeklyResult] = await Promise.all([
      supabase.rpc('get_daily_view_count', { p_user_id: user.id }),
      supabase.rpc('get_weekly_view_count', { p_user_id: user.id }),
    ]);

    setDailyViewCount(dailyResult.data ?? 0);
    setWeeklyViewCount(weeklyResult.data ?? 0);
  }, [user?.id]);

  const fetchMyViewers = useCallback(async (): Promise<ProfileView[]> => {
    if (!user?.id) return [];

    const thirtyDaysAgo = new Date(Date.now() - 30 * 24 * 60 * 60 * 1000)
      .toISOString()
      .split('T')[0];

    const { data } = await supabase
      .from('profile_views')
      .select('*, viewer:profiles!profile_views_viewer_id_fkey(*)')
      .eq('viewed_id', user.id)
      .gte('viewed_date', thirtyDaysAgo)
      .order('viewed_date', { ascending: false })
      .order('updated_at', { ascending: false });

    return (data ?? []) as ProfileView[];
  }, [user?.id]);

  useEffect(() => {
    fetchViewCounts();
  }, [fetchViewCounts]);

  return {
    recordView,
    fetchMyViewers,
    fetchViewCounts,
    dailyViewCount,
    weeklyViewCount,
    loading,
  };
}
