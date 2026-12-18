-- Seed profile: Matteo Rinaldi — Milan, Italy (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000118',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'matteo.rinaldi.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000118',
  'a0000000-0000-0000-0000-000000000118',
  'matteo.rinaldi.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000118', 'email', 'matteo.rinaldi.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Matteo Rinaldi',
  date_of_birth = '2000-05-11',
  gender = 'man',
  orientation = 'gay',
  bio = 'Lavoro come assistente stylist per una casa di moda a Milano e ogni giorno è completamente diverso dal precedente — un giorno sono in showroom a preparare i look per uno shooting, il giorno dopo sono in giro per la città a cercare pezzi vintage per una campagna, e questa imprevedibilità è esattamente quello che mi piace perché non sopporto la monotonia. Sono cresciuto in un piccolo paese vicino a Napoli e mi sono trasferito a Milano subito dopo il diploma perché sapevo che questa era la città giusta per me, e anche se a volte mi manca il mare e il calore del sud non tornerei mai indietro perché qui ho trovato la mia dimensione e una comunità queer che mi ha accolto fin dal primo giorno. La moda per me non è solo lavoro, è il modo in cui mi esprimo — passo ore a mettere insieme outfit, mescolo pezzi di alta moda con cose trovate ai mercatini di Navigli e credo che lo stile più interessante nasca proprio da questi contrasti. Nel tempo libero sono fissato con la skincare e la cura di sé in generale, non per vanità ma perché prendersi cura di se stessi è una forma di rispetto che si riflette in tutto il resto. Mi piace molto uscire a cena con gli amici, scoprire nuovi ristoranti e bar nel quartiere Isola che sta diventando il posto più interessante di Milano, e le serate migliori sono quelle che cominciano con un aperitivo e finiscono chissà dove. Ho avuto storie belle e altre meno belle ma adesso sono in un punto della mia vita in cui so cosa voglio, e quello che cerco è una relazione seria con un uomo che abbia la stessa voglia di costruire qualcosa di vero insieme.',
  bio_translations = '{"en": "I work as a styling assistant for a fashion house in Milan and every day is completely different from the last — one day I am in the showroom preparing looks for a shoot, the next day I am out in the city hunting for vintage pieces for a campaign, and this unpredictability is exactly what I like because I cannot stand monotony. I grew up in a small town near Naples and moved to Milan right after high school because I knew this was the right city for me, and even though I sometimes miss the sea and the warmth of the south I would never go back because here I found where I belong and a queer community that welcomed me from day one. Fashion for me is not just work, it is how I express myself — I spend hours putting together outfits, mixing high fashion pieces with things I found at the Navigli markets and I believe the most interesting style comes from these contrasts. In my free time I am obsessed with skincare and self-care in general, not out of vanity but because taking care of yourself is a form of respect that reflects in everything else. I really enjoy going out to dinner with friends, discovering new restaurants and bars in the Isola neighborhood which is becoming the most interesting area of Milan, and the best evenings are the ones that start with an aperitivo and end up who knows where. I have had good relationships and some not so good but now I am at a point in my life where I know what I want, and what I am looking for is a serious relationship with a man who has the same desire to build something real together.", "tr": "Milano''da bir moda evinde styling asistanı olarak çalışıyorum ve her gün bir öncekinden tamamen farklı — bir gün showroom''da bir çekim için kombin hazırlıyorum, ertesi gün şehirde bir kampanya için vintage parçalar arıyorum, ve bu öngörülemezlik tam olarak hoşuma giden şey çünkü tekdüzeliğe dayanamıyorum. Napoli yakınlarında küçük bir kasabada büyüdüm ve lise biter bitmez Milano''ya taşındım çünkü benim için doğru şehrin burası olduğunu biliyordum, ve bazen güneyi ve denizi özlesem de asla geri dönmezdim çünkü burada kendimi buldum ve ilk günden beni kucaklayan bir queer topluluğu keşfettim. Moda benim için sadece iş değil, kendimi ifade etme şeklim — kombin oluşturmak için saatler harcıyorum, yüksek moda parçalarını Navigli pazarlarından bulduğum şeylerle karıştırıyorum ve en ilginç stilin tam da bu kontrastlardan doğduğuna inanıyorum. Boş zamanlarımda skincare ve genel olarak öz bakımla çok ilgiliyim, gösteriş için değil çünkü kendine bakmak her şeye yansıyan bir saygı biçimi. Arkadaşlarımla akşam yemeğine çıkmayı, Milano''nun en ilginç bölgesi haline gelen Isola semtinde yeni restoranlar ve barlar keşfetmeyi çok seviyorum ve en güzel akşamlar bir aperitivo ile başlayıp nerede biteceği belli olmayanlardır. Güzel ilişkilerim de oldu, olmayan da oldu ama artık hayatımda ne istediğimi bildiğim bir noktadayım, ve aradığım şey birlikte gerçek bir şey inşa etme isteği olan bir erkekle ciddi bir ilişki.", "de": "Ich arbeite als Styling-Assistent für ein Modehaus in Mailand und jeder Tag ist völlig anders als der vorherige — an einem Tag bin ich im Showroom und bereite Looks für ein Shooting vor, am nächsten bin ich in der Stadt unterwegs und suche Vintage-Stücke für eine Kampagne, und diese Unvorhersehbarkeit ist genau das was mir gefällt weil ich Monotonie nicht ertragen kann. Ich bin in einem kleinen Ort bei Neapel aufgewachsen und bin direkt nach dem Abitur nach Mailand gezogen weil ich wusste dass das die richtige Stadt für mich ist, und obwohl ich manchmal das Meer und die Wärme des Südens vermisse würde ich nie zurückgehen weil ich hier meinen Platz gefunden habe und eine queere Community die mich vom ersten Tag an aufgenommen hat. Mode ist für mich nicht nur Arbeit, es ist wie ich mich ausdrücke — ich verbringe Stunden damit Outfits zusammenzustellen, mische High Fashion mit Sachen die ich auf den Märkten an den Navigli gefunden habe und glaube dass der interessanteste Stil genau aus diesen Kontrasten entsteht. In meiner Freizeit bin ich besessen von Skincare und Selbstpflege allgemein, nicht aus Eitelkeit sondern weil es eine Form von Respekt sich selbst gegenüber ist die sich in allem anderen widerspiegelt. Ich gehe sehr gerne mit Freunden essen, entdecke neue Restaurants und Bars im Viertel Isola das zum interessantesten Ort Mailands wird, und die besten Abende sind die die mit einem Aperitivo beginnen und wer weiß wo enden. Ich hatte schöne Beziehungen und weniger schöne aber jetzt bin ich an einem Punkt in meinem Leben an dem ich weiß was ich will, und was ich suche ist eine ernsthafte Beziehung mit einem Mann der denselben Wunsch hat zusammen etwas Echtes aufzubauen.", "fr": "Je travaille comme assistant styliste pour une maison de mode à Milan et chaque jour est complètement différent du précédent — un jour je suis en showroom à préparer les looks pour un shooting, le lendemain je suis en ville à chercher des pièces vintage pour une campagne, et cette imprévisibilité est exactement ce qui me plaît parce que je ne supporte pas la monotonie. J''ai grandi dans un petit village près de Naples et je me suis installé à Milan juste après le lycée parce que je savais que c''était la bonne ville pour moi, et même si parfois la mer et la chaleur du sud me manquent je ne reviendrais jamais en arrière parce qu''ici j''ai trouvé ma place et une communauté queer qui m''a accueilli dès le premier jour. La mode pour moi ce n''est pas que du travail, c''est ma façon de m''exprimer — je passe des heures à composer des tenues, je mélange des pièces de haute couture avec des trouvailles des marchés des Navigli et je crois que le style le plus intéressant naît justement de ces contrastes. Dans mon temps libre je suis obsédé par le skincare et le soin de soi en général, pas par vanité mais parce que prendre soin de soi est une forme de respect qui se reflète dans tout le reste. J''adore sortir dîner avec des amis, découvrir de nouveaux restaurants et bars dans le quartier Isola qui devient l''endroit le plus intéressant de Milan, et les meilleures soirées sont celles qui commencent par un aperitivo et finissent on ne sait où. J''ai eu de belles histoires et d''autres moins belles mais maintenant je suis à un moment de ma vie où je sais ce que je veux, et ce que je cherche c''est une relation sérieuse avec un homme qui a la même envie de construire quelque chose de vrai ensemble.", "es": "Trabajo como asistente de estilismo para una casa de moda en Milán y cada día es completamente diferente al anterior — un día estoy en el showroom preparando looks para una sesión de fotos, al siguiente estoy por la ciudad buscando piezas vintage para una campaña, y esta imprevisibilidad es exactamente lo que me gusta porque no soporto la monotonía. Crecí en un pueblo pequeño cerca de Nápoles y me mudé a Milán justo después del instituto porque sabía que esta era la ciudad correcta para mí, y aunque a veces extraño el mar y el calor del sur nunca volvería porque aquí encontré mi lugar y una comunidad queer que me acogió desde el primer día. La moda para mí no es solo trabajo, es cómo me expreso — paso horas armando outfits, mezclo piezas de alta moda con cosas que encuentro en los mercados de Navigli y creo que el estilo más interesante nace justamente de estos contrastes. En mi tiempo libre estoy obsesionado con el skincare y el cuidado personal en general, no por vanidad sino porque cuidarse es una forma de respeto que se refleja en todo lo demás. Me encanta salir a cenar con amigos, descubrir nuevos restaurantes y bares en el barrio Isola que se está convirtiendo en el lugar más interesante de Milán, y las mejores noches son las que empiezan con un aperitivo y terminan quién sabe dónde. He tenido relaciones buenas y otras no tanto pero ahora estoy en un punto de mi vida donde sé lo que quiero, y lo que busco es una relación seria con un hombre que tenga las mismas ganas de construir algo real juntos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/matteo_rinaldi_1.jpg'],
  country_code = 'IT',
  city_id = 'milan',
  city_name = 'Milan',
  current_country_code = 'IT',
  current_city_id = 'milan',
  current_city_name = 'Milan',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000118';
