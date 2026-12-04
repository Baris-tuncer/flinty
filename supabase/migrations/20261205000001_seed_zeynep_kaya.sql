-- Seed profile: Zeynep Kaya — Berlin, Germany (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000043',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'zeynep.kaya.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000043',
  'a0000000-0000-0000-0000-000000000043',
  'zeynep.kaya.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000043', 'email', 'zeynep.kaya.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Zeynep Kaya',
  date_of_birth = '1998-04-12',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Berlin''de yaşayan İstanbullu. Sosyal hizmet uzmanıyım, göçmen ailelerle çalışıyorum. Kahve tutkusu, kitap sevdası ve uzun kış yürüyüşleri. İki kültür arasında büyümenin güzelliğini bilen birini arıyorum.',
  bio_translations = '{"en": "Istanbulite living in Berlin. I''m a social worker helping immigrant families. Coffee passion, book love and long winter walks. Looking for someone who knows the beauty of growing up between two cultures.", "tr": "Berlin''de yaşayan İstanbullu. Sosyal hizmet uzmanıyım, göçmen ailelerle çalışıyorum. Kahve tutkusu, kitap sevdası ve uzun kış yürüyüşleri. İki kültür arasında büyümenin güzelliğini bilen birini arıyorum.", "de": "Istanbulerin in Berlin. Ich bin Sozialarbeiterin und arbeite mit Migrantenfamilien. Kaffee-Leidenschaft, Bücherliebe und lange Winterspaziergänge. Ich suche jemanden, der die Schönheit des Aufwachsens zwischen zwei Kulturen kennt.", "fr": "Stambouliote vivant à Berlin. Je suis assistante sociale auprès des familles immigrées. Passion du café, amour des livres et longues promenades hivernales. Je cherche quelqu''un qui connaît la beauté de grandir entre deux cultures.", "es": "De Estambul, viviendo en Berlín. Soy trabajadora social con familias inmigrantes. Pasión por el café, amor por los libros y largos paseos de invierno. Busco a alguien que conozca la belleza de crecer entre dos culturas."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/zeynep_kaya_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'Istanbul',
  current_country_code = 'DE',
  current_city_id = 'berlin',
  current_city_name = 'Berlin',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000043';
