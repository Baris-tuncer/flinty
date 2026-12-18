-- Seed profile: Narmin Mammadova — Istanbul, Turkey / from Azerbaijan (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000135',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'narmin.mammadova.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000135',
  'a0000000-0000-0000-0000-000000000135',
  'narmin.mammadova.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000135', 'email', 'narmin.mammadova.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Narmin Mammadova',
  date_of_birth = '1995-08-30',
  gender = 'woman',
  orientation = 'straight',
  bio = 'İstanbul''da lüks gayrimenkul sektöründe danışman olarak çalışıyorum, işim Boğaz manzaralı dairelerden tarihi yarımadadaki restore edilmiş konaklara kadar geniş bir yelpazede dönüyor ve her mülkün kendine ait bir hikâyesi olduğunu öğrendim — bu işin en sevdiğim yanı da bu, sadece metrekare ve fiyat değil, bir yaşam tarzı satıyorsunuz ve bunun için o yaşam tarzını anlamanız gerekiyor. Bakü''de büyüdüm ve yirmi üç yaşında iş için İstanbul''a taşındım, ve bu iki şehir düşündüğünüzden çok daha fazla ortak noktaya sahip — ikisi de deniz kenarında, ikisi de Doğu ile Batı arasında bir yerde duruyor, ikisinde de insanlar çayı çok ciddiye alıyor ve misafirperverlik bir görev değil bir yaşam biçimi. Türkçem Azerbaycan aksanlı ve bunu hiç saklamıyorum çünkü aksanım kim olduğumun bir parçası, ve İstanbul''un beni en çok şaşırtan yanı bu şehrin aksanlara ne kadar alışkın olduğu — burada herkes bir yerlerden gelmiş ve bu çeşitlilik şehri yaşanılır kılan şeylerin başında geliyor. Hafta sonlarım genellikle Nişantaşı''nda brunch ile başlıyor, Karaköy''de galeri gezisiyle devam ediyor ve akşam Bebek sahilinde yürüyüşle bitiyor, ve bu rutini monoton bulan arkadaşlarıma söylüyorum ki güzel şeyleri tekrar etmekte yanlış bir şey yok. Bakü''ye her birkaç ayda bir gidiyorum ve her gittiğimde şehrin ne kadar değiştiğini görüyorum ama annemin mutfağından gelen kokuların hiç değişmediğini fark ediyorum, ve uzaktan sevmenin zor olduğunu ama aynı zamanda sizi o şeylerin kıymetini bilmeye zorladığını düşünüyorum. Karşımdaki insanda en çok değer verdiğim şey kendini olduğu gibi kabul etmesi — ne eksik ne fazla, ne rol yapan ne de özür dileyen, sadece kendi olan.',
  bio_translations = '{
    "en": "I work as a consultant in the luxury real estate sector in Istanbul, my job revolves around everything from Bosphorus-view apartments to restored mansions in the historic peninsula, and I have learned that every property has its own story — that is my favorite part of this work, you are not just selling square meters and prices, you are selling a lifestyle and for that you need to understand that lifestyle. I grew up in Baku and moved to Istanbul for work when I was twenty-three, and these two cities have far more in common than you might think — both are by the sea, both stand somewhere between East and West, both take tea very seriously and hospitality is not a duty but a way of life. My Turkish has an Azerbaijani accent and I never hide it because my accent is part of who I am, and what surprised me most about Istanbul is how accustomed this city is to accents — everyone here has come from somewhere and that diversity is one of the things that makes this city livable. My weekends usually start with brunch in Nişantaşı, continue with a gallery visit in Karaköy and end with a walk along the Bebek waterfront, and to friends who find this routine monotonous I say there is nothing wrong with repeating beautiful things. I go back to Baku every few months and every time I go I see how much the city has changed but I notice that the smells from my mother''s kitchen have never changed, and I think that loving from a distance is hard but it also forces you to appreciate what you have. The thing I value most in a person is self-acceptance — not too little not too much, not performing not apologizing, just being who they are.",
    "tr": "İstanbul''da lüks gayrimenkul sektöründe danışman olarak çalışıyorum, işim Boğaz manzaralı dairelerden tarihi yarımadadaki restore edilmiş konaklara kadar geniş bir yelpazede dönüyor ve her mülkün kendine ait bir hikâyesi olduğunu öğrendim — bu işin en sevdiğim yanı da bu, sadece metrekare ve fiyat değil, bir yaşam tarzı satıyorsunuz ve bunun için o yaşam tarzını anlamanız gerekiyor. Bakü''de büyüdüm ve yirmi üç yaşında iş için İstanbul''a taşındım, ve bu iki şehir düşündüğünüzden çok daha fazla ortak noktaya sahip — ikisi de deniz kenarında, ikisi de Doğu ile Batı arasında bir yerde duruyor, ikisinde de insanlar çayı çok ciddiye alıyor ve misafirperverlik bir görev değil bir yaşam biçimi. Türkçem Azerbaycan aksanlı ve bunu hiç saklamıyorum çünkü aksanım kim olduğumun bir parçası, ve İstanbul''un beni en çok şaşırtan yanı bu şehrin aksanlara ne kadar alışkın olduğu — burada herkes bir yerlerden gelmiş ve bu çeşitlilik şehri yaşanılır kılan şeylerin başında geliyor. Hafta sonlarım genellikle Nişantaşı''nda brunch ile başlıyor, Karaköy''de galeri gezisiyle devam ediyor ve akşam Bebek sahilinde yürüyüşle bitiyor, ve bu rutini monoton bulan arkadaşlarıma söylüyorum ki güzel şeyleri tekrar etmekte yanlış bir şey yok. Bakü''ye her birkaç ayda bir gidiyorum ve her gittiğimde şehrin ne kadar değiştiğini görüyorum ama annemin mutfağından gelen kokuların hiç değişmediğini fark ediyorum, ve uzaktan sevmenin zor olduğunu ama aynı zamanda sizi o şeylerin kıymetini bilmeye zorladığını düşünüyorum. Karşımdaki insanda en çok değer verdiğim şey kendini olduğu gibi kabul etmesi — ne eksik ne fazla, ne rol yapan ne de özür dileyen, sadece kendi olan.",
    "de": "Ich arbeite als Beraterin im Luxusimmobiliensektor in Istanbul, mein Job dreht sich um alles von Wohnungen mit Bosporus-Blick bis zu restaurierten Herrenhäusern auf der historischen Halbinsel, und ich habe gelernt dass jede Immobilie ihre eigene Geschichte hat — das ist mein Lieblingsteil dieser Arbeit, man verkauft nicht nur Quadratmeter und Preise, man verkauft einen Lebensstil und dafür muss man diesen Lebensstil verstehen. Ich bin in Baku aufgewachsen und mit dreiundzwanzig für die Arbeit nach Istanbul gezogen, und diese beiden Städte haben viel mehr gemeinsam als man denken würde — beide liegen am Meer, beide stehen irgendwo zwischen Ost und West, beide nehmen Tee sehr ernst und Gastfreundschaft ist keine Pflicht sondern eine Lebensweise. Mein Türkisch hat einen aserbaidschanischen Akzent und ich verstecke ihn nie weil mein Akzent ein Teil von mir ist, und was mich an Istanbul am meisten überrascht hat ist wie gewöhnt diese Stadt an Akzente ist — jeder hier kommt irgendwoher und diese Vielfalt ist eines der Dinge die diese Stadt lebenswert machen. Meine Wochenenden beginnen normalerweise mit Brunch in Nişantaşı, gehen weiter mit einem Galeriebesuch in Karaköy und enden mit einem Spaziergang an der Uferpromenade von Bebek, und Freunden die diese Routine monoton finden sage ich dass es nichts Falsches daran gibt schöne Dinge zu wiederholen. Ich fahre alle paar Monate nach Baku zurück und jedes Mal sehe ich wie sehr sich die Stadt verändert hat aber ich bemerke dass die Gerüche aus der Küche meiner Mutter sich nie verändert haben, und ich denke dass aus der Ferne zu lieben schwer ist aber es einen auch zwingt zu schätzen was man hat. Was ich an einem Menschen am meisten schätze ist Selbstakzeptanz — nicht zu wenig nicht zu viel, nicht spielend nicht entschuldigend, einfach sein wer man ist.",
    "fr": "Je travaille comme consultante dans le secteur de l''immobilier de luxe à Istanbul, mon travail tourne autour de tout, des appartements avec vue sur le Bosphore aux demeures restaurées de la péninsule historique, et j''ai appris que chaque propriété a sa propre histoire — c''est ma partie préférée de ce travail, on ne vend pas que des mètres carrés et des prix, on vend un style de vie et pour ça il faut comprendre ce style de vie. J''ai grandi à Bakou et j''ai déménagé à Istanbul pour le travail à vingt-trois ans, et ces deux villes ont bien plus en commun qu''on ne le pense — toutes deux sont au bord de la mer, toutes deux se situent quelque part entre l''Est et l''Ouest, toutes deux prennent le thé très au sérieux et l''hospitalité n''est pas un devoir mais un mode de vie. Mon turc a un accent azerbaïdjanais et je ne le cache jamais parce que mon accent fait partie de qui je suis, et ce qui m''a le plus surprise à Istanbul c''est à quel point cette ville est habituée aux accents — tout le monde ici vient de quelque part et cette diversité est l''une des choses qui rend cette ville vivable. Mes week-ends commencent généralement par un brunch à Nişantaşı, continuent avec une visite de galerie à Karaköy et se terminent par une promenade le long du front de mer de Bebek, et aux amis qui trouvent cette routine monotone je dis qu''il n''y a rien de mal à répéter les belles choses. Je retourne à Bakou tous les quelques mois et à chaque fois je vois combien la ville a changé mais je remarque que les odeurs de la cuisine de ma mère n''ont jamais changé, et je pense qu''aimer de loin c''est difficile mais ça vous force aussi à apprécier ce que vous avez. Ce que je valorise le plus chez une personne c''est l''acceptation de soi — ni trop peu ni trop, ni en jouant un rôle ni en s''excusant, juste être qui on est.",
    "es": "Trabajo como consultora en el sector inmobiliario de lujo en Estambul, mi trabajo gira en torno a todo, desde apartamentos con vista al Bósforo hasta mansiones restauradas en la península histórica, y he aprendido que cada propiedad tiene su propia historia — esa es mi parte favorita de este trabajo, no solo vendes metros cuadrados y precios, vendes un estilo de vida y para eso necesitas entender ese estilo de vida. Crecí en Bakú y me mudé a Estambul por trabajo a los veintitrés, y estas dos ciudades tienen mucho más en común de lo que podrías pensar — ambas están junto al mar, ambas se sitúan en algún lugar entre Oriente y Occidente, ambas se toman el té muy en serio y la hospitalidad no es un deber sino una forma de vida. Mi turco tiene acento azerbaiyano y nunca lo escondo porque mi acento es parte de quién soy, y lo que más me sorprendió de Estambul es lo acostumbrada que está esta ciudad a los acentos — todos aquí vienen de algún lugar y esa diversidad es una de las cosas que hace esta ciudad habitable. Mis fines de semana suelen empezar con brunch en Nişantaşı, continuar con una visita a galerías en Karaköy y terminar con un paseo por el paseo marítimo de Bebek, y a los amigos que encuentran esta rutina monótona les digo que no hay nada malo en repetir cosas bonitas. Vuelvo a Bakú cada pocos meses y cada vez que voy veo cuánto ha cambiado la ciudad pero noto que los olores de la cocina de mi madre nunca han cambiado, y creo que amar desde lejos es difícil pero también te obliga a apreciar lo que tienes. Lo que más valoro en una persona es la aceptación de sí misma — ni demasiado poco ni demasiado, sin actuar ni disculparse, simplemente ser quien es."
  }'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/narmin_mammadova_1.jpg'],
  country_code = 'AZ',
  city_id = 'baku',
  city_name = 'Baku',
  current_country_code = 'TR',
  current_city_id = 'istanbul',
  current_city_name = 'Istanbul',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000135';
