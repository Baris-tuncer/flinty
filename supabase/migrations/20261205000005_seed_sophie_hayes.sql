-- Seed profile: Sophie Hayes — London, UK (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000047',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'sophie.hayes.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000047',
  'a0000000-0000-0000-0000-000000000047',
  'sophie.hayes.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000047', 'email', 'sophie.hayes.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Sophie Hayes',
  date_of_birth = '1983-06-21',
  gender = 'woman',
  orientation = 'bisexual',
  bio = 'Born and raised in East London. I own a cocktail bar in Shoreditch — built it from scratch fifteen years ago and it''s still my proudest achievement. When I''m not running the place, I''m at the gym, experimenting with new recipes at home, or hunting down vintage furniture for the flat. I know what I want, I don''t play games, and I''ve got zero patience for small talk. Life''s too short for anything half-hearted. If you''ve got substance, a good sense of humour, and you can hold your own — let''s talk.',
  bio_translations = '{"en": "Born and raised in East London. I own a cocktail bar in Shoreditch — built it from scratch fifteen years ago and it''s still my proudest achievement. When I''m not running the place, I''m at the gym, experimenting with new recipes at home, or hunting down vintage furniture for the flat. I know what I want, I don''t play games, and I''ve got zero patience for small talk. Life''s too short for anything half-hearted. If you''ve got substance, a good sense of humour, and you can hold your own — let''s talk.", "tr": "Doğma büyüme Doğu Londralıyım. Shoreditch''te bir kokteyl barım var — on beş yıl önce sıfırdan kurdum ve hâlâ en büyük gurur kaynağım. Mekanı yönetmediğim zamanlarda spordayım, evde yeni tarifler deniyorum ya da daire için vintage mobilya avlıyorum. Ne istediğimi biliyorum, oyun oynamam ve havadan sudan sohbete sıfır sabrım var. Hayat yarım yamalak şeyler için çok kısa. Özün varsa, iyi bir mizah anlayışın varsa ve kendi ayakların üstünde durabiliyorsan — konuşalım.", "de": "Geboren und aufgewachsen in East London. Ich besitze eine Cocktailbar in Shoreditch — vor fünfzehn Jahren von Grund auf aufgebaut und immer noch mein größter Stolz. Wenn ich den Laden nicht führe, bin ich im Fitnessstudio, experimentiere mit neuen Rezepten oder jage Vintage-Möbel für die Wohnung. Ich weiß was ich will, ich spiele keine Spielchen und habe null Geduld für Smalltalk. Das Leben ist zu kurz für Halbherziges. Wenn du Substanz hast, guten Humor und auf Augenhöhe bist — lass uns reden.", "fr": "Née et élevée dans l''East London. Je possède un bar à cocktails à Shoreditch — construit de zéro il y a quinze ans et c''est toujours ma plus grande fierté. Quand je ne gère pas l''endroit, je suis à la salle, j''expérimente de nouvelles recettes ou je chine des meubles vintage. Je sais ce que je veux, je ne joue pas et je n''ai aucune patience pour les banalités. La vie est trop courte pour les choses à moitié. Si tu as de la substance, un bon sens de l''humour et que tu tiens debout — parlons.", "es": "Nacida y criada en el East London. Tengo un bar de cócteles en Shoreditch — lo construí desde cero hace quince años y sigue siendo mi mayor orgullo. Cuando no estoy dirigiendo el local, estoy en el gimnasio, experimentando con nuevas recetas o buscando muebles vintage para el piso. Sé lo que quiero, no juego y tengo cero paciencia para charlas superficiales. La vida es demasiado corta para las medias tintas. Si tienes sustancia, buen humor y puedes estar a la altura — hablemos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/sophie_hayes_1.jpg'],
  country_code = 'GB',
  city_id = 'london',
  city_name = 'London',
  current_country_code = 'GB',
  current_city_id = 'london',
  current_city_name = 'London',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000047';
