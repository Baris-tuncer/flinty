-- Add bio_translations JSONB column to profiles
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS bio_translations JSONB DEFAULT '{}'::jsonb;

-- Populate seed profile bio translations (en, tr, de, es, fr)

-- 1. Elif Yilmaz
UPDATE profiles SET bio_translations = '{
  "en": "Architecture student who loves sketching old Istanbul streets. Weekend hiker, coffee addict.",
  "tr": "Eski Istanbul sokaklarini cizmeyi seven mimarlik ogrencisi. Hafta sonu dagcisi, kahve bagimisi.",
  "de": "Architekturstudentin, die es liebt, alte Istanbuler Strassen zu zeichnen. Wanderin am Wochenende, Kaffee-Suechtige.",
  "es": "Estudiante de arquitectura que ama dibujar las viejas calles de Estambul. Senderista de fin de semana, adicta al cafe.",
  "fr": "Etudiante en architecture qui adore dessiner les vieilles rues d Istanbul. Randonneuse le week-end, accro au cafe."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000001';

-- 2. Mehmet Kaya
UPDATE profiles SET bio_translations = '{
  "en": "Software engineer by day, amateur DJ by night. Looking for someone to explore the city with.",
  "tr": "Gunduz yazilim muhendisi, gece amator DJ. Sehri birlikte kesfedecegin birini ariyorum.",
  "de": "Tagsüber Softwareentwickler, nachts Amateur-DJ. Suche jemanden, um die Stadt zu erkunden.",
  "es": "Ingeniero de software de dia, DJ amateur de noche. Busco alguien para explorar la ciudad.",
  "fr": "Ingenieur logiciel le jour, DJ amateur la nuit. Je cherche quelqu un pour explorer la ville."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000002';

-- 3. Zeynep Demir
UPDATE profiles SET bio_translations = '{
  "en": "Graphic designer with a passion for typography. Cat mom. Vinyl collector.",
  "tr": "Tipografiye tutkusu olan grafik tasarimci. Kedi annesi. Plak koleksiyoncusu.",
  "de": "Grafikdesignerin mit Leidenschaft fuer Typografie. Katzenmama. Schallplattensammlerin.",
  "es": "Disenadora grafica apasionada por la tipografia. Mama de gatos. Coleccionista de vinilos.",
  "fr": "Graphiste passionnee de typographie. Maman chat. Collectionneuse de vinyles."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000003';

-- 4. Anna Schmidt
UPDATE profiles SET bio_translations = '{
  "en": "Museum curator who spends weekends at flea markets. Love a good debate over dinner.",
  "tr": "Hafta sonlarini bit pazarlarinda geciren muze kuratoru. Yemekte guzel bir tartismayi severim.",
  "de": "Museumskuratorin, die Wochenenden auf Flohmaerkten verbringt. Liebe eine gute Diskussion beim Abendessen.",
  "es": "Curadora de museo que pasa los fines de semana en mercadillos. Me encanta un buen debate durante la cena.",
  "fr": "Conservatrice de musee qui passe ses week-ends aux marches aux puces. J adore un bon debat autour d un diner."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000004';

-- 5. Luca Mueller
UPDATE profiles SET bio_translations = '{
  "en": "Photographer and trail runner. I cook Italian food better than most Italians.",
  "tr": "Fotograf ci ve patika kosucusu. Cogu Italyan dan daha iyi Italyan yemegi yaparim.",
  "de": "Fotograf und Trailrunner. Ich koche italienisches Essen besser als die meisten Italiener.",
  "es": "Fotografo y corredor de trail. Cocino comida italiana mejor que la mayoria de los italianos.",
  "fr": "Photographe et traileur. Je cuisine italien mieux que la plupart des Italiens."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000005';

-- 6. Ayse Celik
UPDATE profiles SET bio_translations = '{
  "en": "PhD student in marine biology. Scuba diver, bookworm, and very bad at cooking.",
  "tr": "Deniz biyolojisi doktora ogrencisi. Dalgic, kitap kurdu ve yemek yapamiyorum.",
  "de": "Doktorandin in Meeresbiologie. Taucherin, Buecherwurm und eine Katastrophe in der Kueche.",
  "es": "Estudiante de doctorado en biologia marina. Buceadora, ratona de biblioteca y muy mala cocinando.",
  "fr": "Doctorante en biologie marine. Plongeuse, rat de bibliotheque et tres mauvaise en cuisine."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000006';

