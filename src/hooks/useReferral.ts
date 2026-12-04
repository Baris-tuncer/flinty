import { useState, useEffect, useCallback } from 'react';
import { Share, Platform } from 'react-native';
import { useAuth } from '../contexts/AuthContext';
import { supabase } from '../lib/supabase';
import { Referral } from '../types/database';

interface ReferralStats {
  totalInvited: number;
  totalCompleted: number;
}

export function useReferral() {
  const { user, profile, refreshProfile } = useAuth();
  const [referrals, setReferrals] = useState<Referral[]>([]);
  const [stats, setStats] = useState<ReferralStats>({ totalInvited: 0, totalCompleted: 0 });
  const [loading, setLoading] = useState(false);
  const [applyingCode, setApplyingCode] = useState(false);

  const referralCode = profile?.referral_code ?? null;

  const fetchReferrals = useCallback(async () => {
    if (!user?.id) return;
    setLoading(true);
    try {
      const { data } = await supabase
        .from('referrals')
        .select('*')
        .eq('referrer_id', user.id)
        .order('created_at', { ascending: false });

      if (data) {
        setReferrals(data as Referral[]);
        setStats({
          totalInvited: data.length,
          totalCompleted: data.filter((r: any) => r.status === 'completed').length,
        });
      }
    } finally {
      setLoading(false);
    }
  }, [user?.id]);

  useEffect(() => {
    fetchReferrals();
  }, [fetchReferrals]);

  const shareReferralCode = async () => {
    if (!referralCode) return;
    try {
      await Share.share({
        message: `Join me on Flinty! Use my referral code: ${referralCode}`,
      });
    } catch {
      // Share cancelled
    }
  };

  const applyReferralCode = async (code: string): Promise<{ success: boolean; error?: string }> => {
    if (!user?.id) return { success: false, error: 'Not authenticated' };

    setApplyingCode(true);
    try {
      const trimmedCode = code.toUpperCase().trim();
      if (!trimmedCode) return { success: false, error: 'invalid_code' };

      // Look up the referrer by code
      const { data: referrer, error: lookupError } = await supabase
        .from('profiles')
        .select('id')
        .eq('referral_code', trimmedCode)
        .single();

      if (lookupError || !referrer) {
        return { success: false, error: 'invalid_code' };
      }

      // Cannot refer yourself
      if (referrer.id === user.id) {
        return { success: false, error: 'self_referral' };
      }

      // Check if user already has a referral
      const { data: existing } = await supabase
        .from('referrals')
        .select('id')
        .eq('referee_id', user.id)
        .maybeSingle();

      if (existing) {
        return { success: false, error: 'already_referred' };
      }

      // Create the referral (pending status)
      const { error: insertError } = await supabase
        .from('referrals')
        .insert({
          referrer_id: referrer.id,
          referee_id: user.id,
        });

      if (insertError) {
        return { success: false, error: insertError.message };
      }

      return { success: true };
    } finally {
      setApplyingCode(false);
    }
  };

  // Complete a referral (called after onboarding finishes)
  const completeReferral = async () => {
    if (!user?.id) return;

    await supabase
      .from('referrals')
      .update({ status: 'completed' })
      .eq('referee_id', user.id)
      .eq('status', 'pending');

    await refreshProfile();
  };

  return {
    referralCode,
    referrals,
    stats,
    loading,
    applyingCode,
    shareReferralCode,
    applyReferralCode,
    completeReferral,
    refreshReferrals: fetchReferrals,
  };
}
