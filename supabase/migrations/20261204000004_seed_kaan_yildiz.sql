-- Seed profile: Kaan Yildiz (AI-generated photo)

-- Create auth user
INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000021',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'kaan.yildiz.test@flinty.app',
  '$2a$10$PznXKOCt/5EhVLxRXCGjLOhv9gTq2EIPLjmFKV4VGLyR5HLnUf1Hm',
  NOW(),
  '{"provider": "email", "providers": ["email"]}',
  '{}',
  NOW(),
  NOW(),
  '',
  ''
) ON CONFLICT (id) DO NOTHING;

INSERT INTO auth.identities (
  id, user_id, provider_id, provider, identity_data,
  last_sign_in_at, created_at, updated_at
) VALUES (
  'a0000000-0000-0000-0000-000000000021',
  'a0000000-0000-0000-0000-000000000021',
  'kaan.yildiz.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000021', 'email', 'kaan.yildiz.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

-- Update profile (auth trigger creates empty row)
UPDATE public.profiles SET
  full_name = 'Kaan Yildiz',
  date_of_birth = '2002-05-14',
  gender = 'man',
  orientation = 'straight',
  bio = 'Yazılım mühendisi. Hafta sonları sahil koşusu, akşamları indie müzik. Kahve bağımlısı.',
  bio_translations = '{"en": "Software engineer. Beach runs on weekends, indie music in the evenings. Coffee addict.", "tr": "Yazılım mühendisi. Hafta sonları sahil koşusu, akşamları indie müzik. Kahve bağımlısı.", "de": "Softwareentwickler. Strandläufe am Wochenende, Indie-Musik am Abend. Kaffeesüchtig.", "fr": "Ingénieur logiciel. Course sur la plage le week-end, musique indie le soir. Accro au café.", "es": "Ingeniero de software. Carreras por la playa los fines de semana, música indie por las noches. Adicto al café."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/kaan_yildiz_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'Istanbul',
  current_country_code = 'TR',
  current_city_id = 'istanbul',
  current_city_name = 'Istanbul',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000021';
