-- Seed profile: David Coleman — San Francisco, USA (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000078',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'david.coleman.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000078',
  'a0000000-0000-0000-0000-000000000078',
  'david.coleman.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000078', 'email', 'david.coleman.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'David Coleman',
  date_of_birth = '1977-05-22',
  gender = 'man',
  orientation = 'straight',
  bio = 'I''m an IT manager at a cybersecurity company in San Francisco — I studied computer engineering at a university on the East Coast and moved out west about fifteen years ago when the Bay Area was still somewhat affordable. I''ve worked my way up from writing code to managing a team of thirty engineers, and while I miss the hands-on coding days sometimes, I love the challenge of building systems and solving problems at scale. Outside the office I''m a pretty low-key guy — I go hiking in Marin on weekends, tinker with home automation projects that my friends think are ridiculous, and I''m slowly becoming a decent home cook after years of surviving on takeout. I''m a huge baseball fan and I try to catch as many games at the ballpark as I can. I also volunteer as a mentor for a coding bootcamp that helps career changers get into tech. I''m divorced, no kids, and at this point in my life I know what matters — I''m looking for someone real, someone who''d rather have an honest conversation over tacos than a fancy dinner where nobody says anything meaningful.',
  bio_translations = '{"en": "I''m an IT manager at a cybersecurity company in San Francisco — I studied computer engineering at a university on the East Coast and moved out west about fifteen years ago when the Bay Area was still somewhat affordable. I''ve worked my way up from writing code to managing a team of thirty engineers, and while I miss the hands-on coding days sometimes, I love the challenge of building systems and solving problems at scale. Outside the office I''m a pretty low-key guy — I go hiking in Marin on weekends, tinker with home automation projects that my friends think are ridiculous, and I''m slowly becoming a decent home cook after years of surviving on takeout. I''m a huge baseball fan and I try to catch as many games at the ballpark as I can. I also volunteer as a mentor for a coding bootcamp that helps career changers get into tech. I''m divorced, no kids, and at this point in my life I know what matters — I''m looking for someone real, someone who''d rather have an honest conversation over tacos than a fancy dinner where nobody says anything meaningful.", "tr": "San Francisco''da bir siber güvenlik şirketinde BT müdürüyüm — a university on the East Coast''te bilgisayar mühendisliği okudum ve yaklaşık on beş yıl önce Bay Area hâlâ biraz uygun fiyatlıyken batıya taşındım. Kod yazmaktan otuz kişilik bir mühendis ekibini yönetmeye kadar yükseldim ve bazen pratik kodlama günlerini özlesem de, sistem kurma ve büyük ölçekte problem çözme zorluğunu seviyorum. Ofis dışında oldukça sakin biriyim — hafta sonları Marin''de yürüyüş yapıyorum, arkadaşlarımın saçma bulduğu ev otomasyonu projeleriyle uğraşıyorum ve yıllarca paket yemekle hayatta kaldıktan sonra yavaş yavaş iyi bir ev aşçısı oluyorum. Büyük bir baseball hayranıyım ve the ballpark''ta olabildiğince çok maç yakalamaya çalışıyorum. Ayrıca kariyer değiştirenlerin teknolojiye girmesine yardımcı olan bir kodlama kampında gönüllü mentörlük yapıyorum. Boşandım, çocuğum yok ve hayatımın bu noktasında neyin önemli olduğunu biliyorum — gerçek birini arıyorum, kimsenin anlamlı bir şey söylemediği şık bir akşam yemeği yerine tacos eşliğinde dürüst bir sohbeti tercih edecek birini.", "de": "Ich bin IT-Manager bei einem Cybersecurity-Unternehmen in San Francisco — ich habe Computertechnik am a university on the East Coast studiert und bin vor etwa fünfzehn Jahren nach Westen gezogen, als die Bay Area noch einigermaßen bezahlbar war. Ich habe mich vom Coden zum Management eines Teams von dreißig Ingenieuren hochgearbeitet, und obwohl ich die Hands-on-Coding-Tage manchmal vermisse, liebe ich die Herausforderung, Systeme aufzubauen und Probleme im großen Maßstab zu lösen. Außerhalb des Büros bin ich ein ziemlich entspannter Typ — ich wandere am Wochenende in Marin, bastle an Heimautomatisierungsprojekten, die meine Freunde für verrückt halten, und werde langsam ein passabler Hobbykoch nach Jahren des Überlebens mit Takeout. Ich bin ein riesiger baseball-Fan und versuche so viele Spiele im the ballpark zu sehen wie möglich. Außerdem bin ich ehrenamtlich Mentor bei einem Coding-Bootcamp, das Quereinsteigern den Einstieg in die Tech-Branche ermöglicht. Ich bin geschieden, keine Kinder, und an diesem Punkt meines Lebens weiß ich, was zählt — ich suche jemanden Echtes, jemanden der lieber ein ehrliches Gespräch bei Tacos führt als ein schickes Dinner wo niemand etwas Bedeutungsvolles sagt.", "fr": "Je suis directeur informatique dans une entreprise de cybersécurité à San Francisco — j''ai étudié l''ingénierie informatique à a university on the East Coast et j''ai déménagé sur la côte ouest il y a environ quinze ans quand la Bay Area était encore à peu près abordable. J''ai gravi les échelons du code au management d''une équipe de trente ingénieurs, et même si les jours de programmation me manquent parfois, j''adore le défi de construire des systèmes et résoudre des problèmes à grande échelle. En dehors du bureau je suis plutôt tranquille — je fais de la randonnée à Marin le week-end, je bricole des projets de domotique que mes amis trouvent ridicules, et je deviens lentement un cuisinier correct après des années de survie au takeout. Je suis un énorme fan des baseball et j''essaie d''attraper autant de matchs que possible à the ballpark. Je suis aussi mentor bénévole pour un bootcamp de code qui aide les reconvertis à entrer dans la tech. Je suis divorcé, pas d''enfants, et à ce stade de ma vie je sais ce qui compte — je cherche quelqu''un de vrai, quelqu''un qui préférerait une conversation honnête autour de tacos qu''un dîner chic où personne ne dit rien de significatif.", "es": "Soy gerente de TI en una empresa de ciberseguridad en San Francisco — estudié ingeniería informática en a university on the East Coast y me mudé al oeste hace unos quince años cuando el Bay Area todavía era algo asequible. He ascendido desde escribir código hasta dirigir un equipo de treinta ingenieros, y aunque a veces extraño los días de programación práctica, me encanta el desafío de construir sistemas y resolver problemas a escala. Fuera de la oficina soy bastante tranquilo — hago senderismo en Marin los fines de semana, juego con proyectos de domótica que mis amigos piensan que son ridículos, y lentamente me estoy convirtiendo en un cocinero casero decente después de años sobreviviendo con comida para llevar. Soy un gran fan de los baseball e intento ir a tantos partidos en the ballpark como pueda. También soy mentor voluntario en un bootcamp de programación que ayuda a personas que cambian de carrera a entrar en tech. Estoy divorciado, sin hijos, y a estas alturas de mi vida sé lo que importa — busco a alguien real, alguien que prefiera una conversación honesta con tacos que una cena elegante donde nadie dice nada significativo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/david_coleman_1.jpg'],
  country_code = 'US',
  city_id = 'san-francisco',
  city_name = 'San Francisco',
  current_country_code = 'US',
  current_city_id = 'san-francisco',
  current_city_name = 'San Francisco',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000078';
