-- Seed profile: Min-Jun Park — Seoul, South Korea (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000092',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'minjun.park.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000092',
  'a0000000-0000-0000-0000-000000000092',
  'minjun.park.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000092', 'email', 'minjun.park.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Min-Jun Park',
  date_of_birth = '2005-01-12',
  gender = 'man',
  orientation = 'straight',
  bio = 'I am a junior software developer working at a tech company in Gangnam and I honestly love what I do — there is something really satisfying about writing clean code and watching an idea turn into something people actually use. I studied computer science and I am still learning every day, mostly focused on mobile development and backend systems right now. Outside of work I spend a lot of time gaming with friends online, mostly competitive FPS games and some RPGs when I want to relax. I am also really into streetwear fashion and I spend way too much time browsing online stores and putting outfits together, which my friends think is funny but I see it as a creative outlet. I love exploring different neighborhoods in Seoul for good street food — my favorites are the tteokbokki spots in Sindang and the fried chicken places in Hongdae that are open until four in the morning. I go to the gym a few times a week because sitting at a desk all day is not great for your body and I want to stay in shape. I also play basketball on Sunday mornings with a group of guys from my neighborhood which is always a good time. I am looking for someone easygoing and sweet, someone who does not mind staying in and watching a movie together but is also up for spontaneous late-night food runs.',
  bio_translations = '{"en": "I am a junior software developer working at a tech company in Gangnam and I honestly love what I do — there is something really satisfying about writing clean code and watching an idea turn into something people actually use. I studied computer science and I am still learning every day, mostly focused on mobile development and backend systems right now. Outside of work I spend a lot of time gaming with friends online, mostly competitive FPS games and some RPGs when I want to relax. I am also really into streetwear fashion and I spend way too much time browsing online stores and putting outfits together, which my friends think is funny but I see it as a creative outlet. I love exploring different neighborhoods in Seoul for good street food — my favorites are the tteokbokki spots in Sindang and the fried chicken places in Hongdae that are open until four in the morning. I go to the gym a few times a week because sitting at a desk all day is not great for your body and I want to stay in shape. I also play basketball on Sunday mornings with a group of guys from my neighborhood which is always a good time. I am looking for someone easygoing and sweet, someone who does not mind staying in and watching a movie together but is also up for spontaneous late-night food runs.", "tr": "Gangnam''da bir teknoloji şirketinde junior yazılım geliştirici olarak çalışıyorum ve yaptığım işi gerçekten seviyorum — temiz kod yazmanın ve bir fikrin insanların gerçekten kullandığı bir şeye dönüşmesini izlemenin çok tatmin edici bir tarafı var. Bilgisayar bilimleri okudum ve her gün öğrenmeye devam ediyorum, şu an daha çok mobil geliştirme ve backend sistemlerine odaklanıyorum. İş dışında zamanımın çoğunu arkadaşlarla online oyun oynayarak geçiriyorum, çoğunlukla rekabetçi FPS oyunları ve rahatlamak istediğimde bazı RPG''ler. Streetwear modasına da çok meraklıyım ve online mağazalarda gezinip kombinler yapmaya gereğinden fazla vakit harcıyorum, arkadaşlarım bunu komik buluyor ama ben bunu yaratıcı bir çıkış olarak görüyorum. Seul''ün farklı mahallelerini iyi sokak yemeği için keşfetmeyi seviyorum — en sevdiklerim Sindang''daki tteokbokki mekanları ve Hongdae''deki sabah dörde kadar açık kızarmış tavuk yerleri. Haftada birkaç kez spor salonuna gidiyorum çünkü bütün gün masada oturmak vücudun için iyi değil ve formda kalmak istiyorum. Pazar sabahları da mahalleden bir grup çocukla basketbol oynuyorum ki her zaman eğlenceli oluyor. Rahat ve tatlı birini arıyorum, evde oturup birlikte film izlemekten çekinmeyen ama gece geç saatte spontane yemek kaçamağına da hazır olan birini.", "de": "Ich bin Junior-Softwareentwickler bei einer Tech-Firma in Gangnam und liebe ehrlich gesagt was ich mache — es ist wirklich befriedigend sauberen Code zu schreiben und zu sehen wie eine Idee zu etwas wird das die Leute tatsächlich benutzen. Ich habe Informatik studiert und lerne immer noch jeden Tag dazu, momentan hauptsächlich fokussiert auf Mobile-Entwicklung und Backend-Systeme. Außerhalb der Arbeit verbringe ich viel Zeit mit Online-Gaming mit Freunden, meistens kompetitive FPS-Spiele und einige RPGs wenn ich entspannen will. Ich bin auch sehr in Streetwear-Mode und verbringe viel zu viel Zeit damit Online-Shops zu durchstöbern und Outfits zusammenzustellen, was meine Freunde lustig finden aber ich sehe es als kreatives Ventil. Ich liebe es verschiedene Viertel in Seoul nach gutem Street Food zu erkunden — meine Favoriten sind die Tteokbokki-Stände in Sindang und die Fried-Chicken-Läden in Hongdae die bis vier Uhr morgens offen haben. Ich gehe ein paar Mal pro Woche ins Fitnessstudio weil den ganzen Tag am Schreibtisch sitzen nicht gut für den Körper ist und ich in Form bleiben will. Sonntag morgens spiele ich auch Basketball mit einer Gruppe Jungs aus meiner Nachbarschaft was immer eine gute Zeit ist. Ich suche jemanden Entspanntes und Nettes, jemanden dem es nichts ausmacht zuhause zu bleiben und zusammen einen Film zu schauen aber der auch für spontane nächtliche Essenstouren zu haben ist.", "fr": "Je suis développeur logiciel junior dans une boîte tech à Gangnam et j''adore vraiment ce que je fais — il y a quelque chose de très satisfaisant à écrire du code propre et à voir une idée se transformer en quelque chose que les gens utilisent vraiment. J''ai étudié l''informatique et j''apprends encore tous les jours, en ce moment plutôt concentré sur le développement mobile et les systèmes backend. En dehors du travail je passe beaucoup de temps à jouer en ligne avec des amis, surtout des FPS compétitifs et quelques RPG quand je veux me détendre. Je suis aussi très branché mode streetwear et je passe beaucoup trop de temps à parcourir les boutiques en ligne et assembler des tenues, ce que mes amis trouvent drôle mais je vois ça comme un exutoire créatif. J''adore explorer les différents quartiers de Séoul pour de la bonne street food — mes préférés sont les spots de tteokbokki à Sindang et les restos de poulet frit à Hongdae qui sont ouverts jusqu''à quatre heures du matin. Je vais à la salle quelques fois par semaine parce que rester assis à un bureau toute la journée n''est pas top pour le corps et je veux rester en forme. Je joue aussi au basket le dimanche matin avec un groupe de gars de mon quartier ce qui est toujours un bon moment. Je cherche quelqu''un de décontracté et doux, quelqu''un qui ne voit pas d''inconvénient à rester à la maison regarder un film ensemble mais qui est aussi partant pour des virées nocturnes spontanées.", "es": "Soy desarrollador de software junior en una empresa tech en Gangnam y honestamente amo lo que hago — hay algo muy satisfactorio en escribir código limpio y ver cómo una idea se convierte en algo que la gente realmente usa. Estudié informática y sigo aprendiendo cada día, ahora mismo enfocado sobre todo en desarrollo móvil y sistemas backend. Fuera del trabajo paso mucho tiempo jugando online con amigos, sobre todo FPS competitivos y algunos RPGs cuando quiero relajarme. También me gusta mucho la moda streetwear y paso demasiado tiempo navegando tiendas online y armando outfits, lo que mis amigos encuentran gracioso pero yo lo veo como una salida creativa. Me encanta explorar diferentes barrios de Seúl buscando buena comida callejera — mis favoritos son los puestos de tteokbokki en Sindang y los lugares de pollo frito en Hongdae que están abiertos hasta las cuatro de la mañana. Voy al gimnasio algunas veces por semana porque estar sentado en un escritorio todo el día no es bueno para el cuerpo y quiero mantenerme en forma. También juego baloncesto los domingos por la mañana con un grupo de chicos del barrio que siempre es un buen rato. Busco a alguien tranquilo y dulce, alguien a quien no le importe quedarse en casa viendo una película juntos pero que también esté dispuesto a salidas nocturnas espontáneas por comida."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/min_jun_park_1.jpg'],
  country_code = 'KR',
  city_id = 'seoul',
  city_name = 'Seoul',
  current_country_code = 'KR',
  current_city_id = 'seoul',
  current_city_name = 'Seoul',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000092';
