-- Seed profile: Beyza Arslan — Istanbul, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000113',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'beyza.arslan.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000113',
  'a0000000-0000-0000-0000-000000000113',
  'beyza.arslan.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000113', 'email', 'beyza.arslan.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Beyza Arslan',
  date_of_birth = '2002-03-19',
  gender = 'woman',
  orientation = 'straight',
  bio = 'İstanbul''da büyüdüm ve bu şehri her şeyiyle seviyorum — kaotik trafiğiyle, Boğaz''ın o inanılmaz manzarasıyla, her köşede farklı bir hikaye anlatan sokaklarıyla ve gece hayatıyla birlikte bu şehir benim için dünyanın en güzel yeri. Halkla ilişkiler ve reklamcılık bölümünden geçen sene mezun oldum ve şu an kendime en uygun işi ararken sosyal medyada içerik üretiyorum, özellikle moda ve günlük yaşam üzerine paylaşımlar yapıyorum çünkü küçüklüğümden beri stil ve estetik benim için çok önemli oldu ve bunu insanlarla paylaşmak bana büyük keyif veriyor. Hafta sonları arkadaşlarımla Karaköy''de veya Kadıköy''de kahve içmeyi, vintage mağazaları gezip ikinci el parçalar bulmayı ve akşamları Boğaz kenarında oturup sohbet etmeyi çok seviyorum çünkü İstanbul''un en güzel anları bence o sakin akşam saatlerinde yaşanıyor. Müziğe çok düşkünüm, özellikle indie ve alternatif müzik dinliyorum ve canlı müzik mekanlarına gitmeyi hiç kaçırmam, Babylon ve Salon gibi yerlerin müdavimiyim diyebilirim. Fotoğraf çekmeyi de çok seviyorum, telefonumun galerisi İstanbul sokaklarından ve günbatımlarından çektiğim binlerce fotoğrafla dolu ve arkadaşlarım bana İstanbul''un resmi olmayan fotoğrafçısı diyor. Hayatıma samimi ve eğlenceli biri girsin istiyorum — kendini olduğu gibi gösteren, birlikte yeni yerler keşfetmeyi ve saatlerce muhabbet etmeyi seven biriyle tanışmak çok güzel olurdu.',
  bio_translations = '{"en": "I grew up in Istanbul and I love this city with everything it has — its chaotic traffic, the incredible view of the Bosphorus, streets that tell a different story on every corner, and its nightlife, this city is the most beautiful place in the world for me. I graduated from public relations and advertising last year and while I am looking for the right job for myself I create content on social media, especially posts about fashion and daily life because style and aesthetics have always been very important to me since childhood and sharing that with people gives me great joy. On weekends I love having coffee with my friends in Karaköy or Kadıköy, browsing vintage shops to find secondhand pieces, and sitting by the Bosphorus in the evening chatting because I think the most beautiful moments of Istanbul happen during those calm evening hours. I am very passionate about music, I especially listen to indie and alternative music and I never miss going to live music venues, I would say I am a regular at places like Babylon and Salon. I also love taking photos, my phone gallery is full of thousands of photos of Istanbul streets and sunsets and my friends call me the unofficial photographer of Istanbul. I am looking for someone sincere and fun to come into my life, someone who shows themselves as they are and enjoys discovering new places together and chatting for hours.", "tr": "İstanbul''da büyüdüm ve bu şehri her şeyiyle seviyorum — kaotik trafiğiyle, Boğaz''ın o inanılmaz manzarasıyla, her köşede farklı bir hikaye anlatan sokaklarıyla ve gece hayatıyla birlikte bu şehir benim için dünyanın en güzel yeri. Halkla ilişkiler ve reklamcılık bölümünden geçen sene mezun oldum ve şu an kendime en uygun işi ararken sosyal medyada içerik üretiyorum, özellikle moda ve günlük yaşam üzerine paylaşımlar yapıyorum çünkü küçüklüğümden beri stil ve estetik benim için çok önemli oldu ve bunu insanlarla paylaşmak bana büyük keyif veriyor. Hafta sonları arkadaşlarımla Karaköy''de veya Kadıköy''de kahve içmeyi, vintage mağazaları gezip ikinci el parçalar bulmayı ve akşamları Boğaz kenarında oturup sohbet etmeyi çok seviyorum çünkü İstanbul''un en güzel anları bence o sakin akşam saatlerinde yaşanıyor. Müziğe çok düşkünüm, özellikle indie ve alternatif müzik dinliyorum ve canlı müzik mekanlarına gitmeyi hiç kaçırmam, Babylon ve Salon gibi yerlerin müdavimiyim diyebilirim. Fotoğraf çekmeyi de çok seviyorum, telefonumun galerisi İstanbul sokaklarından ve günbatımlarından çektiğim binlerce fotoğrafla dolu ve arkadaşlarım bana İstanbul''un resmi olmayan fotoğrafçısı diyor. Hayatıma samimi ve eğlenceli biri girsin istiyorum — kendini olduğu gibi gösteren, birlikte yeni yerler keşfetmeyi ve saatlerce muhabbet etmeyi seven biriyle tanışmak çok güzel olurdu.", "de": "Ich bin in Istanbul aufgewachsen und liebe diese Stadt mit allem was sie hat — dem chaotischen Verkehr, dem unglaublichen Blick auf den Bosporus, Straßen die an jeder Ecke eine andere Geschichte erzählen und dem Nachtleben, diese Stadt ist für mich der schönste Ort der Welt. Ich habe letztes Jahr meinen Abschluss in Public Relations und Werbung gemacht und während ich den richtigen Job für mich suche erstelle ich Inhalte in sozialen Medien, besonders Beiträge über Mode und Alltag weil Stil und Ästhetik mir seit meiner Kindheit sehr wichtig sind und es mir große Freude macht das mit Menschen zu teilen. Am Wochenende liebe ich es mit meinen Freundinnen in Karaköy oder Kadıköy Kaffee zu trinken, durch Vintage-Läden zu stöbern um Secondhand-Stücke zu finden und abends am Bosporus zu sitzen und zu plaudern weil ich denke dass die schönsten Momente Istanbuls in diesen ruhigen Abendstunden passieren. Ich bin sehr leidenschaftlich für Musik, besonders Indie und Alternative, und ich verpasse nie Konzerte in Live-Musik-Locations, ich würde sagen ich bin Stammgast in Orten wie Babylon und Salon. Ich liebe es auch zu fotografieren, meine Handygalerie ist voll mit tausenden Fotos von Istanbuler Straßen und Sonnenuntergängen und meine Freunde nennen mich die inoffizielle Fotografin von Istanbul. Ich suche jemanden Aufrichtiges und Lustiges in meinem Leben, jemanden der sich zeigt wie er ist und es genießt zusammen neue Orte zu entdecken und stundenlang zu quatschen.", "fr": "J''ai grandi à Istanbul et j''aime cette ville avec tout ce qu''elle a — son trafic chaotique, la vue incroyable sur le Bosphore, des rues qui racontent une histoire différente à chaque coin et sa vie nocturne, cette ville est le plus bel endroit du monde pour moi. J''ai obtenu mon diplôme en relations publiques et publicité l''année dernière et pendant que je cherche le bon travail pour moi je crée du contenu sur les réseaux sociaux, surtout des publications sur la mode et la vie quotidienne parce que le style et l''esthétique ont toujours été très importants pour moi depuis l''enfance et partager ça avec les gens me donne une grande joie. Le week-end j''adore prendre un café avec mes amies à Karaköy ou Kadıköy, parcourir les boutiques vintage pour trouver des pièces de seconde main et m''asseoir au bord du Bosphore le soir pour discuter parce que je pense que les plus beaux moments d''Istanbul se vivent pendant ces heures calmes du soir. Je suis très passionnée de musique, j''écoute surtout de l''indie et de l''alternatif et je ne rate jamais les concerts dans les salles de musique live, je dirais que je suis une habituée d''endroits comme Babylon et Salon. J''adore aussi prendre des photos, la galerie de mon téléphone est remplie de milliers de photos de rues d''Istanbul et de couchers de soleil et mes amis m''appellent la photographe non officielle d''Istanbul. Je cherche quelqu''un de sincère et amusant dans ma vie, quelqu''un qui se montre tel qu''il est et qui aime découvrir de nouveaux endroits ensemble et discuter pendant des heures.", "es": "Crecí en Estambul y amo esta ciudad con todo lo que tiene — su tráfico caótico, la vista increíble del Bósforo, calles que cuentan una historia diferente en cada esquina y su vida nocturna, esta ciudad es el lugar más hermoso del mundo para mí. Me gradué de relaciones públicas y publicidad el año pasado y mientras busco el trabajo adecuado para mí creo contenido en redes sociales, especialmente publicaciones sobre moda y vida cotidiana porque el estilo y la estética siempre han sido muy importantes para mí desde la infancia y compartir eso con la gente me da mucha alegría. Los fines de semana me encanta tomar café con mis amigas en Karaköy o Kadıköy, recorrer tiendas vintage para encontrar piezas de segunda mano y sentarme junto al Bósforo por la noche a charlar porque creo que los momentos más bonitos de Estambul pasan durante esas horas tranquilas de la tarde. Soy muy apasionada de la música, escucho especialmente indie y alternativo y nunca me pierdo ir a locales de música en vivo, diría que soy habitual de lugares como Babylon y Salon. También me encanta tomar fotos, la galería de mi teléfono está llena de miles de fotos de calles de Estambul y atardeceres y mis amigos me llaman la fotógrafa no oficial de Estambul. Busco a alguien sincero y divertido en mi vida, alguien que se muestre tal como es y disfrute descubriendo nuevos lugares juntos y charlando durante horas."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/beyza_arslan_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'İstanbul',
  current_country_code = 'TR',
  current_city_id = 'istanbul',
  current_city_name = 'İstanbul',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000113';
