-- Seed profile: Fatou Diallo — Paris, France (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000114',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'fatou.diallo.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000114',
  'a0000000-0000-0000-0000-000000000114',
  'fatou.diallo.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000114', 'email', 'fatou.diallo.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Fatou Diallo',
  date_of_birth = '1999-04-22',
  gender = 'woman',
  orientation = 'straight',
  bio = 'J''ai grandi entre Dakar et Paris et cette double culture est probablement ce qui me définit le mieux — j''ai la chaleur et l''énergie du Sénégal en moi mais Paris est devenue ma ville, celle où j''ai construit ma vie et ma carrière. Je travaille dans la communication pour une maison de mode et j''adore ce métier parce qu''il mêle créativité, relations humaines et stratégie, et chaque jour est différent du précédent ce qui me convient parfaitement parce que je m''ennuie vite dans la routine. En dehors du travail je suis passionnée de photographie argentique et je me promène souvent dans les rues de Paris avec mon vieux Minolta, surtout dans le Marais et autour du Canal Saint-Martin où la lumière est magnifique en fin d''après-midi. J''aime beaucoup cuisiner, surtout des plats sénégalais que ma mère m''a appris — le thiéboudiène et le yassa sont mes spécialités et mes amis ne se font jamais prier pour venir dîner chez moi quand j''annonce que je cuisine. Le week-end on me trouve souvent dans des expositions, des marchés aux puces ou simplement assise en terrasse à Belleville avec un bon livre et un café crème. Paris est une ville qui peut sembler froide au premier abord mais quand on connaît les bons endroits et les bonnes personnes, elle devient la plus chaleureuse du monde.',
  bio_translations = '{"en": "I grew up between Dakar and Paris and this dual culture is probably what defines me best — I have the warmth and energy of Senegal in me but Paris has become my city, the one where I built my life and career. I work in communications for a fashion house and I love this job because it blends creativity, human relations, and strategy, and every day is different from the last which suits me perfectly because I get bored quickly with routine. Outside of work I am passionate about film photography and I often walk through the streets of Paris with my old Minolta, especially in the Marais and around Canal Saint-Martin where the light is beautiful in the late afternoon. I love cooking, especially Senegalese dishes my mother taught me — thiéboudiène and yassa are my specialties and my friends never need convincing to come over for dinner when I announce that I am cooking. On weekends you can usually find me at exhibitions, flea markets, or simply sitting on a terrace in Belleville with a good book and a café crème. Paris is a city that can seem cold at first but when you know the right places and the right people, it becomes the warmest in the world.", "tr": "Dakar ve Paris arasında büyüdüm ve bu çift kültür muhtemelen beni en iyi tanımlayan şey — içimde Senegal''in sıcaklığı ve enerjisi var ama Paris benim şehrim oldu, hayatımı ve kariyerimi kurduğum yer. Bir moda evinde iletişim alanında çalışıyorum ve bu işi çok seviyorum çünkü yaratıcılığı, insan ilişkilerini ve stratejiyi bir araya getiriyor, ve her gün bir öncekinden farklı ki bu bana çok uyuyor çünkü rutinden çabuk sıkılıyorum. İş dışında analog fotoğrafçılığa tutkuyla bağlıyım ve eski Minolta''m ile Paris sokaklarında sık sık yürüyorum, özellikle Marais''de ve Canal Saint-Martin çevresinde çünkü öğleden sonra geç saatlerde oradaki ışık muhteşem. Yemek yapmayı çok seviyorum, özellikle annemin bana öğrettiği Senegal yemeklerini — thiéboudiène ve yassa benim uzmanlık alanlarım ve arkadaşlarım yemek yapacağımı duyurduğumda akşam yemeğine gelmek için hiç ikna edilmeye ihtiyaç duymuyorlar. Hafta sonları genellikle sergilerde, bit pazarlarında ya da Belleville''de bir terasta iyi bir kitap ve café crème ile otururken bulabilirsiniz beni. Paris ilk bakışta soğuk görünebilen bir şehir ama doğru yerleri ve doğru insanları tanıdığınızda dünyanın en sıcak şehrine dönüşüyor.", "de": "Ich bin zwischen Dakar und Paris aufgewachsen und diese doppelte Kultur ist wahrscheinlich das was mich am besten definiert — ich habe die Wärme und Energie Senegals in mir aber Paris ist meine Stadt geworden, die Stadt in der ich mein Leben und meine Karriere aufgebaut habe. Ich arbeite in der Kommunikation für ein Modehaus und liebe diesen Beruf weil er Kreativität, menschliche Beziehungen und Strategie verbindet, und jeder Tag ist anders als der vorherige was mir perfekt passt weil ich mich schnell in der Routine langweile. Außerhalb der Arbeit bin ich leidenschaftlich für analoge Fotografie und laufe oft mit meiner alten Minolta durch die Straßen von Paris, besonders im Marais und rund um den Canal Saint-Martin wo das Licht am späten Nachmittag wunderschön ist. Ich koche sehr gerne, besonders senegalesische Gerichte die meine Mutter mir beigebracht hat — Thiéboudiène und Yassa sind meine Spezialitäten und meine Freunde lassen sich nie zweimal bitten zum Abendessen zu kommen wenn ich ankündige dass ich koche. Am Wochenende findet man mich oft in Ausstellungen, auf Flohmärkten oder einfach auf einer Terrasse in Belleville sitzend mit einem guten Buch und einem Café Crème. Paris ist eine Stadt die auf den ersten Blick kalt wirken kann aber wenn man die richtigen Orte und die richtigen Menschen kennt wird sie zur wärmsten der Welt.", "fr": "J''ai grandi entre Dakar et Paris et cette double culture est probablement ce qui me définit le mieux — j''ai la chaleur et l''énergie du Sénégal en moi mais Paris est devenue ma ville, celle où j''ai construit ma vie et ma carrière. Je travaille dans la communication pour une maison de mode et j''adore ce métier parce qu''il mêle créativité, relations humaines et stratégie, et chaque jour est différent du précédent ce qui me convient parfaitement parce que je m''ennuie vite dans la routine. En dehors du travail je suis passionnée de photographie argentique et je me promène souvent dans les rues de Paris avec mon vieux Minolta, surtout dans le Marais et autour du Canal Saint-Martin où la lumière est magnifique en fin d''après-midi. J''aime beaucoup cuisiner, surtout des plats sénégalais que ma mère m''a appris — le thiéboudiène et le yassa sont mes spécialités et mes amis ne se font jamais prier pour venir dîner chez moi quand j''annonce que je cuisine. Le week-end on me trouve souvent dans des expositions, des marchés aux puces ou simplement assise en terrasse à Belleville avec un bon livre et un café crème. Paris est une ville qui peut sembler froide au premier abord mais quand on connaît les bons endroits et les bonnes personnes, elle devient la plus chaleureuse du monde.", "es": "Crecí entre Dakar y París y esta doble cultura es probablemente lo que mejor me define — tengo la calidez y la energía de Senegal en mí pero París se convirtió en mi ciudad, donde construí mi vida y mi carrera. Trabajo en comunicación para una casa de moda y me encanta este trabajo porque mezcla creatividad, relaciones humanas y estrategia, y cada día es diferente al anterior lo cual me viene perfecto porque me aburro rápido con la rutina. Fuera del trabajo soy apasionada de la fotografía analógica y a menudo camino por las calles de París con mi vieja Minolta, especialmente en el Marais y alrededor del Canal Saint-Martin donde la luz es hermosa a última hora de la tarde. Me encanta cocinar, especialmente platos senegaleses que mi madre me enseñó — el thiéboudiène y el yassa son mis especialidades y mis amigos nunca necesitan que los convenzan para venir a cenar cuando anuncio que voy a cocinar. Los fines de semana suelen encontrarme en exposiciones, mercados de pulgas o simplemente sentada en una terraza en Belleville con un buen libro y un café crème. París es una ciudad que puede parecer fría al principio pero cuando conoces los lugares correctos y las personas correctas se convierte en la más cálida del mundo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/fatou_diallo_1.jpg'],
  country_code = 'FR',
  city_id = 'paris',
  city_name = 'Paris',
  current_country_code = 'FR',
  current_city_id = 'paris',
  current_city_name = 'Paris',
  interface_language = 'fr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000114';
