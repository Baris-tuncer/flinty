-- Seed profile: Henrik Larsson — Gothenburg, Sweden (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000108',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'henrik.larsson.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000108',
  'a0000000-0000-0000-0000-000000000108',
  'henrik.larsson.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000108', 'email', 'henrik.larsson.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Henrik Larsson',
  date_of_birth = '1974-11-28',
  gender = 'man',
  orientation = 'straight',
  bio = 'I work as a landscape architect in Gothenburg and I have been designing outdoor spaces for about twenty-five years now — parks, gardens, public squares, waterfront areas — and I still get excited every time I see a project go from a sketch on paper to a place where people actually gather and enjoy themselves. I studied in Stockholm but moved to Gothenburg because I fell in love with the west coast and the way the city sits between the sea and the forests, and after all these years it still inspires my work every day. I am passionate about sustainable design and I spend a lot of time thinking about how to create spaces that work with nature rather than against it, using native plants and materials that age beautifully over time. Outside of work I am a dedicated gardener and my own backyard is basically my laboratory where I experiment with different plants and layouts — my neighbors probably think I am a bit obsessive but the results speak for themselves. I love hiking in the Swedish countryside, especially up in Bohuslän along the rocky coastline, and I try to do a longer trek in the mountains at least once a year, usually in Norwegian Fjord country. Photography is another passion of mine, mostly landscapes and botanical subjects, and I have a small darkroom at home where I still develop black and white film which I know makes me sound ancient but there is something about the analog process I cannot give up. I am looking for someone thoughtful and grounded, someone who appreciates the beauty in simple things and enjoys spending time outdoors as much as indoors.',
  bio_translations = '{"en": "I work as a landscape architect in Gothenburg and I have been designing outdoor spaces for about twenty-five years now — parks, gardens, public squares, waterfront areas — and I still get excited every time I see a project go from a sketch on paper to a place where people actually gather and enjoy themselves. I studied in Stockholm but moved to Gothenburg because I fell in love with the west coast and the way the city sits between the sea and the forests, and after all these years it still inspires my work every day. I am passionate about sustainable design and I spend a lot of time thinking about how to create spaces that work with nature rather than against it, using native plants and materials that age beautifully over time. Outside of work I am a dedicated gardener and my own backyard is basically my laboratory where I experiment with different plants and layouts — my neighbors probably think I am a bit obsessive but the results speak for themselves. I love hiking in the Swedish countryside, especially up in Bohuslän along the rocky coastline, and I try to do a longer trek in the mountains at least once a year, usually in Norwegian Fjord country. Photography is another passion of mine, mostly landscapes and botanical subjects, and I have a small darkroom at home where I still develop black and white film which I know makes me sound ancient but there is something about the analog process I cannot give up. I am looking for someone thoughtful and grounded, someone who appreciates the beauty in simple things and enjoys spending time outdoors as much as indoors.", "tr": "Göteborg''da peyzaj mimarı olarak çalışıyorum ve yaklaşık yirmi beş yıldır dış mekanlar tasarlıyorum — parklar, bahçeler, meydanlar, sahil alanları — ve bir projenin kağıt üzerindeki bir çizimden insanların gerçekten toplandığı ve keyif aldığı bir yere dönüşmesini her gördüğümde hâlâ heyecanlanıyorum. Stockholm''de okudum ama batı kıyısına ve şehrin deniz ile ormanlar arasındaki konumuna aşık olduğum için Göteborg''a taşındım, ve bunca yıldan sonra hâlâ her gün çalışmalarıma ilham veriyor. Sürdürülebilir tasarıma tutkuyla bağlıyım ve doğaya karşı değil doğayla uyumlu mekanlar yaratmak üzerine çok düşünüyorum, yerel bitkiler ve zamanla güzelce yaşlanan malzemeler kullanarak. İş dışında kendini adamış bir bahçıvanım ve kendi arka bahçem temelde farklı bitkiler ve düzenlemelerle deney yaptığım laboratuvarım — komşularım muhtemelen biraz takıntılı olduğumu düşünüyor ama sonuçlar kendini gösteriyor. İsveç kırsalında yürüyüş yapmayı seviyorum, özellikle Bohuslän''de kayalık sahil boyunca, ve yılda en az bir kez dağlarda daha uzun bir trek yapmaya çalışıyorum, genellikle Norveç fiyort bölgesinde. Fotoğrafçılık başka bir tutkum, çoğunlukla manzara ve botanik konular, ve evde hâlâ siyah beyaz film banyo ettiğim küçük bir karanlık odam var ki bunun beni antik gösterdiğini biliyorum ama analog süreçte vazgeçemediğim bir şey var. Düşünceli ve ayakları yere basan birini arıyorum, basit şeylerdeki güzelliği takdir eden ve dışarıda vakit geçirmekten içeride olduğu kadar keyif alan birini.", "de": "Ich arbeite als Landschaftsarchitekt in Göteborg und gestalte seit etwa fünfundzwanzig Jahren Außenräume — Parks, Gärten, öffentliche Plätze, Uferpromenaden — und es begeistert mich immer noch jedes Mal wenn ich sehe wie ein Projekt von einer Skizze auf Papier zu einem Ort wird an dem Menschen sich tatsächlich treffen und genießen. Ich habe in Stockholm studiert bin aber nach Göteborg gezogen weil ich mich in die Westküste verliebt habe und die Art wie die Stadt zwischen Meer und Wäldern liegt, und nach all den Jahren inspiriert es meine Arbeit immer noch jeden Tag. Ich bin leidenschaftlich für nachhaltiges Design und denke viel darüber nach wie man Räume schaffen kann die mit der Natur arbeiten statt gegen sie, mit einheimischen Pflanzen und Materialien die über die Zeit schön altern. Außerhalb der Arbeit bin ich ein engagierter Gärtner und mein eigener Garten ist im Grunde mein Labor in dem ich mit verschiedenen Pflanzen und Arrangements experimentiere — meine Nachbarn denken wahrscheinlich ich bin etwas besessen aber die Ergebnisse sprechen für sich. Ich liebe Wandern in der schwedischen Landschaft, besonders oben in Bohuslän entlang der felsigen Küste, und ich versuche mindestens einmal im Jahr einen längeren Trek in den Bergen zu machen, meistens in der norwegischen Fjordlandschaft. Fotografie ist eine weitere Leidenschaft, hauptsächlich Landschaften und botanische Motive, und ich habe zuhause eine kleine Dunkelkammer in der ich immer noch Schwarz-Weiß-Film entwickle was mich altmodisch klingen lässt aber es gibt etwas am analogen Prozess das ich nicht aufgeben kann. Ich suche jemanden Nachdenkliches und Geerdetes, jemanden der die Schönheit in einfachen Dingen schätzt und es genießt Zeit draußen genauso wie drinnen zu verbringen.", "fr": "Je travaille comme architecte paysagiste à Göteborg et je conçois des espaces extérieurs depuis environ vingt-cinq ans — parcs, jardins, places publiques, fronts de mer — et je suis toujours excité chaque fois que je vois un projet passer d''un croquis sur papier à un lieu où les gens se rassemblent et profitent vraiment. J''ai étudié à Stockholm mais j''ai déménagé à Göteborg parce que je suis tombé amoureux de la côte ouest et de la façon dont la ville se situe entre la mer et les forêts, et après toutes ces années ça inspire encore mon travail chaque jour. Je suis passionné de design durable et je passe beaucoup de temps à réfléchir à comment créer des espaces qui travaillent avec la nature plutôt que contre elle, en utilisant des plantes indigènes et des matériaux qui vieillissent magnifiquement. En dehors du travail je suis un jardinier dévoué et mon propre jardin est essentiellement mon laboratoire où j''expérimente avec différentes plantes et agencements — mes voisins pensent probablement que je suis un peu obsessionnel mais les résultats parlent d''eux-mêmes. J''adore randonner dans la campagne suédoise, surtout dans le Bohuslän le long de la côte rocheuse, et j''essaie de faire un trek plus long en montagne au moins une fois par an, généralement dans les fjords norvégiens. La photographie est une autre passion, surtout les paysages et les sujets botaniques, et j''ai une petite chambre noire chez moi où je développe encore de la pellicule noir et blanc ce qui me fait paraître ancien mais il y a quelque chose dans le processus analogique que je ne peux pas abandonner. Je cherche quelqu''un de réfléchi et ancré, quelqu''un qui apprécie la beauté des choses simples et aime passer du temps dehors autant que dedans.", "es": "Trabajo como arquitecto paisajista en Gotemburgo y llevo diseñando espacios exteriores unos veinticinco años — parques, jardines, plazas públicas, zonas costeras — y todavía me emociono cada vez que veo un proyecto pasar de un boceto en papel a un lugar donde la gente realmente se reúne y disfruta. Estudié en Estocolmo pero me mudé a Gotemburgo porque me enamoré de la costa oeste y de cómo la ciudad se sitúa entre el mar y los bosques, y después de todos estos años todavía inspira mi trabajo cada día. Soy apasionado del diseño sostenible y paso mucho tiempo pensando en cómo crear espacios que trabajen con la naturaleza en vez de contra ella, usando plantas nativas y materiales que envejecen hermosamente con el tiempo. Fuera del trabajo soy un jardinero dedicado y mi propio jardín es básicamente mi laboratorio donde experimento con diferentes plantas y disposiciones — mis vecinos probablemente piensan que soy un poco obsesivo pero los resultados hablan por sí mismos. Me encanta hacer senderismo por la campiña sueca, especialmente en Bohuslän a lo largo de la costa rocosa, e intento hacer un trekking más largo en las montañas al menos una vez al año, generalmente en la zona de fiordos noruegos. La fotografía es otra pasión, sobre todo paisajes y temas botánicos, y tengo un pequeño cuarto oscuro en casa donde todavía revelo película en blanco y negro lo que sé que me hace sonar anticuado pero hay algo en el proceso analógico que no puedo abandonar. Busco a alguien reflexivo y con los pies en la tierra, alguien que aprecie la belleza en las cosas simples y disfrute pasar tiempo al aire libre tanto como en casa."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/henrik_larsson_1.jpg'],
  country_code = 'SE',
  city_id = 'gothenburg',
  city_name = 'Gothenburg',
  current_country_code = 'SE',
  current_city_id = 'gothenburg',
  current_city_name = 'Gothenburg',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000108';
