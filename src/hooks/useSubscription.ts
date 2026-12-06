import { useEffect, useState } from 'react';
import { Platform } from 'react-native';
import Purchases, {
  PurchasesPackage,
  CustomerInfo,
} from 'react-native-purchases';
import { useAuth } from '../contexts/AuthContext';
import { supabase } from '../lib/supabase';

const REVENUECAT_API_KEY_IOS = process.env.EXPO_PUBLIC_REVENUECAT_IOS ?? '';
const REVENUECAT_API_KEY_ANDROID = process.env.EXPO_PUBLIC_REVENUECAT_ANDROID ?? '';

export function useSubscription() {
  const { user, refreshProfile } = useAuth();
  const [packages, setPackages] = useState<PurchasesPackage[]>([]);
  const [isPremium, setIsPremium] = useState(false);
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    initRevenueCat();
  }, [user?.id]);

  const initRevenueCat = async () => {
    try {
      const apiKey =
        Platform.OS === 'ios' ? REVENUECAT_API_KEY_IOS : REVENUECAT_API_KEY_ANDROID;

      if (!apiKey) return;

      Purchases.configure({ apiKey, appUserID: user?.id });

      const offerings = await Purchases.getOfferings();
      if (offerings.current?.availablePackages) {
        setPackages(offerings.current.availablePackages);
      }

      const customerInfo = await Purchases.getCustomerInfo();
      await checkPremiumStatus(customerInfo);
    } catch {
      // RevenueCat not configured yet
    }
  };

  const syncPremiumToDb = async (premium: boolean) => {
    if (!user?.id) return;
    await supabase
      .from('profiles')
      .update({ is_premium: premium })
      .eq('id', user.id);
    await refreshProfile();
  };

  const checkPremiumStatus = async (info: CustomerInfo) => {
    const premium = info.entitlements.active['premium'] !== undefined;
    setIsPremium(premium);
    await syncPremiumToDb(premium);
  };

  const purchasePackage = async (pkg: PurchasesPackage) => {
    setLoading(true);
    try {
      const { customerInfo } = await Purchases.purchasePackage(pkg);
      await checkPremiumStatus(customerInfo);
    } catch {
      // Purchase cancelled or failed
    } finally {
      setLoading(false);
    }
  };

  const restorePurchases = async () => {
    setLoading(true);
    try {
      const customerInfo = await Purchases.restorePurchases();
      await checkPremiumStatus(customerInfo);
    } catch {
      // Restore failed
    } finally {
      setLoading(false);
    }
  };

  return {
    packages,
    isPremium,
    loading,
    purchasePackage,
    restorePurchases,
  };
}
