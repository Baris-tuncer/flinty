-- Enable pg_cron extension (available on Supabase Pro+)
CREATE EXTENSION IF NOT EXISTS pg_cron;

-- Reset daily_requests_sent for all profiles every day at midnight UTC
SELECT cron.schedule(
  'reset-daily-requests',
  '0 0 * * *',
  $$UPDATE public.profiles SET daily_requests_sent = 0 WHERE daily_requests_sent > 0$$
);
