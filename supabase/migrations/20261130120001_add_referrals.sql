-- ============================================================
-- Referral System
-- ============================================================

-- Add referral_code to profiles
ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS referral_code TEXT UNIQUE;

-- Index for fast referral code lookups
CREATE UNIQUE INDEX IF NOT EXISTS idx_profiles_referral_code
  ON public.profiles (referral_code)
  WHERE referral_code IS NOT NULL;

-- Generate referral code for new users (8-char uppercase alphanumeric)
CREATE OR REPLACE FUNCTION public.generate_referral_code()
RETURNS TRIGGER AS $$
DECLARE
  new_code TEXT;
  code_exists BOOLEAN;
BEGIN
  LOOP
    new_code := upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 8));
    SELECT EXISTS(
      SELECT 1 FROM public.profiles WHERE referral_code = new_code
    ) INTO code_exists;
    EXIT WHEN NOT code_exists;
  END LOOP;

  NEW.referral_code := new_code;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER on_profile_generate_referral_code
  BEFORE INSERT ON public.profiles
  FOR EACH ROW
  WHEN (NEW.referral_code IS NULL)
  EXECUTE FUNCTION public.generate_referral_code();

-- Backfill existing profiles that have no referral code
DO $$
DECLARE
  r RECORD;
  new_code TEXT;
  code_exists BOOLEAN;
BEGIN
  FOR r IN SELECT id FROM public.profiles WHERE referral_code IS NULL LOOP
    LOOP
      new_code := upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 8));
      SELECT EXISTS(
        SELECT 1 FROM public.profiles WHERE referral_code = new_code
      ) INTO code_exists;
      EXIT WHEN NOT code_exists;
    END LOOP;
    UPDATE public.profiles SET referral_code = new_code WHERE id = r.id;
  END LOOP;
END $$;

-- Referrals table
CREATE TABLE public.referrals (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  referrer_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  referee_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'pending'
    CHECK (status IN ('pending', 'completed', 'expired')),
  referrer_rewarded BOOLEAN NOT NULL DEFAULT FALSE,
  referee_rewarded BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  completed_at TIMESTAMPTZ,
  UNIQUE (referee_id),
  CHECK (referrer_id != referee_id)
);

-- Indexes
CREATE INDEX idx_referrals_referrer ON public.referrals (referrer_id);
CREATE INDEX idx_referrals_status ON public.referrals (status);

-- RLS
ALTER TABLE public.referrals ENABLE ROW LEVEL SECURITY;

-- Users can view referrals where they are the referrer
CREATE POLICY "Users can view own referrals as referrer"
  ON public.referrals FOR SELECT
  USING (referrer_id = auth.uid());

-- Users can view their own referral (as referee)
CREATE POLICY "Users can view own referral as referee"
  ON public.referrals FOR SELECT
  USING (referee_id = auth.uid());

-- Users can insert a referral where they are the referee
CREATE POLICY "Users can create referral as referee"
  ON public.referrals FOR INSERT
  WITH CHECK (referee_id = auth.uid());

-- Referee can mark their own referral as completed
CREATE POLICY "Referee can complete own referral"
  ON public.referrals FOR UPDATE
  USING (referee_id = auth.uid())
  WITH CHECK (referee_id = auth.uid());

-- Reward granting: triggered when referral status changes to 'completed'
CREATE OR REPLACE FUNCTION public.handle_referral_completed()
RETURNS TRIGGER AS $$
DECLARE
  reward_days INTERVAL := INTERVAL '7 days';
BEGIN
  IF NEW.status = 'completed' AND OLD.status = 'pending' THEN
    NEW.completed_at := NOW();

    -- Grant premium to referrer
    IF NOT NEW.referrer_rewarded THEN
      UPDATE public.profiles
      SET
        is_premium = TRUE,
        premium_expires_at = GREATEST(
          COALESCE(premium_expires_at, NOW()),
          NOW()
        ) + reward_days
      WHERE id = NEW.referrer_id;
      NEW.referrer_rewarded := TRUE;
    END IF;

    -- Grant premium to referee
    IF NOT NEW.referee_rewarded THEN
      UPDATE public.profiles
      SET
        is_premium = TRUE,
        premium_expires_at = GREATEST(
          COALESCE(premium_expires_at, NOW()),
          NOW()
        ) + reward_days
      WHERE id = NEW.referee_id;
      NEW.referee_rewarded := TRUE;
    END IF;
  END IF;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_referral_completed
  BEFORE UPDATE ON public.referrals
  FOR EACH ROW
  WHEN (NEW.status = 'completed' AND OLD.status = 'pending')
  EXECUTE FUNCTION public.handle_referral_completed();
