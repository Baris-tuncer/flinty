-- Seed profile: Emre Aydin (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000022',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'emre.aydin.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000022',
  'a0000000-0000-0000-0000-000000000022',
  'emre.aydin.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000022', 'email', 'emre.aydin.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Emre Aydin',
  date_of_birth = '1998-09-03',
  gender = 'man',
  orientation = 'straight',
  bio = 'Avukat. Tarihi mekanlari kesfetmeyi ve belgesel izlemeyi seviyorum. Kotu esprilere gulerim.',
  bio_translations = '{"en": "Lawyer. I love exploring historical places and watching documentaries. I laugh at bad jokes.", "tr": "Avukat. Tarihi mekanlari kesfetmeyi ve belgesel izlemeyi seviyorum. Kotu esprilere gulerim.", "de": "Anwalt. Ich liebe es, historische Orte zu erkunden und Dokumentationen zu schauen. Ich lache über schlechte Witze.", "fr": "Avocat. J''aime explorer les lieux historiques et regarder des documentaires. Je ris aux mauvaises blagues.", "es": "Abogado. Me encanta explorar lugares históricos y ver documentales. Me río de los chistes malos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/emre_aydin_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000022';
