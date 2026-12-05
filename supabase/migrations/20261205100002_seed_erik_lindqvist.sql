-- Seed profile: Erik Lindqvist — Stockholm, Sweden (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000050',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'erik.lindqvist.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000050',
  'a0000000-0000-0000-0000-000000000050',
  'erik.lindqvist.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000050', 'email', 'erik.lindqvist.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Erik Lindqvist',
  date_of_birth = '1987-08-15',
  gender = 'man',
  orientation = 'straight',
  bio = 'Running a fintech startup in Stockholm — building things from scratch is what gets me out of bed in the morning. Before this, I spent a decade in management consulting across Europe, which taught me that the best ideas come from the most unexpected conversations. I''m a morning person who starts every day with a run along the waterfront, rain or shine. Weekends are for cooking elaborate meals for friends, exploring the archipelago by boat, or finding the city''s best espresso. I value honesty, ambition, and someone who can laugh at themselves. If you''re curious, driven, and don''t mind a guy who gets way too excited about spreadsheets — I''d love to hear from you.',
  bio_translations = '{"en": "Running a fintech startup in Stockholm — building things from scratch is what gets me out of bed in the morning. Before this, I spent a decade in management consulting across Europe, which taught me that the best ideas come from the most unexpected conversations. I''m a morning person who starts every day with a run along the waterfront, rain or shine. Weekends are for cooking elaborate meals for friends, exploring the archipelago by boat, or finding the city''s best espresso. I value honesty, ambition, and someone who can laugh at themselves. If you''re curious, driven, and don''t mind a guy who gets way too excited about spreadsheets — I''d love to hear from you.", "tr": "Stockholm''de bir fintech girişimi yönetiyorum — sıfırdan bir şeyler inşa etmek beni her sabah yataktan kaldıran şey. Bundan önce on yıl boyunca Avrupa genelinde yönetim danışmanlığı yaptım, bu da bana en iyi fikirlerin en beklenmedik sohbetlerden çıktığını öğretti. Sabah insanıyım, her güne sahil boyunca bir koşuyla başlıyorum — yağmur ya da güneş fark etmez. Hafta sonları arkadaşlara özenli yemekler pişirmek, tekneyle takımadaları keşfetmek ya da şehrin en iyi espressosunu bulmak için. Dürüstlüğe, tutku sahibi olmaya ve kendine gülebilen birine değer veriyorum. Meraklı, kararlı ve elektronik tablolara aşırı heyecanlanan birinden rahatsız olmuyorsan — tanışmak isterim.", "de": "Ich leite ein Fintech-Startup in Stockholm — Dinge von Grund auf aufzubauen ist das, was mich morgens aus dem Bett treibt. Davor war ich zehn Jahre in der Unternehmensberatung quer durch Europa tätig, was mich gelehrt hat, dass die besten Ideen aus den unerwartetsten Gesprächen entstehen. Ich bin ein Morgenmensch und starte jeden Tag mit einem Lauf am Wasser, ob Regen oder Sonnenschein. Wochenenden sind zum aufwendigen Kochen für Freunde, zum Erkunden der Schären per Boot oder zum Finden des besten Espressos der Stadt. Ich schätze Ehrlichkeit, Ambition und jemanden, der über sich selbst lachen kann. Wenn du neugierig und zielstrebig bist und nichts gegen einen Typen hast, der sich viel zu sehr über Tabellen freut — ich würde gerne von dir hören.", "fr": "Je dirige une startup fintech à Stockholm — construire des choses à partir de zéro, c''est ce qui me fait sortir du lit le matin. Avant ça, j''ai passé dix ans en conseil en management à travers l''Europe, ce qui m''a appris que les meilleures idées naissent des conversations les plus inattendues. Je suis du matin et je commence chaque journée par une course le long du front de mer, pluie ou soleil. Les week-ends sont faits pour cuisiner des repas élaborés pour les amis, explorer l''archipel en bateau ou trouver le meilleur espresso de la ville. Je valorise l''honnêteté, l''ambition et quelqu''un qui sait rire de soi-même. Si tu es curieuse, déterminée et que tu supportes un gars qui s''enthousiasme trop pour les tableaux Excel — j''adorerais te connaître.", "es": "Dirijo una startup fintech en Estocolmo — construir cosas desde cero es lo que me saca de la cama cada mañana. Antes de esto, pasé una década en consultoría de gestión por toda Europa, lo que me enseñó que las mejores ideas surgen de las conversaciones más inesperadas. Soy madrugador y empiezo cada día con una carrera por la costa, llueva o haga sol. Los fines de semana son para cocinar comidas elaboradas para amigos, explorar el archipiélago en barco o encontrar el mejor espresso de la ciudad. Valoro la honestidad, la ambición y a alguien que pueda reírse de sí mismo. Si eres curiosa, decidida y no te importa un tipo que se emociona demasiado con las hojas de cálculo — me encantaría saber de ti."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/erik_lindqvist_1.jpg'],
  country_code = 'SE',
  city_id = 'stockholm',
  city_name = 'Stockholm',
  current_country_code = 'SE',
  current_city_id = 'stockholm',
  current_city_name = 'Stockholm',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000050';