-- 7. Sophie Martin
UPDATE profiles SET bio_translations = '{
  "en": "Pastry chef at a small bakery in Le Marais. Wine enthusiast.",
  "tr": "Le Marais taki kucuk bir firinlarda pastaci. Sarap meraklisi.",
  "de": "Konditorin in einer kleinen Baeckerei im Marais. Weinliebhaberin.",
  "es": "Pastelera en una pequena panaderia en Le Marais. Entusiasta del vino.",
  "fr": "Patissiere dans une petite boulangerie du Marais. Passionnee de vin."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000007';

-- 8. Emre Aksoy
UPDATE profiles SET bio_translations = '{
  "en": "Journalist covering arts and culture. Weekend sailor on the Bosphorus.",
  "tr": "Sanat ve kultur muhabiri. Hafta sonlari Bogazda yelkenci.",
  "de": "Journalist fuer Kunst und Kultur. Am Wochenende Segler auf dem Bosporus.",
  "es": "Periodista de arte y cultura. Navegante de fin de semana en el Bosforo.",
  "fr": "Journaliste couvrant les arts et la culture. Navigateur du week-end sur le Bosphore."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000008';

-- 9. Clara Weber
UPDATE profiles SET bio_translations = '{
  "en": "Tattoo artist and illustrator in Kreuzberg. Plant parent to 47 succulents.",
  "tr": "Kreuzberg de dovmeci ve illustrator. 47 sukulent bitkinin ebeveyni.",
  "de": "Taetowiererin und Illustratorin in Kreuzberg. Pflanzenmama von 47 Sukkulenten.",
  "es": "Tatuadora e ilustradora en Kreuzberg. Madre de 47 suculentas.",
  "fr": "Tatoueuse et illustratrice a Kreuzberg. Maman de 47 plantes succulentes."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000009';

-- 10. Carlos Garcia
UPDATE profiles SET bio_translations = '{
  "en": "Architect working on sustainable housing. Weekend surfer, weekday nerd.",
  "tr": "Surdurulebilir konut uzerine calisan mimar. Hafta sonu sorfcu, hafta ici inek.",
  "de": "Architekt fuer nachhaltiges Wohnen. Surfer am Wochenende, Nerd unter der Woche.",
  "es": "Arquitecto trabajando en vivienda sostenible. Surfista de fin de semana, nerd entre semana.",
  "fr": "Architecte travaillant sur le logement durable. Surfeur le week-end, geek en semaine."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000010';

-- 11. Defne Ozturk
UPDATE profiles SET bio_translations = '{
  "en": "Fashion buyer by day, yoga instructor by evening.",
  "tr": "Gunduz moda alisveriscisi, aksam yoga egitmeni.",
  "de": "Tagsüber Modeeinkaeuferin, abends Yogalehrerin.",
  "es": "Compradora de moda de dia, instructora de yoga por la tarde.",
  "fr": "Acheteuse de mode le jour, prof de yoga le soir."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000011';

-- 12. Nina Hoffmann
UPDATE profiles SET bio_translations = '{
  "en": "Veterinarian with two rescue dogs. Hiking the Alps on weekends.",
  "tr": "Iki kurtarma kopegi olan veteriner. Hafta sonlari Alplerde yuruyor.",
  "de": "Tieraerztin mit zwei Rettungshunden. Am Wochenende in den Alpen wandern.",
  "es": "Veterinaria con dos perros rescatados. Senderismo en los Alpes los fines de semana.",
  "fr": "Veterinaire avec deux chiens adoptes. Randonnee dans les Alpes le week-end."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000012';

-- 13. Can Erdogan
UPDATE profiles SET bio_translations = '{
  "en": "Music producer and vinyl collector. I know every record shop in Kadikoy.",
  "tr": "Muzik yapimcisi ve plak koleksiyoncusu. Kadikoy deki her plakciyi bilirim.",
  "de": "Musikproduzent und Schallplattensammler. Ich kenne jeden Plattenladen in Kadikoy.",
  "es": "Productor musical y coleccionista de vinilos. Conozco cada tienda de discos en Kadikoy.",
  "fr": "Producteur de musique et collectionneur de vinyles. Je connais chaque disquaire de Kadikoy."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000013';

-- 14. Isabelle Dubois
UPDATE profiles SET bio_translations = '{
  "en": "Documentary filmmaker exploring migration stories. Fluent in 4 languages.",
  "tr": "Goc hikayelerini arastiran belgesel yapimcisi. 4 dil bilirim.",
  "de": "Dokumentarfilmerin, die Migrationsgeschichten erforscht. Fliessend in 4 Sprachen.",
  "es": "Cineasta documental explorando historias de migracion. Fluida en 4 idiomas.",
  "fr": "Realisatrice de documentaires explorant les histoires de migration. Courante en 4 langues."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000014';

