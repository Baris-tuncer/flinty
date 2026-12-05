-- Seed profile: Milica Jovanović — Belgrade, Serbia (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000060',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'milica.jovanovic.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000060',
  'a0000000-0000-0000-0000-000000000060',
  'milica.jovanovic.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000060', 'email', 'milica.jovanovic.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Milica Jovanović',
  date_of_birth = '1993-01-25',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I own a beauty salon in the heart of Belgrade — started it from nothing five years ago and now we''re one of the most booked places in Dorćol. My days are spent between clients, managing the team, and keeping up with the latest trends in aesthetics. Outside of work I''m either shopping for new pieces to add to my wardrobe, having long dinners with my girls at Skadarlija, or planning my next trip to Milan or Istanbul. I love looking good and I make no apologies for it — confidence is the best thing you can wear. I speak Serbian, English and enough Italian to order wine properly. Looking for a man who takes care of himself, has ambition, knows how to treat a woman, and isn''t intimidated by one who knows her worth.',
  bio_translations = '{"en": "I own a beauty salon in the heart of Belgrade — started it from nothing five years ago and now we''re one of the most booked places in Dorćol. My days are spent between clients, managing the team, and keeping up with the latest trends in aesthetics. Outside of work I''m either shopping for new pieces to add to my wardrobe, having long dinners with my girls at Skadarlija, or planning my next trip to Milan or Istanbul. I love looking good and I make no apologies for it — confidence is the best thing you can wear. I speak Serbian, English and enough Italian to order wine properly. Looking for a man who takes care of himself, has ambition, knows how to treat a woman, and isn''t intimidated by one who knows her worth.", "tr": "Belgrad''ın kalbinde bir güzellik salonum var — beş yıl önce sıfırdan kurdum ve şimdi Dorćol''un en çok randevu alan yerlerinden biriyiz. Günlerim müşteriler, ekip yönetimi ve estetik trendlerini takip etmek arasında geçiyor. İş dışında ya gardırobuma yeni parçalar ekliyorum, Skadarlija''da arkadaşlarımla uzun akşam yemekleri yiyorum ya da Milano veya İstanbul''a bir sonraki seyahatimi planlıyorum. Güzel görünmeyi seviyorum ve bunun için özür dilemiyorum — özgüven giyebileceğin en iyi şey. Sırpça, İngilizce ve şarap siparişi verecek kadar İtalyanca konuşuyorum. Kendine bakan, hırsı olan, bir kadına nasıl davranacağını bilen ve kendi değerini bilen birinden korkmayan bir erkek arıyorum.", "de": "Ich besitze einen Schönheitssalon im Herzen von Belgrad — vor fünf Jahren aus dem Nichts gegründet und jetzt sind wir einer der meistgebuchten Orte in Dorćol. Meine Tage verbringe ich zwischen Kunden, Teammanagement und den neuesten Trends in der Ästhetik. Außerhalb der Arbeit shoppe ich entweder nach neuen Stücken für meine Garderobe, habe lange Abendessen mit meinen Mädels in Skadarlija oder plane meinen nächsten Trip nach Mailand oder Istanbul. Ich liebe es, gut auszusehen, und entschuldige mich nicht dafür — Selbstbewusstsein ist das Beste, was man tragen kann. Ich spreche Serbisch, Englisch und genug Italienisch, um Wein richtig zu bestellen. Ich suche einen Mann, der auf sich achtet, Ehrgeiz hat, weiß wie man eine Frau behandelt, und sich nicht von einer einschüchtern lässt, die ihren Wert kennt.", "fr": "Je possède un salon de beauté au cœur de Belgrade — créé de rien il y a cinq ans et maintenant nous sommes l''un des endroits les plus réservés de Dorćol. Mes journées se partagent entre les clientes, la gestion de l''équipe et les dernières tendances en esthétique. En dehors du travail, je fais du shopping pour de nouvelles pièces, je dîne longuement avec mes amies à Skadarlija ou je planifie mon prochain voyage à Milan ou Istanbul. J''aime être belle et je ne m''en excuse pas — la confiance en soi est le plus beau vêtement. Je parle serbe, anglais et assez d''italien pour commander du vin correctement. Je cherche un homme qui prend soin de lui, qui a de l''ambition, qui sait comment traiter une femme et qui n''est pas intimidé par une femme qui connaît sa valeur.", "es": "Tengo un salón de belleza en el corazón de Belgrado — lo empecé de la nada hace cinco años y ahora somos uno de los lugares con más reservas en Dorćol. Mis días los paso entre clientes, gestionando el equipo y siguiendo las últimas tendencias en estética. Fuera del trabajo estoy comprando nuevas piezas para mi armario, cenando largo con mis amigas en Skadarlija o planeando mi próximo viaje a Milán o Estambul. Me encanta verme bien y no me disculpo por ello — la confianza es lo mejor que puedes llevar puesto. Hablo serbio, inglés y suficiente italiano para pedir vino correctamente. Busco un hombre que se cuide, que tenga ambición, que sepa tratar a una mujer y que no se intimide ante una que conoce su valor."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/milica_jovanovic_1.jpg'],
  country_code = 'RS',
  city_id = 'belgrade',
  city_name = 'Belgrade',
  current_country_code = 'RS',
  current_city_id = 'belgrade',
  current_city_name = 'Belgrade',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000060';
