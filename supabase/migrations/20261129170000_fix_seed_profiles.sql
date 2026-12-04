-- Fix seed profiles: auth trigger already created empty profiles,
-- so we need UPDATE instead of INSERT

UPDATE public.profiles SET
  full_name = 'Elif Yilmaz', date_of_birth = '1996-03-15', gender = 'woman', orientation = 'straight',
  bio = 'Architecture student who loves sketching old Istanbul streets. Weekend hiker, coffee addict.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=1', 'https://i.pravatar.cc/400?img=25', 'https://i.pravatar.cc/400?img=32'],
  country_code = 'TR', city_id = 'kadikoy', city_name = 'Kadikoy',
  current_country_code = 'TR', current_city_id = 'kadikoy', current_city_name = 'Kadikoy',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000001';

UPDATE public.profiles SET
  full_name = 'Mehmet Kaya', date_of_birth = '1994-07-22', gender = 'man', orientation = 'straight',
  bio = 'Software engineer by day, amateur DJ by night. Looking for someone to explore the city with.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=11', 'https://i.pravatar.cc/400?img=12', 'https://i.pravatar.cc/400?img=14'],
  country_code = 'TR', city_id = 'besiktas', city_name = 'Besiktas',
  current_country_code = 'TR', current_city_id = 'besiktas', current_city_name = 'Besiktas',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000002';

UPDATE public.profiles SET
  full_name = 'Zeynep Demir', date_of_birth = '1998-11-05', gender = 'woman', orientation = 'bisexual',
  bio = 'Graphic designer with a passion for typography. Cat mom. Vinyl collector.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=5', 'https://i.pravatar.cc/400?img=9', 'https://i.pravatar.cc/400?img=20'],
  country_code = 'TR', city_id = 'sisli', city_name = 'Sisli',
  current_country_code = 'TR', current_city_id = 'sisli', current_city_name = 'Sisli',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000003';

UPDATE public.profiles SET
  full_name = 'Anna Schmidt', date_of_birth = '1995-01-28', gender = 'woman', orientation = 'straight',
  bio = 'Museum curator who spends weekends at flea markets. Love a good debate over dinner.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=16', 'https://i.pravatar.cc/400?img=23', 'https://i.pravatar.cc/400?img=29'],
  country_code = 'DE', city_id = 'berlin', city_name = 'Berlin',
  current_country_code = 'DE', current_city_id = 'berlin', current_city_name = 'Berlin',
  interface_language = 'de', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000004';

UPDATE public.profiles SET
  full_name = 'Luca Mueller', date_of_birth = '1992-09-10', gender = 'man', orientation = 'gay',
  bio = 'Photographer and trail runner. I cook Italian food better than most Italians.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=52', 'https://i.pravatar.cc/400?img=53', 'https://i.pravatar.cc/400?img=57'],
  country_code = 'DE', city_id = 'munich', city_name = 'Munich',
  current_country_code = 'DE', current_city_id = 'munich', current_city_name = 'Munich',
  interface_language = 'de', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000005';

UPDATE public.profiles SET
  full_name = 'Ayse Celik', date_of_birth = '1997-04-18', gender = 'woman', orientation = 'pansexual',
  bio = 'PhD student in marine biology. Scuba diver, bookworm, and very bad at cooking.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=21', 'https://i.pravatar.cc/400?img=24', 'https://i.pravatar.cc/400?img=38'],
  country_code = 'TR', city_id = 'kadikoy', city_name = 'Kadikoy',
  current_country_code = 'TR', current_city_id = 'kadikoy', current_city_name = 'Kadikoy',
  interface_language = 'en', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000006';

UPDATE public.profiles SET
  full_name = 'Sophie Martin', date_of_birth = '1993-06-30', gender = 'woman', orientation = 'straight',
  bio = 'Pastry chef at a small bakery in Le Marais. Wine enthusiast.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=26', 'https://i.pravatar.cc/400?img=31', 'https://i.pravatar.cc/400?img=39'],
  country_code = 'FR', city_id = 'paris', city_name = 'Paris',
  current_country_code = 'FR', current_city_id = 'paris', current_city_name = 'Paris',
  interface_language = 'fr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000007';

