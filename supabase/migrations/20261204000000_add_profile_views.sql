-- ============================================
-- Migration: Profile View Tracking
-- ============================================

-- 1. Create profile_views table
CREATE TABLE public.profile_views (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  viewer_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  viewed_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  viewed_date DATE NOT NULL DEFAULT CURRENT_DATE,
  view_count INTEGER NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (viewer_id, viewed_id, viewed_date),
  CHECK (viewer_id != viewed_id)
);

-- 2. Indexes
CREATE INDEX idx_profile_views_viewed_id_date
  ON public.profile_views (viewed_id, viewed_date DESC);
CREATE INDEX idx_profile_views_viewer_id
  ON public.profile_views (viewer_id, viewed_date DESC);

-- 3. Enable RLS
ALTER TABLE public.profile_views ENABLE ROW LEVEL SECURITY;

-- 4. RLS policies
CREATE POLICY "Users can view their own profile views"
  ON public.profile_views FOR SELECT
  USING (viewed_id = auth.uid());

CREATE POLICY "Users can view views they made"
  ON public.profile_views FOR SELECT
  USING (viewer_id = auth.uid());

CREATE POLICY "Users can record profile views"
  ON public.profile_views FOR INSERT
  WITH CHECK (viewer_id = auth.uid());

CREATE POLICY "Users can update own view records"
  ON public.profile_views FOR UPDATE
  USING (viewer_id = auth.uid())
  WITH CHECK (viewer_id = auth.uid());

-- 5. RPC: Record a profile view (upsert with increment)
CREATE OR REPLACE FUNCTION public.record_profile_view(
  p_viewer_id UUID,
  p_viewed_id UUID
)
RETURNS void AS $$
BEGIN
  INSERT INTO public.profile_views (viewer_id, viewed_id, viewed_date, view_count)
  VALUES (p_viewer_id, p_viewed_id, CURRENT_DATE, 1)
  ON CONFLICT (viewer_id, viewed_id, viewed_date)
  DO UPDATE SET
    view_count = profile_views.view_count + 1,
    updated_at = NOW();
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- 6. RPC: Get daily view count
CREATE OR REPLACE FUNCTION public.get_daily_view_count(p_user_id UUID)
RETURNS INTEGER AS $$
  SELECT COALESCE(SUM(view_count), 0)::INTEGER
  FROM public.profile_views
  WHERE viewed_id = p_user_id
    AND viewed_date = CURRENT_DATE;
$$ LANGUAGE sql SECURITY DEFINER STABLE;

-- 7. RPC: Get weekly view count
CREATE OR REPLACE FUNCTION public.get_weekly_view_count(p_user_id UUID)
RETURNS INTEGER AS $$
  SELECT COALESCE(SUM(view_count), 0)::INTEGER
  FROM public.profile_views
  WHERE viewed_id = p_user_id
    AND viewed_date >= CURRENT_DATE - INTERVAL '7 days';
$$ LANGUAGE sql SECURITY DEFINER STABLE;
