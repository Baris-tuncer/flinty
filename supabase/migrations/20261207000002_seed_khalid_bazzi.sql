-- Seed profile: Khalid Bazzi — Dubai, UAE (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000091',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'khalid.bazzi.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000091',
  'a0000000-0000-0000-0000-000000000091',
  'khalid.bazzi.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000091', 'email', 'khalid.bazzi.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Khalid Bazzi',
  date_of_birth = '1978-09-22',
  gender = 'man',
  orientation = 'straight',
  bio = 'I run a logistics company in Dubai that handles freight forwarding and supply chain management across the Gulf region. I moved here from Beirut about fifteen years ago when the industry was just starting to boom and I built everything from scratch — it was not easy but looking back I would not change a single thing. I am originally Lebanese and I go back to visit my family in the mountains above Jounieh whenever I get the chance, usually a few times a year. Outside of work I am a big believer in staying active; I go to the gym every morning before the office, I play padel twice a week with a group of friends, and I recently got into golf which I never thought I would enjoy but here I am booking tee times on weekends. I love good food and I know every decent Lebanese and Middle Eastern restaurant in this city, so if you need recommendations I am your guy. I also enjoy traveling for pleasure when I am not traveling for work, and my favorite trips have been to South Africa, Japan, and southern Spain. I have two grown-up kids who live in London and I am very proud of them. I am looking for someone mature and independent, someone who has their own life and passions but also wants a real partner to share the good moments with.',
  bio_translations = '{"en": "I run a logistics company in Dubai that handles freight forwarding and supply chain management across the Gulf region. I moved here from Beirut about fifteen years ago when the industry was just starting to boom and I built everything from scratch — it was not easy but looking back I would not change a single thing. I am originally Lebanese and I go back to visit my family in the mountains above Jounieh whenever I get the chance, usually a few times a year. Outside of work I am a big believer in staying active; I go to the gym every morning before the office, I play padel twice a week with a group of friends, and I recently got into golf which I never thought I would enjoy but here I am booking tee times on weekends. I love good food and I know every decent Lebanese and Middle Eastern restaurant in this city, so if you need recommendations I am your guy. I also enjoy traveling for pleasure when I am not traveling for work, and my favorite trips have been to South Africa, Japan, and southern Spain. I have two grown-up kids who live in London and I am very proud of them. I am looking for someone mature and independent, someone who has their own life and passions but also wants a real partner to share the good moments with.", "tr": "Dubai''de Körfez bölgesi genelinde yük taşımacılığı ve tedarik zinciri yönetimi yapan bir lojistik şirketi yönetiyorum. Yaklaşık on beş yıl önce Beyrut''tan buraya taşındım, sektör yeni patlamaya başladığında, ve her şeyi sıfırdan kurdum — kolay değildi ama geriye bakınca tek bir şeyi değiştirmezdim. Aslen Lübnanlıyım ve fırsat buldukça Jounieh''nin yukarısındaki dağlarda ailemi ziyarete gidiyorum, genelde yılda birkaç kez. İş dışında aktif kalmaya çok inanıyorum; her sabah ofisten önce spor salonuna gidiyorum, haftada iki kez bir arkadaş grubuyla padel oynuyorum ve son zamanlarda golfe başladım ki hiç seveceğimi düşünmezdim ama işte hafta sonları tee zamanı ayırtıyorum. İyi yemeği seviyorum ve bu şehirdeki her düzgün Lübnan ve Orta Doğu restoranını biliyorum, tavsiye lazımsa doğru adama geldiniz. İş seyahati yapmadığım zamanlarda tatil için seyahat etmeyi de seviyorum, en sevdiğim gezilerim Güney Afrika, Japonya ve güney İspanya oldu. Londra''da yaşayan iki büyümüş çocuğum var ve onlarla çok gurur duyuyorum. Olgun ve bağımsız birini arıyorum, kendi hayatı ve tutkuları olan ama güzel anları paylaşacak gerçek bir partner de isteyen birini.", "de": "Ich leite eine Logistikfirma in Dubai die Frachtspedition und Supply-Chain-Management in der gesamten Golfregion abwickelt. Ich bin vor etwa fünfzehn Jahren aus Beirut hierher gezogen als die Branche gerade zu boomen begann und habe alles von Grund auf aufgebaut — es war nicht einfach aber im Rückblick würde ich nichts ändern. Ich bin ursprünglich Libanese und fahre meine Familie in den Bergen oberhalb von Jounieh besuchen wann immer ich die Gelegenheit habe, meistens ein paar Mal im Jahr. Außerhalb der Arbeit glaube ich fest daran aktiv zu bleiben; ich gehe jeden Morgen vor dem Büro ins Fitnessstudio, spiele zweimal pro Woche Padel mit einer Gruppe von Freunden, und habe kürzlich mit Golf angefangen was ich nie gedacht hätte zu mögen aber hier bin ich und buche Abschlagzeiten am Wochenende. Ich liebe gutes Essen und kenne jedes ordentliche libanesische und nahöstliche Restaurant in dieser Stadt, also wenn Empfehlungen gebraucht werden bin ich der Richtige. Ich reise auch gerne zum Vergnügen wenn ich nicht geschäftlich unterwegs bin, und meine liebsten Reisen waren nach Südafrika, Japan und Südspanien. Ich habe zwei erwachsene Kinder die in London leben und ich bin sehr stolz auf sie. Ich suche jemanden Reifes und Unabhängiges, jemanden der sein eigenes Leben und seine Leidenschaften hat aber auch einen echten Partner will mit dem man die guten Momente teilt.", "fr": "Je dirige une entreprise de logistique à Dubaï qui gère le transport de fret et la gestion de la chaîne d''approvisionnement dans toute la région du Golfe. J''ai déménagé de Beyrouth il y a environ quinze ans quand l''industrie commençait à exploser et j''ai tout construit à partir de zéro — ce n''était pas facile mais avec le recul je ne changerais rien. Je suis libanais d''origine et je retourne voir ma famille dans les montagnes au-dessus de Jounieh dès que j''en ai l''occasion, généralement quelques fois par an. En dehors du travail je crois beaucoup à rester actif ; je vais à la salle de sport chaque matin avant le bureau, je joue au padel deux fois par semaine avec un groupe d''amis, et je me suis récemment mis au golf ce que je n''aurais jamais pensé apprécier mais me voilà à réserver des départs le week-end. J''adore la bonne cuisine et je connais chaque restaurant libanais et moyen-oriental convenable de cette ville, donc si vous avez besoin de recommandations je suis votre homme. J''aime aussi voyager pour le plaisir quand je ne voyage pas pour le travail, et mes voyages préférés ont été en Afrique du Sud, au Japon et dans le sud de l''Espagne. J''ai deux enfants adultes qui vivent à Londres et j''en suis très fier. Je cherche quelqu''un de mature et indépendant, quelqu''un qui a sa propre vie et ses passions mais qui veut aussi un vrai partenaire pour partager les bons moments.", "es": "Dirijo una empresa de logística en Dubái que maneja transporte de carga y gestión de cadena de suministro en toda la región del Golfo. Me mudé desde Beirut hace unos quince años cuando la industria recién empezaba a explotar y construí todo desde cero — no fue fácil pero mirando atrás no cambiaría nada. Soy libanés de origen y vuelvo a visitar a mi familia en las montañas sobre Jounieh siempre que tengo la oportunidad, generalmente algunas veces al año. Fuera del trabajo creo mucho en mantenerme activo; voy al gimnasio cada mañana antes de la oficina, juego pádel dos veces por semana con un grupo de amigos, y recientemente empecé con el golf que nunca pensé que disfrutaría pero aquí estoy reservando horarios de salida los fines de semana. Me encanta la buena comida y conozco cada restaurante libanés y de Medio Oriente decente de esta ciudad, así que si necesitan recomendaciones soy su hombre. También disfruto viajar por placer cuando no viajo por trabajo, y mis viajes favoritos han sido a Sudáfrica, Japón y el sur de España. Tengo dos hijos adultos que viven en Londres y estoy muy orgulloso de ellos. Busco a alguien maduro e independiente, alguien que tenga su propia vida y pasiones pero que también quiera un compañero real para compartir los buenos momentos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/khalid_bazzi_1.jpg'],
  country_code = 'AE',
  city_id = 'dubai',
  city_name = 'Dubai',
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
WHERE id = 'a0000000-0000-0000-0000-000000000091';
