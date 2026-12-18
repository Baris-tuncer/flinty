-- Seed profile: Marcus Thompson — Atlanta, USA (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000131',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'marcus.thompson.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000131',
  'a0000000-0000-0000-0000-000000000131',
  'marcus.thompson.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000131', 'email', 'marcus.thompson.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Marcus Thompson',
  date_of_birth = '1991-07-22',
  gender = 'man',
  orientation = 'straight',
  bio = 'I am a software engineer working at a mid-size tech company in Atlanta where I focus on backend systems and infrastructure, which is the kind of work that nobody sees when it is done right but everyone notices the second something breaks — and I have made peace with that because I genuinely love the problem-solving side of it, the feeling of untangling something complicated until it finally clicks. I grew up in a small town in Georgia where there was not much to do except play basketball and hang out at the barbershop, and those two things still anchor my weekends even though my life looks completely different now — I play pickup games every Saturday morning at Piedmont Park and I will argue with anyone who says the NBA peaked in the nineties because the game has never been better than it is right now. I got into cooking during the pandemic and it turned from a survival skill into something I actually care about — my smoker is my most prized possession and I spend way too many hours perfecting my brisket and ribs, and I have a group chat with my friends that is exclusively dedicated to sharing photos of what we grilled that weekend. Music has always been a big part of who I am and I have been collecting vinyl records since college, mostly soul and jazz and nineties hip-hop, and there is something about putting a record on and hearing that warmth come through the speakers that streaming will never replicate no matter how convenient it is. I think the best relationships are built on two people who have their own things going on but choose to make space for each other, not because they need to but because they want to.',
  bio_translations = '{
    "en": "I am a software engineer working at a mid-size tech company in Atlanta where I focus on backend systems and infrastructure, which is the kind of work that nobody sees when it is done right but everyone notices the second something breaks — and I have made peace with that because I genuinely love the problem-solving side of it, the feeling of untangling something complicated until it finally clicks. I grew up in a small town in Georgia where there was not much to do except play basketball and hang out at the barbershop, and those two things still anchor my weekends even though my life looks completely different now — I play pickup games every Saturday morning at Piedmont Park and I will argue with anyone who says the NBA peaked in the nineties because the game has never been better than it is right now. I got into cooking during the pandemic and it turned from a survival skill into something I actually care about — my smoker is my most prized possession and I spend way too many hours perfecting my brisket and ribs, and I have a group chat with my friends that is exclusively dedicated to sharing photos of what we grilled that weekend. Music has always been a big part of who I am and I have been collecting vinyl records since college, mostly soul and jazz and nineties hip-hop, and there is something about putting a record on and hearing that warmth come through the speakers that streaming will never replicate no matter how convenient it is. I think the best relationships are built on two people who have their own things going on but choose to make space for each other, not because they need to but because they want to.",
    "tr": "Atlanta''da orta ölçekli bir teknoloji şirketinde backend sistemleri ve altyapı üzerine çalışan bir yazılım mühendisiyim, bu doğru yapıldığında kimsenin görmediği ama bir şey bozulduğu an herkesin fark ettiği türden bir iş — ve bununla barıştım çünkü problem çözme tarafını gerçekten seviyorum, karmaşık bir şeyi sonunda yerine oturana kadar çözme hissini. Georgia''da basketbol oynamak ve berberde takılmak dışında yapacak pek bir şey olmayan küçük bir kasabada büyüdüm, ve hayatım şimdi tamamen farklı görünse de bu iki şey hâlâ hafta sonlarımın temelini oluşturuyor — her cumartesi sabahı Piedmont Park''ta maç yapıyorum ve NBA''in doksanlarda zirve yaptığını söyleyen herkesle tartışırım çünkü oyun şu andan daha iyi olmadı. Pandemi sırasında yemek yapmaya başladım ve hayatta kalma becerisinden gerçekten önemsediğim bir şeye dönüştü — tütsüleyicim en değerli varlığım ve brisket ve kaburgalarımı mükemmelleştirmek için çok fazla saat harcıyorum, ve arkadaşlarımla o hafta sonu ne ızgara yaptığımızın fotoğraflarını paylaşmaya özel bir grup sohbetimiz var. Müzik her zaman kim olduğumun büyük bir parçası oldu ve üniversiteden beri vinil plak topluyorum, çoğunlukla soul, caz ve doksanların hip-hop''u, ve bir plak koyup hoparlörlerden gelen o sıcaklığı duymanın streaming''in ne kadar pratik olursa olsun asla taklit edemeyeceği bir şeyi var. Bence en iyi ilişkiler kendi işleri olan ama birbirleri için yer açmayı seçen iki insan üzerine kurulur, mecbur oldukları için değil istedikleri için.",
    "de": "Ich bin Softwareingenieur und arbeite bei einem mittelgroßen Technologieunternehmen in Atlanta wo ich mich auf Backend-Systeme und Infrastruktur konzentriere, die Art von Arbeit die niemand sieht wenn sie richtig gemacht wird aber jeder bemerkt sobald etwas kaputtgeht — und ich habe meinen Frieden damit gemacht weil ich die Problemlösungsseite wirklich liebe, das Gefühl etwas Kompliziertes zu entwirren bis es endlich klickt. Ich bin in einer Kleinstadt in Georgia aufgewachsen wo es außer Basketball spielen und im Barbershop abhängen nicht viel zu tun gab, und diese beiden Dinge verankern immer noch meine Wochenenden obwohl mein Leben jetzt völlig anders aussieht — ich spiele jeden Samstagmorgen Pickup-Spiele im Piedmont Park und werde mit jedem diskutieren der sagt die NBA hätte in den Neunzigern ihren Höhepunkt erreicht weil das Spiel nie besser war als jetzt. Ich habe während der Pandemie mit dem Kochen angefangen und es hat sich von einer Überlebensfähigkeit in etwas verwandelt das mir wirklich wichtig ist — mein Smoker ist mein wertvollster Besitz und ich verbringe viel zu viele Stunden damit mein Brisket und meine Ribs zu perfektionieren, und ich habe einen Gruppenchat mit meinen Freunden der ausschließlich dem Teilen von Fotos gewidmet ist was wir am Wochenende gegrillt haben. Musik war schon immer ein großer Teil von dem wer ich bin und ich sammle seit dem College Schallplatten, hauptsächlich Soul und Jazz und Neunziger Hip-Hop, und es gibt etwas daran eine Platte aufzulegen und diese Wärme durch die Lautsprecher zu hören das Streaming niemals replizieren wird egal wie praktisch es ist. Ich denke die besten Beziehungen werden von zwei Menschen aufgebaut die ihre eigenen Sachen am Laufen haben aber sich entscheiden füreinander Platz zu machen, nicht weil sie müssen sondern weil sie wollen.",
    "fr": "Je suis ingénieur logiciel dans une entreprise tech de taille moyenne à Atlanta où je me concentre sur les systèmes backend et l''infrastructure, le genre de travail que personne ne voit quand c''est bien fait mais que tout le monde remarque dès que quelque chose casse — et j''ai fait la paix avec ça parce que j''aime vraiment le côté résolution de problèmes, le sentiment de démêler quelque chose de compliqué jusqu''à ce que ça finisse par cliquer. J''ai grandi dans une petite ville de Géorgie où il n''y avait pas grand-chose à faire à part jouer au basket et traîner au barbershop, et ces deux choses ancrent toujours mes week-ends même si ma vie est complètement différente maintenant — je joue des matchs pickup chaque samedi matin à Piedmont Park et je débattrai avec quiconque dit que la NBA a atteint son sommet dans les années quatre-vingt-dix parce que le jeu n''a jamais été meilleur qu''en ce moment. Je me suis mis à la cuisine pendant la pandémie et c''est passé d''une compétence de survie à quelque chose qui me tient vraiment à cœur — mon fumoir est ma possession la plus précieuse et je passe beaucoup trop d''heures à perfectionner mon brisket et mes côtes, et j''ai un groupe avec mes amis qui est exclusivement dédié au partage de photos de ce qu''on a grillé ce week-end. La musique a toujours été une grande partie de qui je suis et je collectionne les vinyles depuis la fac, surtout du soul du jazz et du hip-hop des années quatre-vingt-dix, et il y a quelque chose dans le fait de mettre un disque et d''entendre cette chaleur sortir des enceintes que le streaming ne reproduira jamais peu importe à quel point c''est pratique. Je pense que les meilleures relations sont construites par deux personnes qui ont leurs propres trucs en cours mais qui choisissent de faire de la place l''un pour l''autre, pas parce qu''ils en ont besoin mais parce qu''ils le veulent.",
    "es": "Soy ingeniero de software en una empresa tech mediana en Atlanta donde me enfoco en sistemas backend e infraestructura, el tipo de trabajo que nadie ve cuando se hace bien pero todos notan en el segundo que algo se rompe — y he hecho las paces con eso porque genuinamente amo el lado de resolución de problemas, la sensación de desenredar algo complicado hasta que finalmente encaja. Crecí en un pueblo pequeño en Georgia donde no había mucho que hacer excepto jugar basquetbol y pasar el rato en la barbería, y esas dos cosas todavía anclan mis fines de semana aunque mi vida se ve completamente diferente ahora — juego partidos pickup cada sábado por la mañana en Piedmont Park y discutiré con cualquiera que diga que la NBA alcanzó su pico en los noventa porque el juego nunca ha sido mejor que ahora mismo. Empecé a cocinar durante la pandemia y pasó de ser una habilidad de supervivencia a algo que realmente me importa — mi ahumador es mi posesión más preciada y paso demasiadas horas perfeccionando mi brisket y costillas, y tengo un chat grupal con mis amigos que está exclusivamente dedicado a compartir fotos de lo que asamos ese fin de semana. La música siempre ha sido una gran parte de quién soy y he estado coleccionando vinilos desde la universidad, mayormente soul y jazz y hip-hop de los noventa, y hay algo en poner un disco y escuchar esa calidez salir de los parlantes que el streaming nunca va a replicar sin importar lo conveniente que sea. Creo que las mejores relaciones se construyen entre dos personas que tienen sus propias cosas pero eligen hacer espacio el uno para el otro, no porque lo necesiten sino porque quieren."
  }'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/marcus_thompson_1.jpg'],
  country_code = 'US',
  city_id = 'atlanta',
  city_name = 'Atlanta',
  current_country_code = 'US',
  current_city_id = 'atlanta',
  current_city_name = 'Atlanta',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000131';
