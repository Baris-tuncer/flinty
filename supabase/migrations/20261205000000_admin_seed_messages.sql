-- ============================================================
-- Admin Seed Message Management
-- RLS policies + RPC functions for admin to manage seed profile conversations
-- ============================================================

-- Helper: Check if a profile is a seed profile (by email pattern)
CREATE OR REPLACE FUNCTION public.is_seed_profile(profile_id UUID)
RETURNS boolean
LANGUAGE sql
SECURITY DEFINER
STABLE
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.profiles
    WHERE id = profile_id
    AND email LIKE '%.test@flinty.app'
  );
$$;

-- ============================================================
-- RLS POLICIES
-- ============================================================

-- Admin can view conversations involving seed profiles
CREATE POLICY "Admin can view seed conversations"
  ON public.conversations FOR SELECT
  USING (
    public.is_admin()
    AND (
      public.is_seed_profile(participant_1)
      OR public.is_seed_profile(participant_2)
    )
  );

-- Admin can read messages in seed conversations
CREATE POLICY "Admin can view seed conversation messages"
  ON public.messages FOR SELECT
  USING (
    public.is_admin()
    AND EXISTS (
      SELECT 1 FROM public.conversations c
      WHERE c.id = messages.conversation_id
      AND (
        public.is_seed_profile(c.participant_1)
        OR public.is_seed_profile(c.participant_2)
      )
    )
  );

-- Admin can mark messages as read in seed conversations
CREATE POLICY "Admin can update seed conversation messages"
  ON public.messages FOR UPDATE
  USING (
    public.is_admin()
    AND EXISTS (
      SELECT 1 FROM public.conversations c
      WHERE c.id = messages.conversation_id
      AND (
        public.is_seed_profile(c.participant_1)
        OR public.is_seed_profile(c.participant_2)
      )
    )
  );

-- Admin can view match requests involving seed profiles
CREATE POLICY "Admin can view seed match requests"
  ON public.match_requests FOR SELECT
  USING (
    public.is_admin()
    AND (
      public.is_seed_profile(sender_id)
      OR public.is_seed_profile(receiver_id)
    )
  );

-- ============================================================
-- RPC FUNCTIONS
-- ============================================================

-- Send a message as a seed profile (admin only)
CREATE OR REPLACE FUNCTION public.admin_send_seed_message(
  p_conversation_id UUID,
  p_seed_profile_id UUID,
  p_content TEXT
)
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_message_id UUID;
BEGIN
  -- Verify caller is admin
  IF NOT public.is_admin() THEN
    RAISE EXCEPTION 'Access denied: admin only';
  END IF;

  -- Verify target is a seed profile
  IF NOT public.is_seed_profile(p_seed_profile_id) THEN
    RAISE EXCEPTION 'Profile is not a seed profile';
  END IF;

  -- Verify seed profile is a participant in this conversation
  IF NOT EXISTS (
    SELECT 1 FROM public.conversations
    WHERE id = p_conversation_id
    AND (participant_1 = p_seed_profile_id OR participant_2 = p_seed_profile_id)
  ) THEN
    RAISE EXCEPTION 'Seed profile is not a participant in this conversation';
  END IF;

  -- Insert message as the seed profile
  INSERT INTO public.messages (conversation_id, sender_id, content)
  VALUES (p_conversation_id, p_seed_profile_id, p_content)
  RETURNING id INTO v_message_id;

  RETURN v_message_id;
END;
$$;

-- Accept a match request sent to a seed profile (admin only)
CREATE OR REPLACE FUNCTION public.admin_accept_seed_match_request(
  p_match_request_id UUID
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  -- Verify caller is admin
  IF NOT public.is_admin() THEN
    RAISE EXCEPTION 'Access denied: admin only';
  END IF;

  -- Verify match request exists, is pending, and receiver is a seed profile
  IF NOT EXISTS (
    SELECT 1 FROM public.match_requests
    WHERE id = p_match_request_id
    AND status = 'pending'
    AND public.is_seed_profile(receiver_id)
  ) THEN
    RAISE EXCEPTION 'Match request not found, not pending, or receiver is not a seed profile';
  END IF;

  -- Accept the match request (triggers conversation creation via handle_accepted_match_request)
  UPDATE public.match_requests
  SET status = 'accepted', updated_at = NOW()
  WHERE id = p_match_request_id;
END;
$$;

-- Get total unread message count across all seed conversations (admin only)
CREATE OR REPLACE FUNCTION public.get_seed_unread_count()
RETURNS integer
LANGUAGE sql
SECURITY DEFINER
STABLE
AS $$
  SELECT COALESCE(COUNT(*)::integer, 0)
  FROM public.messages m
  JOIN public.conversations c ON c.id = m.conversation_id
  WHERE m.is_read = false
  AND NOT public.is_seed_profile(m.sender_id)
  AND (
    public.is_seed_profile(c.participant_1)
    OR public.is_seed_profile(c.participant_2)
  )
  AND public.is_admin();
$$;
