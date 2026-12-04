-- Seed profile: Gizem Acar (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000040',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'gizem.acar.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000040',
  'a0000000-0000-0000-0000-000000000040',
  'gizem.acar.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000040', 'email', 'gizem.acar.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Gizem Acar',
  date_of_birth = '1997-08-16',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Eczacı. Deniz kenarında yaşamanın keyfini çıkarıyorum. Akşam güneşi ve iyi bir kitap yeter.',
  bio_translations = '{"en": "Pharmacist. Enjoying life by the sea. A sunset and a good book is all I need.", "tr": "Eczacı. Deniz kenarında yaşamanın keyfini çıkarıyorum. Akşam güneşi ve iyi bir kitap yeter.", "de": "Apothekerin. Genieße das Leben am Meer. Ein Sonnenuntergang und ein gutes Buch reichen mir.", "fr": "Pharmacienne. Je profite de la vie au bord de la mer. Un coucher de soleil et un bon livre me suffisent.", "es": "Farmacéutica. Disfrutando la vida junto al mar. Un atardecer y un buen libro es todo lo que necesito."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/gizem_acar_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000040';
