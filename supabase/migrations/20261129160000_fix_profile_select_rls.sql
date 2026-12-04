-- Fix: Allow authenticated users to see other active, onboarded profiles
-- Current policy only lets users see their own profile, which breaks Discover

DROP POLICY IF EXISTS "Users can view own profile" ON profiles;

-- Any authenticated user can view active onboarded profiles, OR their own profile
CREATE POLICY "Users can view profiles" ON profiles
  FOR SELECT USING (
    auth.uid() = id
    OR (is_active = true AND is_onboarded = true)
    OR public.is_admin()
  );
