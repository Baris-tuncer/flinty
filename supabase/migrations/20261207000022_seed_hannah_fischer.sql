-- Seed profile: Hannah Fischer — Hamburg, Germany (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000111',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'hannah.fischer.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000111',
  'a0000000-0000-0000-0000-000000000111',
  'hannah.fischer.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000111', 'email', 'hannah.fischer.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Hannah Fischer',
  date_of_birth = '2005-06-03',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I am studying communication and media sciences in Hamburg and I absolutely love it because it combines everything I am interested in — storytelling, digital culture, psychology, and how people connect through content. I started a blog about student life in Hamburg during my first semester mostly as a way to process my own experience of moving to a new city, and it kind of took off which was completely unexpected but really motivating. Outside of uni I spend a lot of time running along the Alster Lake which is probably the most beautiful running route I have ever had — there is something about the water and the trees that makes even a hard run feel peaceful. I am also really into the cafe and brunch scene here and I have made it my personal mission to try every good breakfast spot in the city, so my Instagram is basically just pictures of avocado toast and flat whites at this point. I love going to concerts and live shows, especially indie and electronic music, and Hamburg has an amazing scene for that — the Reeperbahn Festival is one of the highlights of my year. I also enjoy thrift shopping and I spend way too many Saturday afternoons browsing through vintage stores in Schanzenviertel looking for oversized sweaters and old denim jackets. I am looking for someone easygoing and curious, someone who enjoys exploring the city, trying new things, and having those long conversations that go on until three in the morning without either of you noticing.',
  bio_translations = '{"en": "I am studying communication and media sciences in Hamburg and I absolutely love it because it combines everything I am interested in — storytelling, digital culture, psychology, and how people connect through content. I started a blog about student life in Hamburg during my first semester mostly as a way to process my own experience of moving to a new city, and it kind of took off which was completely unexpected but really motivating. Outside of uni I spend a lot of time running along the Alster Lake which is probably the most beautiful running route I have ever had — there is something about the water and the trees that makes even a hard run feel peaceful. I am also really into the cafe and brunch scene here and I have made it my personal mission to try every good breakfast spot in the city, so my Instagram is basically just pictures of avocado toast and flat whites at this point. I love going to concerts and live shows, especially indie and electronic music, and Hamburg has an amazing scene for that — the Reeperbahn Festival is one of the highlights of my year. I also enjoy thrift shopping and I spend way too many Saturday afternoons browsing through vintage stores in Schanzenviertel looking for oversized sweaters and old denim jackets. I am looking for someone easygoing and curious, someone who enjoys exploring the city, trying new things, and having those long conversations that go on until three in the morning without either of you noticing.", "tr": "Hamburg''da iletişim ve medya bilimleri okuyorum ve bunu gerçekten çok seviyorum çünkü ilgilendiğim her şeyi bir araya getiriyor — hikaye anlatımı, dijital kültür, psikoloji ve insanların içerik aracılığıyla nasıl bağlantı kurduğu. İlk dönemimde yeni bir şehre taşınma deneyimimi işlemenin bir yolu olarak Hamburg''da öğrenci hayatı hakkında bir blog başlattım ve beklenmedik şekilde tuttu ki bu çok motive edici oldu. Üniversite dışında zamanımın çoğunu Alster Gölü boyunca koşarak geçiriyorum ki muhtemelen şimdiye kadar koştuğum en güzel parkur — su ve ağaçlarla ilgili bir şey var ki zor bir koşuyu bile huzurlu hissettiriyor. Buradaki kafe ve brunch sahnesine de çok meraklıyım ve şehirdeki her iyi kahvaltı mekanını denemek kişisel görevim oldu, yani Instagram''ım bu noktada temelde sadece avokado tost ve flat white fotoğrafları. Konserlere ve canlı gösterilere gitmeyi seviyorum, özellikle indie ve elektronik müzik, ve Hamburg bunun için harika bir sahneye sahip — Reeperbahn Festivali yılımın en önemli anlarından biri. Vintage alışveriş yapmayı da seviyorum ve çok fazla cumartesi öğleden sonrasını Schanzenviertel''deki vintage mağazalarda oversize kazak ve eski denim ceket arayarak geçiriyorum. Rahat ve meraklı birini arıyorum, şehri keşfetmekten, yeni şeyler denemekten ve ikinizin de farkına varmadan sabahın üçüne kadar süren uzun sohbetlerden keyif alan birini.", "de": "Ich studiere Kommunikations- und Medienwissenschaften in Hamburg und liebe es absolut weil es alles kombiniert wofür ich mich interessiere — Storytelling, digitale Kultur, Psychologie und wie Menschen sich durch Inhalte verbinden. Ich habe in meinem ersten Semester einen Blog über das Studentenleben in Hamburg gestartet, hauptsächlich um meine eigene Erfahrung des Umzugs in eine neue Stadt zu verarbeiten, und es hat sich irgendwie verselbstständigt was völlig unerwartet aber sehr motivierend war. Außerhalb der Uni verbringe ich viel Zeit mit Laufen an der Alster was wahrscheinlich die schönste Laufstrecke ist die ich je hatte — es gibt etwas am Wasser und den Bäumen das selbst einen anstrengenden Lauf friedlich fühlen lässt. Ich bin auch sehr in die Café- und Brunchszene hier und habe es mir zur persönlichen Mission gemacht jeden guten Frühstücksspot in der Stadt auszuprobieren, also ist mein Instagram an diesem Punkt im Grunde nur Bilder von Avocado-Toast und Flat Whites. Ich liebe Konzerte und Live-Shows, besonders Indie und elektronische Musik, und Hamburg hat dafür eine tolle Szene — das Reeperbahn Festival ist eines meiner Jahreshighlights. Ich gehe auch gerne auf Flohmärkte und verbringe viel zu viele Samstagnachmittage damit Vintage-Läden im Schanzenviertel nach Oversized-Pullovern und alten Jeansjacken zu durchstöbern. Ich suche jemanden Entspanntes und Neugieriges, jemanden der es genießt die Stadt zu erkunden, neue Dinge auszuprobieren und diese langen Gespräche zu führen die bis drei Uhr morgens gehen ohne dass es einer von beiden merkt.", "fr": "J''étudie les sciences de la communication et des médias à Hambourg et j''adore absolument parce que ça combine tout ce qui m''intéresse — la narration, la culture numérique, la psychologie et comment les gens se connectent à travers le contenu. J''ai commencé un blog sur la vie étudiante à Hambourg pendant mon premier semestre surtout pour traiter ma propre expérience de déménagement dans une nouvelle ville, et ça a plutôt décollé ce qui était complètement inattendu mais très motivant. En dehors de la fac je passe beaucoup de temps à courir le long du lac Alster qui est probablement le plus beau parcours de course que j''ai jamais eu — il y a quelque chose dans l''eau et les arbres qui rend même une course difficile paisible. Je suis aussi très branchée scène café et brunch ici et je me suis donné pour mission personnelle d''essayer chaque bon spot de petit-déjeuner de la ville, donc mon Instagram est en gros que des photos d''avocado toast et de flat whites à ce stade. J''adore aller à des concerts et des shows en direct, surtout de la musique indie et électronique, et Hambourg a une scène incroyable pour ça — le Reeperbahn Festival est un des points forts de mon année. J''aime aussi le shopping vintage et je passe beaucoup trop de samedis après-midi à parcourir les friperies du Schanzenviertel à la recherche de pulls oversize et de vieilles vestes en jean. Je cherche quelqu''un de décontracté et curieux, quelqu''un qui aime explorer la ville, essayer de nouvelles choses et avoir ces longues conversations qui durent jusqu''à trois heures du matin sans que personne ne s''en rende compte.", "es": "Estudio ciencias de la comunicación y medios en Hamburgo y me encanta absolutamente porque combina todo lo que me interesa — contar historias, cultura digital, psicología y cómo la gente se conecta a través del contenido. Empecé un blog sobre la vida estudiantil en Hamburgo durante mi primer semestre más que nada como una forma de procesar mi propia experiencia de mudarme a una nueva ciudad, y de alguna manera despegó lo cual fue completamente inesperado pero muy motivador. Fuera de la uni paso mucho tiempo corriendo a lo largo del lago Alster que es probablemente la ruta de running más bonita que he tenido — hay algo en el agua y los árboles que hace que incluso una carrera dura se sienta pacífica. También me gusta mucho la escena de cafés y brunch aquí y me he propuesto como misión personal probar cada buen lugar de desayuno de la ciudad, así que mi Instagram es básicamente fotos de tostada de aguacate y flat whites a estas alturas. Me encanta ir a conciertos y shows en vivo, especialmente música indie y electrónica, y Hamburgo tiene una escena increíble para eso — el Reeperbahn Festival es uno de los momentos destacados de mi año. También disfruto de las tiendas vintage y paso demasiadas tardes de sábado recorriendo tiendas de segunda mano en Schanzenviertel buscando suéteres oversize y viejas chaquetas de mezclilla. Busco a alguien relajado y curioso, alguien que disfrute explorando la ciudad, probando cosas nuevas y teniendo esas largas conversaciones que duran hasta las tres de la mañana sin que ninguno se dé cuenta."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/hannah_fischer_1.jpg'],
  country_code = 'DE',
  city_id = 'hamburg',
  city_name = 'Hamburg',
  current_country_code = 'DE',
  current_city_id = 'hamburg',
  current_city_name = 'Hamburg',
  interface_language = 'de',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000111';
