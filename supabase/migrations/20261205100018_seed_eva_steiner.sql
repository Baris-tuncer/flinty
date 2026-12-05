-- Seed profile: Eva Steiner — Vienna, Austria (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000066',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'eva.steiner.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000066',
  'a0000000-0000-0000-0000-000000000066',
  'eva.steiner.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000066', 'email', 'eva.steiner.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Eva Steiner',
  date_of_birth = '1973-11-02',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Ich bin Professorin für Kulturwissenschaften an einer Universität in Wien — seit über zwanzig Jahren unterrichte ich und es wird nie langweilig, weil jede Generation ihre eigene Art hat, die Welt zu sehen. Meine Forschung dreht sich um Migration und kulturelle Identität in Europa, ein Thema, das mir auch persönlich am Herzen liegt. Außerhalb der Uni bin ich ein Mensch, der das Leben nicht zu ernst nimmt — ich trage Leoparden-Sneakers zu schwarzen Kleidern, gehe samstags auf den Naschmarkt und trinke meinen Kaffee am liebsten im Café Central mit einem guten Buch. Ich bin geschieden, meine Tochter studiert in Berlin, und ich genieße die Freiheit, mein Leben nach meinen eigenen Regeln zu gestalten. Ich suche keinen Prinzen, sondern einen interessanten Menschen mit eigenem Kopf, der gerne diskutiert, gerne lacht und versteht, dass das Leben mit fünfzig erst richtig spannend wird.',
  bio_translations = '{"en": "I''m a professor of cultural studies at a university in Vienna — I''ve been teaching for over twenty years and it never gets boring because every generation has its own way of seeing the world. My research focuses on migration and cultural identity in Europe, a topic that''s also close to my heart personally. Outside the university I''m someone who doesn''t take life too seriously — I wear leopard sneakers with black dresses, go to the Naschmarkt on Saturdays, and prefer drinking my coffee at Café Central with a good book. I''m divorced, my daughter studies in Berlin, and I enjoy the freedom of shaping my life by my own rules. I''m not looking for a prince, just an interesting person with their own mind who likes to debate, likes to laugh, and understands that life really gets exciting after fifty.", "tr": "Viyana''da bir üniversitede kültür bilimi profesörüyüm — yirmi yılı aşkın süredir ders veriyorum ve her neslin dünyayı görme biçimi farklı olduğu için asla sıkıcı olmuyor. Araştırmam Avrupa''da göç ve kültürel kimlik üzerine, kişisel olarak da kalbime yakın bir konu. Üniversite dışında hayatı çok ciddiye almayan biriyim — siyah elbiselere leopar spor ayakkabı giyiyorum, cumartesi günleri Naschmarkt''a gidiyorum ve kahvemi en çok Café Central''de güzel bir kitapla içmeyi seviyorum. Boşandım, kızım Berlin''de okuyor ve hayatımı kendi kurallarıma göre şekillendirmenin özgürlüğünü yaşıyorum. Prens aramıyorum, sadece kendi kafası olan, tartışmayı seven, gülmeyi seven ve ellisinden sonra hayatın gerçekten heyecanlı hale geldiğini anlayan ilginç bir insan arıyorum.", "de": "Ich bin Professorin für Kulturwissenschaften an einer Universität in Wien — seit über zwanzig Jahren unterrichte ich und es wird nie langweilig, weil jede Generation ihre eigene Art hat, die Welt zu sehen. Meine Forschung dreht sich um Migration und kulturelle Identität in Europa, ein Thema, das mir auch persönlich am Herzen liegt. Außerhalb der Uni bin ich ein Mensch, der das Leben nicht zu ernst nimmt — ich trage Leoparden-Sneakers zu schwarzen Kleidern, gehe samstags auf den Naschmarkt und trinke meinen Kaffee am liebsten im Café Central mit einem guten Buch. Ich bin geschieden, meine Tochter studiert in Berlin, und ich genieße die Freiheit, mein Leben nach meinen eigenen Regeln zu gestalten. Ich suche keinen Prinzen, sondern einen interessanten Menschen mit eigenem Kopf, der gerne diskutiert, gerne lacht und versteht, dass das Leben mit fünfzig erst richtig spannend wird.", "fr": "Je suis professeure d''études culturelles dans une université à Vienne — j''enseigne depuis plus de vingt ans et ça ne devient jamais ennuyeux parce que chaque génération a sa propre façon de voir le monde. Ma recherche porte sur la migration et l''identité culturelle en Europe, un sujet qui me tient aussi personnellement à cœur. En dehors de la fac, je suis quelqu''un qui ne prend pas la vie trop au sérieux — je porte des baskets léopard avec des robes noires, je vais au Naschmarkt le samedi et je préfère boire mon café au Café Central avec un bon livre. Je suis divorcée, ma fille étudie à Berlin, et je savoure la liberté de façonner ma vie selon mes propres règles. Je ne cherche pas un prince mais une personne intéressante avec sa propre tête, qui aime débattre, rire et qui comprend que la vie devient vraiment passionnante après cinquante ans.", "es": "Soy profesora de estudios culturales en una universidad de Viena — llevo más de veinte años dando clases y nunca se vuelve aburrido porque cada generación tiene su propia forma de ver el mundo. Mi investigación se centra en la migración y la identidad cultural en Europa, un tema que también me toca personalmente. Fuera de la universidad soy alguien que no se toma la vida demasiado en serio — llevo zapatillas de leopardo con vestidos negros, voy al Naschmarkt los sábados y prefiero tomar mi café en el Café Central con un buen libro. Estoy divorciada, mi hija estudia en Berlín y disfruto de la libertad de moldear mi vida según mis propias reglas. No busco un príncipe, sino una persona interesante con cabeza propia, que le guste debatir, reír y que entienda que la vida realmente se pone emocionante después de los cincuenta."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/eva_steiner_1.jpg'],
  country_code = 'AT',
  city_id = 'vienna',
  city_name = 'Vienna',
  current_country_code = 'AT',
  current_city_id = 'vienna',
  current_city_name = 'Vienna',
  interface_language = 'de',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000066';
