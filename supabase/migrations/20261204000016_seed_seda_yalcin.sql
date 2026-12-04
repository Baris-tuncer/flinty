-- Seed profile: Seda Yalçın — Crossdresser (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000041',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'seda.yalcin.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000041',
  'a0000000-0000-0000-0000-000000000041',
  'seda.yalcin.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000041', 'email', 'seda.yalcin.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Seda Yalçın',
  date_of_birth = '1999-03-22',
  gender = 'crossdresser',
  orientation = 'pansexual',
  bio = 'Freelance grafik tasarımcı. Gündüz ekran başında piksel avlarken, akşam makyaj masasında kendimi yeniden keşfediyorum. Moda benim için cinsiyet tanımaz bir sanat formu. Beni olduğum gibi kabul edecek, beraber İstanbul sokaklarında kaybolacak birini arıyorum.',
  bio_translations = '{"en": "Freelance graphic designer. By day I hunt pixels on screen, by evening I rediscover myself at the makeup table. Fashion is a genderless art form for me. Looking for someone who accepts me as I am and gets lost in Istanbul streets with me.", "tr": "Freelance grafik tasarımcı. Gündüz ekran başında piksel avlarken, akşam makyaj masasında kendimi yeniden keşfediyorum. Moda benim için cinsiyet tanımaz bir sanat formu. Beni olduğum gibi kabul edecek, beraber İstanbul sokaklarında kaybolacak birini arıyorum.", "de": "Freiberufliche Grafikdesignerin. Tagsüber jage ich Pixel am Bildschirm, abends entdecke ich mich am Schminktisch neu. Mode ist für mich eine geschlechtslose Kunstform. Ich suche jemanden, der mich so akzeptiert wie ich bin.", "fr": "Graphiste freelance. Le jour je chasse les pixels à l''écran, le soir je me redécouvre devant le miroir. La mode est pour moi un art sans genre. Je cherche quelqu''un qui m''accepte tel que je suis.", "es": "Diseñadora gráfica freelance. De día cazo píxeles en la pantalla, por la noche me redescubro en la mesa de maquillaje. La moda es para mí un arte sin género. Busco a alguien que me acepte como soy."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/seda_yalcin_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000041';
