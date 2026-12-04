-- Drop the recursive admin policies
DROP POLICY IF EXISTS "Admins can view all profiles" ON profiles;
DROP POLICY IF EXISTS "Admins can update any profile" ON profiles;
DROP POLICY IF EXISTS "Admins can view all reports" ON user_blocks_reports;

-- Recreate admin policies using auth.jwt() to avoid recursion
-- This reads is_admin from the JWT metadata instead of querying profiles table
CREATE POLICY "Admins can view all profiles" ON profiles
  FOR SELECT USING (
    auth.uid() = id
    OR EXISTS (
      SELECT 1 FROM auth.users u
      WHERE u.id = auth.uid()
      AND (u.raw_app_meta_data->>'is_admin')::boolean = true
    )
  );

-- For update: allow users to update their own profile, or admin via app_metadata
CREATE POLICY "Admins can update any profile" ON profiles
  FOR UPDATE USING (
    auth.uid() = id
    OR EXISTS (
      SELECT 1 FROM auth.users u
      WHERE u.id = auth.uid()
      AND (u.raw_app_meta_data->>'is_admin')::boolean = true
    )
  );

CREATE POLICY "Admins can view all reports" ON user_blocks_reports
  FOR SELECT USING (
    reporter_id = auth.uid()
    OR EXISTS (
      SELECT 1 FROM auth.users u
      WHERE u.id = auth.uid()
      AND (u.raw_app_meta_data->>'is_admin')::boolean = true
    )
  );

-- Set admin flag in auth.users app_metadata for baristuncer80@hotmail.com
UPDATE auth.users
SET raw_app_meta_data = raw_app_meta_data || '{"is_admin": true}'::jsonb
WHERE email = 'baristuncer80@hotmail.com';
