-- Delete old seed profiles (001-020) and create new female profiles

-- First delete from public tables that reference profiles
DELETE FROM public.likes WHERE liker_id IN (
  SELECT id FROM public.profiles WHERE id IN (
    'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
    'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
    'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
    'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
    'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
    'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
    'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
    'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
    'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
    'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
  )
) OR liked_id IN (
  SELECT id FROM public.profiles WHERE id IN (
    'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
    'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
    'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
    'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
    'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
    'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
    'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
    'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
    'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
    'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
  )
);

DELETE FROM public.match_requests WHERE sender_id IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
) OR receiver_id IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
);

DELETE FROM public.conversations WHERE participant_1 IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
) OR participant_2 IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
);

DELETE FROM public.user_blocks_reports WHERE reporter_id IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
) OR reported_id IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
);

DELETE FROM public.profile_views WHERE viewer_id IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
) OR viewed_id IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
);

-- Delete profiles
DELETE FROM public.profiles WHERE id IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
);

-- Delete auth identities
DELETE FROM auth.identities WHERE user_id IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
);

-- Delete auth users
DELETE FROM auth.users WHERE id IN (
  'a0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002',
  'a0000000-0000-0000-0000-000000000003','a0000000-0000-0000-0000-000000000004',
  'a0000000-0000-0000-0000-000000000005','a0000000-0000-0000-0000-000000000006',
  'a0000000-0000-0000-0000-000000000007','a0000000-0000-0000-0000-000000000008',
  'a0000000-0000-0000-0000-000000000009','a0000000-0000-0000-0000-000000000010',
  'a0000000-0000-0000-0000-000000000011','a0000000-0000-0000-0000-000000000012',
  'a0000000-0000-0000-0000-000000000013','a0000000-0000-0000-0000-000000000014',
  'a0000000-0000-0000-0000-000000000015','a0000000-0000-0000-0000-000000000016',
  'a0000000-0000-0000-0000-000000000017','a0000000-0000-0000-0000-000000000018',
  'a0000000-0000-0000-0000-000000000019','a0000000-0000-0000-0000-000000000020'
);

-- ============================================================
-- Create 9 new female profiles (031-039)
-- ============================================================

DO $$
DECLARE
  users UUID[] := ARRAY[
    'a0000000-0000-0000-0000-000000000031'::UUID,
    'a0000000-0000-0000-0000-000000000032'::UUID,
    'a0000000-0000-0000-0000-000000000033'::UUID,
    'a0000000-0000-0000-0000-000000000034'::UUID,
    'a0000000-0000-0000-0000-000000000035'::UUID,
    'a0000000-0000-0000-0000-000000000036'::UUID,
    'a0000000-0000-0000-0000-000000000037'::UUID,
    'a0000000-0000-0000-0000-000000000038'::UUID,
    'a0000000-0000-0000-0000-000000000039'::UUID
  ];
  emails TEXT[] := ARRAY[
    'sibel.kara.test@flinty.app',
    'nihan.arslan.test@flinty.app',
    'ezgi.demir.test@flinty.app',
    'busra.yildirim.test@flinty.app',
    'irem.ozturk.test@flinty.app',
    'melis.sahin.test@flinty.app',
    'derin.aksoy.test@flinty.app',
    'cansu.korkmaz.test@flinty.app',
    'elif.tuncer.test@flinty.app'
  ];
  i INT;
BEGIN
  FOR i IN 1..9 LOOP
    INSERT INTO auth.users (
      id, instance_id, aud, role, email, encrypted_password,
      email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
      created_at, updated_at, confirmation_token, recovery_token
    ) VALUES (
      users[i],
      '00000000-0000-0000-0000-000000000000',
      'authenticated',
      'authenticated',
      emails[i],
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
      users[i],
      users[i],
      emails[i],
      'email',
      jsonb_build_object('sub', users[i]::text, 'email', emails[i]),
      NOW(),
      NOW(),
      NOW()
    ) ON CONFLICT DO NOTHING;
  END LOOP;
END $$;

-- 1. Sibel Kara — 33, İstanbul
UPDATE public.profiles SET
  full_name = 'Sibel Kara',
  date_of_birth = '1993-04-12',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Pazarlama müdürü. İş çıkışı sahil yürüyüşü, hafta sonu brunch. Detaylara takılanlardan.',
  bio_translations = '{"en": "Marketing manager. Beach walks after work, brunch on weekends. I''m all about the details.", "tr": "Pazarlama müdürü. İş çıkışı sahil yürüyüşü, hafta sonu brunch. Detaylara takılanlardan.", "de": "Marketing-Managerin. Strandspaziergänge nach der Arbeit, Brunch am Wochenende. Ich achte auf Details.", "fr": "Directrice marketing. Promenades sur la plage après le travail, brunch le week-end. Je suis attentive aux détails.", "es": "Directora de marketing. Paseos por la playa después del trabajo, brunch los fines de semana. Me fijo en los detalles."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/sibel_kara_2.jpg'],
  country_code = 'TR', city_id = 'istanbul', city_name = 'Istanbul',
  current_country_code = 'TR', current_city_id = 'istanbul', current_city_name = 'Istanbul',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(),
  daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000031';

