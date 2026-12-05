-- Seed profile: Nina Volkov — Berlin, Germany / from Saint Petersburg (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000064',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'nina.volkov.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000064',
  'a0000000-0000-0000-0000-000000000064',
  'nina.volkov.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000064', 'email', 'nina.volkov.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Nina Volkov',
  date_of_birth = '1995-06-19',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Ich arbeite als Barkeeperin in einer Cocktailbar in Kreuzberg — die Nächte sind lang, aber es gibt keinen besseren Ort, um interessante Menschen kennenzulernen. Ursprünglich komme ich aus Sankt Petersburg, aber Berlin ist seit vier Jahren mein Zuhause und ich liebe diese Stadt für ihr kreatives Chaos. Tagsüber schlafe ich meistens aus, gehe ins Fitnessstudio oder streife durch Flohmärkte und Vintage-Läden. Ich spreche Russisch, Deutsch und Englisch und sammle Geschichten von jedem Ort, an dem ich war. Ich bin ruhiger als man denkt, wenn man mich hinter der Bar sieht — ich mag lange Gespräche genauso wie laute Nächte. Ich suche jemanden, der seinen eigenen Rhythmus hat, der offen ist und der versteht, dass Freitagabend für mich Montag ist.',
  bio_translations = '{"en": "I work as a bartender at a cocktail bar in Kreuzberg — the nights are long, but there''s no better place to meet interesting people. Originally from Saint Petersburg, but Berlin has been my home for four years and I love this city for its creative chaos. During the day I usually sleep in, hit the gym, or browse flea markets and vintage shops. I speak Russian, German and English and I collect stories from every place I''ve been. I''m quieter than you''d think seeing me behind the bar — I like long conversations just as much as loud nights. Looking for someone who has their own rhythm, who''s open-minded and understands that Friday night is my Monday.", "tr": "Kreuzberg''deki bir kokteyl barda barmen olarak çalışıyorum — geceler uzun ama ilginç insanlarla tanışmak için bundan daha iyi bir yer yok. Aslen Sankt Petersburg''luyum ama dört yıldır Berlin evim ve bu şehri yaratıcı kaosu için seviyorum. Gündüzleri genellikle geç kalkıyorum, spor salonuna gidiyorum ya da bit pazarları ve vintage dükkânları geziyorum. Rusça, Almanca ve İngilizce konuşuyorum ve gittiğim her yerden hikayeler biriktiriyorum. Barın arkasında göründüğümden daha sakiğimdir — uzun sohbetleri gürültülü geceler kadar seviyorum. Kendi ritmi olan, açık fikirli ve cuma gecesinin benim pazartesim olduğunu anlayan birini arıyorum.", "de": "Ich arbeite als Barkeeperin in einer Cocktailbar in Kreuzberg — die Nächte sind lang, aber es gibt keinen besseren Ort, um interessante Menschen kennenzulernen. Ursprünglich komme ich aus Sankt Petersburg, aber Berlin ist seit vier Jahren mein Zuhause und ich liebe diese Stadt für ihr kreatives Chaos. Tagsüber schlafe ich meistens aus, gehe ins Fitnessstudio oder streife durch Flohmärkte und Vintage-Läden. Ich spreche Russisch, Deutsch und Englisch und sammle Geschichten von jedem Ort, an dem ich war. Ich bin ruhiger als man denkt, wenn man mich hinter der Bar sieht — ich mag lange Gespräche genauso wie laute Nächte. Ich suche jemanden, der seinen eigenen Rhythmus hat, der offen ist und der versteht, dass Freitagabend für mich Montag ist.", "fr": "Je travaille comme barman dans un bar à cocktails à Kreuzberg — les nuits sont longues, mais il n''y a pas de meilleur endroit pour rencontrer des gens intéressants. Originaire de Saint-Pétersbourg, mais Berlin est mon chez-moi depuis quatre ans et j''adore cette ville pour son chaos créatif. La journée, je fais généralement la grasse matinée, je vais à la salle ou je chine dans les marchés aux puces et les boutiques vintage. Je parle russe, allemand et anglais et je collectionne les histoires de chaque endroit où je suis passée. Je suis plus calme qu''on ne le penserait en me voyant derrière le bar — j''aime les longues conversations autant que les nuits bruyantes. Je cherche quelqu''un qui a son propre rythme, ouvert d''esprit et qui comprend que le vendredi soir c''est mon lundi.", "es": "Trabajo como camarera de cócteles en un bar de Kreuzberg — las noches son largas, pero no hay mejor lugar para conocer gente interesante. Originalmente de San Petersburgo, pero Berlín ha sido mi hogar durante cuatro años y amo esta ciudad por su caos creativo. Durante el día suelo dormir hasta tarde, voy al gimnasio o recorro mercadillos y tiendas vintage. Hablo ruso, alemán e inglés y colecciono historias de cada lugar donde he estado. Soy más tranquila de lo que se pensaría viéndome detrás de la barra — me gustan las conversaciones largas tanto como las noches ruidosas. Busco a alguien que tenga su propio ritmo, que sea abierto y que entienda que el viernes por la noche es mi lunes."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/nina_volkov_1.jpg'],
  country_code = 'RU',
  city_id = 'saint-petersburg',
  city_name = 'Saint Petersburg',
  current_country_code = 'DE',
  current_city_id = 'berlin',
  current_city_name = 'Berlin',
  interface_language = 'de',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000064';
