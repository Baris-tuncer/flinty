-- Seed profile: Parisa Mohammadi — Dubai, UAE / from Isfahan, Iran (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000073',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'parisa.mohammadi.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000073',
  'a0000000-0000-0000-0000-000000000073',
  'parisa.mohammadi.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000073', 'email', 'parisa.mohammadi.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Parisa Mohammadi',
  date_of_birth = '1997-04-10',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I''m a fashion designer based in Dubai, originally from Isfahan. I studied textile design back home and always dreamed of working in a city where fashion and business come together — Dubai turned out to be the perfect place for that. I run a small atelier in Al Quoz where I design modest fashion collections that blend Persian aesthetics with contemporary silhouettes. My days are a mix of sketching, sourcing fabrics from local souks, and meeting clients who want something unique for special occasions. Outside of work I''m obsessed with interior design, I spend hours browsing vintage shops for statement pieces, and I love hosting dinner parties where I cook Persian dishes like ghormeh sabzi and tahdig for my friends. I''m looking for someone cultured and ambitious who appreciates art and beauty in everyday life — someone who has their own passions and understands that building something from scratch takes dedication.',
  bio_translations = '{"en": "I''m a fashion designer based in Dubai, originally from Isfahan. I studied textile design back home and always dreamed of working in a city where fashion and business come together — Dubai turned out to be the perfect place for that. I run a small atelier in Al Quoz where I design modest fashion collections that blend Persian aesthetics with contemporary silhouettes. My days are a mix of sketching, sourcing fabrics from local souks, and meeting clients who want something unique for special occasions. Outside of work I''m obsessed with interior design, I spend hours browsing vintage shops for statement pieces, and I love hosting dinner parties where I cook Persian dishes like ghormeh sabzi and tahdig for my friends. I''m looking for someone cultured and ambitious who appreciates art and beauty in everyday life — someone who has their own passions and understands that building something from scratch takes dedication.", "tr": "Dubai''de yaşayan, aslen İsfahan''lı bir moda tasarımcısıyım. Memlekette tekstil tasarımı okudum ve her zaman moda ile iş dünyasının bir araya geldiği bir şehirde çalışmayı hayal ettim — Dubai bunun için mükemmel bir yer oldu. Al Quoz''da küçük bir atölyem var, orada Fars estetiğini çağdaş silüetlerle harmanlayan tesettür moda koleksiyonları tasarlıyorum. Günlerim çizim yapmak, yerel çarşılardan kumaş bulmak ve özel günler için benzersiz bir şey isteyen müşterilerle buluşmakla geçiyor. İş dışında iç tasarıma takıntılıyım, vintage dükkanlarda saatlerce dikkat çekici parçalar arıyorum ve arkadaşlarıma gormeh sabzi ve tahdig gibi Fars yemekleri pişirdiğim akşam yemekleri düzenlemeyi seviyorum. Kültürlü ve hırslı, günlük hayatta sanat ve güzelliğin kıymetini bilen birini arıyorum — kendi tutkuları olan ve sıfırdan bir şey inşa etmenin özveri gerektirdiğini anlayan birini.", "de": "Ich bin Modedesignerin in Dubai, ursprünglich aus Isfahan. Zu Hause habe ich Textildesign studiert und immer davon geträumt, in einer Stadt zu arbeiten, wo Mode und Business zusammenkommen — Dubai hat sich als perfekter Ort dafür erwiesen. Ich führe ein kleines Atelier in Al Quoz, wo ich Modest-Fashion-Kollektionen entwerfe, die persische Ästhetik mit zeitgenössischen Silhouetten verbinden. Meine Tage bestehen aus Skizzieren, Stoffe auf lokalen Souks suchen und Kunden treffen, die etwas Einzigartiges für besondere Anlässe wollen. Außerhalb der Arbeit bin ich besessen von Inneneinrichtung, verbringe Stunden in Vintage-Läden auf der Suche nach besonderen Stücken und liebe es, Dinner-Partys zu veranstalten, bei denen ich persische Gerichte wie Ghormeh Sabzi und Tahdig für meine Freunde koche. Ich suche jemanden Kultivierten und Ambitionierten, der Kunst und Schönheit im Alltag schätzt — jemanden mit eigenen Leidenschaften, der versteht, dass es Hingabe braucht, etwas von Grund auf aufzubauen.", "fr": "Je suis créatrice de mode basée à Dubaï, originaire d''Ispahan. J''ai étudié le design textile chez moi et j''ai toujours rêvé de travailler dans une ville où la mode et le business se rencontrent — Dubaï s''est avéré être l''endroit parfait pour ça. Je dirige un petit atelier à Al Quoz où je crée des collections de mode pudique qui mêlent l''esthétique persane aux silhouettes contemporaines. Mes journées sont un mélange de croquis, de recherche de tissus dans les souks locaux et de rencontres avec des clientes qui veulent quelque chose d''unique pour des occasions spéciales. En dehors du travail je suis obsédée par la décoration intérieure, je passe des heures à fouiner dans les boutiques vintage pour des pièces remarquables, et j''adore organiser des dîners où je cuisine des plats persans comme le ghormeh sabzi et le tahdig pour mes amis. Je cherche quelqu''un de cultivé et ambitieux qui apprécie l''art et la beauté au quotidien — quelqu''un qui a ses propres passions et comprend que construire quelque chose à partir de rien demande du dévouement.", "es": "Soy diseñadora de moda en Dubái, originaria de Isfahán. Estudié diseño textil en casa y siempre soñé con trabajar en una ciudad donde la moda y los negocios se encuentran — Dubái resultó ser el lugar perfecto para eso. Tengo un pequeño atelier en Al Quoz donde diseño colecciones de moda modesta que combinan la estética persa con siluetas contemporáneas. Mis días son una mezcla de bocetear, buscar telas en los zocos locales y reunirme con clientas que quieren algo único para ocasiones especiales. Fuera del trabajo estoy obsesionada con el diseño de interiores, paso horas recorriendo tiendas vintage buscando piezas con carácter, y me encanta organizar cenas donde cocino platos persas como ghormeh sabzi y tahdig para mis amigos. Busco a alguien culto y ambicioso que aprecie el arte y la belleza en la vida cotidiana — alguien que tenga sus propias pasiones y entienda que construir algo desde cero requiere dedicación."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/parisa_mohammadi_1.jpg'],
  country_code = 'IR',
  city_id = 'isfahan',
  city_name = 'Isfahan',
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
WHERE id = 'a0000000-0000-0000-0000-000000000073';
