-- Downgrade expired premium users every hour
-- This catches referral-granted premium that has expired.
-- RevenueCat-managed subscriptions don't set premium_expires_at,
-- so they are unaffected by this cron.
SELECT cron.schedule(
  'downgrade-expired-premium',
  '0 * * * *',
  $$UPDATE public.profiles
    SET is_premium = FALSE
    WHERE is_premium = TRUE
      AND premium_expires_at IS NOT NULL
      AND premium_expires_at < NOW()$$
);
