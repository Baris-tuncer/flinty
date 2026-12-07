-- Seed profile: Priya Reyes — Barcelona, Spain (Filipino origin, AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000097',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'priya.reyes.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000097',
  'a0000000-0000-0000-0000-000000000097',
  'priya.reyes.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000097', 'email', 'priya.reyes.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Priya Reyes',
  date_of_birth = '2002-05-19',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a UX designer at a tech startup in Barcelona and I absolutely love it — there is something really rewarding about designing interfaces that make people''s lives a little bit easier and more enjoyable. I moved here from Manila about three years ago after finishing my design studies, and Barcelona stole my heart from the very first week with its mix of beach life, incredible architecture, and the fact that you can eat outside pretty much all year round. I still miss home a lot though, especially my family''s cooking — my mom makes the best adobo and sinigang in the world and nobody can convince me otherwise. Outside of work I am really into yoga which I practice almost every morning before heading to the office, and I play beach volleyball on weekends at Barceloneta with a group of friends from all over the world which is one of the best parts of living in such an international city. I love experimenting in the kitchen and I have been trying to combine Filipino and Spanish flavors in my cooking lately — my latest creation was a chorizo and longganisa paella that turned out surprisingly well. I also enjoy visiting art galleries and going to live music shows, and I try to explore a different neighborhood in Barcelona every weekend because there is always something new to discover. I am looking for someone fun and genuine, someone who does not take themselves too seriously and enjoys discovering new things together.',
  bio_translations = '{"en": "I work as a UX designer at a tech startup in Barcelona and I absolutely love it — there is something really rewarding about designing interfaces that make people''s lives a little bit easier and more enjoyable. I moved here from Manila about three years ago after finishing my design studies, and Barcelona stole my heart from the very first week with its mix of beach life, incredible architecture, and the fact that you can eat outside pretty much all year round. I still miss home a lot though, especially my family''s cooking — my mom makes the best adobo and sinigang in the world and nobody can convince me otherwise. Outside of work I am really into yoga which I practice almost every morning before heading to the office, and I play beach volleyball on weekends at Barceloneta with a group of friends from all over the world which is one of the best parts of living in such an international city. I love experimenting in the kitchen and I have been trying to combine Filipino and Spanish flavors in my cooking lately — my latest creation was a chorizo and longganisa paella that turned out surprisingly well. I also enjoy visiting art galleries and going to live music shows, and I try to explore a different neighborhood in Barcelona every weekend because there is always something new to discover. I am looking for someone fun and genuine, someone who does not take themselves too seriously and enjoys discovering new things together.", "tr": "Barselona''da bir teknoloji girişiminde UX tasarımcısı olarak çalışıyorum ve bunu gerçekten çok seviyorum — insanların hayatını biraz daha kolay ve keyifli hale getiren arayüzler tasarlamanın çok ödüllendirici bir tarafı var. Yaklaşık üç yıl önce tasarım eğitimimi bitirdikten sonra Manila''dan buraya taşındım ve Barselona daha ilk haftadan kalbimi çaldı; plaj yaşamı, inanılmaz mimarisi ve yılın neredeyse her döneminde dışarıda yemek yiyebilmenin birleşimi ile. Yine de evi çok özlüyorum, özellikle ailemin yemeklerini — annem dünyanın en iyi adobo ve sinigang''ını yapıyor ve kimse beni aksine ikna edemez. İş dışında yogaya çok meraklıyım, neredeyse her sabah ofise gitmeden önce yapıyorum, ve hafta sonları Barceloneta''da dünyanın her yerinden arkadaşlarla plaj voleybolu oynuyorum ki bu kadar uluslararası bir şehirde yaşamanın en güzel yanlarından biri. Mutfakta deney yapmayı seviyorum ve son zamanlarda yemeklerimde Filipin ve İspanyol lezzetlerini birleştirmeye çalışıyorum — en son yaptığım chorizo ve longganisa paella şaşırtıcı derecede iyi oldu. Sanat galerilerini ziyaret etmeyi ve canlı müzik gösterilerine gitmeyi de seviyorum, ve her hafta sonu Barselona''da farklı bir mahalle keşfetmeye çalışıyorum çünkü keşfedecek her zaman yeni bir şey var. Eğlenceli ve samimi birini arıyorum, kendini çok ciddiye almayan ve birlikte yeni şeyler keşfetmekten keyif alan birini.", "de": "Ich arbeite als UX-Designerin bei einem Tech-Startup in Barcelona und liebe es absolut — es ist wirklich belohnend Interfaces zu gestalten die das Leben der Menschen ein bisschen einfacher und angenehmer machen. Ich bin vor etwa drei Jahren nach meinem Designstudium aus Manila hierher gezogen und Barcelona hat mir vom allerersten Tag an das Herz gestohlen mit seiner Mischung aus Strandleben, unglaublicher Architektur und der Tatsache dass man praktisch das ganze Jahr über draußen essen kann. Ich vermisse Zuhause aber trotzdem sehr, besonders das Kochen meiner Familie — meine Mutter macht das beste Adobo und Sinigang der Welt und niemand kann mich vom Gegenteil überzeugen. Außerhalb der Arbeit bin ich sehr in Yoga das ich fast jeden Morgen vor dem Büro praktiziere, und ich spiele am Wochenende Beachvolleyball an der Barceloneta mit einer Gruppe von Freunden aus aller Welt was einer der besten Teile davon ist in so einer internationalen Stadt zu leben. Ich experimentiere gerne in der Küche und versuche in letzter Zeit philippinische und spanische Aromen in meinem Kochen zu kombinieren — meine neueste Kreation war eine Chorizo-und-Longganisa-Paella die überraschend gut gelungen ist. Ich besuche auch gerne Kunstgalerien und gehe zu Live-Musik-Shows und versuche jedes Wochenende ein anderes Viertel in Barcelona zu erkunden weil es immer etwas Neues zu entdecken gibt. Ich suche jemanden Lustiges und Echtes, jemanden der sich selbst nicht zu ernst nimmt und es genießt zusammen neue Dinge zu entdecken.", "fr": "Je travaille comme designer UX dans une startup tech à Barcelone et j''adore absolument — il y a quelque chose de très gratifiant à concevoir des interfaces qui rendent la vie des gens un peu plus facile et agréable. J''ai déménagé de Manille il y a environ trois ans après avoir terminé mes études de design, et Barcelone m''a volé le cœur dès la première semaine avec son mélange de vie de plage, d''architecture incroyable et le fait qu''on peut manger dehors pratiquement toute l''année. Ma maison me manque quand même beaucoup, surtout la cuisine de ma famille — ma mère fait le meilleur adobo et sinigang du monde et personne ne peut me convaincre du contraire. En dehors du travail je suis très branchée yoga que je pratique presque chaque matin avant d''aller au bureau, et je joue au beach-volley le week-end à la Barceloneta avec un groupe d''amis du monde entier ce qui est un des meilleurs aspects de vivre dans une ville aussi internationale. J''adore expérimenter en cuisine et j''essaie dernièrement de combiner les saveurs philippines et espagnoles — ma dernière création était une paella au chorizo et longganisa qui s''est avérée étonnamment bonne. J''aime aussi visiter des galeries d''art et aller à des concerts, et j''essaie d''explorer un quartier différent de Barcelone chaque week-end parce qu''il y a toujours quelque chose de nouveau à découvrir. Je cherche quelqu''un de fun et sincère, quelqu''un qui ne se prend pas trop au sérieux et qui aime découvrir de nouvelles choses ensemble.", "es": "Trabajo como diseñadora UX en una startup tech en Barcelona y me encanta — hay algo muy gratificante en diseñar interfaces que hacen la vida de la gente un poco más fácil y agradable. Me mudé desde Manila hace unos tres años después de terminar mis estudios de diseño, y Barcelona me robó el corazón desde la primera semana con su mezcla de vida de playa, arquitectura increíble y el hecho de que puedes comer afuera prácticamente todo el año. Aunque extraño mucho mi casa, especialmente la cocina de mi familia — mi mamá hace el mejor adobo y sinigang del mundo y nadie me puede convencer de lo contrario. Fuera del trabajo me gusta mucho el yoga que practico casi cada mañana antes de ir a la oficina, y juego vóley playa los fines de semana en la Barceloneta con un grupo de amigos de todo el mundo que es una de las mejores partes de vivir en una ciudad tan internacional. Me encanta experimentar en la cocina y últimamente he estado tratando de combinar sabores filipinos y españoles — mi última creación fue una paella de chorizo y longganisa que salió sorprendentemente bien. También disfruto visitando galerías de arte e ir a shows de música en vivo, e intento explorar un barrio diferente de Barcelona cada fin de semana porque siempre hay algo nuevo por descubrir. Busco a alguien divertido y genuino, alguien que no se tome demasiado en serio y disfrute descubriendo cosas nuevas juntos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/priya_reyes_1.jpg'],
  country_code = 'ES',
  city_id = 'barcelona',
  city_name = 'Barcelona',
  current_country_code = 'ES',
  current_city_id = 'barcelona',
  current_city_name = 'Barcelona',
  interface_language = 'es',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000097';
