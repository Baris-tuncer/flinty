-- Seed profile: Natasha Petrova — Antalya, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000119',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'natasha.petrova.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000119',
  'a0000000-0000-0000-0000-000000000119',
  'natasha.petrova.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000119', 'email', 'natasha.petrova.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Natasha Petrova',
  date_of_birth = '2000-12-08',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I moved to Antalya from Moscow two years ago and it was the best decision I ever made — I traded the grey skies and minus twenty winters for sunshine and the Mediterranean sea, and every morning when I wake up and see the blue sky from my balcony I still cannot believe this is my life now. I work remotely as a freelance translator and copywriter, mostly Russian to English and English to Russian, which gives me the freedom to live wherever I want and I chose Antalya because the cost of living is reasonable, the weather is incredible, and the people here have a warmth that I never experienced back home. I have fallen completely in love with Turkish culture and especially the food — I still cannot get over how fresh and flavorful everything is here compared to what I was used to, and I have become obsessed with going to the local pazars every Saturday morning to buy fruits and vegetables that actually taste like something. I spend a lot of my free time at the beach or hiking in the mountains around Antalya which most tourists never discover, and places like the Lycian Way have some of the most breathtaking views I have ever seen in my life. I am also learning Turkish which is going slowly but I can hold a basic conversation now and every time I manage to make someone laugh in Turkish it feels like a huge victory. The expat community here is interesting but honestly I prefer spending time with locals because that is how you really get to know a place, and Antalya has shown me that home is not where you are from but where you feel most alive.',
  bio_translations = '{"en": "I moved to Antalya from Moscow two years ago and it was the best decision I ever made — I traded the grey skies and minus twenty winters for sunshine and the Mediterranean sea, and every morning when I wake up and see the blue sky from my balcony I still cannot believe this is my life now. I work remotely as a freelance translator and copywriter, mostly Russian to English and English to Russian, which gives me the freedom to live wherever I want and I chose Antalya because the cost of living is reasonable, the weather is incredible, and the people here have a warmth that I never experienced back home. I have fallen completely in love with Turkish culture and especially the food — I still cannot get over how fresh and flavorful everything is here compared to what I was used to, and I have become obsessed with going to the local pazars every Saturday morning to buy fruits and vegetables that actually taste like something. I spend a lot of my free time at the beach or hiking in the mountains around Antalya which most tourists never discover, and places like the Lycian Way have some of the most breathtaking views I have ever seen in my life. I am also learning Turkish which is going slowly but I can hold a basic conversation now and every time I manage to make someone laugh in Turkish it feels like a huge victory. The expat community here is interesting but honestly I prefer spending time with locals because that is how you really get to know a place, and Antalya has shown me that home is not where you are from but where you feel most alive.", "tr": "İki yıl önce Moskova''dan Antalya''ya taşındım ve hayatımda aldığım en iyi karardı — gri gökyüzünü ve eksi yirmi kışları güneş ve Akdeniz ile takas ettim, ve her sabah uyanıp balkonumdan mavi gökyüzünü gördüğümde bunun artık benim hayatım olduğuna hâlâ inanamıyorum. Uzaktan serbest çevirmen ve metin yazarı olarak çalışıyorum, çoğunlukla Rusça-İngilizce ve İngilizce-Rusça, bu da bana istediğim yerde yaşama özgürlüğü veriyor ve Antalya''yı seçtim çünkü yaşam maliyeti makul, hava inanılmaz ve buradaki insanların memleketimde hiç deneyimlemediğim bir sıcaklığı var. Türk kültürüne ve özellikle yemeklere tamamen aşık oldum — burada her şeyin alıştığıma kıyasla ne kadar taze ve lezzetli olduğunu hâlâ aşamıyorum, ve her cumartesi sabahı yerel pazarlara gidip gerçekten tadı olan meyve ve sebze almaya kafayı taktım. Boş zamanlarımın çoğunu sahilde veya çoğu turistin keşfetmediği Antalya çevresindeki dağlarda yürüyüş yaparak geçiriyorum, ve Likya Yolu gibi yerler hayatımda gördüğüm en nefes kesici manzaralara sahip. Türkçe de öğreniyorum, yavaş gidiyor ama artık temel bir sohbeti sürdürebiliyorum ve her Türkçe bir şey söyleyip birini güldürmeyi başardığımda büyük bir zafer gibi hissettiriyor. Buradaki expat topluluğu ilginç ama dürüst olmak gerekirse yerel insanlarla vakit geçirmeyi tercih ediyorum çünkü bir yeri gerçekten tanımanın yolu bu, ve Antalya bana evin nereden geldiğin değil kendini en çok canlı hissettiğin yer olduğunu gösterdi.", "de": "Ich bin vor zwei Jahren von Moskau nach Antalya gezogen und es war die beste Entscheidung die ich je getroffen habe — ich habe den grauen Himmel und die minus zwanzig Grad Winter gegen Sonnenschein und das Mittelmeer eingetauscht, und jeden Morgen wenn ich aufwache und den blauen Himmel von meinem Balkon sehe kann ich immer noch nicht glauben dass das jetzt mein Leben ist. Ich arbeite remote als freiberufliche Übersetzerin und Texterin, hauptsächlich Russisch-Englisch und Englisch-Russisch, was mir die Freiheit gibt überall zu leben wo ich will und ich habe Antalya gewählt weil die Lebenshaltungskosten vernünftig sind, das Wetter unglaublich ist und die Menschen hier eine Wärme haben die ich zuhause nie erlebt habe. Ich habe mich komplett in die türkische Kultur verliebt und besonders ins Essen — ich komme immer noch nicht darüber hinweg wie frisch und geschmackvoll hier alles ist im Vergleich zu dem was ich gewohnt war, und ich bin besessen davon jeden Samstagmorgen auf die lokalen Pazars zu gehen um Obst und Gemüse zu kaufen das tatsächlich nach etwas schmeckt. Ich verbringe viel Freizeit am Strand oder beim Wandern in den Bergen um Antalya die die meisten Touristen nie entdecken, und Orte wie der Lykische Weg haben einige der atemberaubendsten Ausblicke die ich je in meinem Leben gesehen habe. Ich lerne auch Türkisch was langsam vorangeht aber ich kann jetzt ein einfaches Gespräch führen und jedes Mal wenn ich es schaffe jemanden auf Türkisch zum Lachen zu bringen fühlt es sich wie ein riesiger Sieg an. Die Expat-Gemeinschaft hier ist interessant aber ehrlich gesagt verbringe ich lieber Zeit mit Einheimischen weil man so einen Ort wirklich kennenlernt, und Antalya hat mir gezeigt dass Zuhause nicht ist wo man herkommt sondern wo man sich am lebendigsten fühlt.", "fr": "J''ai déménagé de Moscou à Antalya il y a deux ans et c''était la meilleure décision que j''ai jamais prise — j''ai échangé les ciels gris et les hivers à moins vingt contre le soleil et la mer Méditerranée, et chaque matin quand je me réveille et que je vois le ciel bleu depuis mon balcon je n''arrive toujours pas à croire que c''est ma vie maintenant. Je travaille à distance comme traductrice et rédactrice freelance, principalement russe-anglais et anglais-russe, ce qui me donne la liberté de vivre où je veux et j''ai choisi Antalya parce que le coût de la vie est raisonnable, le temps est incroyable et les gens ici ont une chaleur que je n''ai jamais connue chez moi. Je suis complètement tombée amoureuse de la culture turque et surtout de la nourriture — je n''en reviens toujours pas de voir à quel point tout est frais et savoureux ici comparé à ce à quoi j''étais habituée, et je suis devenue obsédée par les marchés locaux chaque samedi matin pour acheter des fruits et légumes qui ont vraiment du goût. Je passe beaucoup de mon temps libre à la plage ou à randonner dans les montagnes autour d''Antalya que la plupart des touristes ne découvrent jamais, et des endroits comme la Voie Lycienne offrent certaines des vues les plus époustouflantes que j''ai vues de ma vie. J''apprends aussi le turc ce qui avance lentement mais je peux tenir une conversation basique maintenant et chaque fois que j''arrive à faire rire quelqu''un en turc ça me fait l''effet d''une immense victoire. La communauté expatriée ici est intéressante mais honnêtement je préfère passer du temps avec les locaux parce que c''est comme ça qu''on connaît vraiment un endroit, et Antalya m''a montré que chez soi ce n''est pas d''où on vient mais là où on se sent le plus vivant.", "es": "Me mudé de Moscú a Antalya hace dos años y fue la mejor decisión que tomé en mi vida — cambié los cielos grises y los inviernos de menos veinte por el sol y el mar Mediterráneo, y cada mañana cuando me despierto y veo el cielo azul desde mi balcón todavía no puedo creer que esta sea mi vida ahora. Trabajo remotamente como traductora y redactora freelance, principalmente ruso-inglés e inglés-ruso, lo que me da la libertad de vivir donde quiera y elegí Antalya porque el costo de vida es razonable, el clima es increíble y la gente aquí tiene una calidez que nunca experimenté en casa. Me he enamorado completamente de la cultura turca y especialmente de la comida — todavía no supero lo fresco y sabroso que es todo aquí comparado con lo que estaba acostumbrada, y me he obsesionado con ir a los pazares locales cada sábado por la mañana a comprar frutas y verduras que realmente saben a algo. Paso mucho de mi tiempo libre en la playa o haciendo senderismo en las montañas alrededor de Antalya que la mayoría de los turistas nunca descubren, y lugares como el Camino Licio tienen algunas de las vistas más impresionantes que he visto en mi vida. También estoy aprendiendo turco lo cual va lento pero ya puedo mantener una conversación básica y cada vez que logro hacer reír a alguien en turco se siente como una victoria enorme. La comunidad expatriada aquí es interesante pero honestamente prefiero pasar tiempo con locales porque así es como realmente conoces un lugar, y Antalya me ha demostrado que el hogar no es de donde vienes sino donde te sientes más viva."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/natasha_petrova_1.jpg'],
  country_code = 'RU',
  city_id = 'antalya',
  city_name = 'Antalya',
  current_country_code = 'TR',
  current_city_id = 'antalya',
  current_city_name = 'Antalya',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000119';
