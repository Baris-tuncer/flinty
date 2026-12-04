-- Seed profile: Baris Aksoy (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000029',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'baris.aksoy.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000029',
  'a0000000-0000-0000-0000-000000000029',
  'baris.aksoy.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000029', 'email', 'baris.aksoy.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Baris Aksoy',
  date_of_birth = '1999-04-03',
  gender = 'man',
  orientation = 'straight',
  bio = 'Yelken egitmeni. Deniz olmadan yasayamam. Aksamlari meyhane, sabahlari dalis.',
  bio_translations = '{"en": "Sailing instructor. Can''t live without the sea. Evenings at the tavern, mornings diving.", "tr": "Yelken egitmeni. Deniz olmadan yasayamam. Aksamlari meyhane, sabahlari dalis.", "de": "Segellehrer. Kann ohne das Meer nicht leben. Abends in der Taverne, morgens tauchen.", "fr": "Moniteur de voile. Je ne peux pas vivre sans la mer. Le soir à la taverne, le matin plongée.", "es": "Instructor de vela. No puedo vivir sin el mar. Por las noches en la taberna, por las mañanas buceo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/baris_aksoy_1.jpg'],
  country_code = 'TR',
  city_id = 'izmir',
  city_name = 'Izmir',
  current_country_code = 'TR',
  current_city_id = 'izmir',
  current_city_name = 'Izmir',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000029';
