-- Seed profile: Claire Moreau — Paris, France (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000053',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'claire.moreau.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000053',
  'a0000000-0000-0000-0000-000000000053',
  'claire.moreau.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000053', 'email', 'claire.moreau.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Claire Moreau',
  date_of_birth = '1990-06-14',
  gender = 'woman',
  orientation = 'straight',
  bio = 'J''enseigne la littérature française dans un lycée du Marais — chaque jour je redécouvre Flaubert et Camus à travers les yeux de mes élèves, et c''est ce qui rend ce métier magique. En dehors de la classe, je passe mes après-midis dans les librairies d''occasion du Quartier Latin ou attablée en terrasse avec un verre de Côtes du Rhône et un carnet de notes. J''adore cuisiner pour mes amis le dimanche, flâner sans but dans des quartiers que je ne connais pas encore, et partir en week-end dans le sud dès que l''occasion se présente. Je suis curieuse de tout, j''ai toujours un livre dans mon sac et je parle trop quand un sujet me passionne. Je cherche quelqu''un d''intelligent et de drôle, quelqu''un qui sait écouter autant que raconter, et qui n''a pas peur d''un bon débat autour d''une bouteille de vin.',
  bio_translations = '{"en": "I teach French literature at a high school in the Marais — every day I rediscover Flaubert and Camus through my students'' eyes, and that''s what makes this job magical. Outside the classroom, I spend my afternoons in second-hand bookshops in the Quartier Latin or sitting on a terrace with a glass of Côtes du Rhône and a notebook. I love cooking for friends on Sundays, wandering aimlessly through neighborhoods I haven''t explored yet, and escaping to the south for the weekend whenever I can. I''m curious about everything, I always have a book in my bag, and I talk too much when a subject excites me. I''m looking for someone smart and funny, someone who knows how to listen as much as they talk, and who isn''t afraid of a good debate over a bottle of wine.", "tr": "Marais''deki bir lisede Fransız edebiyatı öğretmeniyim — her gün Flaubert''ü ve Camus''yü öğrencilerimin gözünden yeniden keşfediyorum ve bu mesleği sihirli kılan da bu. Sınıf dışında öğleden sonralarımı Quartier Latin''deki sahaf dükkânlarında ya da bir terasta Côtes du Rhône kadehiyle ve not defterimle geçiriyorum. Pazar günleri arkadaşlarıma yemek yapmayı, henüz keşfetmediğim mahallelerde amaçsızca dolaşmayı ve fırsat buldukça hafta sonları güneye kaçmayı seviyorum. Her şeye meraklıyım, çantamda her zaman bir kitap var ve bir konu beni heyecanlandırdığında çok konuşuyorum. Zeki ve eğlenceli birini arıyorum — dinlemeyi de anlatmayı da bilen ve bir şişe şarap eşliğinde güzel bir tartışmadan korkmayan birini.", "de": "Ich unterrichte französische Literatur an einem Gymnasium im Marais — jeden Tag entdecke ich Flaubert und Camus durch die Augen meiner Schüler neu, und das macht diesen Beruf magisch. Außerhalb des Klassenzimmers verbringe ich meine Nachmittage in Antiquariaten im Quartier Latin oder auf einer Terrasse mit einem Glas Côtes du Rhône und einem Notizbuch. Ich liebe es, sonntags für Freunde zu kochen, ziellos durch unentdeckte Viertel zu schlendern und am Wochenende in den Süden zu fliehen. Ich bin neugierig auf alles, habe immer ein Buch in der Tasche und rede zu viel, wenn mich ein Thema begeistert. Ich suche jemanden, der klug und witzig ist, der zuhören kann und keine Angst vor einer guten Debatte bei einer Flasche Wein hat.", "fr": "J''enseigne la littérature française dans un lycée du Marais — chaque jour je redécouvre Flaubert et Camus à travers les yeux de mes élèves, et c''est ce qui rend ce métier magique. En dehors de la classe, je passe mes après-midis dans les librairies d''occasion du Quartier Latin ou attablée en terrasse avec un verre de Côtes du Rhône et un carnet de notes. J''adore cuisiner pour mes amis le dimanche, flâner sans but dans des quartiers que je ne connais pas encore, et partir en week-end dans le sud dès que l''occasion se présente. Je suis curieuse de tout, j''ai toujours un livre dans mon sac et je parle trop quand un sujet me passionne. Je cherche quelqu''un d''intelligent et de drôle, quelqu''un qui sait écouter autant que raconter, et qui n''a pas peur d''un bon débat autour d''une bouteille de vin.", "es": "Enseño literatura francesa en un instituto del Marais — cada día redescubro a Flaubert y Camus a través de los ojos de mis alumnos, y eso es lo que hace mágico este trabajo. Fuera del aula, paso las tardes en librerías de segunda mano del Quartier Latin o sentada en una terraza con una copa de Côtes du Rhône y un cuaderno. Me encanta cocinar para mis amigos los domingos, pasear sin rumbo por barrios que aún no conozco y escaparme al sur el fin de semana siempre que puedo. Soy curiosa por naturaleza, siempre llevo un libro en el bolso y hablo demasiado cuando un tema me apasiona. Busco a alguien inteligente y divertido, que sepa escuchar tanto como contar, y que no tenga miedo a un buen debate con una botella de vino."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/claire_moreau_1.jpg'],
  country_code = 'FR',
  city_id = 'paris',
  city_name = 'Paris',
  current_country_code = 'FR',
  current_city_id = 'paris',
  current_city_name = 'Paris',
  interface_language = 'fr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000053';