-- 2. Nihan Arslan — 31, Ankara
UPDATE public.profiles SET
  full_name = 'Nihan Arslan',
  date_of_birth = '1995-09-28',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Çevre mühendisi. Hafta sonları doğada kaybolmak en büyük hobim. Kitap ve çay bağımlısı.',
  bio_translations = '{"en": "Environmental engineer. Getting lost in nature on weekends is my biggest hobby. Book and tea addict.", "tr": "Çevre mühendisi. Hafta sonları doğada kaybolmak en büyük hobim. Kitap ve çay bağımlısı.", "de": "Umweltingenieurin. Mich am Wochenende in der Natur zu verlieren ist mein größtes Hobby. Buch- und Teesüchtig.", "fr": "Ingénieure en environnement. Me perdre dans la nature le week-end est mon plus grand hobby. Accro aux livres et au thé.", "es": "Ingeniera ambiental. Perderme en la naturaleza los fines de semana es mi mayor hobby. Adicta a los libros y al té."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/nihan_arslan_1.jpg'],
  country_code = 'TR', city_id = 'ankara', city_name = 'Ankara',
  current_country_code = 'TR', current_city_id = 'ankara', current_city_name = 'Ankara',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(),
  daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000032';

-- 3. Ezgi Demir — 27, İstanbul
UPDATE public.profiles SET
  full_name = 'Ezgi Demir',
  date_of_birth = '1999-01-15',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Moda tasarımcısı. Renkli hayatlar, renkli kıyafetler. Vintage takılara bayılırım.',
  bio_translations = '{"en": "Fashion designer. Colorful lives, colorful clothes. I love vintage jewelry.", "tr": "Moda tasarımcısı. Renkli hayatlar, renkli kıyafetler. Vintage takılara bayılırım.", "de": "Modedesignerin. Bunte Leben, bunte Kleidung. Ich liebe Vintage-Schmuck.", "fr": "Créatrice de mode. Vies colorées, vêtements colorés. J''adore les bijoux vintage.", "es": "Diseñadora de moda. Vidas coloridas, ropa colorida. Me encantan las joyas vintage."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/ezgi_demir_1.jpg'],
  country_code = 'TR', city_id = 'istanbul', city_name = 'Istanbul',
  current_country_code = 'TR', current_city_id = 'istanbul', current_city_name = 'Istanbul',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(),
  daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000033';

-- 4. Büşra Yıldırım — 29, İstanbul
UPDATE public.profiles SET
  full_name = 'Büşra Yıldırım',
  date_of_birth = '1997-06-20',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Eğitimci. Çocuklarla çalışmak en büyük motivasyonum. Sakin akşamlar ve kitap keyfi.',
  bio_translations = '{"en": "Educator. Working with children is my biggest motivation. Quiet evenings and the joy of reading.", "tr": "Eğitimci. Çocuklarla çalışmak en büyük motivasyonum. Sakin akşamlar ve kitap keyfi.", "de": "Pädagogin. Die Arbeit mit Kindern ist meine größte Motivation. Ruhige Abende und Lesefreude.", "fr": "Éducatrice. Travailler avec les enfants est ma plus grande motivation. Soirées calmes et plaisir de lire.", "es": "Educadora. Trabajar con niños es mi mayor motivación. Noches tranquilas y el placer de leer."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/busra_yildirim_1.jpg'],
  country_code = 'TR', city_id = 'istanbul', city_name = 'Istanbul',
  current_country_code = 'TR', current_city_id = 'istanbul', current_city_name = 'Istanbul',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(),
  daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000034';

-- 5. İrem Öztürk — 22, İstanbul
UPDATE public.profiles SET
  full_name = 'İrem Öztürk',
  date_of_birth = '2004-03-08',
  gender = 'woman',
  orientation = 'straight',
  bio = 'İletişim fakültesi. Kafeler, playlist''ler ve uzun sohbetler. Hayat kısa, gülümse.',
  bio_translations = '{"en": "Communications student. Cafes, playlists and long conversations. Life is short, smile.", "tr": "İletişim fakültesi. Kafeler, playlist''ler ve uzun sohbetler. Hayat kısa, gülümse.", "de": "Kommunikationsstudentin. Cafés, Playlists und lange Gespräche. Das Leben ist kurz, lächle.", "fr": "Étudiante en communication. Cafés, playlists et longues conversations. La vie est courte, souris.", "es": "Estudiante de comunicación. Cafés, playlists y largas conversaciones. La vida es corta, sonríe."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/irem_ozturk_1.jpg'],
  country_code = 'TR', city_id = 'istanbul', city_name = 'Istanbul',
  current_country_code = 'TR', current_city_id = 'istanbul', current_city_name = 'Istanbul',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(),
  daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000035';

