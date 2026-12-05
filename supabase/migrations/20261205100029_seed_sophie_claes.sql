-- Seed profile: Sophie Claes — Brussels, Belgium (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000077',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'sophie.claes.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000077',
  'a0000000-0000-0000-0000-000000000077',
  'sophie.claes.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000077', 'email', 'sophie.claes.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Sophie Claes',
  date_of_birth = '1974-04-29',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Je suis avocate en droit de la famille à Bruxelles depuis presque vingt-cinq ans — c''est un métier qui demande beaucoup d''écoute et de patience, mais j''aime profondément aider les gens à traverser les moments difficiles de leur vie. J''ai étudié le droit à Louvain-la-Neuve et j''ai ouvert mon propre cabinet il y a une quinzaine d''années dans le quartier des Marolles. En dehors du travail je suis quelqu''un de très curieux — je lis énormément, surtout des romans francophones et de la littérature scandinave en traduction, je visite des expositions au Bozar presque chaque mois, et j''adore prendre le Thalys pour passer un week-end à Paris sur un coup de tête. Je fais du yoga trois fois par semaine pour garder l''équilibre, et le dimanche c''est sacré — marché aux fleurs, brunch et longue promenade dans le Bois de la Cambre. Je suis divorcée et mes enfants sont grands maintenant. Je cherche un homme cultivé et bienveillant qui a de la conversation, qui sait rire de lui-même et qui comprend qu''à notre âge on sait exactement ce qu''on veut.',
  bio_translations = '{"en": "I''ve been a family law attorney in Brussels for almost twenty-five years — it''s a profession that requires a lot of listening and patience, but I deeply enjoy helping people through the difficult moments of their lives. I studied law and opened my own practice about fifteen years ago in the Marolles district. Outside of work I''m a very curious person — I read a lot, especially French-language novels and Scandinavian literature in translation, I visit exhibitions at Bozar almost every month, and I love taking the Thalys for a spontaneous weekend in Paris. I do yoga three times a week to keep my balance, and Sundays are sacred — flower market, brunch, and a long walk in the Bois de la Cambre. I''m divorced and my children are grown now. I''m looking for a cultured and kind man who has conversation, who can laugh at himself, and who understands that at our age we know exactly what we want.", "tr": "Brüksel''de yaklaşık yirmi beş yıldır aile hukuku avukatıyım — çok fazla dinleme ve sabır gerektiren bir meslek ama insanlara hayatlarının zor anlarında yardımcı olmayı gerçekten seviyorum. Hukuk okudum ve yaklaşık on beş yıl önce Marolles semtinde kendi ofisimi açtım. İş dışında çok meraklı biriyim — çok okuyorum, özellikle Fransızca romanlar ve çeviride İskandinav edebiyatı, neredeyse her ay Bozar''daki sergileri ziyaret ediyorum ve anlık bir kararla Thalys''le Paris''te hafta sonu geçirmeyi seviyorum. Haftada üç kez yoga yapıyorum dengeyi korumak için ve pazar günleri kutsal — çiçek pazarı, brunch ve Bois de la Cambre''da uzun bir yürüyüş. Boşandım ve çocuklarım artık büyüdü. Kültürlü ve nazik, sohbet edebilen, kendine gülebilen ve bizim yaşımızda tam olarak ne istediğimizi bildiğimizi anlayan bir adam arıyorum.", "de": "Ich bin seit fast fünfundzwanzig Jahren Familienrechtsanwältin in Brüssel — es ist ein Beruf, der viel Zuhören und Geduld erfordert, aber ich helfe den Menschen zutiefst gerne durch die schwierigen Momente ihres Lebens. Ich habe Jura studiert und vor etwa fünfzehn Jahren meine eigene Kanzlei im Marolles-Viertel eröffnet. Außerhalb der Arbeit bin ich ein sehr neugieriger Mensch — ich lese sehr viel, besonders französischsprachige Romane und skandinavische Literatur in Übersetzung, besuche fast jeden Monat Ausstellungen im Bozar und liebe es, spontan den Thalys für ein Wochenende in Paris zu nehmen. Ich mache dreimal pro Woche Yoga um mein Gleichgewicht zu halten, und Sonntage sind heilig — Blumenmarkt, Brunch und ein langer Spaziergang im Bois de la Cambre. Ich bin geschieden und meine Kinder sind inzwischen erwachsen. Ich suche einen kultivierten und freundlichen Mann, der Konversation hat, über sich selbst lachen kann und versteht, dass wir in unserem Alter genau wissen, was wir wollen.", "fr": "Je suis avocate en droit de la famille à Bruxelles depuis presque vingt-cinq ans — c''est un métier qui demande beaucoup d''écoute et de patience, mais j''aime profondément aider les gens à traverser les moments difficiles de leur vie. J''ai étudié le droit et j''ai ouvert mon propre cabinet il y a une quinzaine d''années dans le quartier des Marolles. En dehors du travail je suis quelqu''un de très curieux — je lis énormément, surtout des romans francophones et de la littérature scandinave en traduction, je visite des expositions au Bozar presque chaque mois, et j''adore prendre le Thalys pour passer un week-end à Paris sur un coup de tête. Je fais du yoga trois fois par semaine pour garder l''équilibre, et le dimanche c''est sacré — marché aux fleurs, brunch et longue promenade dans le Bois de la Cambre. Je suis divorcée et mes enfants sont grands maintenant. Je cherche un homme cultivé et bienveillant qui a de la conversation, qui sait rire de lui-même et qui comprend qu''à notre âge on sait exactement ce qu''on veut.", "es": "Soy abogada de derecho familiar en Bruselas desde hace casi veinticinco años — es una profesión que requiere mucha escucha y paciencia, pero disfruto profundamente ayudar a las personas en los momentos difíciles de sus vidas. Estudié derecho y abrí mi propio despacho hace unos quince años en el barrio de Marolles. Fuera del trabajo soy una persona muy curiosa — leo muchísimo, especialmente novelas francófonas y literatura escandinava en traducción, visito exposiciones en Bozar casi cada mes y me encanta tomar el Thalys para pasar un fin de semana espontáneo en París. Hago yoga tres veces por semana para mantener el equilibrio, y los domingos son sagrados — mercado de flores, brunch y un largo paseo por el Bois de la Cambre. Estoy divorciada y mis hijos ya son mayores. Busco un hombre culto y amable que tenga conversación, sepa reírse de sí mismo y entienda que a nuestra edad sabemos exactamente lo que queremos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/sophie_claes_1.jpg'],
  country_code = 'BE',
  city_id = 'brussels',
  city_name = 'Brussels',
  current_country_code = 'BE',
  current_city_id = 'brussels',
  current_city_name = 'Brussels',
  interface_language = 'fr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000077';
