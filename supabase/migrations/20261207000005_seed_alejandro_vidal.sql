-- Seed profile: Alejandro Vidal — Buenos Aires, Argentina (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000094',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'alejandro.vidal.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000094',
  'a0000000-0000-0000-0000-000000000094',
  'alejandro.vidal.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000094', 'email', 'alejandro.vidal.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Alejandro Vidal',
  date_of_birth = '1979-03-25',
  gender = 'man',
  orientation = 'straight',
  bio = 'I work as a senior economist at a consulting firm in Buenos Aires, mostly advising on macroeconomic policy and trade strategy for clients across Latin America. I have been in this field for over twenty years now and I still find it fascinating how economies behave in ways nobody predicts — it keeps me humble and curious at the same time. I am a porteño through and through, born and raised in Palermo, and even though I have lived abroad for stretches of time I always come back because this city has a pulse that I have never found anywhere else. Outside of work I am passionate about tango — I started taking classes about ten years ago almost as a joke and now I go to milongas regularly and it has become one of the most important things in my life. I love cooking traditional Argentine food for friends and family, especially a proper asado on Sundays which is basically a religion here. I also enjoy reading, mostly Latin American literature and essays on history and philosophy, and I try to visit a new bookstore every time I travel somewhere. I have a teenage son who lives with me half the week and he is the best thing that ever happened to me, even when he beats me at chess which is happening more and more often lately. I am looking for someone intelligent and warm, someone who enjoys good conversation over a glass of Malbec and is not afraid of building something real together.',
  bio_translations = '{"en": "I work as a senior economist at a consulting firm in Buenos Aires, mostly advising on macroeconomic policy and trade strategy for clients across Latin America. I have been in this field for over twenty years now and I still find it fascinating how economies behave in ways nobody predicts — it keeps me humble and curious at the same time. I am a porteño through and through, born and raised in Palermo, and even though I have lived abroad for stretches of time I always come back because this city has a pulse that I have never found anywhere else. Outside of work I am passionate about tango — I started taking classes about ten years ago almost as a joke and now I go to milongas regularly and it has become one of the most important things in my life. I love cooking traditional Argentine food for friends and family, especially a proper asado on Sundays which is basically a religion here. I also enjoy reading, mostly Latin American literature and essays on history and philosophy, and I try to visit a new bookstore every time I travel somewhere. I have a teenage son who lives with me half the week and he is the best thing that ever happened to me, even when he beats me at chess which is happening more and more often lately. I am looking for someone intelligent and warm, someone who enjoys good conversation over a glass of Malbec and is not afraid of building something real together.", "tr": "Buenos Aires''te bir danışmanlık firmasında kıdemli ekonomist olarak çalışıyorum, çoğunlukla Latin Amerika genelindeki müşterilere makroekonomik politika ve ticaret stratejisi konusunda danışmanlık yapıyorum. Bu alanda yirmi yılı aşkın süredir çalışıyorum ve ekonomilerin kimsenin tahmin edemediği şekillerde davranmasını hâlâ büyüleyici buluyorum — bu beni hem mütevazı hem de meraklı tutuyor. Tam bir porteñoyum, Palermo''da doğdum büyüdüm, ve yurt dışında uzun süreler yaşamış olsam da her zaman geri dönüyorum çünkü bu şehrin başka hiçbir yerde bulamadığım bir nabzı var. İş dışında tangoya tutkuyla bağlıyım — yaklaşık on yıl önce neredeyse şaka olarak derslere başladım ve şimdi düzenli olarak milongalara gidiyorum, hayatımdaki en önemli şeylerden biri oldu. Arkadaşlara ve aileye geleneksel Arjantin yemekleri yapmayı seviyorum, özellikle pazar günleri düzgün bir asado ki bu burada neredeyse bir din. Okumayı da seviyorum, çoğunlukla Latin Amerika edebiyatı ve tarih ve felsefe üzerine denemeler, ve bir yere seyahat ettiğimde yeni bir kitapçı ziyaret etmeye çalışıyorum. Haftanın yarısını benimle geçiren ergen bir oğlum var ve başıma gelen en güzel şey o, beni satrançta yendiğinde bile ki bu son zamanlarda giderek daha sık oluyor. Zeki ve sıcak birini arıyorum, bir kadeh Malbec eşliğinde güzel bir sohbetin tadını çıkaran ve birlikte gerçek bir şey inşa etmekten korkmayan birini.", "de": "Ich arbeite als leitender Volkswirt bei einer Beratungsfirma in Buenos Aires, hauptsächlich berate ich zu makroökonomischer Politik und Handelsstrategie für Kunden in ganz Lateinamerika. Ich bin seit über zwanzig Jahren in diesem Bereich und finde es immer noch faszinierend wie sich Wirtschaften auf Weisen verhalten die niemand vorhersagt — das hält mich gleichzeitig bescheiden und neugierig. Ich bin durch und durch Porteño, geboren und aufgewachsen in Palermo, und obwohl ich zeitweise im Ausland gelebt habe komme ich immer zurück weil diese Stadt einen Puls hat den ich nirgendwo sonst gefunden habe. Außerhalb der Arbeit bin ich leidenschaftlich für Tango — ich habe vor etwa zehn Jahren fast als Scherz mit dem Unterricht angefangen und jetzt gehe ich regelmäßig zu Milongas und es ist eines der wichtigsten Dinge in meinem Leben geworden. Ich liebe es traditionelles argentinisches Essen für Freunde und Familie zu kochen, besonders ein ordentliches Asado am Sonntag was hier quasi eine Religion ist. Ich lese auch gerne, hauptsächlich lateinamerikanische Literatur und Essays über Geschichte und Philosophie, und ich versuche jedes Mal wenn ich irgendwohin reise eine neue Buchhandlung zu besuchen. Ich habe einen Teenager-Sohn der die halbe Woche bei mir lebt und er ist das Beste was mir je passiert ist, selbst wenn er mich im Schach schlägt was in letzter Zeit immer öfter vorkommt. Ich suche jemanden Intelligentes und Herzliches, jemanden der gute Gespräche bei einem Glas Malbec genießt und keine Angst hat zusammen etwas Echtes aufzubauen.", "fr": "Je travaille comme économiste senior dans un cabinet de conseil à Buenos Aires, principalement en conseillant sur la politique macroéconomique et la stratégie commerciale pour des clients à travers l''Amérique latine. Je suis dans ce domaine depuis plus de vingt ans et je trouve toujours fascinant comment les économies se comportent de manières que personne ne prédit — ça me garde humble et curieux en même temps. Je suis un porteño pur et dur, né et élevé à Palermo, et même si j''ai vécu à l''étranger pendant des périodes je reviens toujours parce que cette ville a un pouls que je n''ai trouvé nulle part ailleurs. En dehors du travail je suis passionné de tango — j''ai commencé les cours il y a environ dix ans presque comme une blague et maintenant je vais régulièrement aux milongas et c''est devenu l''une des choses les plus importantes de ma vie. J''adore cuisiner de la nourriture argentine traditionnelle pour les amis et la famille, surtout un bon asado le dimanche ce qui est pratiquement une religion ici. J''aime aussi lire, surtout de la littérature latino-américaine et des essais sur l''histoire et la philosophie, et j''essaie de visiter une nouvelle librairie chaque fois que je voyage quelque part. J''ai un fils adolescent qui vit avec moi la moitié de la semaine et c''est la meilleure chose qui me soit arrivée, même quand il me bat aux échecs ce qui arrive de plus en plus souvent dernièrement. Je cherche quelqu''un d''intelligent et chaleureux, quelqu''un qui apprécie une bonne conversation autour d''un verre de Malbec et qui n''a pas peur de construire quelque chose de vrai ensemble.", "es": "Trabajo como economista senior en una consultora en Buenos Aires, principalmente asesorando sobre política macroeconómica y estrategia comercial para clientes en toda Latinoamérica. Llevo más de veinte años en este campo y todavía me fascina cómo las economías se comportan de maneras que nadie predice — eso me mantiene humilde y curioso al mismo tiempo. Soy porteño de pura cepa, nacido y criado en Palermo, y aunque he vivido en el exterior por temporadas siempre vuelvo porque esta ciudad tiene un pulso que no encontré en ningún otro lado. Fuera del trabajo soy apasionado del tango — empecé a tomar clases hace unos diez años casi como un chiste y ahora voy a milongas regularmente y se convirtió en una de las cosas más importantes de mi vida. Me encanta cocinar comida argentina tradicional para amigos y familia, especialmente un buen asado los domingos que acá es básicamente una religión. También disfruto leer, sobre todo literatura latinoamericana y ensayos de historia y filosofía, e intento visitar una librería nueva cada vez que viajo a algún lado. Tengo un hijo adolescente que vive conmigo la mitad de la semana y es lo mejor que me pasó en la vida, incluso cuando me gana al ajedrez que últimamente pasa cada vez más seguido. Busco a alguien inteligente y cálido, alguien que disfrute de una buena conversación con una copa de Malbec y que no tenga miedo de construir algo real juntos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/alejandro_vidal_1.jpg'],
  country_code = 'AR',
  city_id = 'buenos_aires',
  city_name = 'Buenos Aires',
  current_country_code = 'AR',
  current_city_id = 'buenos_aires',
  current_city_name = 'Buenos Aires',
  interface_language = 'es',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000094';
