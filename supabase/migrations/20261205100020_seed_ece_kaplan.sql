-- Seed profile: Ece Kaplan — Lyon, France / from Ankara, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000068',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'ece.kaplan.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000068',
  'a0000000-0000-0000-0000-000000000068',
  'ece.kaplan.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000068', 'email', 'ece.kaplan.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Ece Kaplan',
  date_of_birth = '2005-08-22',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Ankara''da uluslararası ilişkiler okuyorum ve şu an Erasmus ile Lyon''dayım — hayatımda ilk kez tamamen kendi başıma yaşıyorum ve bu his inanılmaz. Fransa''ya geleli birkaç ay oldu ama çoktan favori boulangerie''mi, en güzel nehir kıyısı yürüyüş rotamı ve en ucuz öğrenci barını buldum. Fotoğraf çekmeyi seviyorum, her yere kameramla gidiyorum ve Lyon''un sokaklarını belgelemeye çalışıyorum. Türk kahvesi özlemimi Türk marketten aldığım cezveyle gideriyorum ama croissant''a da alıştım açıkçası. Yeni insanlarla tanışmaya, farklı bakış açıları keşfetmeye ve bu Erasmus macerasından en güzel anıları biriktirmeye açığım.',
  bio_translations = '{"en": "I study international relations in Ankara and I''m currently on Erasmus in Lyon — it''s the first time in my life I''m living completely on my own and the feeling is incredible. I''ve only been in France for a few months but I''ve already found my favorite boulangerie, the best riverside walking route, and the cheapest student bar. I love photography, I take my camera everywhere, and I''m trying to document the streets of Lyon. I cure my Turkish coffee cravings with a cezve from the Turkish market, but I''ve honestly gotten used to croissants too. I''m open to meeting new people, discovering different perspectives, and collecting the best memories from this Erasmus adventure.", "tr": "Ankara''da uluslararası ilişkiler okuyorum ve şu an Erasmus ile Lyon''dayım — hayatımda ilk kez tamamen kendi başıma yaşıyorum ve bu his inanılmaz. Fransa''ya geleli birkaç ay oldu ama çoktan favori boulangerie''mi, en güzel nehir kıyısı yürüyüş rotamı ve en ucuz öğrenci barını buldum. Fotoğraf çekmeyi seviyorum, her yere kameramla gidiyorum ve Lyon''un sokaklarını belgelemeye çalışıyorum. Türk kahvesi özlemimi Türk marketten aldığım cezveyle gideriyorum ama croissant''a da alıştım açıkçası. Yeni insanlarla tanışmaya, farklı bakış açıları keşfetmeye ve bu Erasmus macerasından en güzel anıları biriktirmeye açığım.", "de": "Ich studiere Internationale Beziehungen in Ankara und bin gerade mit Erasmus in Lyon — zum ersten Mal in meinem Leben lebe ich komplett allein und das Gefühl ist unglaublich. Ich bin erst seit ein paar Monaten in Frankreich, aber ich habe schon meine Lieblings-Boulangerie gefunden, die schönste Spazierroute am Fluss und die günstigste Studentenbar. Ich liebe Fotografie, nehme meine Kamera überallhin mit und versuche die Straßen von Lyon zu dokumentieren. Mein Heimweh nach türkischem Kaffee stille ich mit einer Cezve vom türkischen Laden, aber ehrlich gesagt habe ich mich auch an Croissants gewöhnt. Ich bin offen dafür, neue Menschen kennenzulernen, andere Perspektiven zu entdecken und die schönsten Erinnerungen aus diesem Erasmus-Abenteuer mitzunehmen.", "fr": "J''étudie les relations internationales à Ankara et je suis actuellement en Erasmus à Lyon — c''est la première fois de ma vie que je vis complètement seule et c''est un sentiment incroyable. Je ne suis en France que depuis quelques mois mais j''ai déjà trouvé ma boulangerie préférée, le plus beau parcours au bord du fleuve et le bar étudiant le moins cher. J''adore la photographie, j''emmène mon appareil partout et j''essaie de documenter les rues de Lyon. Je comble mon manque de café turc avec un cezve acheté à l''épicerie turque, mais honnêtement je me suis aussi habituée aux croissants. Je suis ouverte à rencontrer de nouvelles personnes, découvrir d''autres perspectives et collecter les plus beaux souvenirs de cette aventure Erasmus.", "es": "Estudio relaciones internacionales en Ankara y actualmente estoy de Erasmus en Lyon — es la primera vez en mi vida que vivo completamente sola y la sensación es increíble. Solo llevo unos meses en Francia pero ya encontré mi boulangerie favorita, la mejor ruta para caminar junto al río y el bar de estudiantes más barato. Me encanta la fotografía, llevo mi cámara a todos lados e intento documentar las calles de Lyon. Curo mi nostalgia del café turco con un cezve del mercado turco, pero sinceramente también me he acostumbrado a los croissants. Estoy abierta a conocer gente nueva, descubrir diferentes perspectivas y coleccionar los mejores recuerdos de esta aventura Erasmus."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/ece_kaplan_1.jpg'],
  country_code = 'TR',
  city_id = 'ankara',
  city_name = 'Ankara',
  current_country_code = 'FR',
  current_city_id = 'lyon',
  current_city_name = 'Lyon',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000068';
