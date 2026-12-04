-- Seed profile: Daryna Koval — Hamburg, Germany / from Kyiv (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000046',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'daryna.koval.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000046',
  'a0000000-0000-0000-0000-000000000046',
  'daryna.koval.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000046', 'email', 'daryna.koval.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Daryna Koval',
  date_of_birth = '1999-09-03',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Aus Kyjiw, seit drei Jahren in Hamburg. Ich bin Make-up-Artistin und arbeite mit Modemarken und Fotografen zusammen — jedes Gesicht erzählt eine andere Geschichte und ich liebe es, sie sichtbar zu machen. Nach der Arbeit findet man mich meistens in einem gemütlichen Café mit einem guten Buch oder am Hafen bei Sonnenuntergang. Ich reise leidenschaftlich gern und habe schon in vier Ländern gelebt. Ich suche jemanden mit Humor, Tiefgang und dem Mut, einfach mal spontan zu sein.',
  bio_translations = '{"en": "From Kyiv, living in Hamburg for three years. I''m a makeup artist working with fashion brands and photographers — every face tells a different story and I love making them visible. After work you''ll mostly find me in a cozy café with a good book or at the harbor watching the sunset. I''m passionate about traveling and have lived in four countries. Looking for someone with humor, depth, and the courage to just be spontaneous.", "tr": "Kyiv''den, üç yıldır Hamburg''dayım. Makyaj sanatçısıyım, moda markaları ve fotoğrafçılarla çalışıyorum — her yüz farklı bir hikaye anlatıyor ve onları görünür kılmayı seviyorum. İş sonrası genellikle güzel bir kafede kitapla ya da limanda gün batımını izlerken bulursunuz beni. Seyahat tutkusu dört farklı ülkede yaşamamı sağladı. Mizah duygusu olan, derinlikli ve spontane olmaya cesaret eden birini arıyorum.", "de": "Aus Kyjiw, seit drei Jahren in Hamburg. Ich bin Make-up-Artistin und arbeite mit Modemarken und Fotografen zusammen — jedes Gesicht erzählt eine andere Geschichte und ich liebe es, sie sichtbar zu machen. Nach der Arbeit findet man mich meistens in einem gemütlichen Café mit einem guten Buch oder am Hafen bei Sonnenuntergang. Ich reise leidenschaftlich gern und habe schon in vier Ländern gelebt. Ich suche jemanden mit Humor, Tiefgang und dem Mut, einfach mal spontan zu sein.", "fr": "De Kyiv, installée à Hambourg depuis trois ans. Je suis maquilleuse et je travaille avec des marques de mode et des photographes — chaque visage raconte une histoire différente et j''adore les rendre visibles. Après le travail, on me trouve souvent dans un café cosy avec un bon livre ou au port au coucher du soleil. J''ai la passion du voyage et j''ai vécu dans quatre pays. Je cherche quelqu''un avec de l''humour, de la profondeur et le courage d''être spontané.", "es": "De Kiev, viviendo en Hamburgo desde hace tres años. Soy maquilladora y trabajo con marcas de moda y fotógrafos — cada rostro cuenta una historia diferente y me encanta hacerlas visibles. Después del trabajo me encontrarás en un café acogedor con un buen libro o en el puerto viendo el atardecer. Me apasiona viajar y he vivido en cuatro países. Busco a alguien con humor, profundidad y el coraje de ser espontáneo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/daryna_koval_1.jpg'],
  country_code = 'UA',
  city_id = 'kyiv',
  city_name = 'Kyiv',
  current_country_code = 'DE',
  current_city_id = 'hamburg',
  current_city_name = 'Hamburg',
  interface_language = 'de',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000046';
