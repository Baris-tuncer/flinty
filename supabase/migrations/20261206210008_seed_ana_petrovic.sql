-- Seed profile: Ana Petrović — Zagreb, Croatia (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000087',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'ana.petrovic.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000087',
  'a0000000-0000-0000-0000-000000000087',
  'ana.petrovic.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000087', 'email', 'ana.petrovic.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Ana Petrović',
  date_of_birth = '1996-11-18',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a lawyer in Zagreb specializing in commercial law and I genuinely enjoy the problem-solving side of it — every case is like a puzzle and I love figuring out the best strategy for my clients. I grew up in Split but moved to Zagreb after finishing my studies and the city has really grown on me over the years, even though I still escape to the coast whenever I get the chance. Outside of work I am a big foodie; I love trying new restaurants, cooking elaborate dinners for friends on weekends, and I have been slowly working my way through every wine bar in the Upper Town. I also run three or four times a week along the Jarun lake path which is probably the only thing keeping me sane with my work schedule. I am into contemporary art and try to catch every new exhibition at the Museum of Contemporary Art, and I have a not-so-secret addiction to true crime podcasts that I listen to on my commute. I am looking for someone intelligent and self-aware, someone who has ambition but also knows how to slow down and enjoy a lazy Sunday morning with good coffee and conversation.',
  bio_translations = '{"en": "I work as a lawyer in Zagreb specializing in commercial law and I genuinely enjoy the problem-solving side of it — every case is like a puzzle and I love figuring out the best strategy for my clients. I grew up in Split but moved to Zagreb after finishing my studies and the city has really grown on me over the years, even though I still escape to the coast whenever I get the chance. Outside of work I am a big foodie; I love trying new restaurants, cooking elaborate dinners for friends on weekends, and I have been slowly working my way through every wine bar in the Upper Town. I also run three or four times a week along the Jarun lake path which is probably the only thing keeping me sane with my work schedule. I am into contemporary art and try to catch every new exhibition at the Museum of Contemporary Art, and I have a not-so-secret addiction to true crime podcasts that I listen to on my commute. I am looking for someone intelligent and self-aware, someone who has ambition but also knows how to slow down and enjoy a lazy Sunday morning with good coffee and conversation.", "tr": "Zagreb''de ticaret hukuku alanında avukat olarak çalışıyorum ve işin problem çözme tarafını gerçekten seviyorum — her dava bir bulmaca gibi ve müvekkillerim için en iyi stratejiyi bulmayı çok seviyorum. Split''te büyüdüm ama eğitimimi bitirdikten sonra Zagreb''e taşındım ve yıllar içinde şehir bana gerçekten büyüdü, her ne kadar fırsat buldukça hâlâ sahile kaçsam da. İş dışında büyük bir yemek tutkunu olarak yeni restoranlar denemeyi, hafta sonları arkadaşlara detaylı akşam yemekleri pişirmeyi seviyorum ve Yukarı Şehir''deki her şarap barını yavaş yavaş deniyorum. Haftada üç dört kez Jarun gölü yolunda koşuyorum ki muhtemelen iş tempomla aklımı başımda tutan tek şey bu. Çağdaş sanatla ilgileniyorum ve Çağdaş Sanat Müzesi''ndeki her yeni sergiyi yakalamaya çalışıyorum, ayrıca işe giderken dinlediğim gerçek suç podcast''lerine pek de gizli olmayan bir bağımlılığım var. Zeki ve öz farkındalığı olan birini arıyorum, hırsı olan ama aynı zamanda yavaşlamayı ve iyi bir kahve ve sohbetle tembel bir pazar sabahının tadını çıkarmayı bilen birini.", "de": "Ich arbeite als Anwältin in Zagreb mit Spezialisierung auf Handelsrecht und genieße die Problemlösungsseite wirklich — jeder Fall ist wie ein Puzzle und ich liebe es, die beste Strategie für meine Mandanten herauszufinden. Ich bin in Split aufgewachsen, aber nach dem Studium nach Zagreb gezogen und die Stadt ist mir über die Jahre wirklich ans Herz gewachsen, auch wenn ich immer noch an die Küste flüchte wann immer ich die Gelegenheit habe. Außerhalb der Arbeit bin ich ein großer Foodie; ich liebe es neue Restaurants auszuprobieren, am Wochenende aufwendige Abendessen für Freunde zu kochen, und ich arbeite mich langsam durch jede Weinbar in der Oberstadt. Ich laufe auch drei bis vier Mal pro Woche am Jarun-See entlang, was wahrscheinlich das Einzige ist das mich bei meinem Arbeitspensum bei Verstand hält. Ich interessiere mich für zeitgenössische Kunst und versuche jede neue Ausstellung im Museum für Zeitgenössische Kunst mitzunehmen, und ich habe eine nicht ganz so geheime Sucht nach True-Crime-Podcasts die ich auf dem Arbeitsweg höre. Ich suche jemanden Intelligentes und Selbstbewusstes, jemanden der Ambition hat aber auch weiß wie man entschleunigt und einen faulen Sonntagmorgen mit gutem Kaffee und Gespräch genießt.", "fr": "Je travaille comme avocate à Zagreb spécialisée en droit commercial et j''apprécie vraiment le côté résolution de problèmes — chaque affaire est comme un puzzle et j''adore trouver la meilleure stratégie pour mes clients. J''ai grandi à Split mais j''ai déménagé à Zagreb après mes études et la ville m''a vraiment conquise au fil des années, même si je m''échappe encore vers la côte dès que j''en ai l''occasion. En dehors du travail je suis une grande foodie; j''adore essayer de nouveaux restaurants, cuisiner des dîners élaborés pour mes amis le week-end, et je fais lentement le tour de chaque bar à vin de la Haute-Ville. Je cours aussi trois ou quatre fois par semaine le long du lac Jarun, ce qui est probablement la seule chose qui me garde saine d''esprit avec mon rythme de travail. Je m''intéresse à l''art contemporain et j''essaie de voir chaque nouvelle exposition au Musée d''Art Contemporain, et j''ai une addiction pas si secrète aux podcasts true crime que j''écoute pendant mes trajets. Je cherche quelqu''un d''intelligent et conscient de soi, quelqu''un qui a de l''ambition mais qui sait aussi ralentir et profiter d''un dimanche matin paresseux avec un bon café et une bonne conversation.", "es": "Trabajo como abogada en Zagreb especializada en derecho comercial y realmente disfruto el lado de resolución de problemas — cada caso es como un rompecabezas y me encanta encontrar la mejor estrategia para mis clientes. Crecí en Split pero me mudé a Zagreb después de terminar mis estudios y la ciudad realmente me ha ido conquistando con los años, aunque todavía escapo a la costa siempre que tengo la oportunidad. Fuera del trabajo soy muy foodie; me encanta probar restaurantes nuevos, cocinar cenas elaboradas para amigos los fines de semana, y poco a poco estoy recorriendo cada bar de vinos de la Ciudad Alta. También corro tres o cuatro veces por semana por el camino del lago Jarun, que probablemente es lo único que me mantiene cuerda con mi ritmo de trabajo. Me interesa el arte contemporáneo e intento ver cada nueva exposición en el Museo de Arte Contemporáneo, y tengo una adicción no tan secreta a los podcasts de true crime que escucho en mis trayectos. Busco a alguien inteligente y consciente de sí mismo, alguien que tenga ambición pero que también sepa desacelerar y disfrutar de un domingo perezoso por la mañana con buen café y conversación."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/ana_petrovic_1.jpg'],
  country_code = 'HR',
  city_id = 'zagreb',
  city_name = 'Zagreb',
  current_country_code = 'HR',
  current_city_id = 'zagreb',
  current_city_name = 'Zagreb',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000087';
