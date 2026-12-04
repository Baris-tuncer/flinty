-- Seed 20 fake profiles for testing
-- First create auth.users entries, then insert profiles

DO $$
DECLARE
  users UUID[] := ARRAY[
    'a0000000-0000-0000-0000-000000000001'::UUID,
    'a0000000-0000-0000-0000-000000000002'::UUID,
    'a0000000-0000-0000-0000-000000000003'::UUID,
    'a0000000-0000-0000-0000-000000000004'::UUID,
    'a0000000-0000-0000-0000-000000000005'::UUID,
    'a0000000-0000-0000-0000-000000000006'::UUID,
    'a0000000-0000-0000-0000-000000000007'::UUID,
    'a0000000-0000-0000-0000-000000000008'::UUID,
    'a0000000-0000-0000-0000-000000000009'::UUID,
    'a0000000-0000-0000-0000-000000000010'::UUID,
    'a0000000-0000-0000-0000-000000000011'::UUID,
    'a0000000-0000-0000-0000-000000000012'::UUID,
    'a0000000-0000-0000-0000-000000000013'::UUID,
    'a0000000-0000-0000-0000-000000000014'::UUID,
    'a0000000-0000-0000-0000-000000000015'::UUID,
    'a0000000-0000-0000-0000-000000000016'::UUID,
    'a0000000-0000-0000-0000-000000000017'::UUID,
    'a0000000-0000-0000-0000-000000000018'::UUID,
    'a0000000-0000-0000-0000-000000000019'::UUID,
    'a0000000-0000-0000-0000-000000000020'::UUID
  ];
  emails TEXT[] := ARRAY[
    'elif.yilmaz.test@flinty.app',
    'mehmet.kaya.test@flinty.app',
    'zeynep.demir.test@flinty.app',
    'anna.schmidt.test@flinty.app',
    'luca.mueller.test@flinty.app',
    'ayse.celik.test@flinty.app',
    'sophie.martin.test@flinty.app',
    'emre.aksoy.test@flinty.app',
    'clara.weber.test@flinty.app',
    'carlos.garcia.test@flinty.app',
    'defne.ozturk.test@flinty.app',
    'nina.hoffmann.test@flinty.app',
    'can.erdogan.test@flinty.app',
    'isabelle.dubois.test@flinty.app',
    'selin.arslan.test@flinty.app',
    'max.becker.test@flinty.app',
    'deniz.sahin.test@flinty.app',
    'laura.fernandez.test@flinty.app',
    'beren.koc.test@flinty.app',
    'felix.richter.test@flinty.app'
  ];
  i INT;
BEGIN
  FOR i IN 1..20 LOOP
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
    )
    ON CONFLICT (id) DO NOTHING;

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
    )
    ON CONFLICT DO NOTHING;
  END LOOP;
END $$;

