-- ============================================================
-- Flinty Dating App - Initial Database Schema
-- ============================================================

-- Enable required extensions
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- ============================================================
-- TABLES
-- ============================================================

-- Profiles table
CREATE TABLE public.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT,
  full_name TEXT NOT NULL DEFAULT '',
  date_of_birth DATE NOT NULL DEFAULT '2000-01-01',
  gender TEXT NOT NULL DEFAULT 'male' CHECK (gender IN ('male', 'female', 'non_binary')),
  bio TEXT DEFAULT '',
  photo_urls TEXT[] NOT NULL DEFAULT '{}',
  country_code TEXT NOT NULL DEFAULT 'US',
  city_id TEXT NOT NULL DEFAULT '',
  city_name TEXT NOT NULL DEFAULT '',
  current_country_code TEXT NOT NULL DEFAULT 'US',
  current_city_id TEXT NOT NULL DEFAULT '',
  current_city_name TEXT NOT NULL DEFAULT '',
  search_country_code TEXT,
  search_city_id TEXT,
  search_city_name TEXT,
  interface_language TEXT NOT NULL DEFAULT 'en',
  is_premium BOOLEAN NOT NULL DEFAULT FALSE,
  premium_expires_at TIMESTAMPTZ,
  expo_push_token TEXT,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  is_onboarded BOOLEAN NOT NULL DEFAULT FALSE,
  eula_accepted_at TIMESTAMPTZ,
  privacy_consent_at TIMESTAMPTZ,
  age_verified BOOLEAN NOT NULL DEFAULT FALSE,
  daily_requests_sent INTEGER NOT NULL DEFAULT 0,
  daily_requests_reset_at DATE NOT NULL DEFAULT CURRENT_DATE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Match requests table
CREATE TABLE public.match_requests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  sender_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  receiver_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'accepted', 'declined', 'expired')),
  is_premium_request BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (sender_id, receiver_id)
);

-- Conversations table
CREATE TABLE public.conversations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  participant_1 UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  participant_2 UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  match_request_id UUID NOT NULL REFERENCES public.match_requests(id) ON DELETE CASCADE,
  last_message_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (participant_1, participant_2)
);

-- Messages table
CREATE TABLE public.messages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  conversation_id UUID NOT NULL REFERENCES public.conversations(id) ON DELETE CASCADE,
  sender_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  translations JSONB DEFAULT '{}',
  is_read BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- User blocks and reports table
CREATE TABLE public.user_blocks_reports (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  reporter_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  reported_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  action_type TEXT NOT NULL CHECK (action_type IN ('block', 'report')),
  reason TEXT CHECK (reason IN (
    'inappropriate_content',
    'fake_profile',
    'harassment',
    'spam',
    'commercial_solicitation',
    'underage',
    'other'
  )),
  details TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (reporter_id, reported_id, action_type)
);

-- ============================================================
-- INDEXES
-- ============================================================

-- Profiles: discovery queries by location
CREATE INDEX idx_profiles_country_city ON public.profiles (country_code, city_id) WHERE is_active = TRUE;
CREATE INDEX idx_profiles_country ON public.profiles (country_code) WHERE is_active = TRUE;
CREATE INDEX idx_profiles_active ON public.profiles (is_active) WHERE is_active = TRUE;
CREATE INDEX idx_profiles_gender ON public.profiles (gender) WHERE is_active = TRUE;
CREATE INDEX idx_profiles_search_location ON public.profiles (search_country_code, search_city_id);

-- Match requests
CREATE INDEX idx_match_requests_receiver ON public.match_requests (receiver_id, status);
CREATE INDEX idx_match_requests_sender ON public.match_requests (sender_id, status);
CREATE INDEX idx_match_requests_pending ON public.match_requests (receiver_id) WHERE status = 'pending';

-- Conversations
CREATE INDEX idx_conversations_participant_1 ON public.conversations (participant_1);
CREATE INDEX idx_conversations_participant_2 ON public.conversations (participant_2);
CREATE INDEX idx_conversations_last_message ON public.conversations (last_message_at DESC NULLS LAST);

-- Messages
CREATE INDEX idx_messages_conversation ON public.messages (conversation_id, created_at DESC);
CREATE INDEX idx_messages_unread ON public.messages (conversation_id, is_read) WHERE is_read = FALSE;

-- User blocks/reports
CREATE INDEX idx_blocks_reporter ON public.user_blocks_reports (reporter_id);
CREATE INDEX idx_blocks_reported ON public.user_blocks_reports (reported_id, action_type);

-- ============================================================
-- FUNCTIONS & TRIGGERS
-- ============================================================

-- Auto-update updated_at timestamp
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER on_profiles_updated
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

CREATE TRIGGER on_match_requests_updated
  BEFORE UPDATE ON public.match_requests
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

-- Auto-create conversation when match request is accepted
CREATE OR REPLACE FUNCTION public.handle_accepted_match_request()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.status = 'accepted' AND OLD.status = 'pending' THEN
    INSERT INTO public.conversations (participant_1, participant_2, match_request_id)
    VALUES (
      LEAST(NEW.sender_id, NEW.receiver_id),
      GREATEST(NEW.sender_id, NEW.receiver_id),
      NEW.id
    )
    ON CONFLICT (participant_1, participant_2) DO NOTHING;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_match_request_accepted
  AFTER UPDATE ON public.match_requests
  FOR EACH ROW
  WHEN (NEW.status = 'accepted' AND OLD.status = 'pending')
  EXECUTE FUNCTION public.handle_accepted_match_request();

