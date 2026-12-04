-- Seed profile: Cagri Yilmaz (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000028',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'cagri.yilmaz.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000028',
  'a0000000-0000-0000-0000-000000000028',
  'cagri.yilmaz.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000028', 'email', 'cagri.yilmaz.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Cagri Yilmaz',
  date_of_birth = '1993-07-19',
  gender = 'man',
  orientation = 'straight',
  bio = 'Doktor. Maraton kosucu. Erken kalkar, erken yatarim. Kitap kurdu.',
  bio_translations = '{"en": "Doctor. Marathon runner. Early riser, early sleeper. Bookworm.", "tr": "Doktor. Maraton kosucu. Erken kalkar, erken yatarim. Kitap kurdu.", "de": "Arzt. Marathonläufer. Frühaufsteher, gehe früh ins Bett. Bücherwurm.", "fr": "Médecin. Coureur de marathon. Lève-tôt, couche-tôt. Rat de bibliothèque.", "es": "Médico. Corredor de maratón. Madrugador, me acuesto temprano. Ratón de biblioteca."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/cagri_yilmaz_1.jpg'],
  country_code = 'TR',
  city_id = 'ankara',
  city_name = 'Ankara',
  current_country_code = 'TR',
  current_city_id = 'ankara',
  current_city_name = 'Ankara',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000028';
