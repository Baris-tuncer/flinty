-- Seed profile: Emre Yılmaz — Istanbul, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000100',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'emre.yilmaz.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000100',
  'a0000000-0000-0000-0000-000000000100',
  'emre.yilmaz.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000100', 'email', 'emre.yilmaz.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Emre Yılmaz',
  date_of_birth = '1992-10-15',
  gender = 'man',
  orientation = 'straight',
  bio = 'İstanbul''da bir inşaat firmasında gayrimenkul geliştirme projelerinde çalışıyorum ve bu işin beni en çok heyecanlandıran tarafı bir arsanın zamanla yaşayan bir mekana dönüşmesini izlemek. Mimarlık fakültesini bitirdikten sonra birkaç yıl sahada çalıştım ve sonra geliştirme tarafına geçtim çünkü projelerin hem teknik hem ticari boyutunu bir arada yönetmek bana çok uyuyor. İstanbul''da doğdum büyüdüm ve bu şehri tüm kaosuna rağmen çok seviyorum — Boğaz''da balık yemek, Kadıköy''de çarşıda dolaşmak, Bebek''te sahilde yürümek, bunlar benim için asla sıkılmayacağım şeyler. Hafta sonları hava güzelse Prens Adaları''na gidiyorum, özellikle Büyükada''da bisikletle tur atmak kafamı dinlendiriyor. Haftada iki üç kez basketbol oynuyorum, üniversiteden beri devam eden bir alışkanlık ve sahaya çıktığımda günün stresini tamamen unutuyorum. Yemek konusunda dışarıda yemeyi seviyorum ama evde de iyi bir kahvaltı sofrası kurmayı biliyorum — pazar kahvaltılarım arkadaşlarım arasında meşhur. Müzik dinlemeyi çok seviyorum, özellikle canlı müzik mekanlarına gitmeyi, Türkçe rock ve alternatif müzik benim alanım. Samimi ve hayat dolu birini arıyorum, beraber güzel vakit geçirebileceğimiz, birbirimizi destekleyebileceğimiz ve hayatın tadını çıkarabileceğimiz bir ilişki istiyorum.',
  bio_translations = '{"en": "I work on real estate development projects at a construction firm in Istanbul and the most exciting part of this job for me is watching an empty plot of land transform into a living space over time. After finishing architecture school I spent a few years working on-site and then moved to the development side because managing both the technical and commercial aspects of projects suits me well. I was born and raised in Istanbul and I love this city despite all its chaos — eating fish by the Bosphorus, wandering through the markets in Kadıköy, walking along the shore in Bebek, these are things I will never get tired of. On weekends if the weather is nice I go to the Prince Islands, especially cycling around Büyükada which clears my head. I play basketball two or three times a week, a habit that has continued since university, and when I step on the court I completely forget the stress of the day. When it comes to food I love eating out but I also know how to put together a proper breakfast spread at home — my Sunday breakfasts are famous among my friends. I love listening to music, especially going to live music venues, Turkish rock and alternative music are my thing. I am looking for someone sincere and full of life, I want a relationship where we can enjoy great times together, support each other, and make the most of life.", "tr": "İstanbul''da bir inşaat firmasında gayrimenkul geliştirme projelerinde çalışıyorum ve bu işin beni en çok heyecanlandıran tarafı bir arsanın zamanla yaşayan bir mekana dönüşmesini izlemek. Mimarlık fakültesini bitirdikten sonra birkaç yıl sahada çalıştım ve sonra geliştirme tarafına geçtim çünkü projelerin hem teknik hem ticari boyutunu bir arada yönetmek bana çok uyuyor. İstanbul''da doğdum büyüdüm ve bu şehri tüm kaosuna rağmen çok seviyorum — Boğaz''da balık yemek, Kadıköy''de çarşıda dolaşmak, Bebek''te sahilde yürümek, bunlar benim için asla sıkılmayacağım şeyler. Hafta sonları hava güzelse Prens Adaları''na gidiyorum, özellikle Büyükada''da bisikletle tur atmak kafamı dinlendiriyor. Haftada iki üç kez basketbol oynuyorum, üniversiteden beri devam eden bir alışkanlık ve sahaya çıktığımda günün stresini tamamen unutuyorum. Yemek konusunda dışarıda yemeyi seviyorum ama evde de iyi bir kahvaltı sofrası kurmayı biliyorum — pazar kahvaltılarım arkadaşlarım arasında meşhur. Müzik dinlemeyi çok seviyorum, özellikle canlı müzik mekanlarına gitmeyi, Türkçe rock ve alternatif müzik benim alanım. Samimi ve hayat dolu birini arıyorum, beraber güzel vakit geçirebileceğimiz, birbirimizi destekleyebileceğimiz ve hayatın tadını çıkarabileceğimiz bir ilişki istiyorum.", "de": "Ich arbeite an Immobilienentwicklungsprojekten bei einer Baufirma in Istanbul und der aufregendste Teil dieses Jobs ist für mich zuzusehen wie ein leeres Grundstück sich mit der Zeit in einen lebendigen Raum verwandelt. Nach dem Architekturstudium habe ich ein paar Jahre auf der Baustelle gearbeitet und bin dann auf die Entwicklungsseite gewechselt weil mir die Kombination aus technischen und kommerziellen Aspekten der Projekte gut liegt. Ich bin in Istanbul geboren und aufgewachsen und liebe diese Stadt trotz all ihrem Chaos — Fisch am Bosporus essen, über die Märkte in Kadıköy schlendern, am Ufer in Bebek spazieren gehen, das sind Dinge die mich nie langweilen werden. Am Wochenende bei schönem Wetter fahre ich auf die Prinzeninseln, besonders Radfahren auf Büyükada macht meinen Kopf frei. Ich spiele zwei bis drei Mal pro Woche Basketball, eine Gewohnheit die seit der Uni anhält, und wenn ich auf dem Platz stehe vergesse ich den Stress des Tages komplett. Beim Essen liebe ich es auswärts zu essen aber ich kann auch zuhause ein ordentliches Frühstücksbuffet zusammenstellen — meine Sonntagsfrühstücke sind unter meinen Freunden berühmt. Ich liebe es Musik zu hören, besonders Live-Musik-Lokale zu besuchen, türkischer Rock und Alternative sind mein Ding. Ich suche jemanden Aufrichtiges und Lebensfrohes, ich möchte eine Beziehung in der wir zusammen schöne Zeiten genießen, uns gegenseitig unterstützen und das Beste aus dem Leben machen können.", "fr": "Je travaille sur des projets de développement immobilier dans une entreprise de construction à Istanbul et la partie la plus excitante de ce travail pour moi est de voir un terrain vide se transformer en un espace vivant au fil du temps. Après avoir terminé mes études d''architecture j''ai passé quelques années à travailler sur le terrain puis je suis passé du côté développement parce que gérer à la fois les aspects techniques et commerciaux des projets me convient bien. Je suis né et j''ai grandi à Istanbul et j''aime cette ville malgré tout son chaos — manger du poisson au bord du Bosphore, flâner dans les marchés de Kadıköy, marcher le long de la rive à Bebek, ce sont des choses dont je ne me lasserai jamais. Le week-end quand il fait beau je vais aux Îles des Princes, surtout faire du vélo autour de Büyükada ce qui me vide la tête. Je joue au basket deux ou trois fois par semaine, une habitude qui continue depuis l''université, et quand je suis sur le terrain j''oublie complètement le stress de la journée. Pour la nourriture j''adore manger dehors mais je sais aussi préparer un bon petit-déjeuner à la maison — mes petits-déjeuners du dimanche sont célèbres parmi mes amis. J''adore écouter de la musique, surtout aller dans des salles de concerts, le rock turc et la musique alternative c''est mon truc. Je cherche quelqu''un de sincère et plein de vie, je veux une relation où on peut passer de bons moments ensemble, se soutenir mutuellement et profiter de la vie.", "es": "Trabajo en proyectos de desarrollo inmobiliario en una constructora en Estambul y la parte más emocionante de este trabajo para mí es ver cómo un terreno vacío se transforma en un espacio vivo con el tiempo. Después de terminar la carrera de arquitectura pasé unos años trabajando en obra y luego me pasé al lado del desarrollo porque gestionar tanto los aspectos técnicos como comerciales de los proyectos me va bien. Nací y crecí en Estambul y amo esta ciudad a pesar de todo su caos — comer pescado junto al Bósforo, pasear por los mercados de Kadıköy, caminar por la orilla en Bebek, son cosas de las que nunca me cansaré. Los fines de semana si hace buen tiempo voy a las Islas del Príncipe, especialmente andar en bici por Büyükada me despeja la mente. Juego baloncesto dos o tres veces por semana, un hábito que continúa desde la universidad, y cuando piso la cancha me olvido completamente del estrés del día. En cuanto a comida me encanta comer fuera pero también sé armar un buen desayuno en casa — mis desayunos de domingo son famosos entre mis amigos. Me encanta escuchar música, especialmente ir a locales de música en vivo, el rock turco y la música alternativa son lo mío. Busco a alguien sincero y lleno de vida, quiero una relación donde podamos pasar buenos momentos juntos, apoyarnos mutuamente y disfrutar de la vida."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/emre_yilmaz_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'Istanbul',
  current_country_code = 'TR',
  current_city_id = 'istanbul',
  current_city_name = 'Istanbul',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000100';
