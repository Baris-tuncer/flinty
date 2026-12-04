-- Update weekly views notification: Monday 18:30 UTC (21:30 TR)
SELECT cron.unschedule('send-weekly-views-notification');

SELECT cron.schedule(
  'send-weekly-views-notification',
  '30 18 * * 1',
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
