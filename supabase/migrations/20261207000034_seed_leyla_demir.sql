-- Seed profile: Leyla Demir — Ankara, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000121',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'leyla.demir.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000121',
  'a0000000-0000-0000-0000-000000000121',
  'leyla.demir.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000121', 'email', 'leyla.demir.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Leyla Demir',
  date_of_birth = '1995-09-23',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Ankara''da özel bir klinikte klinik psikolog olarak çalışıyorum ve bu mesleği seçtiğim için her gün şükrediyorum çünkü insanların hayatlarında gerçek bir fark yaratabildiğimi hissetmek dünyadaki en tatmin edici duygu. Eskişehir''de büyüdüm ve üniversiteyi de orada okudum, master için Ankara''ya geldim ve burada kaldım — Ankara İstanbul kadar hareketli bir şehir değil ama benim için tam doğru tempo, işten sonra huzurlu bir akşam geçirebileceğim, kalabalıkta kaybolmadan yaşayabileceğim bir yer. Kitap okumak benim için nefes almak kadar doğal bir şey, evimin her köşesinde kitap yığınları var ve arkadaşlarım artık bana hediye olarak ne alacaklarını biliyorlar — özellikle psikoloji, felsefe ve çağdaş Türk edebiyatı okuyorum ama iyi yazılmış her şeye açığım. Hafta sonları Ankara''nın sanat galerilerini ve müzelerini keşfetmeyi çok seviyorum, özellikle Çankaya ve Tunalı Hilmi civarındaki küçük sergilere uğramak ve sonra bir kafede oturup gördüklerimi düşünmek benim favori aktivitem. Yemek yapmayı da çok seviyorum, özellikle annemin Eskişehir yemeklerini yapmaya çalışıyorum ama dürüst olmak gerekirse anneminki kadar güzel olmuyor ve muhtemelen olmayacak ama denemeye devam ediyorum. İnsanları dinlemeyi ve anlamayı seven biri olarak hayatımda da aynı derinlikte bir bağ kurabileceğim biriyle karşılaşmayı umuyorum ama acelem yok, doğru şeyler doğru zamanda oluyor.',
  bio_translations = '{"en": "I work as a clinical psychologist at a private clinic in Ankara and I am grateful every day that I chose this profession because feeling that I can make a real difference in people''s lives is the most satisfying feeling in the world. I grew up in Eskişehir and went to university there too, I came to Ankara for my master''s degree and stayed — Ankara is not as lively a city as Istanbul but for me it is exactly the right pace, a place where I can have a peaceful evening after work and live without getting lost in crowds. Reading is as natural to me as breathing, there are piles of books in every corner of my home and my friends already know what to get me as gifts — I especially read psychology, philosophy, and contemporary Turkish literature but I am open to anything well written. On weekends I love exploring Ankara''s art galleries and museums, especially stopping by small exhibitions around Çankaya and Tunalı Hilmi and then sitting in a café thinking about what I saw, that is my favorite activity. I also love cooking, especially trying to make my mother''s Eskişehir dishes but honestly they never turn out as good as hers and probably never will but I keep trying. As someone who loves listening to and understanding people, I hope to meet someone I can build a connection with that same depth in my own life, but I am in no rush because the right things happen at the right time.", "tr": "Ankara''da özel bir klinikte klinik psikolog olarak çalışıyorum ve bu mesleği seçtiğim için her gün şükrediyorum çünkü insanların hayatlarında gerçek bir fark yaratabildiğimi hissetmek dünyadaki en tatmin edici duygu. Eskişehir''de büyüdüm ve üniversiteyi de orada okudum, master için Ankara''ya geldim ve burada kaldım — Ankara İstanbul kadar hareketli bir şehir değil ama benim için tam doğru tempo, işten sonra huzurlu bir akşam geçirebileceğim, kalabalıkta kaybolmadan yaşayabileceğim bir yer. Kitap okumak benim için nefes almak kadar doğal bir şey, evimin her köşesinde kitap yığınları var ve arkadaşlarım artık bana hediye olarak ne alacaklarını biliyorlar — özellikle psikoloji, felsefe ve çağdaş Türk edebiyatı okuyorum ama iyi yazılmış her şeye açığım. Hafta sonları Ankara''nın sanat galerilerini ve müzelerini keşfetmeyi çok seviyorum, özellikle Çankaya ve Tunalı Hilmi civarındaki küçük sergilere uğramak ve sonra bir kafede oturup gördüklerimi düşünmek benim favori aktivitem. Yemek yapmayı da çok seviyorum, özellikle annemin Eskişehir yemeklerini yapmaya çalışıyorum ama dürüst olmak gerekirse anneminki kadar güzel olmuyor ve muhtemelen olmayacak ama denemeye devam ediyorum. İnsanları dinlemeyi ve anlamayı seven biri olarak hayatımda da aynı derinlikte bir bağ kurabileceğim biriyle karşılaşmayı umuyorum ama acelem yok, doğru şeyler doğru zamanda oluyor.", "de": "Ich arbeite als klinische Psychologin in einer Privatpraxis in Ankara und bin jeden Tag dankbar dass ich diesen Beruf gewählt habe weil das Gefühl einen echten Unterschied im Leben von Menschen machen zu können das befriedigendste Gefühl der Welt ist. Ich bin in Eskişehir aufgewachsen und habe dort auch studiert, für meinen Master bin ich nach Ankara gekommen und geblieben — Ankara ist nicht so lebhaft wie Istanbul aber für mich genau das richtige Tempo, ein Ort wo ich nach der Arbeit einen ruhigen Abend haben kann und leben kann ohne in Menschenmassen unterzugehen. Lesen ist für mich so natürlich wie Atmen, in jeder Ecke meiner Wohnung liegen Bücherstapel und meine Freunde wissen längst was sie mir schenken können — ich lese besonders Psychologie, Philosophie und zeitgenössische türkische Literatur bin aber für alles gut Geschriebene offen. Am Wochenende erkunde ich gerne Ankaras Kunstgalerien und Museen, besonders bei kleinen Ausstellungen in der Gegend von Çankaya und Tunalı Hilmi vorbeizuschauen und dann in einem Café zu sitzen und über das Gesehene nachzudenken ist meine Lieblingsbeschäftigung. Ich koche auch sehr gerne, besonders versuche ich die Eskişehir-Gerichte meiner Mutter nachzukochen aber ehrlich gesagt werden sie nie so gut wie ihre und werden es wahrscheinlich auch nie aber ich versuche es weiter. Als jemand der es liebt Menschen zuzuhören und zu verstehen hoffe ich auch in meinem eigenen Leben jemandem zu begegnen mit dem ich eine Verbindung in derselben Tiefe aufbauen kann, aber ich habe keine Eile weil die richtigen Dinge zur richtigen Zeit passieren.", "fr": "Je travaille comme psychologue clinicienne dans une clinique privée à Ankara et je suis reconnaissante chaque jour d''avoir choisi ce métier parce que sentir que je peux faire une vraie différence dans la vie des gens est le sentiment le plus satisfaisant au monde. J''ai grandi à Eskişehir et j''y ai aussi fait mes études, je suis venue à Ankara pour mon master et j''y suis restée — Ankara n''est pas une ville aussi animée qu''Istanbul mais pour moi c''est exactement le bon rythme, un endroit où je peux passer une soirée paisible après le travail et vivre sans me perdre dans la foule. La lecture est pour moi aussi naturelle que respirer, il y a des piles de livres dans chaque coin de mon appartement et mes amis savent déjà quoi m''offrir — je lis surtout de la psychologie, de la philosophie et de la littérature turque contemporaine mais je suis ouverte à tout ce qui est bien écrit. Le week-end j''adore explorer les galeries d''art et les musées d''Ankara, surtout passer par les petites expositions autour de Çankaya et Tunalı Hilmi puis m''asseoir dans un café pour réfléchir à ce que j''ai vu, c''est mon activité préférée. J''adore aussi cuisiner, surtout essayer de faire les plats d''Eskişehir de ma mère mais honnêtement ils ne sont jamais aussi bons que les siens et ne le seront probablement jamais mais je continue d''essayer. En tant que personne qui aime écouter et comprendre les gens, j''espère rencontrer quelqu''un avec qui je pourrai construire un lien de la même profondeur dans ma propre vie, mais je ne suis pas pressée parce que les bonnes choses arrivent au bon moment.", "es": "Trabajo como psicóloga clínica en una clínica privada en Ankara y estoy agradecida cada día de haber elegido esta profesión porque sentir que puedo hacer una diferencia real en la vida de las personas es la sensación más satisfactoria del mundo. Crecí en Eskişehir y también estudié allí, vine a Ankara para mi maestría y me quedé — Ankara no es una ciudad tan animada como Estambul pero para mí es exactamente el ritmo correcto, un lugar donde puedo tener una tarde tranquila después del trabajo y vivir sin perderme entre multitudes. Leer es para mí tan natural como respirar, hay pilas de libros en cada rincón de mi casa y mis amigos ya saben qué regalarme — leo especialmente psicología, filosofía y literatura turca contemporánea pero estoy abierta a cualquier cosa bien escrita. Los fines de semana me encanta explorar las galerías de arte y museos de Ankara, especialmente pasar por pequeñas exposiciones alrededor de Çankaya y Tunalı Hilmi y luego sentarme en un café a pensar en lo que vi, esa es mi actividad favorita. También me encanta cocinar, especialmente intentar hacer los platos de Eskişehir de mi madre pero honestamente nunca quedan tan buenos como los de ella y probablemente nunca lo harán pero sigo intentando. Como alguien que ama escuchar y entender a las personas, espero encontrar a alguien con quien pueda construir una conexión con esa misma profundidad en mi propia vida, pero no tengo prisa porque las cosas correctas pasan en el momento correcto."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/leyla_demir_1.jpg'],
  country_code = 'TR',
  city_id = 'ankara',
  city_name = 'Ankara',
  current_country_code = 'TR',
  current_city_id = 'ankara',
  current_city_name = 'Ankara',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000121';
