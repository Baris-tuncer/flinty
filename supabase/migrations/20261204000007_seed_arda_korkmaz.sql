-- Seed profile: Arda Korkmaz (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000024',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'arda.korkmaz.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000024',
  'a0000000-0000-0000-0000-000000000024',
  'arda.korkmaz.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000024', 'email', 'arda.korkmaz.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Arda Korkmaz',
  date_of_birth = '1995-03-17',
  gender = 'man',
  orientation = 'straight',
  bio = 'Mimarlik ofisinde calisiyorum. Iyi yemek, iyi sarap, iyi sohbet. Kedim Pasa ile yasiyorum.',
  bio_translations = '{"en": "I work at an architecture firm. Good food, good wine, good conversation. Living with my cat Pasa.", "tr": "Mimarlik ofisinde calisiyorum. Iyi yemek, iyi sarap, iyi sohbet. Kedim Pasa ile yasiyorum.", "de": "Ich arbeite in einem Architekturbüro. Gutes Essen, guter Wein, gute Gespräche. Lebe mit meiner Katze Pasa.", "fr": "Je travaille dans un cabinet d''architecture. Bonne cuisine, bon vin, bonne conversation. Je vis avec mon chat Pasa.", "es": "Trabajo en un estudio de arquitectura. Buena comida, buen vino, buena conversación. Vivo con mi gato Pasa."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/arda_korkmaz_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000024';
