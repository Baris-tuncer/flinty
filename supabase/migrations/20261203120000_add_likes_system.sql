-- ============================================
-- Migration: Separate Likes from Match Requests
-- ============================================

-- 1. Create likes table
CREATE TABLE public.likes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  liker_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  liked_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (liker_id, liked_id),
  CHECK (liker_id != liked_id)
);

-- 2. Indexes
CREATE INDEX idx_likes_liked_id ON public.likes (liked_id, created_at DESC);
CREATE INDEX idx_likes_liker_id ON public.likes (liker_id);

-- 3. Add daily likes tracking to profiles
ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS daily_likes_sent INTEGER NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS daily_likes_reset_at DATE NOT NULL DEFAULT CURRENT_DATE;

-- 4. Update trigger to also reset daily likes
CREATE OR REPLACE FUNCTION public.check_and_reset_daily_requests()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.daily_requests_reset_at < CURRENT_DATE THEN
    NEW.daily_requests_sent := 0;
    NEW.daily_requests_reset_at := CURRENT_DATE;
  END IF;
  IF NEW.daily_likes_reset_at < CURRENT_DATE THEN
    NEW.daily_likes_sent := 0;
    NEW.daily_likes_reset_at := CURRENT_DATE;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 5. Enable RLS
ALTER TABLE public.likes ENABLE ROW LEVEL SECURITY;

-- 6. RLS policies
CREATE POLICY "Users can view likes they received"
  ON public.likes FOR SELECT
  USING (liked_id = auth.uid());

CREATE POLICY "Users can view likes they sent"
  ON public.likes FOR SELECT
  USING (liker_id = auth.uid());

CREATE POLICY "Users can send likes"
  ON public.likes FOR INSERT
  WITH CHECK (liker_id = auth.uid());

CREATE POLICY "Users can delete own likes"
  ON public.likes FOR DELETE
  USING (liker_id = auth.uid());

-- 7. Cron job to reset daily likes
SELECT cron.schedule(
  'reset-daily-likes',
  '0 0 * * *',
  $$UPDATE public.profiles SET daily_likes_sent = 0 WHERE daily_likes_sent > 0$$
);

-- 8. Enable realtime
ALTER PUBLICATION supabase_realtime ADD TABLE public.likes;