-- Auto-hide profile after 3 distinct reports
CREATE OR REPLACE FUNCTION public.handle_auto_hide_reported_profile()
RETURNS TRIGGER AS $$
DECLARE
  report_count INTEGER;
BEGIN
  IF NEW.action_type = 'report' THEN
    SELECT COUNT(DISTINCT reporter_id) INTO report_count
    FROM public.user_blocks_reports
    WHERE reported_id = NEW.reported_id
      AND action_type = 'report';

    IF report_count >= 3 THEN
      UPDATE public.profiles
      SET is_active = FALSE
      WHERE id = NEW.reported_id;
    END IF;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_user_reported
  AFTER INSERT ON public.user_blocks_reports
  FOR EACH ROW
  WHEN (NEW.action_type = 'report')
  EXECUTE FUNCTION public.handle_auto_hide_reported_profile();

-- Update conversation last_message_at on new message
CREATE OR REPLACE FUNCTION public.handle_new_message()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE public.conversations
  SET last_message_at = NEW.created_at
  WHERE id = NEW.conversation_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_new_message
  AFTER INSERT ON public.messages
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_message();

-- Reset daily request counter
CREATE OR REPLACE FUNCTION public.check_and_reset_daily_requests()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.daily_requests_reset_at < CURRENT_DATE THEN
    NEW.daily_requests_sent := 0;
    NEW.daily_requests_reset_at := CURRENT_DATE;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER on_profile_access_reset_daily
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW
  EXECUTE FUNCTION public.check_and_reset_daily_requests();

-- Auto-create profile on signup
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, email)
  VALUES (NEW.id, NEW.email)
  ON CONFLICT (id) DO NOTHING;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

-- ============================================================
-- ROW LEVEL SECURITY
-- ============================================================

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.match_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_blocks_reports ENABLE ROW LEVEL SECURITY;

-- Profiles policies
CREATE POLICY "Users can view active profiles"
  ON public.profiles FOR SELECT
  USING (
    is_active = TRUE
    OR id = auth.uid()
  );

CREATE POLICY "Users can update own profile"
  ON public.profiles FOR UPDATE
  USING (id = auth.uid())
  WITH CHECK (id = auth.uid());

CREATE POLICY "Users can insert own profile"
  ON public.profiles FOR INSERT
  WITH CHECK (id = auth.uid());

-- Match requests policies
CREATE POLICY "Users can view own match requests"
  ON public.match_requests FOR SELECT
  USING (sender_id = auth.uid() OR receiver_id = auth.uid());

CREATE POLICY "Users can send match requests"
  ON public.match_requests FOR INSERT
  WITH CHECK (sender_id = auth.uid());

CREATE POLICY "Receivers can update match request status"
  ON public.match_requests FOR UPDATE
  USING (receiver_id = auth.uid())
  WITH CHECK (receiver_id = auth.uid());

-- Conversations policies
CREATE POLICY "Participants can view own conversations"
  ON public.conversations FOR SELECT
  USING (participant_1 = auth.uid() OR participant_2 = auth.uid());

-- Messages policies
CREATE POLICY "Participants can view conversation messages"
  ON public.messages FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM public.conversations c
      WHERE c.id = messages.conversation_id
      AND (c.participant_1 = auth.uid() OR c.participant_2 = auth.uid())
    )
  );

CREATE POLICY "Participants can send messages"
  ON public.messages FOR INSERT
  WITH CHECK (
    sender_id = auth.uid()
    AND EXISTS (
      SELECT 1 FROM public.conversations c
      WHERE c.id = conversation_id
      AND (c.participant_1 = auth.uid() OR c.participant_2 = auth.uid())
    )
  );

CREATE POLICY "Users can update own messages"
  ON public.messages FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM public.conversations c
      WHERE c.id = messages.conversation_id
      AND (c.participant_1 = auth.uid() OR c.participant_2 = auth.uid())
    )
  );

-- User blocks/reports policies
CREATE POLICY "Users can view own blocks and reports"
  ON public.user_blocks_reports FOR SELECT
  USING (reporter_id = auth.uid());

CREATE POLICY "Users can create blocks and reports"
  ON public.user_blocks_reports FOR INSERT
  WITH CHECK (reporter_id = auth.uid());

-- ============================================================
-- STORAGE
-- ============================================================

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'profile-photos',
  'profile-photos',
  TRUE,
  5242880, -- 5MB
  ARRAY['image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO NOTHING;

CREATE POLICY "Users can upload own photos"
  ON storage.objects FOR INSERT
  WITH CHECK (
    bucket_id = 'profile-photos'
    AND (storage.foldername(name))[1] = auth.uid()::text
  );

CREATE POLICY "Anyone can view profile photos"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'profile-photos');

CREATE POLICY "Users can delete own photos"
  ON storage.objects FOR DELETE
  USING (
    bucket_id = 'profile-photos'
    AND (storage.foldername(name))[1] = auth.uid()::text
  );

-- ============================================================
-- REALTIME
-- ============================================================

ALTER PUBLICATION supabase_realtime ADD TABLE public.messages;
ALTER PUBLICATION supabase_realtime ADD TABLE public.match_requests;
ALTER PUBLICATION supabase_realtime ADD TABLE public.conversations;
