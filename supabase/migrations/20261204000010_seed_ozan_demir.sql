-- Seed profile: Ozan Demir (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000027',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'ozan.demir.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000027',
  'a0000000-0000-0000-0000-000000000027',
  'ozan.demir.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000027', 'email', 'ozan.demir.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Ozan Demir',
  date_of_birth = '2001-02-25',
  gender = 'man',
  orientation = 'straight',
  bio = 'Muzisyen. Bas gitar caliyorum. Karakoy-Kadikoy arasi mekik dokuyorum.',
  bio_translations = '{"en": "Musician. I play bass guitar. Commuting between Karakoy and Kadikoy.", "tr": "Muzisyen. Bas gitar caliyorum. Karakoy-Kadikoy arasi mekik dokuyorum.", "de": "Musiker. Ich spiele Bassgitarre. Pendle zwischen Karaköy und Kadıköy.", "fr": "Musicien. Je joue de la basse. Je fais la navette entre Karaköy et Kadıköy.", "es": "Músico. Toco el bajo. Voy y vengo entre Karaköy y Kadıköy."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/ozan_demir_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000027';