-- 6. Melis Şahin — 27, İzmir
UPDATE public.profiles SET
  full_name = 'Melis Şahin',
  date_of_birth = '1999-11-02',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Pilates eğitmeni. Enerjim hep yüksek. Sağlıklı yaşam ama bazen pizza.',
  bio_translations = '{"en": "Pilates instructor. My energy is always high. Healthy living but sometimes pizza.", "tr": "Pilates eğitmeni. Enerjim hep yüksek. Sağlıklı yaşam ama bazen pizza.", "de": "Pilates-Trainerin. Meine Energie ist immer hoch. Gesund leben, aber manchmal Pizza.", "fr": "Professeure de Pilates. Mon énergie est toujours élevée. Vie saine mais parfois pizza.", "es": "Instructora de Pilates. Mi energía siempre está alta. Vida saludable pero a veces pizza."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/melis_sahin_1.jpg'],
  country_code = 'TR', city_id = 'izmir', city_name = 'Izmir',
  current_country_code = 'TR', current_city_id = 'izmir', current_city_name = 'Izmir',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(),
  daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000036';

-- 7. Derin Aksoy — 26, İstanbul
UPDATE public.profiles SET
  full_name = 'Derin Aksoy',
  date_of_birth = '2000-07-25',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Halkla ilişkiler uzmanı. İyi yemek ve iyi şarap hayatın tuzu biberi.',
  bio_translations = '{"en": "PR specialist. Good food and good wine are the spice of life.", "tr": "Halkla ilişkiler uzmanı. İyi yemek ve iyi şarap hayatın tuzu biberi.", "de": "PR-Spezialistin. Gutes Essen und guter Wein sind die Würze des Lebens.", "fr": "Spécialiste en relations publiques. Bonne cuisine et bon vin sont le sel de la vie.", "es": "Especialista en relaciones públicas. Buena comida y buen vino son la sal de la vida."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/derin_aksoy_1.jpg'],
  country_code = 'TR', city_id = 'istanbul', city_name = 'Istanbul',
  current_country_code = 'TR', current_city_id = 'istanbul', current_city_name = 'Istanbul',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(),
  daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000037';

-- 8. Cansu Korkmaz — 28, İstanbul
UPDATE public.profiles SET
  full_name = 'Cansu Korkmaz',
  date_of_birth = '1998-05-14',
  gender = 'woman',
  orientation = 'straight',
  bio = 'İç mimar. Güzel mekânlara karşı zaafım var. Kahve içmeden güne başlamam.',
  bio_translations = '{"en": "Interior designer. I have a weakness for beautiful spaces. Can''t start the day without coffee.", "tr": "İç mimar. Güzel mekânlara karşı zaafım var. Kahve içmeden güne başlamam.", "de": "Innenarchitektin. Ich habe eine Schwäche für schöne Räume. Ohne Kaffee starte ich nicht in den Tag.", "fr": "Architecte d''intérieur. J''ai un faible pour les beaux espaces. Je ne commence pas la journée sans café.", "es": "Diseñadora de interiores. Tengo debilidad por los espacios bonitos. No empiezo el día sin café."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/cansu_korkmaz_1.jpg'],
  country_code = 'TR', city_id = 'istanbul', city_name = 'Istanbul',
  current_country_code = 'TR', current_city_id = 'istanbul', current_city_name = 'Istanbul',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(),
  daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000038';

-- 9. Elif Tuncer — 25, Ankara
UPDATE public.profiles SET
  full_name = 'Elif Tuncer',
  date_of_birth = '2001-12-30',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Grafik tasarımcı. Kafe avcılığında üstayım. Sıcak bir kahve her derdin ilacı.',
  bio_translations = '{"en": "Graphic designer. Expert cafe hunter. A warm coffee is the cure for everything.", "tr": "Grafik tasarımcı. Kafe avcılığında üstayım. Sıcak bir kahve her derdin ilacı.", "de": "Grafikdesignerin. Expertin im Café-Jagen. Ein warmer Kaffee ist die Lösung für alles.", "fr": "Graphiste. Experte en chasse aux cafés. Un café chaud est le remède à tout.", "es": "Diseñadora gráfica. Experta cazadora de cafés. Un café caliente es el remedio para todo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/elif_tuncer_1.jpg'],
  country_code = 'TR', city_id = 'ankara', city_name = 'Ankara',
  current_country_code = 'TR', current_city_id = 'ankara', current_city_name = 'Ankara',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(),
  daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000039';
