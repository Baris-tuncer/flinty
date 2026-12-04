-- Seed profile: Deniz Karaca (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000025',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'deniz.karaca.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000025',
  'a0000000-0000-0000-0000-000000000025',
  'deniz.karaca.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000025', 'email', 'deniz.karaca.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Deniz Karaca',
  date_of_birth = '2000-06-12',
  gender = 'man',
  orientation = 'straight',
  bio = 'Fotografci. Sokak fotografi cekiyorum. Vinyl koleksiyonum var. Gece kusuyum.',
  bio_translations = '{"en": "Photographer. I shoot street photography. I have a vinyl collection. Night owl.", "tr": "Fotografci. Sokak fotografi cekiyorum. Vinyl koleksiyonum var. Gece kusuyum.", "de": "Fotograf. Ich mache Straßenfotografie. Ich habe eine Vinyl-Sammlung. Nachtmensch.", "fr": "Photographe. Je fais de la photo de rue. J''ai une collection de vinyles. Oiseau de nuit.", "es": "Fotógrafo. Hago fotografía callejera. Tengo una colección de vinilos. Ave nocturna."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/deniz_karaca_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000025';
