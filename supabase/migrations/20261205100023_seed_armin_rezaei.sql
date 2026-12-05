-- Seed profile: Armin Rezaei — Dubai, UAE / from Tehran, Iran (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000071',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'armin.rezaei.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000071',
  'a0000000-0000-0000-0000-000000000071',
  'armin.rezaei.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000071', 'email', 'armin.rezaei.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Armin Rezaei',
  date_of_birth = '2002-06-14',
  gender = 'man',
  orientation = 'straight',
  bio = 'I moved to Dubai from Tehran about two years ago to work as a freelance graphic designer. Back home I studied visual communication and always knew I wanted to build a career somewhere with more creative freedom and international clients. Dubai gave me exactly that — I work with startups, cafés, and small brands on their branding and social media visuals, mostly from my laptop at coffee shops around Business Bay and JLT. When I''m not designing I''m usually exploring the city, taking street photos, or hunting for the best Persian food outside of Iran. I also play football with a group of friends every Friday morning and I''m trying to learn Arabic, though it''s going slowly. I''m looking for someone easygoing and curious about the world — someone who doesn''t take themselves too seriously and appreciates good conversation over good food.',
  bio_translations = '{"en": "I moved to Dubai from Tehran about two years ago to work as a freelance graphic designer. Back home I studied visual communication and always knew I wanted to build a career somewhere with more creative freedom and international clients. Dubai gave me exactly that — I work with startups, cafés, and small brands on their branding and social media visuals, mostly from my laptop at coffee shops around Business Bay and JLT. When I''m not designing I''m usually exploring the city, taking street photos, or hunting for the best Persian food outside of Iran. I also play football with a group of friends every Friday morning and I''m trying to learn Arabic, though it''s going slowly. I''m looking for someone easygoing and curious about the world — someone who doesn''t take themselves too seriously and appreciates good conversation over good food.", "tr": "Yaklaşık iki yıl önce Tahran''dan Dubai''ye freelance grafik tasarımcı olarak çalışmak için taşındım. İran''da görsel iletişim okudum ve her zaman daha fazla yaratıcı özgürlük ve uluslararası müşterilerin olduğu bir yerde kariyer yapmak istediğimi biliyordum. Dubai bana tam olarak bunu verdi — startup''lar, kafeler ve küçük markalarla marka kimliği ve sosyal medya görselleri üzerine çalışıyorum, çoğunlukla Business Bay ve JLT civarındaki kafelerde laptopumdan. Tasarım yapmadığım zamanlarda genellikle şehri keşfediyorum, sokak fotoğrafları çekiyorum ya da İran dışındaki en iyi Fars yemeklerini arıyorum. Ayrıca her cuma sabahı bir arkadaş grubuyla futbol oynuyorum ve Arapça öğrenmeye çalışıyorum, ama yavaş ilerliyor. Rahat ve dünyaya meraklı birini arıyorum — kendini çok ciddiye almayan ve güzel yemek eşliğinde güzel bir sohbetin kıymetini bilen birini.", "de": "Ich bin vor etwa zwei Jahren von Teheran nach Dubai gezogen, um als freiberuflicher Grafikdesigner zu arbeiten. Zu Hause habe ich visuelle Kommunikation studiert und wusste immer, dass ich irgendwo eine Karriere aufbauen wollte, wo es mehr kreative Freiheit und internationale Kunden gibt. Dubai hat mir genau das gegeben — ich arbeite mit Startups, Cafés und kleinen Marken an ihrem Branding und Social-Media-Visuals, meistens von meinem Laptop in Coffeeshops rund um Business Bay und JLT. Wenn ich nicht designe, erkunde ich meistens die Stadt, mache Straßenfotos oder suche nach dem besten persischen Essen außerhalb des Iran. Ich spiele auch jeden Freitagmorgen mit Freunden Fußball und versuche Arabisch zu lernen, obwohl es langsam geht. Ich suche jemanden Lockeres und Weltoffenes — jemanden, der sich selbst nicht zu ernst nimmt und gute Gespräche bei gutem Essen zu schätzen weiß.", "fr": "J''ai déménagé de Téhéran à Dubaï il y a environ deux ans pour travailler comme graphiste freelance. Chez moi j''ai étudié la communication visuelle et j''ai toujours su que je voulais construire une carrière quelque part avec plus de liberté créative et des clients internationaux. Dubaï m''a donné exactement ça — je travaille avec des startups, des cafés et des petites marques sur leur identité visuelle et leurs visuels pour les réseaux sociaux, surtout depuis mon portable dans les cafés autour de Business Bay et JLT. Quand je ne suis pas en train de designer, j''explore la ville, je prends des photos de rue ou je cherche la meilleure cuisine persane en dehors de l''Iran. Je joue aussi au foot avec un groupe d''amis tous les vendredis matin et j''essaie d''apprendre l''arabe, même si ça avance lentement. Je cherche quelqu''un de décontracté et curieux du monde — quelqu''un qui ne se prend pas trop au sérieux et qui apprécie une bonne conversation autour d''un bon repas.", "es": "Me mudé de Teherán a Dubái hace unos dos años para trabajar como diseñador gráfico freelance. En casa estudié comunicación visual y siempre supe que quería construir una carrera en algún lugar con más libertad creativa y clientes internacionales. Dubái me dio exactamente eso — trabajo con startups, cafeterías y marcas pequeñas en su branding y visuales para redes sociales, mayormente desde mi portátil en cafeterías por Business Bay y JLT. Cuando no estoy diseñando suelo explorar la ciudad, tomar fotos callejeras o buscar la mejor comida persa fuera de Irán. También juego fútbol con un grupo de amigos todos los viernes por la mañana y estoy intentando aprender árabe, aunque va lento. Busco a alguien relajado y curioso del mundo — alguien que no se tome demasiado en serio y aprecie una buena conversación con buena comida."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/armin_rezaei_1.jpg'],
  country_code = 'IR',
  city_id = 'tehran',
  city_name = 'Tehran',
  current_country_code = 'AE',
  current_city_id = 'dubai',
  current_city_name = 'Dubai',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000071';