UPDATE public.profiles SET
  full_name = 'Emre Aksoy', date_of_birth = '1990-12-03', gender = 'man', orientation = 'straight',
  bio = 'Journalist covering arts and culture. Weekend sailor on the Bosphorus.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=51', 'https://i.pravatar.cc/400?img=56', 'https://i.pravatar.cc/400?img=59'],
  country_code = 'TR', city_id = 'besiktas', city_name = 'Besiktas',
  current_country_code = 'TR', current_city_id = 'besiktas', current_city_name = 'Besiktas',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000008';

UPDATE public.profiles SET
  full_name = 'Clara Weber', date_of_birth = '1999-02-14', gender = 'non_binary', orientation = 'queer',
  bio = 'Tattoo artist and illustrator in Kreuzberg. Plant parent to 47 succulents.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=36', 'https://i.pravatar.cc/400?img=41', 'https://i.pravatar.cc/400?img=44'],
  country_code = 'DE', city_id = 'berlin', city_name = 'Berlin',
  current_country_code = 'DE', current_city_id = 'berlin', current_city_name = 'Berlin',
  interface_language = 'en', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000009';

UPDATE public.profiles SET
  full_name = 'Carlos Garcia', date_of_birth = '1991-08-25', gender = 'man', orientation = 'bisexual',
  bio = 'Architect working on sustainable housing. Weekend surfer, weekday nerd.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=50', 'https://i.pravatar.cc/400?img=54', 'https://i.pravatar.cc/400?img=60'],
  country_code = 'ES', city_id = 'barcelona', city_name = 'Barcelona',
  current_country_code = 'ES', current_city_id = 'barcelona', current_city_name = 'Barcelona',
  interface_language = 'es', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000010';

UPDATE public.profiles SET
  full_name = 'Defne Ozturk', date_of_birth = '1996-10-09', gender = 'woman', orientation = 'straight',
  bio = 'Fashion buyer by day, yoga instructor by evening.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=10', 'https://i.pravatar.cc/400?img=19', 'https://i.pravatar.cc/400?img=34'],
  country_code = 'TR', city_id = 'sisli', city_name = 'Sisli',
  current_country_code = 'TR', current_city_id = 'sisli', current_city_name = 'Sisli',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000011';

UPDATE public.profiles SET
  full_name = 'Nina Hoffmann', date_of_birth = '1994-05-20', gender = 'woman', orientation = 'lesbian',
  bio = 'Veterinarian with two rescue dogs. Hiking the Alps on weekends.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=27', 'https://i.pravatar.cc/400?img=35', 'https://i.pravatar.cc/400?img=43'],
  country_code = 'DE', city_id = 'munich', city_name = 'Munich',
  current_country_code = 'DE', current_city_id = 'munich', current_city_name = 'Munich',
  interface_language = 'de', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000012';

UPDATE public.profiles SET
  full_name = 'Can Erdogan', date_of_birth = '1993-01-12', gender = 'man', orientation = 'straight',
  bio = 'Music producer and vinyl collector. I know every record shop in Kadikoy.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=55', 'https://i.pravatar.cc/400?img=58', 'https://i.pravatar.cc/400?img=61'],
  country_code = 'TR', city_id = 'kadikoy', city_name = 'Kadikoy',
  current_country_code = 'TR', current_city_id = 'kadikoy', current_city_name = 'Kadikoy',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000013';

UPDATE public.profiles SET
  full_name = 'Isabelle Dubois', date_of_birth = '1988-07-07', gender = 'woman', orientation = 'demisexual',
  bio = 'Documentary filmmaker exploring migration stories. Fluent in 4 languages.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=28', 'https://i.pravatar.cc/400?img=33', 'https://i.pravatar.cc/400?img=47'],
  country_code = 'FR', city_id = 'paris', city_name = 'Paris',
  current_country_code = 'FR', current_city_id = 'paris', current_city_name = 'Paris',
  interface_language = 'fr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000014';

