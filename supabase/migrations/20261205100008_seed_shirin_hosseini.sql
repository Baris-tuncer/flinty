-- Seed profile: Shirin Hosseini — Dubai, UAE / from Tehran (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000056',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'shirin.hosseini.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000056',
  'a0000000-0000-0000-0000-000000000056',
  'shirin.hosseini.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000056', 'email', 'shirin.hosseini.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Shirin Hosseini',
  date_of_birth = '1996-04-08',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Originally from Tehran, living in Dubai for the past six years. I work as a brand strategist for luxury fashion houses — my job is to make beautiful things feel irresistible. Outside of work, I''m either at a Pilates class, exploring new restaurants with friends, or driving along the coast with the windows down and good music on. I''m fluent in Farsi, English and conversational Arabic, and I love how this city brings together people from every corner of the world. I''m ambitious but I know how to switch off — give me a quiet evening with good food and even better company and I''m happy. Looking for someone who has their own thing going on, who''s honest, and who understands that real connection is worth more than a perfect first impression.',
  bio_translations = '{"en": "Originally from Tehran, living in Dubai for the past six years. I work as a brand strategist for luxury fashion houses — my job is to make beautiful things feel irresistible. Outside of work, I''m either at a Pilates class, exploring new restaurants with friends, or driving along the coast with the windows down and good music on. I''m fluent in Farsi, English and conversational Arabic, and I love how this city brings together people from every corner of the world. I''m ambitious but I know how to switch off — give me a quiet evening with good food and even better company and I''m happy. Looking for someone who has their own thing going on, who''s honest, and who understands that real connection is worth more than a perfect first impression.", "tr": "Aslen Tahranlıyım, altı yıldır Dubai''de yaşıyorum. Lüks moda markaları için marka stratejisti olarak çalışıyorum — işim güzel şeyleri karşı konulmaz hissettirmek. İş dışında ya Pilates dersindeyim, arkadaşlarla yeni restoranlar keşfediyorum ya da sahil boyunca camlar açık güzel müzik eşliğinde araba sürüyorum. Farsça, İngilizce ve günlük Arapça konuşuyorum ve bu şehrin dünyanın her köşesinden insanı bir araya getirmesini seviyorum. Hırslıyım ama kapanmayı da biliyorum — güzel bir yemek ve daha da güzel bir sohbetle sakin bir akşam beni mutlu eder. Kendi hayatı olan, dürüst ve gerçek bir bağlantının mükemmel bir ilk izlenimden daha değerli olduğunu anlayan birini arıyorum.", "de": "Ursprünglich aus Teheran, lebe seit sechs Jahren in Dubai. Ich arbeite als Markenstrategin für Luxusmodehäuser — mein Job ist es, schöne Dinge unwiderstehlich wirken zu lassen. Außerhalb der Arbeit bin ich entweder im Pilates-Kurs, entdecke mit Freunden neue Restaurants oder fahre mit offenem Fenster und guter Musik die Küste entlang. Ich spreche fließend Farsi und Englisch sowie Konversations-Arabisch und liebe es, wie diese Stadt Menschen aus aller Welt zusammenbringt. Ich bin ehrgeizig, kann aber auch abschalten — ein ruhiger Abend mit gutem Essen und noch besserer Gesellschaft macht mich glücklich. Ich suche jemanden, der sein eigenes Ding macht, ehrlich ist und versteht, dass eine echte Verbindung mehr wert ist als ein perfekter erster Eindruck.", "fr": "Originaire de Téhéran, je vis à Dubaï depuis six ans. Je travaille comme stratège de marque pour des maisons de mode de luxe — mon métier est de rendre les belles choses irrésistibles. En dehors du travail, je suis soit en cours de Pilates, soit en train d''explorer de nouveaux restaurants avec des amis, soit en train de conduire le long de la côte avec les vitres baissées et de la bonne musique. Je parle couramment le farsi et l''anglais, avec un arabe conversationnel, et j''adore la façon dont cette ville rassemble des gens des quatre coins du monde. Je suis ambitieuse mais je sais déconnecter — donnez-moi une soirée tranquille avec de la bonne cuisine et une encore meilleure compagnie et je suis heureuse. Je cherche quelqu''un qui a sa propre vie, qui est honnête et qui comprend qu''une vraie connexion vaut plus qu''une première impression parfaite.", "es": "Originaria de Teherán, vivo en Dubái desde hace seis años. Trabajo como estratega de marca para casas de moda de lujo — mi trabajo es hacer que las cosas bonitas se sientan irresistibles. Fuera del trabajo, estoy en clase de Pilates, explorando nuevos restaurantes con amigos o conduciendo por la costa con las ventanas abiertas y buena música. Hablo farsi e inglés con fluidez y árabe conversacional, y me encanta cómo esta ciudad reúne a personas de todos los rincones del mundo. Soy ambiciosa pero sé desconectar — dame una noche tranquila con buena comida y mejor compañía y soy feliz. Busco a alguien que tenga lo suyo, que sea honesto y que entienda que una conexión real vale más que una primera impresión perfecta."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/shirin_hosseini_1.jpg'],
  country_code = 'IR',
  city_id = 'tehran',
  city_name = 'Tehran',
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
WHERE id = 'a0000000-0000-0000-0000-000000000056';
