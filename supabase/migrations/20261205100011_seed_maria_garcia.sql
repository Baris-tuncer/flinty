-- Seed profile: María García — Barcelona, Spain (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000059',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'maria.garcia.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000059',
  'a0000000-0000-0000-0000-000000000059',
  'maria.garcia.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000059', 'email', 'maria.garcia.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'María García',
  date_of_birth = '1974-02-19',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Llevo casi treinta años trabajando como enfermera en un hospital de Barcelona y no cambiaría mi profesión por nada. Es un trabajo duro, pero cada día me recuerda lo que realmente importa en la vida. Fuera del hospital soy otra persona — me encanta bailar salsa los viernes por la noche, perderme por los mercadillos del Born y cocinar paella para toda la familia los domingos. Tengo dos hijos ya mayores que me han enseñado más de lo que yo les enseñé a ellos. A esta altura de la vida sé exactamente lo que quiero y lo que no. Busco a alguien maduro, con buen humor, que sepa disfrutar de las cosas sencillas y que no tenga miedo a empezar algo bonito a cualquier edad.',
  bio_translations = '{"en": "I''ve been working as a nurse at a hospital in Barcelona for almost thirty years and I wouldn''t trade my profession for anything. It''s hard work, but every day reminds me what really matters in life. Outside the hospital I''m a different person — I love dancing salsa on Friday nights, getting lost in the markets of El Born, and making paella for the whole family on Sundays. I have two grown-up kids who''ve taught me more than I ever taught them. At this point in life I know exactly what I want and what I don''t. I''m looking for someone mature, with a good sense of humor, who can enjoy the simple things and isn''t afraid to start something beautiful at any age.", "tr": "Barcelona''da bir hastanede yaklaşık otuz yıldır hemşire olarak çalışıyorum ve mesleğimi hiçbir şeyle değişmezdim. Zor bir iş ama her gün hayatta gerçekten neyin önemli olduğunu hatırlatıyor. Hastane dışında bambaşka biriyim — cuma akşamları salsa dans etmeyi, El Born pazarlarında kaybolmayı ve pazar günleri bütün aileye paella yapmayı seviyorum. İki büyümüş çocuğum var, bana ben onlara öğrettiğimden çok daha fazlasını öğrettiler. Hayatın bu noktasında ne istediğimi ve ne istemediğimi çok iyi biliyorum. Olgun, espri anlayışı olan, basit şeylerin tadını çıkarabilen ve herhangi bir yaşta güzel bir şey başlatmaktan korkmayan birini arıyorum.", "de": "Ich arbeite seit fast dreißig Jahren als Krankenschwester in einem Krankenhaus in Barcelona und würde meinen Beruf gegen nichts eintauschen. Es ist harte Arbeit, aber jeder Tag erinnert mich daran, was wirklich zählt im Leben. Außerhalb des Krankenhauses bin ich ein anderer Mensch — ich liebe es, freitagabends Salsa zu tanzen, mich auf den Märkten von El Born zu verlieren und sonntags Paella für die ganze Familie zu kochen. Ich habe zwei erwachsene Kinder, die mir mehr beigebracht haben, als ich ihnen je beibrachte. An diesem Punkt im Leben weiß ich genau, was ich will und was nicht. Ich suche jemanden Reifen, mit gutem Humor, der die einfachen Dinge genießen kann und keine Angst hat, in jedem Alter etwas Schönes zu beginnen.", "fr": "Je travaille comme infirmière dans un hôpital de Barcelone depuis presque trente ans et je n''échangerais ma profession pour rien au monde. C''est un travail dur, mais chaque jour me rappelle ce qui compte vraiment dans la vie. En dehors de l''hôpital, je suis une autre personne — j''adore danser la salsa le vendredi soir, me perdre dans les marchés du Born et préparer une paella pour toute la famille le dimanche. J''ai deux enfants adultes qui m''ont appris plus que je ne leur ai jamais appris. À ce stade de la vie, je sais exactement ce que je veux et ce que je ne veux pas. Je cherche quelqu''un de mature, avec un bon sens de l''humour, qui sait apprécier les choses simples et qui n''a pas peur de commencer quelque chose de beau à n''importe quel âge.", "es": "Llevo casi treinta años trabajando como enfermera en un hospital de Barcelona y no cambiaría mi profesión por nada. Es un trabajo duro, pero cada día me recuerda lo que realmente importa en la vida. Fuera del hospital soy otra persona — me encanta bailar salsa los viernes por la noche, perderme por los mercadillos del Born y cocinar paella para toda la familia los domingos. Tengo dos hijos ya mayores que me han enseñado más de lo que yo les enseñé a ellos. A esta altura de la vida sé exactamente lo que quiero y lo que no. Busco a alguien maduro, con buen humor, que sepa disfrutar de las cosas sencillas y que no tenga miedo a empezar algo bonito a cualquier edad."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/maria_garcia_1.jpg'],
  country_code = 'ES',
  city_id = 'barcelona',
  city_name = 'Barcelona',
  current_country_code = 'ES',
  current_city_id = 'barcelona',
  current_city_name = 'Barcelona',
  interface_language = 'es',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000059';
