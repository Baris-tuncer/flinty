-- Seed profile: Alp Gunay (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000030',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'alp.gunay.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000030',
  'a0000000-0000-0000-0000-000000000030',
  'alp.gunay.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000030', 'email', 'alp.gunay.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Alp Gunay',
  date_of_birth = '1996-10-22',
  gender = 'man',
  orientation = 'straight',
  bio = 'Finans sektorunde calisiyorum. Hafta ici takim elbise, hafta sonu dag bisikleti. Denge insaniyim.',
  bio_translations = '{"en": "I work in finance. Weekdays in a suit, weekends on a mountain bike. I''m all about balance.", "tr": "Finans sektorunde calisiyorum. Hafta ici takim elbise, hafta sonu dag bisikleti. Denge insaniyim.", "de": "Ich arbeite in der Finanzbranche. Unter der Woche im Anzug, am Wochenende auf dem Mountainbike. Ich bin ein Mensch der Balance.", "fr": "Je travaille dans la finance. En semaine en costume, le week-end en VTT. Je suis un homme d''équilibre.", "es": "Trabajo en finanzas. Entre semana de traje, fines de semana en bici de montaña. Soy de equilibrio."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/alp_gunay_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000030';
