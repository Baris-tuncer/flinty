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
      checkPremiumStatus(customerInfo);
    } catch {
      // RevenueCat not configured yet
    }
  };

  const checkPremiumStatus = (info: CustomerInfo) => {
    const premium = info.entitlements.active['premium'] !== undefined;
    setIsPremium(premium);
  };

  const purchasePackage = async (pkg: PurchasesPackage) => {
    setLoading(true);
    try {
      const { customerInfo } = await Purchases.purchasePackage(pkg);
      checkPremiumStatus(customerInfo);

      if (user?.id) {
        await supabase
          .from('profiles')
          .update({
            is_premium: true,
            premium_expires_at: new Date(
              Date.now() + 30 * 24 * 60 * 60 * 1000
            ).toISOString(),
          })
          .eq('id', user.id);
        await refreshProfile();
      }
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
      checkPremiumStatus(customerInfo);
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
