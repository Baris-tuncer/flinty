-- ============================================
-- Migration: Weekly Views Push Notification Cron
-- Runs every Monday at 10:00 UTC
-- ============================================

SELECT cron.schedule(
  'send-weekly-views-notification',
  '0 10 * * 1',
  $$
  SELECT net.http_post(
    url := (SELECT decrypted_secret FROM vault.decrypted_secrets WHERE name = 'supabase_url') || '/functions/v1/send-weekly-views-notification',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || (SELECT decrypted_secret FROM vault.decrypted_secrets WHERE name = 'service_role_key')
    ),
    body := '{}'::jsonb
  );
  $$
);
