-- Seed profile: Aigerim Sultanova — Dubai, UAE (Kazakh origin, AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000096',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'aigerim.sultanova.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000096',
  'a0000000-0000-0000-0000-000000000096',
  'aigerim.sultanova.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000096', 'email', 'aigerim.sultanova.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Aigerim Sultanova',
  date_of_birth = '1980-11-03',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a real estate consultant in Dubai, helping clients find residential and commercial properties across the city, and I genuinely enjoy it because every client has a different story and a different vision of what home means to them. I moved here from Almaty about ten years ago when my career was at a crossroads, and Dubai turned out to be exactly the fresh start I needed — the energy of this city is something you really have to experience to understand. I am originally from Kazakhstan and I go back every summer to visit my parents and my sisters who still live there, and every time I come home my mother insists on cooking enough beshbarmak and baursak to feed the entire neighborhood which I am never going to complain about. Outside of work I love exploring new restaurants and I have become a bit of a foodie over the years — I know the best Central Asian, Turkish, and Middle Eastern spots in Dubai and I am always looking for the next hidden gem. I enjoy walking along the Marina in the evenings when it cools down, and I try to do yoga three or four mornings a week because it keeps my mind clear and my body feeling good. I also love traveling and I make it a point to visit at least two new countries every year — my most memorable trips have been to Georgia, Morocco, and Japan. I am looking for someone kind and grounded, someone who values family and tradition but also has the ambition and openness to build a beautiful life together.',
  bio_translations = '{"en": "I work as a real estate consultant in Dubai, helping clients find residential and commercial properties across the city, and I genuinely enjoy it because every client has a different story and a different vision of what home means to them. I moved here from Almaty about ten years ago when my career was at a crossroads, and Dubai turned out to be exactly the fresh start I needed — the energy of this city is something you really have to experience to understand. I am originally from Kazakhstan and I go back every summer to visit my parents and my sisters who still live there, and every time I come home my mother insists on cooking enough beshbarmak and baursak to feed the entire neighborhood which I am never going to complain about. Outside of work I love exploring new restaurants and I have become a bit of a foodie over the years — I know the best Central Asian, Turkish, and Middle Eastern spots in Dubai and I am always looking for the next hidden gem. I enjoy walking along the Marina in the evenings when it cools down, and I try to do yoga three or four mornings a week because it keeps my mind clear and my body feeling good. I also love traveling and I make it a point to visit at least two new countries every year — my most memorable trips have been to Georgia, Morocco, and Japan. I am looking for someone kind and grounded, someone who values family and tradition but also has the ambition and openness to build a beautiful life together.", "tr": "Dubai''de emlak danışmanı olarak çalışıyorum, müşterilere şehir genelinde konut ve ticari mülk bulmalarında yardımcı oluyorum ve bunu gerçekten seviyorum çünkü her müşterinin farklı bir hikayesi ve ev kavramına dair farklı bir vizyonu var. Yaklaşık on yıl önce kariyerimde bir dönüm noktasındayken Almatı''dan buraya taşındım ve Dubai tam da ihtiyacım olan taze başlangıç oldu — bu şehrin enerjisi gerçekten yaşamanız gereken bir şey. Aslen Kazakistanlıyım ve her yaz hâlâ orada yaşayan ailemi ve kız kardeşlerimi ziyarete gidiyorum, ve her eve geldiğimde annem tüm mahalleyi doyuracak kadar beşbarmak ve baursak yapmakta ısrar ediyor ki bundan asla şikayet etmeyeceğim. İş dışında yeni restoranlar keşfetmeyi seviyorum ve yıllar içinde biraz gurme oldum — Dubai''deki en iyi Orta Asya, Türk ve Orta Doğu mekanlarını biliyorum ve her zaman bir sonraki gizli hazineyi arıyorum. Akşamları hava serinlediğinde Marina boyunca yürümeyi seviyorum ve haftada üç dört sabah yoga yapmaya çalışıyorum çünkü zihnimi açık ve vücudumu iyi tutuyor. Seyahat etmeyi de çok seviyorum ve her yıl en az iki yeni ülke ziyaret etmeyi kendime hedef koyuyorum — en unutulmaz gezilerim Gürcistan, Fas ve Japonya oldu. Nazik ve ayakları yere basan birini arıyorum, aileye ve geleneğe değer veren ama aynı zamanda birlikte güzel bir hayat kuracak hırsa ve açık görüşlülüğe sahip birini.", "de": "Ich arbeite als Immobilienberaterin in Dubai, helfe Kunden Wohn- und Gewerbeimmobilien in der ganzen Stadt zu finden, und es macht mir wirklich Spaß weil jeder Kunde eine andere Geschichte und eine andere Vorstellung davon hat was Zuhause für ihn bedeutet. Ich bin vor etwa zehn Jahren aus Almaty hierher gezogen als meine Karriere an einem Scheideweg war, und Dubai stellte sich als genau der Neuanfang heraus den ich brauchte — die Energie dieser Stadt muss man wirklich erleben um sie zu verstehen. Ich komme ursprünglich aus Kasachstan und fahre jeden Sommer zurück um meine Eltern und meine Schwestern zu besuchen die noch dort leben, und jedes Mal wenn ich nach Hause komme besteht meine Mutter darauf genug Beshbarmak und Baursak zu kochen um die ganze Nachbarschaft zu ernähren wogegen ich mich nie beschweren werde. Außerhalb der Arbeit liebe ich es neue Restaurants zu entdecken und bin über die Jahre ein bisschen zum Feinschmecker geworden — ich kenne die besten zentralasiatischen, türkischen und nahöstlichen Lokale in Dubai und bin immer auf der Suche nach dem nächsten Geheimtipp. Abends wenn es abkühlt gehe ich gerne an der Marina entlang spazieren, und ich versuche drei bis vier Morgen pro Woche Yoga zu machen weil es meinen Geist klar und meinen Körper fit hält. Ich reise auch sehr gerne und nehme mir vor jedes Jahr mindestens zwei neue Länder zu besuchen — meine unvergesslichsten Reisen waren nach Georgien, Marokko und Japan. Ich suche jemanden Freundliches und Geerdetes, jemanden der Familie und Tradition schätzt aber auch den Ehrgeiz und die Offenheit hat zusammen ein schönes Leben aufzubauen.", "fr": "Je travaille comme consultante immobilière à Dubaï, aidant les clients à trouver des propriétés résidentielles et commerciales dans toute la ville, et j''apprécie vraiment parce que chaque client a une histoire différente et une vision différente de ce que signifie le foyer pour eux. J''ai déménagé ici depuis Almaty il y a environ dix ans quand ma carrière était à la croisée des chemins, et Dubaï s''est avéré être exactement le nouveau départ dont j''avais besoin — l''énergie de cette ville est quelque chose qu''il faut vraiment vivre pour comprendre. Je suis originaire du Kazakhstan et j''y retourne chaque été pour rendre visite à mes parents et mes sœurs qui y vivent encore, et à chaque fois que je rentre ma mère insiste pour cuisiner assez de beshbarmak et baursak pour nourrir tout le quartier ce dont je ne me plaindrai jamais. En dehors du travail j''adore explorer de nouveaux restaurants et je suis devenue un peu gastronome au fil des ans — je connais les meilleurs endroits d''Asie centrale, turcs et moyen-orientaux à Dubaï et je suis toujours à la recherche du prochain trésor caché. J''aime marcher le long de la Marina le soir quand il fait plus frais, et j''essaie de faire du yoga trois ou quatre matins par semaine parce que ça garde mon esprit clair et mon corps en forme. J''adore aussi voyager et je me fais un devoir de visiter au moins deux nouveaux pays chaque année — mes voyages les plus mémorables ont été en Géorgie, au Maroc et au Japon. Je cherche quelqu''un de gentil et ancré, quelqu''un qui valorise la famille et la tradition mais qui a aussi l''ambition et l''ouverture d''esprit pour construire une belle vie ensemble.", "es": "Trabajo como consultora inmobiliaria en Dubái, ayudando a clientes a encontrar propiedades residenciales y comerciales en toda la ciudad, y genuinamente lo disfruto porque cada cliente tiene una historia diferente y una visión diferente de lo que significa hogar para ellos. Me mudé desde Almatý hace unos diez años cuando mi carrera estaba en una encrucijada, y Dubái resultó ser exactamente el nuevo comienzo que necesitaba — la energía de esta ciudad es algo que realmente hay que experimentar para entender. Soy originaria de Kazajistán y vuelvo cada verano a visitar a mis padres y mis hermanas que todavía viven ahí, y cada vez que llego a casa mi madre insiste en cocinar suficiente beshbarmak y baursak para alimentar a todo el barrio de lo cual nunca me voy a quejar. Fuera del trabajo me encanta explorar nuevos restaurantes y me he convertido en algo gastronómica con los años — conozco los mejores lugares de Asia Central, turcos y de Medio Oriente en Dubái y siempre estoy buscando la próxima joya escondida. Disfruto caminar por la Marina por las noches cuando refresca, e intento hacer yoga tres o cuatro mañanas por semana porque mantiene mi mente clara y mi cuerpo bien. También me encanta viajar y me propongo visitar al menos dos países nuevos cada año — mis viajes más memorables han sido a Georgia, Marruecos y Japón. Busco a alguien amable y con los pies en la tierra, alguien que valore la familia y la tradición pero que también tenga la ambición y la apertura para construir una vida hermosa juntos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/aigerim_sultanova_1.jpg'],
  country_code = 'AE',
  city_id = 'dubai',
  city_name = 'Dubai',
  current_country_code = 'AE',
  current_city_id = 'dubai',
  current_city_name = 'Dubai',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000096';