UPDATE public.profiles SET
  full_name = 'Selin Arslan', date_of_birth = '1997-09-28', gender = 'woman', orientation = 'straight',
  bio = 'UX designer at a fintech startup. Obsessed with ceramics and sourdough.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=2', 'https://i.pravatar.cc/400?img=22', 'https://i.pravatar.cc/400?img=37'],
  country_code = 'TR', city_id = 'besiktas', city_name = 'Besiktas',
  current_country_code = 'TR', current_city_id = 'besiktas', current_city_name = 'Besiktas',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000015';

UPDATE public.profiles SET
  full_name = 'Max Becker', date_of_birth = '1992-03-04', gender = 'man', orientation = 'heteroflexible',
  bio = 'Startup founder building climate tech. Rock climbing, board games, craft beer.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=62', 'https://i.pravatar.cc/400?img=63', 'https://i.pravatar.cc/400?img=64'],
  country_code = 'DE', city_id = 'berlin', city_name = 'Berlin',
  current_country_code = 'DE', current_city_id = 'berlin', current_city_name = 'Berlin',
  interface_language = 'en', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000016';

UPDATE public.profiles SET
  full_name = 'Deniz Sahin', date_of_birth = '1995-12-19', gender = 'genderfluid', orientation = 'pansexual',
  bio = 'Theatre actor and voice-over artist. I collect weird socks and obscure films.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=46', 'https://i.pravatar.cc/400?img=48', 'https://i.pravatar.cc/400?img=49'],
  country_code = 'TR', city_id = 'kadikoy', city_name = 'Kadikoy',
  current_country_code = 'TR', current_city_id = 'kadikoy', current_city_name = 'Kadikoy',
  interface_language = 'en', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000017';

UPDATE public.profiles SET
  full_name = 'Laura Fernandez', date_of_birth = '1996-06-11', gender = 'woman', orientation = 'straight',
  bio = 'Marine biologist studying Mediterranean coral. Salsa dancer, sunset chaser.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=3', 'https://i.pravatar.cc/400?img=30', 'https://i.pravatar.cc/400?img=40'],
  country_code = 'ES', city_id = 'barcelona', city_name = 'Barcelona',
  current_country_code = 'ES', current_city_id = 'barcelona', current_city_name = 'Barcelona',
  interface_language = 'es', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000018';

UPDATE public.profiles SET
  full_name = 'Beren Koc', date_of_birth = '2000-08-02', gender = 'woman', orientation = 'bicurious',
  bio = 'Medical student surviving on coffee and optimism. I paint watercolors to stay sane.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=4', 'https://i.pravatar.cc/400?img=17', 'https://i.pravatar.cc/400?img=42'],
  country_code = 'TR', city_id = 'sisli', city_name = 'Sisli',
  current_country_code = 'TR', current_city_id = 'sisli', current_city_name = 'Sisli',
  interface_language = 'tr', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000019';

UPDATE public.profiles SET
  full_name = 'Felix Richter', date_of_birth = '1991-04-15', gender = 'man', orientation = 'straight',
  bio = 'Data scientist who brews his own beer. Cycling across Europe one country at a time.',
  photo_urls = ARRAY['https://i.pravatar.cc/400?img=65', 'https://i.pravatar.cc/400?img=66', 'https://i.pravatar.cc/400?img=67'],
  country_code = 'DE', city_id = 'munich', city_name = 'Munich',
  current_country_code = 'DE', current_city_id = 'munich', current_city_name = 'Munich',
  interface_language = 'de', is_active = true, is_onboarded = true, age_verified = true,
  eula_accepted_at = NOW(), privacy_consent_at = NOW(), daily_requests_sent = 0, daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000020';
