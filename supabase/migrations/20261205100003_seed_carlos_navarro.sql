-- Seed profile: Carlos Navarro — Madrid, Spain (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000051',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'carlos.navarro.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000051',
  'a0000000-0000-0000-0000-000000000051',
  'carlos.navarro.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000051', 'email', 'carlos.navarro.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Carlos Navarro',
  date_of_birth = '1980-10-03',
  gender = 'man',
  orientation = 'straight',
  bio = 'Llevo más de veinte años en banca y actualmente dirijo la división de banca privada de una entidad en Madrid. Mi trabajo me ha enseñado a leer a las personas, pero fuera de la oficina prefiero que me sorprendan. Los fines de semana me escapo al campo siempre que puedo, cocino para desconectar y tengo una debilidad confesa por los vinos de Ribera del Duero. Soy padre de dos hijos adolescentes que me mantienen con los pies en la tierra y el humor afilado. Busco a alguien con conversación, con mundo, que sepa disfrutar tanto de una cena tranquila como de un viaje improvisado. La edad me ha quitado las prisas pero no la curiosidad.',
  bio_translations = '{"en": "I''ve spent over twenty years in banking and currently head the private banking division of a firm in Madrid. My job has taught me how to read people, but outside the office I prefer to be surprised. On weekends I escape to the countryside whenever I can, I cook to unwind, and I have a confessed weakness for Ribera del Duero wines. I''m a father of two teenagers who keep me grounded and my humor sharp. I''m looking for someone with substance, with stories, who can enjoy a quiet dinner just as much as an unplanned trip. Age has taken away my rush but not my curiosity.", "tr": "Yirmi yılı aşkın süredir bankacılık sektöründeyim ve şu anda Madrid''de bir kurumun özel bankacılık bölümünü yönetiyorum. İşim bana insanları okumayı öğretti, ama ofis dışında sürprizleri tercih ediyorum. Hafta sonları fırsat buldukça kırsala kaçıyorum, kafamı dinlemek için yemek yapıyorum ve Ribera del Duero şaraplarına karşı itiraf edilmiş bir zaafım var. İki ergen çocuğun babasıyım — ayaklarımı yere bastıran ve espri anlayışımı keskin tutan onlar. Sohbeti olan, dünyayı görmüş, sakin bir akşam yemeğinden de plansız bir seyahatten de keyif alabilen birini arıyorum. Yaş acelemizi aldı ama merakımızı değil.", "de": "Ich bin seit über zwanzig Jahren im Bankwesen tätig und leite derzeit die Private-Banking-Abteilung eines Unternehmens in Madrid. Mein Job hat mir beigebracht, Menschen zu lesen, aber außerhalb des Büros lasse ich mich lieber überraschen. Am Wochenende fliehe ich aufs Land, wann immer es geht, koche zum Abschalten und habe eine eingestandene Schwäche für Ribera-del-Duero-Weine. Ich bin Vater von zwei Teenagern, die mich auf dem Boden halten und meinen Humor schärfen. Ich suche jemanden mit Substanz und Geschichten, der ein ruhiges Abendessen genauso genießen kann wie eine spontane Reise. Das Alter hat mir die Eile genommen, aber nicht die Neugier.", "fr": "J''ai passé plus de vingt ans dans la banque et je dirige actuellement la division banque privée d''un établissement à Madrid. Mon métier m''a appris à lire les gens, mais en dehors du bureau je préfère être surpris. Le week-end, je m''échappe à la campagne dès que possible, je cuisine pour décompresser et j''ai un faible avoué pour les vins de Ribera del Duero. Je suis père de deux adolescents qui me gardent les pieds sur terre et l''humour aiguisé. Je cherche quelqu''un avec de la conversation, du vécu, qui sache apprécier un dîner tranquille autant qu''un voyage improvisé. L''âge m''a enlevé la précipitation mais pas la curiosité.", "es": "Llevo más de veinte años en banca y actualmente dirijo la división de banca privada de una entidad en Madrid. Mi trabajo me ha enseñado a leer a las personas, pero fuera de la oficina prefiero que me sorprendan. Los fines de semana me escapo al campo siempre que puedo, cocino para desconectar y tengo una debilidad confesa por los vinos de Ribera del Duero. Soy padre de dos hijos adolescentes que me mantienen con los pies en la tierra y el humor afilado. Busco a alguien con conversación, con mundo, que sepa disfrutar tanto de una cena tranquila como de un viaje improvisado. La edad me ha quitado las prisas pero no la curiosidad."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/carlos_navarro_1.jpg'],
  country_code = 'ES',
  city_id = 'madrid',
  city_name = 'Madrid',
  current_country_code = 'ES',
  current_city_id = 'madrid',
  current_city_name = 'Madrid',
  interface_language = 'es',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000051';
