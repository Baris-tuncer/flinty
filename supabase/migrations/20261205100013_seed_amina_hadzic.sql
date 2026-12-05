-- Seed profile: Amina Hadžić — Sarajevo, Bosnia and Herzegovina (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000061',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'amina.hadzic.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000061',
  'a0000000-0000-0000-0000-000000000061',
  'amina.hadzic.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000061', 'email', 'amina.hadzic.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Amina Hadžić',
  date_of_birth = '1983-08-11',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Personal trainer based in Sarajevo — I''ve been in the fitness world for over fifteen years and I still get the same rush helping someone hit a goal they thought was impossible. I''m a mother of four, which means my days are a beautiful chaos of school runs, meal prep, training sessions, and somehow finding five minutes to drink my coffee while it''s still hot. Fitness isn''t just my job, it''s how I stay sane. On the rare quiet evening I love cooking Bosnian comfort food, watching a good documentary, or walking along the Miljacka river when the city gets calm. I speak Bosnian, English and some Turkish. Looking for someone who takes care of themselves, has a sense of humor about the mess of everyday life, and isn''t afraid of a woman who can outlift him at the gym.',
  bio_translations = '{"en": "Personal trainer based in Sarajevo — I''ve been in the fitness world for over fifteen years and I still get the same rush helping someone hit a goal they thought was impossible. I''m a mother of four, which means my days are a beautiful chaos of school runs, meal prep, training sessions, and somehow finding five minutes to drink my coffee while it''s still hot. Fitness isn''t just my job, it''s how I stay sane. On the rare quiet evening I love cooking Bosnian comfort food, watching a good documentary, or walking along the Miljacka river when the city gets calm. I speak Bosnian, English and some Turkish. Looking for someone who takes care of themselves, has a sense of humor about the mess of everyday life, and isn''t afraid of a woman who can outlift him at the gym.", "tr": "Saraybosna''da kişisel antrenörüm — on beş yılı aşkın süredir fitness dünyasındayım ve birine imkansız sandığı bir hedefe ulaştırdığımda hâlâ aynı heyecanı yaşıyorum. Dört çocuk annesiyim, yani günlerim okul servisleri, yemek hazırlığı, antrenman seansları ve bir şekilde kahvemi sıcakken içecek beş dakika bulmaktan oluşan güzel bir kaos. Fitness sadece işim değil, aklımı koruma yöntemim. Nadir sakin akşamlarda Boşnak ev yemekleri pişirmeyi, güzel bir belgesel izlemeyi ya da şehir sakinleştiğinde Miljacka nehri boyunca yürümeyi seviyorum. Boşnakça, İngilizce ve biraz Türkçe konuşuyorum. Kendine bakan, günlük hayatın kaosuna gülebilen ve spor salonunda kendisinden daha çok kaldıran bir kadından korkmayan birini arıyorum.", "de": "Personal Trainerin in Sarajevo — ich bin seit über fünfzehn Jahren in der Fitnesswelt und es gibt mir immer noch den gleichen Kick, jemandem zu helfen, ein Ziel zu erreichen, das er für unmöglich hielt. Ich bin Mutter von vier Kindern, was bedeutet, dass meine Tage ein wunderschönes Chaos aus Schulfahrten, Meal Prep, Trainingseinheiten und dem Versuch sind, fünf Minuten zu finden, um meinen Kaffee noch warm zu trinken. Fitness ist nicht nur mein Job, es hält mich bei Verstand. An seltenen ruhigen Abenden koche ich gerne bosnisches Soulfood, schaue eine gute Doku oder spaziere am Fluss Miljacka entlang, wenn die Stadt ruhig wird. Ich spreche Bosnisch, Englisch und etwas Türkisch. Ich suche jemanden, der auf sich achtet, Humor hat und keine Angst vor einer Frau hat, die im Fitnessstudio mehr stemmt als er.", "fr": "Coach sportive à Sarajevo — je suis dans le monde du fitness depuis plus de quinze ans et j''ai toujours le même frisson quand j''aide quelqu''un à atteindre un objectif qu''il croyait impossible. Je suis mère de quatre enfants, ce qui signifie que mes journées sont un beau chaos de courses à l''école, préparation de repas, séances d''entraînement et trouver cinq minutes pour boire mon café encore chaud. Le fitness n''est pas que mon métier, c''est ce qui me garde saine d''esprit. Les rares soirs tranquilles, j''aime cuisiner des plats bosniaques réconfortants, regarder un bon documentaire ou marcher le long de la Miljacka quand la ville se calme. Je parle bosniaque, anglais et un peu de turc. Je cherche quelqu''un qui prend soin de lui, qui a de l''humour face au chaos du quotidien et qui n''a pas peur d''une femme qui soulève plus que lui à la salle.", "es": "Entrenadora personal en Sarajevo — llevo más de quince años en el mundo del fitness y todavía siento la misma emoción al ayudar a alguien a alcanzar una meta que creía imposible. Soy madre de cuatro hijos, lo que significa que mis días son un hermoso caos de llevar a los niños al colegio, preparar comidas, sesiones de entrenamiento y encontrar cinco minutos para tomarme el café aún caliente. El fitness no es solo mi trabajo, es lo que me mantiene cuerda. En las raras noches tranquilas me encanta cocinar comida casera bosnia, ver un buen documental o caminar por el río Miljacka cuando la ciudad se calma. Hablo bosnio, inglés y algo de turco. Busco a alguien que se cuide, que tenga sentido del humor ante el caos cotidiano y que no le asuste una mujer que levanta más que él en el gimnasio."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/amina_hadzic_1.jpg'],
  country_code = 'BA',
  city_id = 'sarajevo',
  city_name = 'Sarajevo',
  current_country_code = 'BA',
  current_city_id = 'sarajevo',
  current_city_name = 'Sarajevo',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000061';
