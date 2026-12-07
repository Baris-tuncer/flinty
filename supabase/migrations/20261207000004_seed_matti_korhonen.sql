-- Seed profile: Matti Korhonen — Helsinki, Finland (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000093',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'matti.korhonen.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000093',
  'a0000000-0000-0000-0000-000000000093',
  'matti.korhonen.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000093', 'email', 'matti.korhonen.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Matti Korhonen',
  date_of_birth = '1990-06-18',
  gender = 'man',
  orientation = 'straight',
  bio = 'I work as a graphic designer at an advertising agency in Helsinki and I genuinely love what I do — there is something really satisfying about taking a vague brief and turning it into a visual identity that actually means something to people. I specialize in typography and branding and I spend a probably unhealthy amount of time obsessing over font pairings and color palettes, but that is what happens when your hobby and your job are the same thing. Outside of work I have gotten really into homebrewing beer over the last couple of years; I started with simple pale ales and now I am experimenting with stouts and sour beers, and my friends have become my very willing taste testers every weekend. I am a huge sauna person which I know is the most Finnish thing I could possibly say, but honestly there is nothing better than a proper sauna session followed by a cold dip in the lake, especially in winter when everything is frozen. I also love going to music festivals in the summer — I try to hit at least two or three every year, mostly for electronic and indie music. I collect vintage denim and workwear which my closet is starting to complain about, and I enjoy cooking hearty meals for friends on Friday nights, usually something slow-cooked with a good playlist in the background. I am looking for someone creative and curious, someone who has their own passions and is happy doing their own thing but also wants someone to share the cozy evenings and spontaneous adventures with.',
  bio_translations = '{"en": "I work as a graphic designer at an advertising agency in Helsinki and I genuinely love what I do — there is something really satisfying about taking a vague brief and turning it into a visual identity that actually means something to people. I specialize in typography and branding and I spend a probably unhealthy amount of time obsessing over font pairings and color palettes, but that is what happens when your hobby and your job are the same thing. Outside of work I have gotten really into homebrewing beer over the last couple of years; I started with simple pale ales and now I am experimenting with stouts and sour beers, and my friends have become my very willing taste testers every weekend. I am a huge sauna person which I know is the most Finnish thing I could possibly say, but honestly there is nothing better than a proper sauna session followed by a cold dip in the lake, especially in winter when everything is frozen. I also love going to music festivals in the summer — I try to hit at least two or three every year, mostly for electronic and indie music. I collect vintage denim and workwear which my closet is starting to complain about, and I enjoy cooking hearty meals for friends on Friday nights, usually something slow-cooked with a good playlist in the background. I am looking for someone creative and curious, someone who has their own passions and is happy doing their own thing but also wants someone to share the cozy evenings and spontaneous adventures with.", "tr": "Helsinki''de bir reklam ajansında grafik tasarımcı olarak çalışıyorum ve yaptığım işi gerçekten seviyorum — belirsiz bir briefi alıp insanlar için gerçekten anlam ifade eden görsel bir kimliğe dönüştürmenin çok tatmin edici bir tarafı var. Tipografi ve marka kimliği konusunda uzmanım ve muhtemelen sağlıksız miktarda zaman harcıyorum font eşleştirmeleri ve renk paletleri üzerinde kafa yorarak, ama hobinle işin aynı şey olunca böyle oluyor. İş dışında son birkaç yıldır evde bira yapımına bayağı sardım; basit pale ale''lerle başladım ve şimdi stout ve ekşi biralarla deneyler yapıyorum, arkadaşlarım da her hafta sonu çok gönüllü tadım panelim oldular. Saunayı çok seviyorum ki bunun söyleyebileceğim en Finlandiyalı şey olduğunu biliyorum, ama dürüst olmak gerekirse düzgün bir sauna seansının ardından göle soğuk bir dalıştan daha iyi bir şey yok, özellikle kışın her yer donduğunda. Yazın müzik festivallerine gitmeyi de çok seviyorum — her yıl en az iki üç tanesine gitmeye çalışıyorum, çoğunlukla elektronik ve indie müzik için. Vintage denim ve iş kıyafetleri koleksiyonu yapıyorum ki dolabım şikayet etmeye başladı, ve cuma akşamları arkadaşlara doyurucu yemekler yapmayı seviyorum, genelde arka planda güzel bir playlist eşliğinde uzun pişen bir şeyler. Yaratıcı ve meraklı birini arıyorum, kendi tutkuları olan ve kendi halinden mutlu ama aynı zamanda rahat akşamları ve spontane maceraları paylaşacak birini isteyen birini.", "de": "Ich arbeite als Grafikdesigner bei einer Werbeagentur in Helsinki und liebe wirklich was ich mache — es ist sehr befriedigend ein vages Briefing zu nehmen und daraus eine visuelle Identität zu machen die den Leuten tatsächlich etwas bedeutet. Ich bin auf Typografie und Branding spezialisiert und verbringe wahrscheinlich ungesund viel Zeit damit über Schriftpaarungen und Farbpaletten zu grübeln, aber so ist das wenn Hobby und Beruf dasselbe sind. Außerhalb der Arbeit bin ich in den letzten paar Jahren richtig ins Heimbrauen gekommen; ich habe mit einfachen Pale Ales angefangen und experimentiere jetzt mit Stouts und Sauerbieren, und meine Freunde sind jedes Wochenende meine sehr willigen Testverkoster geworden. Ich bin ein riesiger Sauna-Fan was ich weiß das Finnischste ist was ich sagen könnte, aber ehrlich gesagt gibt es nichts Besseres als eine ordentliche Saunasitzung gefolgt von einem kalten Sprung in den See, besonders im Winter wenn alles gefroren ist. Im Sommer liebe ich es auf Musikfestivals zu gehen — ich versuche jedes Jahr mindestens zwei oder drei mitzunehmen, hauptsächlich für elektronische und Indie-Musik. Ich sammle Vintage-Denim und Workwear worüber sich mein Kleiderschrank langsam beschwert, und ich koche gerne herzhafte Mahlzeiten für Freunde am Freitagabend, meistens etwas Langsam-Gekochtes mit einer guten Playlist im Hintergrund. Ich suche jemanden Kreatives und Neugieriges, jemanden der eigene Leidenschaften hat und gerne sein eigenes Ding macht aber auch jemanden will mit dem man die gemütlichen Abende und spontanen Abenteuer teilen kann.", "fr": "Je travaille comme graphiste dans une agence de publicité à Helsinki et j''aime vraiment ce que je fais — il y a quelque chose de très satisfaisant à prendre un brief vague et le transformer en une identité visuelle qui signifie vraiment quelque chose pour les gens. Je suis spécialisé en typographie et branding et je passe probablement un temps malsain à m''obséder sur les associations de polices et les palettes de couleurs, mais c''est ce qui arrive quand ton hobby et ton travail sont la même chose. En dehors du travail je me suis vraiment mis au brassage de bière maison ces dernières années ; j''ai commencé avec des pale ales simples et maintenant j''expérimente avec des stouts et des bières aigres, et mes amis sont devenus mes dégustateurs très volontaires chaque week-end. Je suis un énorme fan de sauna ce qui est la chose la plus finlandaise que je puisse dire, mais honnêtement il n''y a rien de mieux qu''une bonne séance de sauna suivie d''un plongeon froid dans le lac, surtout en hiver quand tout est gelé. J''adore aussi aller aux festivals de musique en été — j''essaie d''en faire au moins deux ou trois par an, surtout pour la musique électronique et indie. Je collectionne le denim vintage et les vêtements de travail ce dont mon placard commence à se plaindre, et j''aime cuisiner des repas copieux pour les amis le vendredi soir, généralement quelque chose qui mijote longtemps avec une bonne playlist en fond. Je cherche quelqu''un de créatif et curieux, quelqu''un qui a ses propres passions et qui est content de faire ses trucs mais qui veut aussi quelqu''un pour partager les soirées cosy et les aventures spontanées.", "es": "Trabajo como diseñador gráfico en una agencia de publicidad en Helsinki y genuinamente amo lo que hago — hay algo muy satisfactorio en tomar un brief vago y convertirlo en una identidad visual que realmente significa algo para la gente. Me especializo en tipografía y branding y paso una cantidad probablemente insana de tiempo obsesionándome con combinaciones de fuentes y paletas de colores, pero eso es lo que pasa cuando tu hobby y tu trabajo son lo mismo. Fuera del trabajo me he metido mucho en la elaboración casera de cerveza en los últimos años; empecé con pale ales simples y ahora estoy experimentando con stouts y cervezas ácidas, y mis amigos se han convertido en mis muy dispuestos catadores cada fin de semana. Soy un gran fanático del sauna que sé que es lo más finlandés que podría decir, pero honestamente no hay nada mejor que una buena sesión de sauna seguida de un chapuzón frío en el lago, especialmente en invierno cuando todo está congelado. También me encanta ir a festivales de música en verano — intento ir a al menos dos o tres cada año, sobre todo de música electrónica e indie. Colecciono denim vintage y ropa de trabajo de lo cual mi armario está empezando a quejarse, y disfruto cocinando comidas contundentes para amigos los viernes por la noche, generalmente algo cocinado a fuego lento con una buena playlist de fondo. Busco a alguien creativo y curioso, alguien que tenga sus propias pasiones y esté contento haciendo lo suyo pero que también quiera a alguien para compartir las noches acogedoras y las aventuras espontáneas."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/matti_korhonen_1.jpg'],
  country_code = 'FI',
  city_id = 'helsinki',
  city_name = 'Helsinki',
  current_country_code = 'FI',
  current_city_id = 'helsinki',
  current_city_name = 'Helsinki',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000093';
