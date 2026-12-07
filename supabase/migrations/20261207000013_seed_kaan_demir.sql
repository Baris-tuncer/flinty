-- Seed profile: Kaan Demir — Ankara, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000102',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'kaan.demir.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000102',
  'a0000000-0000-0000-0000-000000000102',
  'kaan.demir.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000102', 'email', 'kaan.demir.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Kaan Demir',
  date_of_birth = '1991-04-07',
  gender = 'man',
  orientation = 'straight',
  bio = 'Ankara''da bir üretim firmasında endüstri mühendisi olarak çalışıyorum, üretim hatlarının verimliliğini artırmak ve süreçleri optimize etmek benim asıl işim ve bunu yaparken gerçekten keyif alıyorum çünkü küçük bir değişikliğin büyük bir fark yarattığını görmek beni çok tatmin ediyor. Mühendislik fakültesini bitirdikten sonra birkaç farklı sektörde çalıştım ama sonunda üretim tarafında karar kıldım çünkü somut bir şeylerin ortaya çıkmasına katkıda bulunmak bana daha anlamlı geliyor. Ankara''da doğdum büyüdüm ve bu şehri çoğu insanın düşündüğünden daha çok seviyorum — evet İstanbul kadar hareketli değil ama Ankara''nın kendine has bir sakinliği ve düzeni var ki ben bunu tercih ediyorum. Hafta sonları Beynam Ormanı''nda veya Eymir Gölü çevresinde yürüyüş yapmayı seviyorum, doğada vakit geçirmek kafamı toparlamamın en iyi yolu. Satranç oynamayı çok seviyorum, online turnuvalara katılıyorum ve iş arkadaşlarımla öğle aralarında hızlı maçlar yapıyoruz ki bu ofisteki en eğlenceli aktivitemiz. Podcast dinlemeye bayılıyorum, özellikle bilim, tarih ve teknoloji üzerine olanlar — yürüyüş yaparken veya araba sürerken her zaman kulaklığımda bir şeyler çalıyor. Yemek yapmayı da seviyorum, özellikle Ankara tava ve mantı konusunda iddialıyım. Sakin ama espritüel birini arıyorum, beraber hem derin sohbetler edebileceğimiz hem de sessizliğin tadını çıkarabileceğimiz birini.',
  bio_translations = '{"en": "I work as an industrial engineer at a manufacturing company in Ankara, improving production line efficiency and optimizing processes is my main job and I genuinely enjoy it because seeing a small change make a big difference is incredibly satisfying. After finishing engineering school I worked in a few different industries but eventually settled on manufacturing because contributing to something tangible being created feels more meaningful to me. I was born and raised in Ankara and I love this city more than most people think — yes it is not as lively as Istanbul but Ankara has its own calm and order which I actually prefer. On weekends I love hiking in Beynam Forest or around Eymir Lake, spending time in nature is the best way for me to clear my head. I really enjoy playing chess, I participate in online tournaments and play quick matches with coworkers during lunch breaks which is our most fun office activity. I am a big podcast listener, especially ones about science, history, and technology — I always have something playing in my headphones while walking or driving. I also enjoy cooking, especially Ankara tava and mantı which I am quite proud of. I am looking for someone calm but witty, someone I can have deep conversations with but also enjoy comfortable silence together.", "tr": "Ankara''da bir üretim firmasında endüstri mühendisi olarak çalışıyorum, üretim hatlarının verimliliğini artırmak ve süreçleri optimize etmek benim asıl işim ve bunu yaparken gerçekten keyif alıyorum çünkü küçük bir değişikliğin büyük bir fark yarattığını görmek beni çok tatmin ediyor. Mühendislik fakültesini bitirdikten sonra birkaç farklı sektörde çalıştım ama sonunda üretim tarafında karar kıldım çünkü somut bir şeylerin ortaya çıkmasına katkıda bulunmak bana daha anlamlı geliyor. Ankara''da doğdum büyüdüm ve bu şehri çoğu insanın düşündüğünden daha çok seviyorum — evet İstanbul kadar hareketli değil ama Ankara''nın kendine has bir sakinliği ve düzeni var ki ben bunu tercih ediyorum. Hafta sonları Beynam Ormanı''nda veya Eymir Gölü çevresinde yürüyüş yapmayı seviyorum, doğada vakit geçirmek kafamı toparlamamın en iyi yolu. Satranç oynamayı çok seviyorum, online turnuvalara katılıyorum ve iş arkadaşlarımla öğle aralarında hızlı maçlar yapıyoruz ki bu ofisteki en eğlenceli aktivitemiz. Podcast dinlemeye bayılıyorum, özellikle bilim, tarih ve teknoloji üzerine olanlar — yürüyüş yaparken veya araba sürerken her zaman kulaklığımda bir şeyler çalıyor. Yemek yapmayı da seviyorum, özellikle Ankara tava ve mantı konusunda iddialıyım. Sakin ama espritüel birini arıyorum, beraber hem derin sohbetler edebileceğimiz hem de sessizliğin tadını çıkarabileceğimiz birini.", "de": "Ich arbeite als Wirtschaftsingenieur bei einem Produktionsunternehmen in Ankara, die Effizienz von Produktionslinien zu verbessern und Prozesse zu optimieren ist meine Hauptaufgabe und ich genieße es wirklich weil es unglaublich befriedigend ist zu sehen wie eine kleine Änderung einen großen Unterschied macht. Nach dem Ingenieurstudium habe ich in verschiedenen Branchen gearbeitet aber mich schließlich für die Fertigung entschieden weil es sich bedeutungsvoller anfühlt zu etwas Greifbarem beizutragen. Ich bin in Ankara geboren und aufgewachsen und liebe diese Stadt mehr als die meisten Leute denken — ja sie ist nicht so lebhaft wie Istanbul aber Ankara hat seine eigene Ruhe und Ordnung die ich tatsächlich bevorzuge. Am Wochenende wandere ich gerne im Beynam-Wald oder um den Eymir-See, Zeit in der Natur zu verbringen ist für mich der beste Weg den Kopf frei zu bekommen. Ich spiele sehr gerne Schach, nehme an Online-Turnieren teil und spiele in der Mittagspause schnelle Partien mit Kollegen was unsere lustigste Büroaktivität ist. Ich höre viele Podcasts, besonders über Wissenschaft, Geschichte und Technologie — beim Spazierengehen oder Autofahren läuft immer etwas in meinen Kopfhörern. Ich koche auch gerne, besonders Ankara Tava und Mantı worauf ich ziemlich stolz bin. Ich suche jemanden Ruhiges aber Geistreichen, jemanden mit dem ich tiefe Gespräche führen aber auch gemeinsam angenehme Stille genießen kann.", "fr": "Je travaille comme ingénieur industriel dans une entreprise de production à Ankara, améliorer l''efficacité des lignes de production et optimiser les processus est mon travail principal et j''en profite vraiment parce que voir un petit changement faire une grande différence est incroyablement satisfaisant. Après avoir terminé mes études d''ingénieur j''ai travaillé dans plusieurs secteurs différents mais je me suis finalement installé dans la production parce que contribuer à créer quelque chose de tangible me semble plus significatif. Je suis né et j''ai grandi à Ankara et j''aime cette ville plus que la plupart des gens ne le pensent — oui ce n''est pas aussi animé qu''Istanbul mais Ankara a son propre calme et son ordre que je préfère en fait. Le week-end j''adore randonner dans la forêt de Beynam ou autour du lac Eymir, passer du temps dans la nature est la meilleure façon pour moi de me vider la tête. J''aime beaucoup jouer aux échecs, je participe à des tournois en ligne et je fais des parties rapides avec des collègues pendant la pause déjeuner ce qui est notre activité de bureau la plus amusante. Je suis un grand auditeur de podcasts, surtout ceux sur la science, l''histoire et la technologie — j''ai toujours quelque chose qui joue dans mes écouteurs quand je marche ou conduis. J''aime aussi cuisiner, surtout le Ankara tava et les mantı dont je suis assez fier. Je cherche quelqu''un de calme mais spirituel, quelqu''un avec qui je peux avoir des conversations profondes mais aussi profiter d''un silence confortable ensemble.", "es": "Trabajo como ingeniero industrial en una empresa de manufactura en Ankara, mejorar la eficiencia de las líneas de producción y optimizar procesos es mi trabajo principal y genuinamente lo disfruto porque ver cómo un pequeño cambio hace una gran diferencia es increíblemente satisfactorio. Después de terminar ingeniería trabajé en varios sectores diferentes pero finalmente me decanté por la manufactura porque contribuir a crear algo tangible me parece más significativo. Nací y crecí en Ankara y amo esta ciudad más de lo que la mayoría piensa — sí no es tan animada como Estambul pero Ankara tiene su propia calma y orden que en realidad prefiero. Los fines de semana me encanta hacer senderismo en el bosque de Beynam o alrededor del lago Eymir, pasar tiempo en la naturaleza es la mejor manera de despejarme. Me gusta mucho jugar ajedrez, participo en torneos online y juego partidas rápidas con compañeros de trabajo en la hora del almuerzo que es nuestra actividad de oficina más divertida. Soy gran oyente de podcasts, especialmente sobre ciencia, historia y tecnología — siempre tengo algo sonando en mis auriculares mientras camino o conduzco. También disfruto cocinar, especialmente Ankara tava y mantı de los cuales estoy bastante orgulloso. Busco a alguien tranquilo pero ingenioso, alguien con quien pueda tener conversaciones profundas pero también disfrutar de un silencio cómodo juntos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/kaan_demir_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000102';
