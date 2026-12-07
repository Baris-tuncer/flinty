-- Seed profile: Camila Rodríguez — São Paulo, Brazil (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000101',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'camila.rodriguez.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000101',
  'a0000000-0000-0000-0000-000000000101',
  'camila.rodriguez.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000101', 'email', 'camila.rodriguez.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Camila Rodríguez',
  date_of_birth = '2000-03-22',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I create content about fashion and lifestyle on social media and it started as a hobby during my college years but it turned into my actual career which I still find kind of surreal sometimes. I live in São Paulo which is probably the most exciting city in South America for anyone interested in fashion, art, and culture — there is always something happening here, a new pop-up, an exhibition opening, a launch party, and I love being in the middle of all of it. I grew up in a neighborhood called Vila Madalena which is full of street art and independent boutiques and I think that is where my love for style really started. Outside of creating content I am really into yoga which I practice every morning because it helps me stay grounded when my schedule gets crazy, and I love trying new restaurants around the city — São Paulo has an incredible food scene and I am always discovering places I had no idea existed. I also enjoy going to live music shows, especially Brazilian pop and MPB, and dancing is something I have loved since I was a little girl — I used to take samba classes and I still go out dancing with my friends on weekends whenever I can. I love spending time at the beach too and I try to escape to the coast at least once a month because the city energy is amazing but everyone needs the ocean sometimes. I am looking for someone confident and fun, someone who has their own ambitions and passions but also knows how to relax and enjoy the moment.',
  bio_translations = '{"en": "I create content about fashion and lifestyle on social media and it started as a hobby during my college years but it turned into my actual career which I still find kind of surreal sometimes. I live in São Paulo which is probably the most exciting city in South America for anyone interested in fashion, art, and culture — there is always something happening here, a new pop-up, an exhibition opening, a launch party, and I love being in the middle of all of it. I grew up in a neighborhood called Vila Madalena which is full of street art and independent boutiques and I think that is where my love for style really started. Outside of creating content I am really into yoga which I practice every morning because it helps me stay grounded when my schedule gets crazy, and I love trying new restaurants around the city — São Paulo has an incredible food scene and I am always discovering places I had no idea existed. I also enjoy going to live music shows, especially Brazilian pop and MPB, and dancing is something I have loved since I was a little girl — I used to take samba classes and I still go out dancing with my friends on weekends whenever I can. I love spending time at the beach too and I try to escape to the coast at least once a month because the city energy is amazing but everyone needs the ocean sometimes. I am looking for someone confident and fun, someone who has their own ambitions and passions but also knows how to relax and enjoy the moment.", "tr": "Sosyal medyada moda ve yaşam tarzı üzerine içerik üretiyorum ve üniversite yıllarımda hobi olarak başladı ama gerçek kariyerime dönüştü ki bunu bazen hâlâ biraz gerçek dışı buluyorum. São Paulo''da yaşıyorum ki moda, sanat ve kültürle ilgilenen biri için muhtemelen Güney Amerika''nın en heyecan verici şehri — burada her zaman bir şeyler oluyor, yeni bir pop-up mağaza, bir sergi açılışı, bir lansman partisi ve tüm bunların ortasında olmayı seviyorum. Vila Madalena diye bir mahallede büyüdüm, sokak sanatı ve bağımsız butiklerle dolu bir yer ve stile olan sevgimin gerçekten orada başladığını düşünüyorum. İçerik üretmenin dışında yogaya çok meraklıyım, her sabah yapıyorum çünkü programım çılgına döndüğünde ayaklarımı yere basmama yardımcı oluyor, ve şehir genelinde yeni restoranlar denemeyi seviyorum — São Paulo''nun inanılmaz bir yemek sahnesi var ve var olduğundan haberim bile olmayan yerler keşfediyorum sürekli. Canlı müzik gösterilerine gitmeyi de seviyorum, özellikle Brezilya pop ve MPB, ve dans küçük bir kızken beri sevdiğim bir şey — samba dersleri alırdım ve hâlâ fırsat buldukça hafta sonları arkadaşlarımla dansa gidiyorum. Plajda vakit geçirmeyi de çok seviyorum ve ayda en az bir kez sahile kaçmaya çalışıyorum çünkü şehir enerjisi harika ama herkesin bazen okyanusa ihtiyacı var. Kendine güvenen ve eğlenceli birini arıyorum, kendi hırsları ve tutkuları olan ama aynı zamanda rahatlamayı ve anın tadını çıkarmayı bilen birini.", "de": "Ich erstelle Inhalte über Mode und Lifestyle in den sozialen Medien und es begann als Hobby während meiner Studienzeit aber es wurde zu meiner tatsächlichen Karriere was ich manchmal immer noch etwas surreal finde. Ich lebe in São Paulo was wahrscheinlich die aufregendste Stadt in Südamerika ist für jeden der sich für Mode, Kunst und Kultur interessiert — hier passiert immer etwas, ein neuer Pop-up-Store, eine Ausstellungseröffnung, eine Launchparty, und ich liebe es mittendrin zu sein. Ich bin in einem Viertel namens Vila Madalena aufgewachsen das voller Straßenkunst und unabhängiger Boutiquen ist und ich denke dort hat meine Liebe für Stil wirklich begonnen. Außerhalb der Content-Erstellung bin ich sehr in Yoga das ich jeden Morgen praktiziere weil es mir hilft geerdet zu bleiben wenn mein Zeitplan verrückt wird, und ich liebe es neue Restaurants in der Stadt auszuprobieren — São Paulo hat eine unglaubliche Gastro-Szene und ich entdecke ständig Orte von denen ich keine Ahnung hatte dass sie existieren. Ich gehe auch gerne zu Live-Musik-Shows, besonders brasilianischer Pop und MPB, und Tanzen ist etwas das ich liebe seit ich ein kleines Mädchen war — ich habe Samba-Unterricht genommen und gehe immer noch am Wochenende mit Freundinnen tanzen wann immer ich kann. Ich verbringe auch gerne Zeit am Strand und versuche mindestens einmal im Monat an die Küste zu fliehen weil die Stadtenergie toll ist aber jeder manchmal den Ozean braucht. Ich suche jemanden Selbstbewusstes und Lustiges, jemanden der eigene Ambitionen und Leidenschaften hat aber auch weiß wie man sich entspannt und den Moment genießt.", "fr": "Je crée du contenu sur la mode et le lifestyle sur les réseaux sociaux et ça a commencé comme un hobby pendant mes années d''université mais c''est devenu ma vraie carrière ce que je trouve encore un peu surréaliste parfois. Je vis à São Paulo qui est probablement la ville la plus excitante d''Amérique du Sud pour quiconque s''intéresse à la mode, l''art et la culture — il se passe toujours quelque chose ici, un nouveau pop-up, un vernissage, une soirée de lancement, et j''adore être au milieu de tout ça. J''ai grandi dans un quartier appelé Vila Madalena qui est plein de street art et de boutiques indépendantes et je pense que c''est là que mon amour du style a vraiment commencé. En dehors de la création de contenu je suis très branchée yoga que je pratique chaque matin parce que ça m''aide à rester ancrée quand mon emploi du temps devient fou, et j''adore essayer de nouveaux restaurants dans la ville — São Paulo a une scène gastronomique incroyable et je découvre constamment des endroits dont je ne soupçonnais même pas l''existence. J''aime aussi aller voir des concerts, surtout de la pop brésilienne et du MPB, et la danse est quelque chose que j''aime depuis que je suis petite — je prenais des cours de samba et je sors encore danser avec mes amies le week-end dès que je peux. J''adore aussi passer du temps à la plage et j''essaie de m''échapper sur la côte au moins une fois par mois parce que l''énergie de la ville est géniale mais tout le monde a besoin de l''océan parfois. Je cherche quelqu''un de confiant et amusant, quelqu''un qui a ses propres ambitions et passions mais qui sait aussi se détendre et profiter du moment.", "es": "Creo contenido sobre moda y estilo de vida en redes sociales y empezó como un hobby durante mis años de universidad pero se convirtió en mi carrera real lo cual todavía encuentro un poco surrealista a veces. Vivo en São Paulo que es probablemente la ciudad más emocionante de Sudamérica para cualquiera interesado en moda, arte y cultura — siempre está pasando algo aquí, un nuevo pop-up, una inauguración de exposición, una fiesta de lanzamiento, y me encanta estar en medio de todo. Crecí en un barrio llamado Vila Madalena que está lleno de arte callejero y boutiques independientes y creo que ahí es donde realmente empezó mi amor por el estilo. Fuera de crear contenido me gusta mucho el yoga que practico cada mañana porque me ayuda a mantenerme centrada cuando mi agenda se vuelve loca, y me encanta probar nuevos restaurantes por la ciudad — São Paulo tiene una escena gastronómica increíble y siempre estoy descubriendo lugares que no tenía idea que existían. También disfruto ir a shows de música en vivo, especialmente pop brasileño y MPB, y bailar es algo que amo desde que era niña — tomaba clases de samba y todavía salgo a bailar con mis amigas los fines de semana siempre que puedo. También me encanta pasar tiempo en la playa e intento escaparme a la costa al menos una vez al mes porque la energía de la ciudad es increíble pero todos necesitan el océano a veces. Busco a alguien seguro de sí mismo y divertido, alguien que tenga sus propias ambiciones y pasiones pero que también sepa relajarse y disfrutar del momento."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/camila_rodriguez_1.jpg'],
  country_code = 'BR',
  city_id = 'sao_paulo',
  city_name = 'São Paulo',
  current_country_code = 'BR',
  current_city_id = 'sao_paulo',
  current_city_name = 'São Paulo',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000101';
