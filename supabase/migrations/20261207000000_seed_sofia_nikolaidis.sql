-- Seed profile: Sofia Nikolaidis — Athens, Greece (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000089',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'sofia.nikolaidis.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000089',
  'a0000000-0000-0000-0000-000000000089',
  'sofia.nikolaidis.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000089', 'email', 'sofia.nikolaidis.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Sofia Nikolaidis',
  date_of_birth = '1995-02-25',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as an HR manager at a shipping company in Piraeus and I really enjoy the people side of business — helping teams work better together, resolving conflicts, and making sure the workplace is somewhere people actually want to be. I was born and raised in Athens and even though a lot of my friends moved abroad after university I could never bring myself to leave this city; the chaos, the sun, the food, the sea — it all just feels like home in a way nowhere else does. Outside of work you will usually find me at a taverna in Plaka with friends arguing about politics over too much wine, swimming at one of the beaches along the coast on weekends, or walking my dog Milo through the National Garden in the mornings. I am a huge fan of Greek cinema, especially old films from the seventies and eighties, and I try to go to the open-air cinemas as much as possible during summer. I also love cooking and I make a really good moussaka that I learned from my grandmother — it takes forever but it is absolutely worth it. I am looking for someone honest and emotionally mature, someone who knows what they want and is not afraid to show it.',
  bio_translations = '{"en": "I work as an HR manager at a shipping company in Piraeus and I really enjoy the people side of business — helping teams work better together, resolving conflicts, and making sure the workplace is somewhere people actually want to be. I was born and raised in Athens and even though a lot of my friends moved abroad after university I could never bring myself to leave this city; the chaos, the sun, the food, the sea — it all just feels like home in a way nowhere else does. Outside of work you will usually find me at a taverna in Plaka with friends arguing about politics over too much wine, swimming at one of the beaches along the coast on weekends, or walking my dog Milo through the National Garden in the mornings. I am a huge fan of Greek cinema, especially old films from the seventies and eighties, and I try to go to the open-air cinemas as much as possible during summer. I also love cooking and I make a really good moussaka that I learned from my grandmother — it takes forever but it is absolutely worth it. I am looking for someone honest and emotionally mature, someone who knows what they want and is not afraid to show it.", "tr": "Pire''de bir denizcilik şirketinde İK müdürü olarak çalışıyorum ve işin insan tarafını gerçekten seviyorum — ekiplerin daha iyi çalışmasına yardımcı olmak, çatışmaları çözmek ve iş yerini insanların gerçekten olmak istediği bir yer haline getirmek. Atina''da doğdum büyüdüm ve üniversiteden sonra arkadaşlarımın çoğu yurt dışına taşınsa da bu şehri bırakmaya hiç cesaret edemedim; kaos, güneş, yemek, deniz — hepsi başka hiçbir yerin veremeyeceği şekilde ev gibi hissettiriyor. İş dışında genelde Plaka''da arkadaşlarla fazla şarap eşliğinde siyaset tartışırken, hafta sonları sahildeki plajlardan birinde yüzerken ya da sabahları köpeğim Milo''yu Ulusal Bahçe''de gezdirirken bulursunuz beni. Yunan sinemasının büyük hayranıyım, özellikle yetmişler ve seksenlerdeki eski filmler, ve yazın açık hava sinemalarına mümkün olduğunca gitmeye çalışıyorum. Yemek yapmayı da çok seviyorum ve anneanneden öğrendiğim gerçekten iyi bir musakka yapıyorum — çok uzun sürüyor ama kesinlikle buna değer. Dürüst ve duygusal olarak olgun birini arıyorum, ne istediğini bilen ve bunu göstermekten korkmayan birini.", "de": "Ich arbeite als HR-Managerin bei einer Reederei in Piräus und genieße die menschliche Seite des Geschäfts wirklich — Teams dabei zu helfen besser zusammenzuarbeiten, Konflikte zu lösen und sicherzustellen dass der Arbeitsplatz ein Ort ist wo die Leute tatsächlich sein wollen. Ich bin in Athen geboren und aufgewachsen und obwohl viele meiner Freunde nach dem Studium ins Ausland gezogen sind, konnte ich mich nie dazu bringen diese Stadt zu verlassen; das Chaos, die Sonne, das Essen, das Meer — es fühlt sich einfach wie Zuhause an auf eine Art wie kein anderer Ort. Außerhalb der Arbeit findet man mich meistens in einer Taverne in Plaka mit Freunden wo wir bei zu viel Wein über Politik streiten, am Wochenende an einem der Strände an der Küste schwimmen, oder morgens meinen Hund Milo durch den Nationalgarten spazieren führen. Ich bin ein riesiger Fan des griechischen Kinos, besonders der alten Filme aus den Siebzigern und Achtzigern, und im Sommer versuche ich so oft wie möglich ins Freiluftkino zu gehen. Ich liebe auch Kochen und mache eine wirklich gute Moussaka die ich von meiner Großmutter gelernt habe — es dauert ewig aber es lohnt sich absolut. Ich suche jemanden Ehrliches und emotional Reifes, jemanden der weiß was er will und keine Angst hat es zu zeigen.", "fr": "Je travaille comme responsable RH dans une compagnie maritime au Pirée et j''apprécie vraiment le côté humain du business — aider les équipes à mieux travailler ensemble, résoudre les conflits et s''assurer que le lieu de travail est un endroit où les gens veulent vraiment être. Je suis née et j''ai grandi à Athènes et même si beaucoup de mes amis sont partis à l''étranger après l''université, je n''ai jamais pu me résoudre à quitter cette ville ; le chaos, le soleil, la nourriture, la mer — tout ça donne un sentiment de chez-soi qu''on ne trouve nulle part ailleurs. En dehors du travail on me trouve généralement dans une taverne à Plaka avec des amis à débattre de politique avec trop de vin, nager sur une des plages le long de la côte le week-end, ou promener mon chien Milo dans le Jardin National le matin. Je suis une grande fan du cinéma grec, surtout les vieux films des années soixante-dix et quatre-vingt, et j''essaie d''aller au cinéma en plein air le plus possible pendant l''été. J''adore aussi cuisiner et je fais une très bonne moussaka que j''ai apprise de ma grand-mère — ça prend une éternité mais ça en vaut absolument la peine. Je cherche quelqu''un d''honnête et émotionnellement mature, quelqu''un qui sait ce qu''il veut et n''a pas peur de le montrer.", "es": "Trabajo como gerente de RRHH en una empresa naviera en El Pireo y realmente disfruto el lado humano del negocio — ayudar a los equipos a trabajar mejor juntos, resolver conflictos y asegurarme de que el lugar de trabajo sea un sitio donde la gente realmente quiera estar. Nací y crecí en Atenas y aunque muchos de mis amigos se fueron al extranjero después de la universidad, nunca pude decidirme a dejar esta ciudad; el caos, el sol, la comida, el mar — todo simplemente se siente como hogar de una manera que ningún otro lugar puede. Fuera del trabajo generalmente me encontrarás en una taberna en Plaka con amigos discutiendo de política con demasiado vino, nadando en alguna de las playas de la costa los fines de semana, o paseando a mi perro Milo por el Jardín Nacional por las mañanas. Soy gran fan del cine griego, especialmente las películas antiguas de los setenta y ochenta, e intento ir al cine al aire libre lo más posible durante el verano. También me encanta cocinar y hago una muy buena musaka que aprendí de mi abuela — tarda una eternidad pero absolutamente vale la pena. Busco a alguien honesto y emocionalmente maduro, alguien que sepa lo que quiere y no tenga miedo de mostrarlo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/sofia_nikolaidis_1.jpg'],
  country_code = 'GR',
  city_id = 'athens',
  city_name = 'Athens',
  current_country_code = 'GR',
  current_city_id = 'athens',
  current_city_name = 'Athens',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000089';
