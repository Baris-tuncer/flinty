-- Push token update policy (allow users to update their own expo_push_token)
-- Note: Push notifications are sent client-side via edge function calls
-- to avoid complex vault/pg_net setup in triggers.

-- Ensure the update policy exists for profiles
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE tablename = 'profiles' AND policyname = 'Users can update own profile'
  ) THEN
    CREATE POLICY "Users can update own profile" ON profiles
      FOR UPDATE USING (auth.uid() = id)
      WITH CHECK (auth.uid() = id);
  END IF;
END $$;
