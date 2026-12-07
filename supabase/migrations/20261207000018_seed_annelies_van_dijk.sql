-- Seed profile: Annelies van Dijk — Amsterdam, Netherlands (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000107',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'annelies.vandijk.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000107',
  'a0000000-0000-0000-0000-000000000107',
  'annelies.vandijk.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000107', 'email', 'annelies.vandijk.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Annelies van Dijk',
  date_of_birth = '1975-04-22',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as an HR director at an international company in Amsterdam and after more than twenty years in human resources I still believe that the most important part of any business is its people — getting the right person in the right role and helping them grow is something I find deeply rewarding. I was born in Utrecht but moved to Amsterdam in my twenties and I could never imagine living anywhere else; this city has the perfect balance of culture, calmness, and cosmopolitan energy that makes every day feel interesting. I cycle everywhere like a proper Amsterdammer, rain or shine, and my commute along the canals in the morning is honestly one of my favorite parts of the day. Outside of work I am passionate about art and I try to visit at least one exhibition every month — the Rijksmuseum never gets old but I also love the smaller galleries in the Jordaan that most tourists walk right past. I enjoy cooking and I host dinner parties at my apartment quite often, usually French or Italian food paired with good wine, and my friends say my risotto is the best they have ever had which I am very proud of. I also love traveling and my favorite destinations have been Japan, South Africa, and Portugal, and I always come back with a suitcase full of local ceramics and textiles. I have two grown-up sons who I am incredibly close to even though they have their own lives now. I am looking for someone mature and cultured, someone who values quality over quantity and is ready for a genuine partnership based on mutual respect and shared interests.',
  bio_translations = '{"en": "I work as an HR director at an international company in Amsterdam and after more than twenty years in human resources I still believe that the most important part of any business is its people — getting the right person in the right role and helping them grow is something I find deeply rewarding. I was born in Utrecht but moved to Amsterdam in my twenties and I could never imagine living anywhere else; this city has the perfect balance of culture, calmness, and cosmopolitan energy that makes every day feel interesting. I cycle everywhere like a proper Amsterdammer, rain or shine, and my commute along the canals in the morning is honestly one of my favorite parts of the day. Outside of work I am passionate about art and I try to visit at least one exhibition every month — the Rijksmuseum never gets old but I also love the smaller galleries in the Jordaan that most tourists walk right past. I enjoy cooking and I host dinner parties at my apartment quite often, usually French or Italian food paired with good wine, and my friends say my risotto is the best they have ever had which I am very proud of. I also love traveling and my favorite destinations have been Japan, South Africa, and Portugal, and I always come back with a suitcase full of local ceramics and textiles. I have two grown-up sons who I am incredibly close to even though they have their own lives now. I am looking for someone mature and cultured, someone who values quality over quantity and is ready for a genuine partnership based on mutual respect and shared interests.", "tr": "Amsterdam''da uluslararası bir şirkette İK direktörü olarak çalışıyorum ve insan kaynaklarında yirmi yılı aşkın bir süreden sonra hâlâ herhangi bir işletmenin en önemli parçasının insanları olduğuna inanıyorum — doğru kişiyi doğru role yerleştirmek ve büyümelerine yardımcı olmak benim için derinden ödüllendirici bir şey. Utrecht''te doğdum ama yirmili yaşlarımda Amsterdam''a taşındım ve başka bir yerde yaşamayı asla hayal edemezdim; bu şehir her günü ilginç kılan kültür, sakinlik ve kozmopolit enerji arasında mükemmel bir dengeye sahip. Yağmur ya da güneş, gerçek bir Amsterdamlı gibi her yere bisikletle gidiyorum ve sabahları kanallar boyunca işe gitmek dürüst olmak gerekirse günümün en sevdiğim kısımlarından biri. İş dışında sanata tutkuyla bağlıyım ve ayda en az bir sergi ziyaret etmeye çalışıyorum — Rijksmuseum asla eskimiyor ama Jordaan''daki çoğu turistin fark etmeden geçtiği küçük galerileri de çok seviyorum. Yemek yapmayı seviyorum ve dairemde oldukça sık akşam yemekleri organize ediyorum, genellikle iyi şarapla eşleştirilmiş Fransız veya İtalyan yemekleri, ve arkadaşlarım risottomun şimdiye kadar yedikleri en iyi risotto olduğunu söylüyor ki bununla çok gurur duyuyorum. Seyahat etmeyi de çok seviyorum ve en sevdiğim destinasyonlar Japonya, Güney Afrika ve Portekiz oldu, ve her zaman yerel seramikler ve tekstillerle dolu bir bavulla dönüyorum. Artık kendi hayatları olsa da inanılmaz yakın olduğum iki büyümüş oğlum var. Olgun ve kültürlü birini arıyorum, nicelikten çok niteliğe değer veren ve karşılıklı saygı ve ortak ilgi alanlarına dayanan gerçek bir ortaklığa hazır birini.", "de": "Ich arbeite als HR-Direktorin bei einem internationalen Unternehmen in Amsterdam und nach mehr als zwanzig Jahren im Personalwesen glaube ich immer noch dass der wichtigste Teil jedes Unternehmens seine Menschen sind — die richtige Person in die richtige Rolle zu bringen und ihr beim Wachsen zu helfen finde ich zutiefst lohnend. Ich wurde in Utrecht geboren bin aber in meinen Zwanzigern nach Amsterdam gezogen und könnte mir nie vorstellen woanders zu leben; diese Stadt hat die perfekte Balance aus Kultur, Ruhe und kosmopolitischer Energie die jeden Tag interessant macht. Ich fahre überall mit dem Rad wie eine echte Amsterdamerin, bei Regen und Sonnenschein, und mein Arbeitsweg entlang der Grachten am Morgen ist ehrlich gesagt einer meiner liebsten Teile des Tages. Außerhalb der Arbeit bin ich leidenschaftlich für Kunst und versuche mindestens eine Ausstellung pro Monat zu besuchen — das Rijksmuseum wird nie langweilig aber ich liebe auch die kleineren Galerien im Jordaan an denen die meisten Touristen einfach vorbeigehen. Ich koche gerne und veranstalte ziemlich oft Abendessen in meiner Wohnung, meistens französisches oder italienisches Essen gepaart mit gutem Wein, und meine Freunde sagen mein Risotto ist das beste das sie je hatten worauf ich sehr stolz bin. Ich reise auch gerne und meine liebsten Reiseziele waren Japan, Südafrika und Portugal, und ich komme immer mit einem Koffer voller lokaler Keramik und Textilien zurück. Ich habe zwei erwachsene Söhne denen ich unglaublich nahe stehe obwohl sie jetzt ihr eigenes Leben haben. Ich suche jemanden Reifes und Kultiviertes, jemanden der Qualität über Quantität stellt und bereit ist für eine echte Partnerschaft basierend auf gegenseitigem Respekt und gemeinsamen Interessen.", "fr": "Je travaille comme directrice RH dans une entreprise internationale à Amsterdam et après plus de vingt ans dans les ressources humaines je crois toujours que la partie la plus importante de toute entreprise ce sont ses gens — placer la bonne personne au bon poste et l''aider à grandir est quelque chose que je trouve profondément gratifiant. Je suis née à Utrecht mais j''ai déménagé à Amsterdam dans la vingtaine et je ne pourrais jamais imaginer vivre ailleurs ; cette ville a l''équilibre parfait entre culture, calme et énergie cosmopolite qui rend chaque jour intéressant. Je fais du vélo partout comme une vraie Amsterdamoise, pluie ou soleil, et mon trajet le long des canaux le matin est honnêtement un de mes moments préférés de la journée. En dehors du travail je suis passionnée d''art et j''essaie de visiter au moins une exposition par mois — le Rijksmuseum ne vieillit jamais mais j''adore aussi les petites galeries du Jordaan devant lesquelles la plupart des touristes passent sans s''arrêter. J''aime cuisiner et j''organise des dîners chez moi assez souvent, généralement de la cuisine française ou italienne accompagnée de bon vin, et mes amis disent que mon risotto est le meilleur qu''ils aient jamais mangé ce dont je suis très fière. J''adore aussi voyager et mes destinations préférées ont été le Japon, l''Afrique du Sud et le Portugal, et je reviens toujours avec une valise pleine de céramiques et textiles locaux. J''ai deux fils adultes dont je suis incroyablement proche même s''ils ont leur propre vie maintenant. Je cherche quelqu''un de mature et cultivé, quelqu''un qui valorise la qualité plutôt que la quantité et qui est prêt pour un vrai partenariat basé sur le respect mutuel et les intérêts partagés.", "es": "Trabajo como directora de RRHH en una empresa internacional en Ámsterdam y después de más de veinte años en recursos humanos todavía creo que la parte más importante de cualquier negocio es su gente — poner a la persona correcta en el rol correcto y ayudarla a crecer es algo que encuentro profundamente gratificante. Nací en Utrecht pero me mudé a Ámsterdam en mis veintes y nunca podría imaginarme viviendo en otro lugar; esta ciudad tiene el equilibrio perfecto de cultura, calma y energía cosmopolita que hace que cada día sea interesante. Voy en bici a todas partes como una verdadera amsterdamesa, llueva o haga sol, y mi trayecto por los canales por la mañana es honestamente una de mis partes favoritas del día. Fuera del trabajo soy apasionada del arte e intento visitar al menos una exposición al mes — el Rijksmuseum nunca envejece pero también me encantan las galerías más pequeñas del Jordaan que la mayoría de los turistas pasan de largo. Disfruto cocinar y organizo cenas en mi apartamento bastante seguido, generalmente comida francesa o italiana acompañada de buen vino, y mis amigos dicen que mi risotto es el mejor que han probado de lo cual estoy muy orgullosa. También me encanta viajar y mis destinos favoritos han sido Japón, Sudáfrica y Portugal, y siempre vuelvo con una maleta llena de cerámicas y textiles locales. Tengo dos hijos adultos de los que soy increíblemente cercana aunque ya tienen sus propias vidas. Busco a alguien maduro y culto, alguien que valore la calidad sobre la cantidad y esté listo para una asociación genuina basada en el respeto mutuo e intereses compartidos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/annelies_van_dijk_1.jpg'],
  country_code = 'NL',
  city_id = 'amsterdam',
  city_name = 'Amsterdam',
  current_country_code = 'NL',
  current_city_id = 'amsterdam',
  current_city_name = 'Amsterdam',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000107';
