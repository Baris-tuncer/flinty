-- Seed profile: Astrid Lindqvist — Stockholm, Sweden (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000120',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'astrid.lindqvist.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000120',
  'a0000000-0000-0000-0000-000000000120',
  'astrid.lindqvist.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000120', 'email', 'astrid.lindqvist.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Astrid Lindqvist',
  date_of_birth = '1998-03-17',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work in digital marketing for a sustainable fashion brand in Stockholm and it is one of those jobs where I genuinely feel like what I do matters, because the intersection of creativity and environmental responsibility is something I care about deeply and not just professionally. I grew up in a small town in Dalarna and moved to Stockholm for university, and even though I love this city with its islands and waterways and the way the light changes so dramatically between seasons, I still need to escape to nature regularly to recharge — my favorite thing is to take the car on a Friday afternoon and drive up to my family''s summer cabin by a lake where there is no wifi and no noise, just forest and water and silence. I am a big believer in the Swedish concept of lagom, which is about finding balance in everything, and I try to apply that to how I live — not too much, not too little, just enough of the things that actually make you happy. I love cooking plant-based meals and experimenting with fermentation, my kitchen counter is always covered with jars of kombucha and kimchi and my friends think I have gone too far but I think I have not gone far enough. In winter I cross-country ski as much as possible and in summer I swim in lakes that are so cold they make you feel like every cell in your body just woke up. The Swedish winter darkness is real and it can be tough but there is also something beautiful about it — candles everywhere, warm blankets, slow mornings with coffee, and the knowledge that when the light finally comes back in spring it will feel like the greatest gift in the world.',
  bio_translations = '{"en": "I work in digital marketing for a sustainable fashion brand in Stockholm and it is one of those jobs where I genuinely feel like what I do matters, because the intersection of creativity and environmental responsibility is something I care about deeply and not just professionally. I grew up in a small town in Dalarna and moved to Stockholm for university, and even though I love this city with its islands and waterways and the way the light changes so dramatically between seasons, I still need to escape to nature regularly to recharge — my favorite thing is to take the car on a Friday afternoon and drive up to my family''s summer cabin by a lake where there is no wifi and no noise, just forest and water and silence. I am a big believer in the Swedish concept of lagom, which is about finding balance in everything, and I try to apply that to how I live — not too much, not too little, just enough of the things that actually make you happy. I love cooking plant-based meals and experimenting with fermentation, my kitchen counter is always covered with jars of kombucha and kimchi and my friends think I have gone too far but I think I have not gone far enough. In winter I cross-country ski as much as possible and in summer I swim in lakes that are so cold they make you feel like every cell in your body just woke up. The Swedish winter darkness is real and it can be tough but there is also something beautiful about it — candles everywhere, warm blankets, slow mornings with coffee, and the knowledge that when the light finally comes back in spring it will feel like the greatest gift in the world.", "tr": "Stockholm''da sürdürülebilir bir moda markasında dijital pazarlama alanında çalışıyorum ve yaptığım işin gerçekten önemli olduğunu hissettiğim işlerden biri bu, çünkü yaratıcılık ve çevresel sorumluluk kesişimi sadece profesyonel olarak değil derinden önemsediğim bir konu. Dalarna''da küçük bir kasabada büyüdüm ve üniversite için Stockholm''a taşındım, ve adaları, su yolları ve mevsimler arasında ışığın ne kadar dramatik değiştiğiyle bu şehri çok sevsem de, şarj olmak için düzenli olarak doğaya kaçmam gerekiyor — en sevdiğim şey cuma öğleden sonra arabaya atlayıp wifi ve gürültü olmayan, sadece orman, su ve sessizliğin olduğu bir göl kenarındaki aile yazlığımıza gitmek. İsveç''in lagom kavramına çok inanıyorum, bu her şeyde denge bulmakla ilgili, ve bunu yaşayış şeklime uygulamaya çalışıyorum — çok fazla değil, çok az değil, sizi gerçekten mutlu eden şeylerden tam yeterince. Bitki bazlı yemekler pişirmeyi ve fermentasyonla deneyler yapmayı çok seviyorum, mutfak tezgahım her zaman kombucha ve kimchi kavanozlarıyla dolu ve arkadaşlarım çok ileri gittiğimi düşünüyor ama bence henüz yeterince ileri gitmedim. Kışın mümkün olduğunca çok kros kayağı yapıyorum ve yazın o kadar soğuk göllerde yüzüyorum ki vücudunuzdaki her hücrenin uyandığını hissediyorsunuz. İsveç kış karanlığı gerçek ve zor olabiliyor ama güzel bir yanı da var — her yerde mumlar, sıcak battaniyeler, kahveyle yavaş sabahlar, ve ışık nihayet baharda geri döndüğünde dünyanın en büyük hediyesi gibi hissettireceğini bilmek.", "de": "Ich arbeite im digitalen Marketing für eine nachhaltige Modemarke in Stockholm und es ist einer dieser Jobs bei denen ich wirklich das Gefühl habe dass das was ich tue wichtig ist, weil die Schnittstelle von Kreativität und ökologischer Verantwortung etwas ist das mir nicht nur beruflich sondern zutiefst am Herzen liegt. Ich bin in einer kleinen Stadt in Dalarna aufgewachsen und für die Uni nach Stockholm gezogen, und obwohl ich diese Stadt mit ihren Inseln und Wasserwegen und der Art wie sich das Licht zwischen den Jahreszeiten so dramatisch verändert liebe, muss ich trotzdem regelmäßig in die Natur flüchten um aufzutanken — am liebsten nehme ich freitagnachmittags das Auto und fahre zur Sommerhütte meiner Familie an einem See wo es kein WLAN und keinen Lärm gibt, nur Wald, Wasser und Stille. Ich glaube sehr an das schwedische Konzept Lagom, das davon handelt in allem Balance zu finden, und ich versuche das auf mein Leben anzuwenden — nicht zu viel, nicht zu wenig, genau genug von den Dingen die einen wirklich glücklich machen. Ich koche gerne pflanzenbasierte Gerichte und experimentiere mit Fermentation, meine Küchentheke ist immer voll mit Gläsern von Kombucha und Kimchi und meine Freunde denken ich bin zu weit gegangen aber ich denke ich bin noch nicht weit genug gegangen. Im Winter fahre ich so viel Langlaufski wie möglich und im Sommer schwimme ich in Seen die so kalt sind dass sich jede Zelle im Körper anfühlt als wäre sie gerade aufgewacht. Die schwedische Winterdunkelheit ist real und kann hart sein aber es hat auch etwas Schönes — überall Kerzen, warme Decken, langsame Morgen mit Kaffee, und das Wissen dass wenn das Licht im Frühling endlich zurückkommt es sich wie das größte Geschenk der Welt anfühlen wird.", "fr": "Je travaille dans le marketing digital pour une marque de mode durable à Stockholm et c''est un de ces métiers où je sens vraiment que ce que je fais compte, parce que l''intersection de la créativité et de la responsabilité environnementale est quelque chose qui me tient profondément à cœur et pas seulement professionnellement. J''ai grandi dans une petite ville du Dalarna et j''ai déménagé à Stockholm pour l''université, et même si j''adore cette ville avec ses îles et ses voies navigables et la façon dont la lumière change si dramatiquement entre les saisons, j''ai toujours besoin de m''échapper régulièrement dans la nature pour me ressourcer — ma chose préférée c''est de prendre la voiture le vendredi après-midi et de monter au chalet d''été de ma famille au bord d''un lac où il n''y a ni wifi ni bruit, juste la forêt, l''eau et le silence. Je crois beaucoup au concept suédois de lagom, qui consiste à trouver l''équilibre en tout, et j''essaie d''appliquer ça à ma façon de vivre — pas trop, pas trop peu, juste assez des choses qui rendent vraiment heureux. J''adore cuisiner des repas végétaux et expérimenter avec la fermentation, mon plan de travail est toujours couvert de bocaux de kombucha et de kimchi et mes amis pensent que je suis allée trop loin mais moi je pense que je ne suis pas allée assez loin. En hiver je fais du ski de fond autant que possible et en été je nage dans des lacs tellement froids qu''on a l''impression que chaque cellule du corps vient de se réveiller. L''obscurité de l''hiver suédois est réelle et peut être difficile mais il y a aussi quelque chose de beau — des bougies partout, des couvertures chaudes, des matins lents avec du café, et la certitude que quand la lumière reviendra enfin au printemps ça ressemblera au plus beau cadeau du monde.", "es": "Trabajo en marketing digital para una marca de moda sostenible en Estocolmo y es uno de esos trabajos donde genuinamente siento que lo que hago importa, porque la intersección de creatividad y responsabilidad ambiental es algo que me importa profundamente y no solo profesionalmente. Crecí en un pueblo pequeño en Dalarna y me mudé a Estocolmo para la universidad, y aunque amo esta ciudad con sus islas y canales y la forma en que la luz cambia tan dramáticamente entre estaciones, todavía necesito escapar a la naturaleza regularmente para recargarme — mi cosa favorita es tomar el coche un viernes por la tarde y subir a la cabaña de verano de mi familia junto a un lago donde no hay wifi ni ruido, solo bosque, agua y silencio. Creo mucho en el concepto sueco de lagom, que se trata de encontrar el equilibrio en todo, y trato de aplicarlo a cómo vivo — ni demasiado, ni muy poco, justo lo suficiente de las cosas que realmente te hacen feliz. Me encanta cocinar comidas a base de plantas y experimentar con la fermentación, mi encimera de cocina siempre está cubierta de frascos de kombucha y kimchi y mis amigos creen que me he pasado pero yo creo que no he llegado lo suficientemente lejos. En invierno hago esquí de fondo todo lo que puedo y en verano nado en lagos tan fríos que sientes como si cada célula de tu cuerpo acabara de despertar. La oscuridad del invierno sueco es real y puede ser dura pero también tiene algo hermoso — velas por todos lados, mantas calientes, mañanas lentas con café, y saber que cuando la luz finalmente regrese en primavera se sentirá como el mayor regalo del mundo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/emma_lindqvist_1.jpg'],
  country_code = 'SE',
  city_id = 'stockholm',
  city_name = 'Stockholm',
  current_country_code = 'SE',
  current_city_id = 'stockholm',
  current_city_name = 'Stockholm',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000120';