-- 1. Elif Yilmaz - Istanbul / Kadikoy
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000001',
  'elif.yilmaz.test@flinty.app',
  'Elif Yilmaz', '1996-03-15', 'woman', 'straight',
  'Architecture student who loves sketching old Istanbul streets. Weekend hiker, coffee addict.',
  ARRAY['https://i.pravatar.cc/400?img=1', 'https://i.pravatar.cc/400?img=25', 'https://i.pravatar.cc/400?img=32'],
  'TR', 'kadikoy', 'Kadikoy', 'TR', 'kadikoy', 'Kadikoy',
  'tr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 2. Mehmet Kaya - Istanbul / Besiktas
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000002',
  'mehmet.kaya.test@flinty.app',
  'Mehmet Kaya', '1994-07-22', 'man', 'straight',
  'Software engineer by day, amateur DJ by night. Looking for someone to explore the city with.',
  ARRAY['https://i.pravatar.cc/400?img=11', 'https://i.pravatar.cc/400?img=12', 'https://i.pravatar.cc/400?img=14'],
  'TR', 'besiktas', 'Besiktas', 'TR', 'besiktas', 'Besiktas',
  'tr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 3. Zeynep Demir - Istanbul / Sisli
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000003',
  'zeynep.demir.test@flinty.app',
  'Zeynep Demir', '1998-11-05', 'woman', 'bisexual',
  'Graphic designer with a passion for typography. Cat mom. Vinyl collector.',
  ARRAY['https://i.pravatar.cc/400?img=5', 'https://i.pravatar.cc/400?img=9', 'https://i.pravatar.cc/400?img=20'],
  'TR', 'sisli', 'Sisli', 'TR', 'sisli', 'Sisli',
  'tr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 4. Anna Schmidt - Berlin
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000004',
  'anna.schmidt.test@flinty.app',
  'Anna Schmidt', '1995-01-28', 'woman', 'straight',
  'Museum curator who spends weekends at flea markets. Love a good debate over dinner.',
  ARRAY['https://i.pravatar.cc/400?img=16', 'https://i.pravatar.cc/400?img=23', 'https://i.pravatar.cc/400?img=29'],
  'DE', 'berlin', 'Berlin', 'DE', 'berlin', 'Berlin',
  'de', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 5. Luca Mueller - Munich
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000005',
  'luca.mueller.test@flinty.app',
  'Luca Mueller', '1992-09-10', 'man', 'gay',
  'Photographer and trail runner. I cook Italian food better than most Italians.',
  ARRAY['https://i.pravatar.cc/400?img=52', 'https://i.pravatar.cc/400?img=53', 'https://i.pravatar.cc/400?img=57'],
  'DE', 'munich', 'Munich', 'DE', 'munich', 'Munich',
  'de', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 6. Ayse Celik - Istanbul / Kadikoy
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000006',
  'ayse.celik.test@flinty.app',
  'Ayse Celik', '1997-04-18', 'woman', 'pansexual',
  'PhD student in marine biology. Scuba diver, bookworm, and very bad at cooking.',
  ARRAY['https://i.pravatar.cc/400?img=21', 'https://i.pravatar.cc/400?img=24', 'https://i.pravatar.cc/400?img=38'],
  'TR', 'kadikoy', 'Kadikoy', 'TR', 'kadikoy', 'Kadikoy',
  'en', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 7. Sophie Martin - Paris
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000007',
  'sophie.martin.test@flinty.app',
  'Sophie Martin', '1993-06-30', 'woman', 'straight',
  'Pastry chef at a small bakery in Le Marais. Wine enthusiast.',
  ARRAY['https://i.pravatar.cc/400?img=26', 'https://i.pravatar.cc/400?img=31', 'https://i.pravatar.cc/400?img=39'],
  'FR', 'paris', 'Paris', 'FR', 'paris', 'Paris',
  'fr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 8. Emre Aksoy - Istanbul / Besiktas
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000008',
  'emre.aksoy.test@flinty.app',
  'Emre Aksoy', '1990-12-03', 'man', 'straight',
  'Journalist covering arts and culture. Weekend sailor on the Bosphorus.',
  ARRAY['https://i.pravatar.cc/400?img=51', 'https://i.pravatar.cc/400?img=56', 'https://i.pravatar.cc/400?img=59'],
  'TR', 'besiktas', 'Besiktas', 'TR', 'besiktas', 'Besiktas',
  'tr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 9. Clara Weber - Berlin
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000009',
  'clara.weber.test@flinty.app',
  'Clara Weber', '1999-02-14', 'non_binary', 'queer',
  'Tattoo artist and illustrator in Kreuzberg. Plant parent to 47 succulents. They/them.',
  ARRAY['https://i.pravatar.cc/400?img=36', 'https://i.pravatar.cc/400?img=41', 'https://i.pravatar.cc/400?img=44'],
  'DE', 'berlin', 'Berlin', 'DE', 'berlin', 'Berlin',
  'en', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 10. Carlos Garcia - Barcelona
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000010',
  'carlos.garcia.test@flinty.app',
  'Carlos Garcia', '1991-08-25', 'man', 'bisexual',
  'Architect working on sustainable housing. Weekend surfer, weekday nerd.',
  ARRAY['https://i.pravatar.cc/400?img=50', 'https://i.pravatar.cc/400?img=54', 'https://i.pravatar.cc/400?img=60'],
  'ES', 'barcelona', 'Barcelona', 'ES', 'barcelona', 'Barcelona',
  'es', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 11. Defne Ozturk - Istanbul / Sisli
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000011',
  'defne.ozturk.test@flinty.app',
  'Defne Ozturk', '1996-10-09', 'woman', 'straight',
  'Fashion buyer by day, yoga instructor by evening. Looking for someone who can keep up.',
  ARRAY['https://i.pravatar.cc/400?img=10', 'https://i.pravatar.cc/400?img=19', 'https://i.pravatar.cc/400?img=34'],
  'TR', 'sisli', 'Sisli', 'TR', 'sisli', 'Sisli',
  'tr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 12. Nina Hoffmann - Munich
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000012',
  'nina.hoffmann.test@flinty.app',
  'Nina Hoffmann', '1994-05-20', 'woman', 'lesbian',
  'Veterinarian with two rescue dogs. Hiking the Alps on weekends.',
  ARRAY['https://i.pravatar.cc/400?img=27', 'https://i.pravatar.cc/400?img=35', 'https://i.pravatar.cc/400?img=43'],
  'DE', 'munich', 'Munich', 'DE', 'munich', 'Munich',
  'de', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 13. Can Erdogan - Istanbul / Kadikoy
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000013',
  'can.erdogan.test@flinty.app',
  'Can Erdogan', '1993-01-12', 'man', 'straight',
  'Music producer and vinyl collector. I know every record shop in Kadikoy.',
  ARRAY['https://i.pravatar.cc/400?img=55', 'https://i.pravatar.cc/400?img=58', 'https://i.pravatar.cc/400?img=61'],
  'TR', 'kadikoy', 'Kadikoy', 'TR', 'kadikoy', 'Kadikoy',
  'tr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 14. Isabelle Dubois - Paris
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000014',
  'isabelle.dubois.test@flinty.app',
  'Isabelle Dubois', '1988-07-07', 'woman', 'demisexual',
  'Documentary filmmaker exploring migration stories. Fluent in 4 languages.',
  ARRAY['https://i.pravatar.cc/400?img=28', 'https://i.pravatar.cc/400?img=33', 'https://i.pravatar.cc/400?img=47'],
  'FR', 'paris', 'Paris', 'FR', 'paris', 'Paris',
  'fr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 15. Selin Arslan - Istanbul / Besiktas
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000015',
  'selin.arslan.test@flinty.app',
  'Selin Arslan', '1997-09-28', 'woman', 'straight',
  'UX designer at a fintech startup. Obsessed with ceramics and sourdough.',
  ARRAY['https://i.pravatar.cc/400?img=2', 'https://i.pravatar.cc/400?img=22', 'https://i.pravatar.cc/400?img=37'],
  'TR', 'besiktas', 'Besiktas', 'TR', 'besiktas', 'Besiktas',
  'tr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 16. Max Becker - Berlin
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000016',
  'max.becker.test@flinty.app',
  'Max Becker', '1992-03-04', 'man', 'heteroflexible',
  'Startup founder building climate tech. Rock climbing, board games, craft beer.',
  ARRAY['https://i.pravatar.cc/400?img=62', 'https://i.pravatar.cc/400?img=63', 'https://i.pravatar.cc/400?img=64'],
  'DE', 'berlin', 'Berlin', 'DE', 'berlin', 'Berlin',
  'en', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 17. Deniz Sahin - Istanbul / Kadikoy
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000017',
  'deniz.sahin.test@flinty.app',
  'Deniz Sahin', '1995-12-19', 'genderfluid', 'pansexual',
  'Theatre actor and voice-over artist. I collect weird socks and obscure films.',
  ARRAY['https://i.pravatar.cc/400?img=46', 'https://i.pravatar.cc/400?img=48', 'https://i.pravatar.cc/400?img=49'],
  'TR', 'kadikoy', 'Kadikoy', 'TR', 'kadikoy', 'Kadikoy',
  'en', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 18. Laura Fernandez - Barcelona
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000018',
  'laura.fernandez.test@flinty.app',
  'Laura Fernandez', '1996-06-11', 'woman', 'straight',
  'Marine biologist studying Mediterranean coral. Salsa dancer, sunset chaser.',
  ARRAY['https://i.pravatar.cc/400?img=3', 'https://i.pravatar.cc/400?img=30', 'https://i.pravatar.cc/400?img=40'],
  'ES', 'barcelona', 'Barcelona', 'ES', 'barcelona', 'Barcelona',
  'es', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 19. Beren Koc - Istanbul / Sisli
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000019',
  'beren.koc.test@flinty.app',
  'Beren Koc', '2000-08-02', 'woman', 'bicurious',
  'Medical student surviving on coffee and optimism. I paint watercolors to stay sane.',
  ARRAY['https://i.pravatar.cc/400?img=4', 'https://i.pravatar.cc/400?img=17', 'https://i.pravatar.cc/400?img=42'],
  'TR', 'sisli', 'Sisli', 'TR', 'sisli', 'Sisli',
  'tr', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;

-- 20. Felix Richter - Munich
INSERT INTO public.profiles (
  id, email, full_name, date_of_birth, gender, orientation, bio,
  photo_urls, country_code, city_id, city_name,
  current_country_code, current_city_id, current_city_name,
  interface_language, is_active, is_onboarded, age_verified,
  eula_accepted_at, privacy_consent_at,
  daily_requests_sent, daily_requests_reset_at
) VALUES (
  'a0000000-0000-0000-0000-000000000020',
  'felix.richter.test@flinty.app',
  'Felix Richter', '1991-04-15', 'man', 'straight',
  'Data scientist who brews his own beer. Cycling across Europe one country at a time.',
  ARRAY['https://i.pravatar.cc/400?img=65', 'https://i.pravatar.cc/400?img=66', 'https://i.pravatar.cc/400?img=67'],
  'DE', 'munich', 'Munich', 'DE', 'munich', 'Munich',
  'de', TRUE, TRUE, TRUE, NOW(), NOW(), 0, CURRENT_DATE
) ON CONFLICT (id) DO NOTHING;
