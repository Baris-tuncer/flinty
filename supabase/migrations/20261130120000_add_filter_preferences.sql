-- Add filter preference columns to profiles
-- Follows the same pattern as search_country_code, search_city_id, search_city_name

ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS filter_genders TEXT[] DEFAULT '{}',
  ADD COLUMN IF NOT EXISTS filter_min_age INTEGER DEFAULT 18,
  ADD COLUMN IF NOT EXISTS filter_max_age INTEGER DEFAULT 99,
  ADD COLUMN IF NOT EXISTS filter_orientations TEXT[] DEFAULT '{}';

-- Index for date_of_birth to support age-range queries
CREATE INDEX IF NOT EXISTS idx_profiles_dob
  ON public.profiles (date_of_birth)
  WHERE is_active = TRUE AND is_onboarded = TRUE;

-- Index for orientation filtering
CREATE INDEX IF NOT EXISTS idx_profiles_orientation
  ON public.profiles (orientation)
  WHERE is_active = TRUE AND is_onboarded = TRUE;
