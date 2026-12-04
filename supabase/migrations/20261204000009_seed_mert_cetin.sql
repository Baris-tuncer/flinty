-- Seed profile: Mert Cetin (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000026',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'mert.cetin.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000026',
  'a0000000-0000-0000-0000-000000000026',
  'mert.cetin.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000026', 'email', 'mert.cetin.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Mert Cetin',
  date_of_birth = '1997-11-08',
  gender = 'man',
  orientation = 'straight',
  bio = 'Restoran isletiyorum. Yemek yapmak tutkum. Pazar gunleri pazarda malzeme avina cikarim.',
  bio_translations = '{"en": "I run a restaurant. Cooking is my passion. Sunday mornings I hunt for ingredients at the market.", "tr": "Restoran isletiyorum. Yemek yapmak tutkum. Pazar gunleri pazarda malzeme avina cikarim.", "de": "Ich betreibe ein Restaurant. Kochen ist meine Leidenschaft. Sonntags gehe ich auf dem Markt auf Zutatensuche.", "fr": "Je gère un restaurant. La cuisine est ma passion. Le dimanche, je chasse les ingrédients au marché.", "es": "Dirijo un restaurante. Cocinar es mi pasión. Los domingos busco ingredientes en el mercado."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/mert_cetin_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000026';