-- 15. Selin Arslan
UPDATE profiles SET bio_translations = '{
  "en": "UX designer at a fintech startup. Obsessed with ceramics and sourdough.",
  "tr": "Fintech startupinda UX tasarimci. Seramik ve eksi maya ekmek hastasi.",
  "de": "UX-Designerin bei einem Fintech-Startup. Besessen von Keramik und Sauerteig.",
  "es": "Disenadora UX en una startup fintech. Obsesionada con la ceramica y el pan de masa madre.",
  "fr": "Designer UX dans une startup fintech. Obsedee par la ceramique et le pain au levain."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000015';

-- 16. Max Becker
UPDATE profiles SET bio_translations = '{
  "en": "Startup founder building climate tech. Rock climbing, board games, craft beer.",
  "tr": "Iklim teknolojisi gelistiren startup kurucusu. Kaya tirmanisi, masa oyunlari, butik bira.",
  "de": "Startup-Gruender im Bereich Klimatechnologie. Klettern, Brettspiele, Craft Beer.",
  "es": "Fundador de startup de tecnologia climatica. Escalada, juegos de mesa, cerveza artesanal.",
  "fr": "Fondateur de startup en tech climatique. Escalade, jeux de societe, biere artisanale."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000016';

-- 17. Deniz Sahin
UPDATE profiles SET bio_translations = '{
  "en": "Theatre actor and voice-over artist. I collect weird socks and obscure films.",
  "tr": "Tiyatro oyuncusu ve seslendirme sanatcisi. Garip coraplar ve bilinmeyen filmler koleksiyonu yaparim.",
  "de": "Theaterschauspieler und Synchronsprecher. Ich sammle seltsame Socken und obskure Filme.",
  "es": "Actor de teatro y artista de doblaje. Colecciono calcetines raros y peliculas oscuras.",
  "fr": "Acteur de theatre et artiste voix off. Je collectionne les chaussettes bizarres et les films obscurs."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000017';

-- 18. Laura Fernandez
UPDATE profiles SET bio_translations = '{
  "en": "Marine biologist studying Mediterranean coral. Salsa dancer, sunset chaser.",
  "tr": "Akdeniz mercanlarini arastiran deniz biyologu. Salsa danscisi, gun batimi avcisi.",
  "de": "Meeresbiologin, die mediterrane Korallen erforscht. Salsa-Taenzerin, Sonnenuntergangjaegerin.",
  "es": "Biologa marina estudiando coral mediterraneo. Bailarina de salsa, cazadora de atardeceres.",
  "fr": "Biologiste marine etudiant le corail mediterraneen. Danseuse de salsa, chasseuse de couchers de soleil."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000018';

-- 19. Beren Koc
UPDATE profiles SET bio_translations = '{
  "en": "Medical student surviving on coffee and optimism. I paint watercolors to stay sane.",
  "tr": "Kahve ve iyimserlikle hayatta kalan tip ogrencisi. Akli dengemi korumak icin suluboya yapiyorum.",
  "de": "Medizinstudentin, die mit Kaffee und Optimismus ueberlebt. Ich male Aquarelle, um bei Verstand zu bleiben.",
  "es": "Estudiante de medicina sobreviviendo con cafe y optimismo. Pinto acuarelas para mantener la cordura.",
  "fr": "Etudiante en medecine survivant au cafe et a l optimisme. Je peins des aquarelles pour rester saine d esprit."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000019';

-- 20. Felix Richter
UPDATE profiles SET bio_translations = '{
  "en": "Data scientist who brews his own beer. Cycling across Europe one country at a time.",
  "tr": "Kendi birasini yapan veri bilimci. Avrupa yi ulke ulke bisikletle geziyorum.",
  "de": "Datenwissenschaftler, der sein eigenes Bier braut. Mit dem Rad durch Europa, ein Land nach dem anderen.",
  "es": "Cientifico de datos que elabora su propia cerveza. Recorriendo Europa en bicicleta, un pais a la vez.",
  "fr": "Data scientist qui brasse sa propre biere. Parcourir l Europe a velo, un pays a la fois."
}'::jsonb WHERE id = 'a0000000-0000-0000-0000-000000000020';
