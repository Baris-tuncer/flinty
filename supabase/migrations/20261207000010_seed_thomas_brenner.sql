-- Seed profile: Thomas Brenner — Zurich, Switzerland (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000099',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'thomas.brenner.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000099',
  'a0000000-0000-0000-0000-000000000099',
  'thomas.brenner.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000099', 'email', 'thomas.brenner.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Thomas Brenner',
  date_of_birth = '1974-08-30',
  gender = 'man',
  orientation = 'straight',
  bio = 'I work in wealth management in Zurich, helping private clients and families with their financial planning and investment strategies, and after nearly twenty-five years in the industry I still find it deeply satisfying when I can genuinely help someone secure their future. I grew up in a small town near Lucerne and moved to Zurich for university, and even though I have had opportunities to relocate to London or Singapore over the years I have always stayed because Switzerland offers a quality of life that is very hard to beat. Outside of work I am passionate about classical music — I play the piano and I try to attend concerts at the Tonhalle as often as I can, and there is something about a live orchestra performance that moves me in a way nothing else does. I love hiking in the Alps and I try to do a proper multi-day trek at least twice a year, usually in the Engadin or Bernese Oberland, which is my way of clearing my head and reconnecting with nature. I have been collecting wine for about fifteen years now, mostly Swiss and French wines, and I enjoy hosting small dinners at home where I can pair them with a carefully planned menu. I also sail on Lake Zurich during the summer months which is one of the most peaceful things I know. I have two daughters who are both studying abroad and I miss them terribly but I am incredibly proud of the young women they have become. I am looking for someone intelligent and warm, someone who appreciates the finer things in life but also values authenticity and depth in a relationship.',
  bio_translations = '{"en": "I work in wealth management in Zurich, helping private clients and families with their financial planning and investment strategies, and after nearly twenty-five years in the industry I still find it deeply satisfying when I can genuinely help someone secure their future. I grew up in a small town near Lucerne and moved to Zurich for university, and even though I have had opportunities to relocate to London or Singapore over the years I have always stayed because Switzerland offers a quality of life that is very hard to beat. Outside of work I am passionate about classical music — I play the piano and I try to attend concerts at the Tonhalle as often as I can, and there is something about a live orchestra performance that moves me in a way nothing else does. I love hiking in the Alps and I try to do a proper multi-day trek at least twice a year, usually in the Engadin or Bernese Oberland, which is my way of clearing my head and reconnecting with nature. I have been collecting wine for about fifteen years now, mostly Swiss and French wines, and I enjoy hosting small dinners at home where I can pair them with a carefully planned menu. I also sail on Lake Zurich during the summer months which is one of the most peaceful things I know. I have two daughters who are both studying abroad and I miss them terribly but I am incredibly proud of the young women they have become. I am looking for someone intelligent and warm, someone who appreciates the finer things in life but also values authenticity and depth in a relationship.", "tr": "Zürih''te varlık yönetimi alanında çalışıyorum, özel müşterilere ve ailelere finansal planlama ve yatırım stratejileri konusunda yardımcı oluyorum, ve sektörde neredeyse yirmi beş yıldan sonra birinin geleceğini güvence altına almasına gerçekten yardımcı olabildiğimde hâlâ derin bir tatmin duyuyorum. Luzern yakınlarında küçük bir kasabada büyüdüm ve üniversite için Zürih''e taşındım, ve yıllar içinde Londra''ya veya Singapur''a taşınma fırsatlarım olsa da her zaman kaldım çünkü İsviçre''nin sunduğu yaşam kalitesini geçmek çok zor. İş dışında klasik müziğe tutkuyla bağlıyım — piyano çalıyorum ve Tonhalle''deki konserlere mümkün olduğunca sık gitmeye çalışıyorum, ve canlı bir orkestra performansının beni başka hiçbir şeyin yapamadığı şekilde etkileyişi var. Alpler''de yürüyüş yapmayı seviyorum ve yılda en az iki kez düzgün bir çok günlük trek yapmaya çalışıyorum, genellikle Engadin veya Bern Oberland''da, bu kafamı temizlemenin ve doğayla yeniden bağlantı kurmanın yolum. Yaklaşık on beş yıldır şarap koleksiyonu yapıyorum, çoğunlukla İsviçre ve Fransız şarapları, ve evde özenle planlanmış bir menüyle eşleştirebileceğim küçük akşam yemekleri organize etmeyi seviyorum. Yaz aylarında Zürih Gölü''nde yelken yapıyorum ki bildiğim en huzurlu şeylerden biri. İkisi de yurt dışında okuyan iki kızım var ve onları çok özlüyorum ama oldukları genç kadınlarla inanılmaz gurur duyuyorum. Zeki ve sıcak birini arıyorum, hayatın güzel şeylerini takdir eden ama aynı zamanda bir ilişkide samimiyet ve derinliğe değer veren birini.", "de": "Ich arbeite in der Vermögensverwaltung in Zürich, helfe Privatkunden und Familien bei ihrer Finanzplanung und Anlagestrategien, und nach fast fünfundzwanzig Jahren in der Branche finde ich es immer noch zutiefst befriedigend wenn ich jemandem wirklich helfen kann seine Zukunft zu sichern. Ich bin in einer Kleinstadt bei Luzern aufgewachsen und zum Studium nach Zürich gezogen, und obwohl ich über die Jahre Möglichkeiten hatte nach London oder Singapur zu wechseln bin ich immer geblieben weil die Schweiz eine Lebensqualität bietet die sehr schwer zu übertreffen ist. Außerhalb der Arbeit bin ich leidenschaftlich für klassische Musik — ich spiele Klavier und versuche so oft wie möglich Konzerte in der Tonhalle zu besuchen, und eine Live-Orchesteraufführung bewegt mich auf eine Art wie nichts anderes. Ich liebe Wandern in den Alpen und versuche mindestens zweimal im Jahr eine richtige Mehrtageswanderung zu machen, meistens im Engadin oder Berner Oberland, was meine Art ist den Kopf frei zu bekommen und mich mit der Natur zu verbinden. Ich sammle seit etwa fünfzehn Jahren Wein, hauptsächlich Schweizer und französische Weine, und genieße es kleine Abendessen zuhause zu veranstalten bei denen ich sie mit einem sorgfältig geplanten Menü kombinieren kann. Im Sommer segle ich auf dem Zürichsee was eines der friedlichsten Dinge ist die ich kenne. Ich habe zwei Töchter die beide im Ausland studieren und ich vermisse sie schrecklich aber bin unglaublich stolz auf die jungen Frauen die sie geworden sind. Ich suche jemanden Intelligentes und Herzliches, jemanden der die schönen Dinge im Leben schätzt aber auch Authentizität und Tiefe in einer Beziehung wertschätzt.", "fr": "Je travaille dans la gestion de patrimoine à Zurich, aidant des clients privés et des familles avec leur planification financière et leurs stratégies d''investissement, et après presque vingt-cinq ans dans le secteur je trouve toujours profondément satisfaisant de pouvoir véritablement aider quelqu''un à sécuriser son avenir. J''ai grandi dans une petite ville près de Lucerne et j''ai déménagé à Zurich pour l''université, et même si j''ai eu des opportunités de me relocaliser à Londres ou Singapour au fil des ans je suis toujours resté parce que la Suisse offre une qualité de vie très difficile à égaler. En dehors du travail je suis passionné de musique classique — je joue du piano et j''essaie d''assister aux concerts à la Tonhalle aussi souvent que possible, et il y a quelque chose dans une performance orchestrale en direct qui me touche d''une manière que rien d''autre ne fait. J''adore la randonnée dans les Alpes et j''essaie de faire un vrai trek de plusieurs jours au moins deux fois par an, généralement en Engadine ou dans l''Oberland bernois, ce qui est ma façon de me vider la tête et de me reconnecter avec la nature. Je collectionne le vin depuis environ quinze ans, principalement des vins suisses et français, et j''aime organiser de petits dîners chez moi où je peux les accorder avec un menu soigneusement planifié. Je fais aussi de la voile sur le lac de Zurich pendant les mois d''été ce qui est une des choses les plus paisibles que je connaisse. J''ai deux filles qui étudient toutes les deux à l''étranger et elles me manquent terriblement mais je suis incroyablement fier des jeunes femmes qu''elles sont devenues. Je cherche quelqu''un d''intelligent et chaleureux, quelqu''un qui apprécie les belles choses de la vie mais qui valorise aussi l''authenticité et la profondeur dans une relation.", "es": "Trabajo en gestión patrimonial en Zúrich, ayudando a clientes privados y familias con su planificación financiera y estrategias de inversión, y después de casi veinticinco años en la industria todavía encuentro profundamente satisfactorio cuando puedo genuinamente ayudar a alguien a asegurar su futuro. Crecí en un pueblo pequeño cerca de Lucerna y me mudé a Zúrich para la universidad, y aunque he tenido oportunidades de mudarme a Londres o Singapur a lo largo de los años siempre me quedé porque Suiza ofrece una calidad de vida muy difícil de superar. Fuera del trabajo soy apasionado de la música clásica — toco el piano e intento asistir a conciertos en la Tonhalle tan seguido como puedo, y hay algo en una actuación orquestal en vivo que me conmueve de una manera que nada más lo hace. Me encanta hacer senderismo en los Alpes e intento hacer un trekking serio de varios días al menos dos veces al año, generalmente en Engadina o el Oberland bernés, que es mi forma de despejar la mente y reconectarme con la naturaleza. Llevo coleccionando vino unos quince años, principalmente vinos suizos y franceses, y disfruto organizando pequeñas cenas en casa donde puedo maridarlos con un menú cuidadosamente planificado. También navego en el lago de Zúrich durante los meses de verano que es una de las cosas más pacíficas que conozco. Tengo dos hijas que están estudiando en el extranjero y las extraño terriblemente pero estoy increíblemente orgulloso de las jóvenes mujeres en que se han convertido. Busco a alguien inteligente y cálido, alguien que aprecie las cosas buenas de la vida pero que también valore la autenticidad y la profundidad en una relación."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/thomas_brenner_1.jpg'],
  country_code = 'CH',
  city_id = 'zurich',
  city_name = 'Zurich',
  current_country_code = 'CH',
  current_city_id = 'zurich',
  current_city_name = 'Zurich',
  interface_language = 'de',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000099';
