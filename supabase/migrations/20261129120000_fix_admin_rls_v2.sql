-- Drop old admin policies that reference auth.users (no permission)
DROP POLICY IF EXISTS "Admins can view all profiles" ON profiles;
DROP POLICY IF EXISTS "Admins can update any profile" ON profiles;
DROP POLICY IF EXISTS "Admins can view all reports" ON user_blocks_reports;

-- Create a SECURITY DEFINER function to check admin status
-- This runs as postgres owner, which CAN access auth.users
CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS boolean
LANGUAGE sql
SECURITY DEFINER
STABLE
AS $$
  SELECT COALESCE(
    (SELECT is_admin FROM public.profiles WHERE id = auth.uid()),
    false
  );
$$;

-- Drop existing user policies to recreate with admin check
DROP POLICY IF EXISTS "Users can view own profile" ON profiles;
DROP POLICY IF EXISTS "Users can update own profile" ON profiles;
DROP POLICY IF EXISTS "Users and admins can view reports" ON user_blocks_reports;

-- Recreate with admin check using SECURITY DEFINER function
CREATE POLICY "Users can view own profile" ON profiles
  FOR SELECT USING (
    auth.uid() = id OR public.is_admin()
  );

CREATE POLICY "Users can update own profile" ON profiles
  FOR UPDATE USING (
    auth.uid() = id OR public.is_admin()
  );

CREATE POLICY "Users and admins can view reports" ON user_blocks_reports
  FOR SELECT USING (
    reporter_id = auth.uid() OR public.is_admin()
  );
