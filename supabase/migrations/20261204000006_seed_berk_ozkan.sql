-- Seed profile: Berk Ozkan (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000023',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'berk.ozkan.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000023',
  'a0000000-0000-0000-0000-000000000023',
  'berk.ozkan.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000023', 'email', 'berk.ozkan.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Berk Ozkan',
  date_of_birth = '2004-08-21',
  gender = 'man',
  orientation = 'straight',
  bio = 'Universite son sinif. Sorf, plaj voleybolu ve gitar. Hayati cok ciddiye almam.',
  bio_translations = '{"en": "Senior year in college. Surfing, beach volleyball and guitar. I don''t take life too seriously.", "tr": "Universite son sinif. Sorf, plaj voleybolu ve gitar. Hayati cok ciddiye almam.", "de": "Letztes Studienjahr. Surfen, Beachvolleyball und Gitarre. Ich nehme das Leben nicht zu ernst.", "fr": "Dernière année d''université. Surf, beach-volley et guitare. Je ne prends pas la vie trop au sérieux.", "es": "Último año de universidad. Surf, vóley playa y guitarra. No me tomo la vida demasiado en serio."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/berk_ozkan_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000023';
