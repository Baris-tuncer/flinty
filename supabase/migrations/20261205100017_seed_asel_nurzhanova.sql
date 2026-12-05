-- Seed profile: Asel Nurzhanova — Stuttgart, Germany / from Almaty, Kazakhstan (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000065',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'asel.nurzhanova.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000065',
  'a0000000-0000-0000-0000-000000000065',
  'asel.nurzhanova.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000065', 'email', 'asel.nurzhanova.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Asel Nurzhanova',
  date_of_birth = '2004-09-05',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Ich mache meinen PhD in Maschinenbau an der Uni Stuttgart — ja, ich bin jung dafür, aber ich habe mein Studium in Almaty mit 19 abgeschlossen und bin direkt nach Deutschland gekommen. Meine Forschung dreht sich um nachhaltige Antriebssysteme und es fasziniert mich jeden Tag aufs Neue. Außerhalb des Labors bin ich ein ganz normaler Mensch — ich gehe gerne ins Kino, koche kasachische Gerichte für meine WG-Mitbewohner und erkunde am Wochenende die Umgebung mit dem Auto. Ich spreche Kasachisch, Russisch, Englisch und Deutsch und fühle mich in Stuttgart mittlerweile richtig zuhause. Ich suche jemanden, der neugierig ist, der meine Ambitionen versteht und der auch mal über sich selbst lachen kann.',
  bio_translations = '{"en": "I''m doing my PhD in mechanical engineering at the University of Stuttgart — yes, I''m young for it, but I finished my degree in Almaty at 19 and came straight to Germany. My research focuses on sustainable propulsion systems and it fascinates me every single day. Outside the lab I''m a completely normal person — I like going to the cinema, cooking Kazakh dishes for my flatmates, and exploring the region by car on weekends. I speak Kazakh, Russian, English and German and Stuttgart really feels like home now. Looking for someone who''s curious, who understands my ambitions, and who can laugh at themselves too.", "tr": "Stuttgart Üniversitesi''nde makine mühendisliği alanında doktora yapıyorum — evet, bunun için gencim ama Almaty''da 19 yaşında mezun oldum ve direkt Almanya''ya geldim. Araştırmam sürdürülebilir tahrik sistemleri üzerine ve beni her gün yeniden büyülüyor. Laboratuvar dışında gayet normal biriyim — sinemaya gitmeyi, ev arkadaşlarıma Kazak yemekleri yapmayı ve hafta sonları arabayla çevreyi keşfetmeyi seviyorum. Kazakça, Rusça, İngilizce ve Almanca konuşuyorum ve Stuttgart artık gerçekten evim gibi hissettiriyor. Meraklı, hırslarımı anlayan ve kendine de gülebilen birini arıyorum.", "de": "Ich mache meinen PhD in Maschinenbau an der Uni Stuttgart — ja, ich bin jung dafür, aber ich habe mein Studium in Almaty mit 19 abgeschlossen und bin direkt nach Deutschland gekommen. Meine Forschung dreht sich um nachhaltige Antriebssysteme und es fasziniert mich jeden Tag aufs Neue. Außerhalb des Labors bin ich ein ganz normaler Mensch — ich gehe gerne ins Kino, koche kasachische Gerichte für meine WG-Mitbewohner und erkunde am Wochenende die Umgebung mit dem Auto. Ich spreche Kasachisch, Russisch, Englisch und Deutsch und fühle mich in Stuttgart mittlerweile richtig zuhause. Ich suche jemanden, der neugierig ist, der meine Ambitionen versteht und der auch mal über sich selbst lachen kann.", "fr": "Je fais mon doctorat en génie mécanique à l''Université de Stuttgart — oui, je suis jeune pour ça, mais j''ai terminé mes études à Almaty à 19 ans et je suis venue directement en Allemagne. Ma recherche porte sur les systèmes de propulsion durables et ça me fascine chaque jour. En dehors du labo, je suis une personne tout à fait normale — j''aime aller au cinéma, cuisiner des plats kazakhs pour mes colocataires et explorer la région en voiture le week-end. Je parle kazakh, russe, anglais et allemand et Stuttgart est vraiment devenu chez moi. Je cherche quelqu''un de curieux, qui comprend mes ambitions et qui sait rire de lui-même.", "es": "Estoy haciendo mi doctorado en ingeniería mecánica en la Universidad de Stuttgart — sí, soy joven para ello, pero terminé mis estudios en Almaty a los 19 y vine directamente a Alemania. Mi investigación se centra en sistemas de propulsión sostenibles y me fascina cada día. Fuera del laboratorio soy una persona completamente normal — me gusta ir al cine, cocinar platos kazajos para mis compañeros de piso y explorar la región en coche los fines de semana. Hablo kazajo, ruso, inglés y alemán y Stuttgart ya se siente como mi hogar. Busco a alguien curioso, que entienda mis ambiciones y que también sepa reírse de sí mismo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/asel_nurzhanova_1.jpg'],
  country_code = 'KZ',
  city_id = 'almaty',
  city_name = 'Almaty',
  current_country_code = 'DE',
  current_city_id = 'stuttgart',
  current_city_name = 'Stuttgart',
  interface_language = 'de',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000065';
