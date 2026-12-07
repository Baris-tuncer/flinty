-- Seed profile: Nikos Papadopoulos — Athens, Greece (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000095',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'nikos.papadopoulos.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000095',
  'a0000000-0000-0000-0000-000000000095',
  'nikos.papadopoulos.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000095', 'email', 'nikos.papadopoulos.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Nikos Papadopoulos',
  date_of_birth = '1986-07-14',
  gender = 'man',
  orientation = 'straight',
  bio = 'I work as an operations manager for a hotel group in Athens and it is the kind of job where no two days are ever the same, which I love because I get bored easily when things become too routine. I oversee properties across the mainland and a few on the islands, so I spend a good amount of time traveling around Greece which most people would consider a perk and honestly they would be right. I was born in Thessaloniki but I moved to Athens for work about twelve years ago and I have made it my home — I know this city inside out, every back street taverna with the best souvlaki, every rooftop bar with a view of the Acropolis, and every hidden beach within driving distance. Outside of work I am very much an outdoor person; I go swimming in the sea almost every day from May to October, I love trekking in the mountains of Crete and the Peloponnese, and I go fishing with my uncle whenever I visit him on Naxos which is one of my favorite things to do in the world. I also enjoy cooking — I make a mean pastitsio and my grilled octopus is something my friends specifically request when they come over. I follow basketball religiously and I play in a casual league with some friends on Wednesday evenings which keeps me competitive and in decent shape. I am looking for someone genuine and easygoing, someone who loves the sea and good food as much as I do and is ready for a real connection built on honesty and laughter.',
  bio_translations = '{"en": "I work as an operations manager for a hotel group in Athens and it is the kind of job where no two days are ever the same, which I love because I get bored easily when things become too routine. I oversee properties across the mainland and a few on the islands, so I spend a good amount of time traveling around Greece which most people would consider a perk and honestly they would be right. I was born in Thessaloniki but I moved to Athens for work about twelve years ago and I have made it my home — I know this city inside out, every back street taverna with the best souvlaki, every rooftop bar with a view of the Acropolis, and every hidden beach within driving distance. Outside of work I am very much an outdoor person; I go swimming in the sea almost every day from May to October, I love trekking in the mountains of Crete and the Peloponnese, and I go fishing with my uncle whenever I visit him on Naxos which is one of my favorite things to do in the world. I also enjoy cooking — I make a mean pastitsio and my grilled octopus is something my friends specifically request when they come over. I follow basketball religiously and I play in a casual league with some friends on Wednesday evenings which keeps me competitive and in decent shape. I am looking for someone genuine and easygoing, someone who loves the sea and good food as much as I do and is ready for a real connection built on honesty and laughter.", "tr": "Atina''da bir otel grubunun operasyon müdürü olarak çalışıyorum ve hiçbir günün diğerine benzemediği türden bir iş bu, ki bunu seviyorum çünkü işler çok rutin olunca çabuk sıkılıyorum. Anakaradaki ve adalardaki birkaç tesisi yönetiyorum, bu yüzden Yunanistan''ı gezerek epey vakit geçiriyorum ki çoğu insan bunu bir ayrıcalık olarak görür ve dürüst olmak gerekirse haklılar. Selanik''te doğdum ama yaklaşık on iki yıl önce iş için Atina''ya taşındım ve burayı evim yaptım — bu şehri avucumun içi gibi biliyorum, en iyi suvlakiyi yapan arka sokak tavernalarını, Akropolis manzaralı her çatı barını ve arabayla gidilebilecek mesafedeki her gizli plajı. İş dışında çok açık hava insanıyım; mayıstan ekime kadar neredeyse her gün denizde yüzüyorum, Girit ve Peloponez dağlarında trekking yapmayı seviyorum ve amcamı Naksos''ta ziyaret ettiğimde onunla balığa gidiyorum ki bu dünyadaki en sevdiğim şeylerden biri. Yemek yapmayı da seviyorum — harika bir pastitsio yapıyorum ve ızgara ahtapotum arkadaşlarımın eve geldiklerinde özellikle istediği bir şey. Basketbolu fanatik gibi takip ediyorum ve çarşamba akşamları arkadaşlarla amatör bir ligde oynuyorum ki bu beni rekabetçi ve formda tutuyor. Samimi ve rahat birini arıyorum, denizi ve iyi yemeği benim kadar seven ve dürüstlük ve kahkaha üzerine kurulu gerçek bir bağ için hazır olan birini.", "de": "Ich arbeite als Operations Manager für eine Hotelgruppe in Athen und es ist die Art von Job wo kein Tag dem anderen gleicht, was ich liebe weil mir schnell langweilig wird wenn die Dinge zu routinemäßig werden. Ich betreue Häuser auf dem Festland und einige auf den Inseln, also verbringe ich viel Zeit damit durch Griechenland zu reisen was die meisten Leute als Vorteil betrachten würden und ehrlich gesagt hätten sie recht. Ich wurde in Thessaloniki geboren aber bin vor etwa zwölf Jahren für die Arbeit nach Athen gezogen und habe es zu meinem Zuhause gemacht — ich kenne diese Stadt in- und auswendig, jede Hintergassen-Taverne mit dem besten Souvlaki, jede Rooftop-Bar mit Blick auf die Akropolis und jeden versteckten Strand in Fahrentfernung. Außerhalb der Arbeit bin ich sehr ein Outdoor-Mensch; ich gehe von Mai bis Oktober fast jeden Tag im Meer schwimmen, ich liebe Trekking in den Bergen von Kreta und dem Peloponnes, und ich gehe mit meinem Onkel angeln wenn ich ihn auf Naxos besuche was eines meiner liebsten Dinge auf der Welt ist. Ich koche auch gerne — ich mache ein großartiges Pastitsio und mein gegrillter Oktopus ist etwas das meine Freunde speziell anfordern wenn sie vorbeikommen. Ich verfolge Basketball leidenschaftlich und spiele mittwochs abends in einer Freizeitliga mit Freunden was mich wettbewerbsfähig und in passabler Form hält. Ich suche jemanden Echtes und Entspanntes, jemanden der das Meer und gutes Essen genauso liebt wie ich und bereit ist für eine echte Verbindung die auf Ehrlichkeit und Lachen aufgebaut ist.", "fr": "Je travaille comme directeur des opérations pour un groupe hôtelier à Athènes et c''est le genre de boulot où aucune journée ne se ressemble, ce que j''adore parce que je m''ennuie vite quand les choses deviennent trop routinières. Je supervise des propriétés sur le continent et quelques-unes sur les îles, donc je passe pas mal de temps à voyager à travers la Grèce ce que la plupart des gens considéreraient comme un avantage et honnêtement ils auraient raison. Je suis né à Thessalonique mais j''ai déménagé à Athènes pour le travail il y a environ douze ans et j''en ai fait ma maison — je connais cette ville comme ma poche, chaque taverne de ruelle avec le meilleur souvlaki, chaque bar sur les toits avec vue sur l''Acropole, et chaque plage cachée accessible en voiture. En dehors du travail je suis très nature ; je nage dans la mer presque tous les jours de mai à octobre, j''adore le trekking dans les montagnes de Crète et du Péloponnèse, et je vais pêcher avec mon oncle quand je lui rends visite à Naxos ce qui est une de mes choses préférées au monde. J''aime aussi cuisiner — je fais un excellent pastitsio et mon poulpe grillé est quelque chose que mes amis demandent spécifiquement quand ils viennent. Je suis le basketball religieusement et je joue dans une ligue amateur avec des amis le mercredi soir ce qui me garde compétitif et en forme correcte. Je cherche quelqu''un de sincère et décontracté, quelqu''un qui aime la mer et la bonne cuisine autant que moi et qui est prêt pour une vraie connexion construite sur l''honnêteté et le rire.", "es": "Trabajo como gerente de operaciones de un grupo hotelero en Atenas y es el tipo de trabajo donde ningún día es igual al otro, lo cual me encanta porque me aburro fácilmente cuando las cosas se vuelven muy rutinarias. Superviso propiedades en el continente y algunas en las islas, así que paso bastante tiempo viajando por Grecia lo que la mayoría consideraría una ventaja y honestamente tendrían razón. Nací en Tesalónica pero me mudé a Atenas por trabajo hace unos doce años y la hice mi hogar — conozco esta ciudad al dedillo, cada taberna de callejón con el mejor souvlaki, cada bar en la azotea con vista a la Acrópolis, y cada playa escondida a distancia en auto. Fuera del trabajo soy muy de actividades al aire libre; nado en el mar casi todos los días de mayo a octubre, me encanta hacer trekking en las montañas de Creta y el Peloponeso, y voy a pescar con mi tío cuando lo visito en Naxos que es una de mis cosas favoritas en el mundo. También disfruto cocinar — hago un pastitsio increíble y mi pulpo a la parrilla es algo que mis amigos piden específicamente cuando vienen. Sigo el baloncesto religiosamente y juego en una liga casual con amigos los miércoles por la noche lo que me mantiene competitivo y en forma decente. Busco a alguien genuino y relajado, alguien que ame el mar y la buena comida tanto como yo y esté listo para una conexión real construida sobre honestidad y risas."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/nikos_papadopoulos_1.jpg'],
  country_code = 'GR',
  city_id = 'athens',
  city_name = 'Athens',
  current_country_code = 'GR',
  current_city_id = 'athens',
  current_city_name = 'Athens',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000095';
