-- Seed profile: Adriana Souza — Rio de Janeiro, Brazil (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000104',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'adriana.souza.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000104',
  'a0000000-0000-0000-0000-000000000104',
  'adriana.souza.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000104', 'email', 'adriana.souza.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Adriana Souza',
  date_of_birth = '1998-12-05',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as an event planner in Rio de Janeiro, organizing luxury weddings, corporate parties, and private celebrations, and I absolutely love it because every event is a blank canvas and I get to turn someone''s vision into reality. I have been doing this for about six years now and my favorite part is still seeing the look on a client''s face when they walk into a venue that has been completely transformed — that moment makes all the late nights and stress worth it. I was born and raised in Copacabana and I genuinely believe there is no more beautiful city in the world than Rio; the mountains meeting the ocean, the energy of the people, the music that seems to come from everywhere — it is magic and I never take it for granted. Outside of work I am really into yoga and pilates which I do almost every morning at the beach before the city wakes up, and that quiet time with the waves is probably my favorite part of the day. I love traveling and I try to visit at least one new country every year — my most memorable trips have been to Thailand, Italy, and Morocco, and I always come back with new ideas for my events. I enjoy going out dancing with my friends on weekends, especially to spots with good samba or funk carioca, and I also love a lazy Sunday at the beach with açaí and good company. I am looking for someone ambitious and fun, someone who works hard but also knows how to enjoy life and is not afraid of a little spontaneity.',
  bio_translations = '{"en": "I work as an event planner in Rio de Janeiro, organizing luxury weddings, corporate parties, and private celebrations, and I absolutely love it because every event is a blank canvas and I get to turn someone''s vision into reality. I have been doing this for about six years now and my favorite part is still seeing the look on a client''s face when they walk into a venue that has been completely transformed — that moment makes all the late nights and stress worth it. I was born and raised in Copacabana and I genuinely believe there is no more beautiful city in the world than Rio; the mountains meeting the ocean, the energy of the people, the music that seems to come from everywhere — it is magic and I never take it for granted. Outside of work I am really into yoga and pilates which I do almost every morning at the beach before the city wakes up, and that quiet time with the waves is probably my favorite part of the day. I love traveling and I try to visit at least one new country every year — my most memorable trips have been to Thailand, Italy, and Morocco, and I always come back with new ideas for my events. I enjoy going out dancing with my friends on weekends, especially to spots with good samba or funk carioca, and I also love a lazy Sunday at the beach with açaí and good company. I am looking for someone ambitious and fun, someone who works hard but also knows how to enjoy life and is not afraid of a little spontaneity.", "tr": "Rio de Janeiro''da etkinlik planlayıcısı olarak çalışıyorum, lüks düğünler, kurumsal partiler ve özel kutlamalar organize ediyorum ve bunu gerçekten çok seviyorum çünkü her etkinlik boş bir tuval ve birinin hayalini gerçeğe dönüştürüyorum. Yaklaşık altı yıldır bu işi yapıyorum ve en sevdiğim kısım hâlâ bir müşterinin tamamen dönüştürülmüş bir mekana girdiğindeki yüz ifadesini görmek — o an tüm geç geceleri ve stresi değerli kılıyor. Copacabana''da doğdum büyüdüm ve dünyada Rio''dan daha güzel bir şehir olmadığına gerçekten inanıyorum; dağların okyanusla buluşması, insanların enerjisi, her yerden gelir gibi görünen müzik — bu sihir ve bunu asla hafife almıyorum. İş dışında yoga ve pilatese çok meraklıyım, neredeyse her sabah şehir uyanmadan sahilde yapıyorum ve dalgalarla o sessiz zaman muhtemelen günümün en sevdiğim kısmı. Seyahat etmeyi seviyorum ve her yıl en az bir yeni ülke ziyaret etmeye çalışıyorum — en unutulmaz gezilerim Tayland, İtalya ve Fas oldu ve her zaman etkinliklerim için yeni fikirlerle dönüyorum. Hafta sonları arkadaşlarımla dansa gitmeyi seviyorum, özellikle iyi samba veya funk carioca olan yerlere, ve sahilde açaí ve güzel bir eşlikle tembel bir pazar gününü de çok seviyorum. Hırslı ve eğlenceli birini arıyorum, çok çalışan ama aynı zamanda hayatın tadını çıkarmayı bilen ve biraz spontanlıktan korkmayan birini.", "de": "Ich arbeite als Eventplanerin in Rio de Janeiro, organisiere Luxushochzeiten, Firmenpartys und private Feiern, und ich liebe es absolut weil jedes Event eine leere Leinwand ist und ich die Vision von jemandem in Realität verwandeln kann. Ich mache das jetzt seit etwa sechs Jahren und mein Lieblingsteil ist immer noch den Gesichtsausdruck eines Kunden zu sehen wenn er einen völlig verwandelten Veranstaltungsort betritt — dieser Moment macht alle späten Nächte und den Stress wert. Ich bin in Copacabana geboren und aufgewachsen und glaube wirklich dass es keine schönere Stadt auf der Welt gibt als Rio; die Berge die auf den Ozean treffen, die Energie der Menschen, die Musik die von überall zu kommen scheint — es ist Magie und ich nehme es nie als selbstverständlich. Außerhalb der Arbeit bin ich sehr in Yoga und Pilates die ich fast jeden Morgen am Strand mache bevor die Stadt aufwacht, und diese ruhige Zeit mit den Wellen ist wahrscheinlich mein liebster Teil des Tages. Ich reise gerne und versuche jedes Jahr mindestens ein neues Land zu besuchen — meine unvergesslichsten Reisen waren nach Thailand, Italien und Marokko, und ich komme immer mit neuen Ideen für meine Events zurück. Am Wochenende gehe ich gerne mit Freundinnen tanzen, besonders zu Orten mit gutem Samba oder Funk Carioca, und ich liebe auch einen faulen Sonntag am Strand mit Açaí und guter Gesellschaft. Ich suche jemanden Ambitioniertes und Lustiges, jemanden der hart arbeitet aber auch weiß wie man das Leben genießt und keine Angst vor ein bisschen Spontanität hat.", "fr": "Je travaille comme organisatrice d''événements à Rio de Janeiro, j''organise des mariages de luxe, des fêtes d''entreprise et des célébrations privées, et j''adore absolument parce que chaque événement est une toile vierge et je transforme la vision de quelqu''un en réalité. Je fais ça depuis environ six ans maintenant et ma partie préférée reste de voir l''expression sur le visage d''un client quand il entre dans un lieu qui a été complètement transformé — ce moment rend toutes les nuits tardives et le stress valables. Je suis née et j''ai grandi à Copacabana et je crois sincèrement qu''il n''y a pas de plus belle ville au monde que Rio ; les montagnes qui rencontrent l''océan, l''énergie des gens, la musique qui semble venir de partout — c''est magique et je ne le prends jamais pour acquis. En dehors du travail je suis très branchée yoga et pilates que je fais presque chaque matin à la plage avant que la ville ne se réveille, et ce moment calme avec les vagues est probablement ma partie préférée de la journée. J''adore voyager et j''essaie de visiter au moins un nouveau pays chaque année — mes voyages les plus mémorables ont été en Thaïlande, en Italie et au Maroc, et je reviens toujours avec de nouvelles idées pour mes événements. J''aime sortir danser avec mes amies le week-end, surtout dans des endroits avec du bon samba ou funk carioca, et j''adore aussi un dimanche paresseux à la plage avec de l''açaí et bonne compagnie. Je cherche quelqu''un d''ambitieux et amusant, quelqu''un qui travaille dur mais qui sait aussi profiter de la vie et n''a pas peur d''un peu de spontanéité.", "es": "Trabajo como organizadora de eventos en Río de Janeiro, organizando bodas de lujo, fiestas corporativas y celebraciones privadas, y me encanta absolutamente porque cada evento es un lienzo en blanco y convierto la visión de alguien en realidad. Llevo haciendo esto unos seis años y mi parte favorita sigue siendo ver la expresión en la cara de un cliente cuando entra en un lugar que ha sido completamente transformado — ese momento hace que todas las noches largas y el estrés valgan la pena. Nací y crecí en Copacabana y genuinamente creo que no hay ciudad más hermosa en el mundo que Río; las montañas encontrándose con el océano, la energía de la gente, la música que parece venir de todas partes — es magia y nunca lo doy por sentado. Fuera del trabajo me gusta mucho el yoga y pilates que hago casi cada mañana en la playa antes de que la ciudad despierte, y ese tiempo tranquilo con las olas es probablemente mi parte favorita del día. Me encanta viajar e intento visitar al menos un país nuevo cada año — mis viajes más memorables han sido a Tailandia, Italia y Marruecos, y siempre vuelvo con nuevas ideas para mis eventos. Disfruto salir a bailar con mis amigas los fines de semana, especialmente a lugares con buen samba o funk carioca, y también me encanta un domingo perezoso en la playa con açaí y buena compañía. Busco a alguien ambicioso y divertido, alguien que trabaje duro pero que también sepa disfrutar la vida y no tenga miedo de un poco de espontaneidad."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/adriana_souza_1.jpg'],
  country_code = 'BR',
  city_id = 'rio_de_janeiro',
  city_name = 'Rio de Janeiro',
  current_country_code = 'BR',
  current_city_id = 'rio_de_janeiro',
  current_city_name = 'Rio de Janeiro',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000104';
