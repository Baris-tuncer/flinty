-- Seed profile: Elena Martín — Madrid, Spain (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000098',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'elena.martin.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000098',
  'a0000000-0000-0000-0000-000000000098',
  'elena.martin.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000098', 'email', 'elena.martin.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Elena Martín',
  date_of_birth = '1986-02-08',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I own a small cosmetics and perfume boutique in the Salamanca neighborhood of Madrid and it has been my dream project for the last eight years. I started out working behind the counter at a department store beauty section when I was in my early twenties, fell in love with the industry, and eventually saved up enough to open my own place — it was terrifying and exciting in equal measure and I would do it all over again without hesitation. I am passionate about helping people find products that actually work for them and make them feel confident, and I spend a lot of time researching independent brands and niche perfumers that most people have never heard of. Outside of work I love going to flamenco shows — there is a small tablao near my apartment that I visit at least once a month and it never gets old. On Sundays I like to take long walks through Retiro Park with my best friend and her dog, stop for a glass of vermouth and some tapas somewhere in La Latina, and just enjoy the rhythm of Madrid which I think is one of the best cities in the world for simply living well. I also enjoy cooking Spanish classics — my tortilla de patatas and my gazpacho are genuinely good and I am not being modest about it. I am looking for someone confident and affectionate, someone who knows how to enjoy life and is not afraid to show how they feel.',
  bio_translations = '{"en": "I own a small cosmetics and perfume boutique in the Salamanca neighborhood of Madrid and it has been my dream project for the last eight years. I started out working behind the counter at a department store beauty section when I was in my early twenties, fell in love with the industry, and eventually saved up enough to open my own place — it was terrifying and exciting in equal measure and I would do it all over again without hesitation. I am passionate about helping people find products that actually work for them and make them feel confident, and I spend a lot of time researching independent brands and niche perfumers that most people have never heard of. Outside of work I love going to flamenco shows — there is a small tablao near my apartment that I visit at least once a month and it never gets old. On Sundays I like to take long walks through Retiro Park with my best friend and her dog, stop for a glass of vermouth and some tapas somewhere in La Latina, and just enjoy the rhythm of Madrid which I think is one of the best cities in the world for simply living well. I also enjoy cooking Spanish classics — my tortilla de patatas and my gazpacho are genuinely good and I am not being modest about it. I am looking for someone confident and affectionate, someone who knows how to enjoy life and is not afraid to show how they feel.", "tr": "Madrid''in Salamanca semtinde küçük bir kozmetik ve parfüm butiği işletiyorum ve son sekiz yıldır hayallerimin projesi oldu. Yirmili yaşlarımın başında bir mağazanın güzellik bölümünde tezgahtar olarak başladım, sektöre aşık oldum ve sonunda kendi yerimi açacak kadar biriktirdim — eşit ölçüde korkutucu ve heyecan vericiydi ve tereddüt etmeden her şeyi tekrar yapardım. İnsanların gerçekten işe yarayan ve kendilerini güvende hissetmelerini sağlayan ürünler bulmalarına yardımcı olmaya tutkuyla bağlıyım ve çoğu insanın hiç duymadığı bağımsız markaları ve niş parfümcüleri araştırmaya çok vakit harcıyorum. İş dışında flamenco gösterilerine gitmeyi çok seviyorum — daireminin yakınında ayda en az bir kez ziyaret ettiğim küçük bir tablao var ve hiç eskimiyor. Pazar günleri en yakın arkadaşım ve köpeğiyle Retiro Parkı''nda uzun yürüyüşler yapmayı, La Latina''da bir yerlerde bir kadeh vermut ve biraz tapas için durmayı ve sadece Madrid''in ritminin tadını çıkarmayı seviyorum ki bence dünyada basitçe iyi yaşamak için en iyi şehirlerden biri. İspanyol klasiklerini pişirmeyi de seviyorum — tortilla de patatas''ım ve gazpacho''m gerçekten iyi ve bu konuda mütevazı olmuyorum. Kendine güvenen ve sevecen birini arıyorum, hayatın tadını çıkarmayı bilen ve hissettiklerini göstermekten korkmayan birini.", "de": "Ich besitze eine kleine Kosmetik- und Parfümboutique im Salamanca-Viertel von Madrid und es ist seit acht Jahren mein Traumprojekt. Ich habe Anfang zwanzig angefangen hinter der Theke in der Beautyabteilung eines Kaufhauses zu arbeiten, habe mich in die Branche verliebt und habe schließlich genug gespart um meinen eigenen Laden zu eröffnen — es war zu gleichen Teilen beängstigend und aufregend und ich würde es ohne Zögern wieder tun. Ich bin leidenschaftlich daran interessiert Menschen zu helfen Produkte zu finden die wirklich für sie funktionieren und ihnen Selbstvertrauen geben, und ich verbringe viel Zeit damit unabhängige Marken und Nischen-Parfümeure zu recherchieren von denen die meisten Leute nie gehört haben. Außerhalb der Arbeit liebe ich Flamenco-Shows — es gibt ein kleines Tablao in der Nähe meiner Wohnung das ich mindestens einmal im Monat besuche und es wird nie langweilig. Sonntags mache ich gerne lange Spaziergänge durch den Retiro-Park mit meiner besten Freundin und ihrem Hund, halte für ein Glas Wermut und ein paar Tapas irgendwo in La Latina, und genieße einfach den Rhythmus von Madrid was meiner Meinung nach eine der besten Städte der Welt ist um einfach gut zu leben. Ich koche auch gerne spanische Klassiker — meine Tortilla de Patatas und mein Gazpacho sind wirklich gut und ich bin dabei nicht bescheiden. Ich suche jemanden Selbstbewusstes und Liebevolles, jemanden der weiß wie man das Leben genießt und keine Angst hat zu zeigen was er fühlt.", "fr": "Je possède une petite boutique de cosmétiques et parfums dans le quartier de Salamanca à Madrid et c''est mon projet de rêve depuis huit ans. J''ai commencé à travailler derrière le comptoir d''un rayon beauté de grand magasin au début de la vingtaine, je suis tombée amoureuse du secteur, et j''ai fini par économiser assez pour ouvrir mon propre endroit — c''était terrifiant et excitant à parts égales et je referais tout sans hésiter. Je suis passionnée par l''idée d''aider les gens à trouver des produits qui marchent vraiment pour eux et leur donnent confiance, et je passe beaucoup de temps à rechercher des marques indépendantes et des parfumeurs de niche dont la plupart des gens n''ont jamais entendu parler. En dehors du travail j''adore aller voir des spectacles de flamenco — il y a un petit tablao près de mon appartement que je visite au moins une fois par mois et ça ne vieillit jamais. Le dimanche j''aime faire de longues promenades dans le parc du Retiro avec ma meilleure amie et son chien, m''arrêter pour un verre de vermouth et quelques tapas quelque part à La Latina, et simplement profiter du rythme de Madrid qui est je pense l''une des meilleures villes au monde pour simplement bien vivre. J''aime aussi cuisiner des classiques espagnols — ma tortilla de patatas et mon gazpacho sont vraiment bons et je ne suis pas modeste à ce sujet. Je cherche quelqu''un de confiant et affectueux, quelqu''un qui sait profiter de la vie et n''a pas peur de montrer ce qu''il ressent.", "es": "Tengo una pequeña boutique de cosméticos y perfumes en el barrio de Salamanca de Madrid y ha sido mi proyecto soñado durante los últimos ocho años. Empecé trabajando detrás del mostrador en la sección de belleza de unos grandes almacenes cuando tenía veintitantos, me enamoré del sector, y finalmente ahorré lo suficiente para abrir mi propio lugar — fue aterrador y emocionante a partes iguales y lo haría todo de nuevo sin dudar. Me apasiona ayudar a la gente a encontrar productos que realmente les funcionen y les hagan sentir seguros, y paso mucho tiempo investigando marcas independientes y perfumistas de nicho de los que la mayoría de la gente nunca ha oído hablar. Fuera del trabajo me encanta ir a espectáculos de flamenco — hay un pequeño tablao cerca de mi piso al que voy al menos una vez al mes y nunca se pone viejo. Los domingos me gusta dar largos paseos por el Retiro con mi mejor amiga y su perro, parar a tomar un vermú y unas tapas por La Latina, y simplemente disfrutar del ritmo de Madrid que creo que es una de las mejores ciudades del mundo para simplemente vivir bien. También disfruto cocinando clásicos españoles — mi tortilla de patatas y mi gazpacho son genuinamente buenos y no estoy siendo modesta al respecto. Busco a alguien seguro de sí mismo y cariñoso, alguien que sepa disfrutar la vida y no tenga miedo de mostrar lo que siente."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/elena_martin_1.jpg'],
  country_code = 'ES',
  city_id = 'madrid',
  city_name = 'Madrid',
  current_country_code = 'ES',
  current_city_id = 'madrid',
  current_city_name = 'Madrid',
  interface_language = 'es',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000098';
