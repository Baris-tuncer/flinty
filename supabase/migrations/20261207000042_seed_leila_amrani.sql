-- Seed profile: Leila Amrani — Brussels, Belgium / from Morocco (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000129',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'leila.amrani.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000129',
  'a0000000-0000-0000-0000-000000000129',
  'leila.amrani.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000129', 'email', 'leila.amrani.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Leila Amrani',
  date_of_birth = '1997-06-14',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a pharmacist at a neighborhood pharmacy in Saint-Gilles, one of those Brussels quarters where you can hear five languages on a single street, and I love that my patients are as diverse as my own background — I grew up in Casablanca and moved to Brussels when I was twenty to study pharmacy, and somehow this small rainy country became the place where I built my adult life. Morocco is still the place that shaped me most deeply, the sounds and smells of the medina, my grandmother making msemen on a Saturday morning, the way strangers talk to you like they have known you forever — I carry all of that with me and it comes out in ways I do not always expect, like when I instinctively offer tea to everyone who walks into my apartment or when I cannot help but feed people even if they say they are not hungry. Brussels surprised me because beneath its grey exterior there is so much warmth, especially in the communities that have roots in North Africa and the Mediterranean — I found a second family here, and my weekends are usually spent between long brunches with friends, exploring flea markets in the Marolles, and trying to convince myself that the Belgian weather is not that bad even though it obviously is. I am passionate about natural wellness and I have been slowly building a small side project creating skincare products inspired by traditional Moroccan ingredients like argan oil and rose water, because my grandmother always said the best beauty secrets are the ones that have been passed down for generations. I think real connection happens when two people can sit together in silence without it feeling strange, and that is something I have learned to value more than any grand gesture.',
  bio_translations = '{
    "en": "I work as a pharmacist at a neighborhood pharmacy in Saint-Gilles, one of those Brussels quarters where you can hear five languages on a single street, and I love that my patients are as diverse as my own background — I grew up in Casablanca and moved to Brussels when I was twenty to study pharmacy, and somehow this small rainy country became the place where I built my adult life. Morocco is still the place that shaped me most deeply, the sounds and smells of the medina, my grandmother making msemen on a Saturday morning, the way strangers talk to you like they have known you forever — I carry all of that with me and it comes out in ways I do not always expect, like when I instinctively offer tea to everyone who walks into my apartment or when I cannot help but feed people even if they say they are not hungry. Brussels surprised me because beneath its grey exterior there is so much warmth, especially in the communities that have roots in North Africa and the Mediterranean — I found a second family here, and my weekends are usually spent between long brunches with friends, exploring flea markets in the Marolles, and trying to convince myself that the Belgian weather is not that bad even though it obviously is. I am passionate about natural wellness and I have been slowly building a small side project creating skincare products inspired by traditional Moroccan ingredients like argan oil and rose water, because my grandmother always said the best beauty secrets are the ones that have been passed down for generations. I think real connection happens when two people can sit together in silence without it feeling strange, and that is something I have learned to value more than any grand gesture.",
    "tr": "Brüksel''in tek bir sokakta beş dil duyabileceğiniz mahallelerinden biri olan Saint-Gilles''deki bir mahalle eczanesinde eczacı olarak çalışıyorum ve hastalarımın kendi geçmişim kadar çeşitli olmasını seviyorum — Kazablanka''da büyüdüm ve yirmi yaşında eczacılık okumak için Brüksel''e taşındım, ve bir şekilde bu küçük yağmurlu ülke yetişkin hayatımı kurduğum yer oldu. Fas hâlâ beni en derinden şekillendiren yer, medinanın sesleri ve kokuları, babaannemin cumartesi sabahı msemen yapması, yabancıların seninle seni hep tanımış gibi konuşma şekli — tüm bunları içimde taşıyorum ve her zaman beklemediğim şekillerde ortaya çıkıyor, mesela içgüdüsel olarak daireme giren herkese çay ikram ettiğimde ya da insanlar aç olmadıklarını söyleseler bile onları yedirmekten kendimi alamadığımda. Brüksel beni şaşırttı çünkü gri dış görünüşünün altında çok fazla sıcaklık var, özellikle Kuzey Afrika ve Akdeniz''de kökleri olan topluluklarda — burada ikinci bir aile buldum, ve hafta sonlarım genellikle arkadaşlarla uzun brunchlar, Marolles''deki bit pazarlarını keşfetmek ve Belçika havasının o kadar da kötü olmadığına kendimi ikna etmeye çalışmak arasında geçiyor ki açıkçası kötü. Doğal sağlık konusunda tutkuluyum ve argan yağı ve gül suyu gibi geleneksel Fas malzemelerinden ilham alan cilt bakım ürünleri oluşturarak yavaş yavaş küçük bir yan proje geliştiriyorum, çünkü babaannem her zaman en iyi güzellik sırlarının nesilden nesile aktarılanlar olduğunu söylerdi. Bence gerçek bağlantı iki insanın tuhaf hissetmeden birlikte sessizce oturabildiğinde oluyor, ve bu herhangi bir büyük jestten daha fazla değer vermeyi öğrendiğim bir şey.",
    "de": "Ich arbeite als Apothekerin in einer Nachbarschaftsapotheke in Saint-Gilles, einem dieser Brüsseler Viertel wo man auf einer einzigen Straße fünf Sprachen hören kann, und ich liebe es dass meine Patienten so vielfältig sind wie mein eigener Hintergrund — ich bin in Casablanca aufgewachsen und mit zwanzig nach Brüssel gezogen um Pharmazie zu studieren, und irgendwie wurde dieses kleine regnerische Land der Ort an dem ich mein erwachsenes Leben aufgebaut habe. Marokko ist immer noch der Ort der mich am tiefsten geprägt hat, die Geräusche und Gerüche der Medina, meine Großmutter die samstagmorgens Msemen macht, die Art wie Fremde mit dir reden als würden sie dich schon ewig kennen — ich trage all das in mir und es kommt auf Arten heraus die ich nicht immer erwarte, wie wenn ich instinktiv jedem der meine Wohnung betritt Tee anbiete oder wenn ich nicht anders kann als Menschen zu füttern selbst wenn sie sagen sie hätten keinen Hunger. Brüssel hat mich überrascht weil unter seinem grauen Äußeren so viel Wärme steckt, besonders in den Gemeinschaften die Wurzeln in Nordafrika und dem Mittelmeerraum haben — ich habe hier eine zweite Familie gefunden, und meine Wochenenden verbringe ich normalerweise zwischen langen Brunches mit Freunden, dem Erkunden von Flohmärkten in den Marolles und dem Versuch mich davon zu überzeugen dass das belgische Wetter gar nicht so schlimm ist obwohl es das offensichtlich ist. Ich bin leidenschaftlich an natürlichem Wohlbefinden interessiert und baue langsam ein kleines Nebenprojekt auf bei dem ich Hautpflegeprodukte kreiere die von traditionellen marokkanischen Zutaten wie Arganöl und Rosenwasser inspiriert sind, weil meine Großmutter immer sagte die besten Schönheitsgeheimnisse sind die die von Generation zu Generation weitergegeben werden. Ich glaube echte Verbindung entsteht wenn zwei Menschen zusammen in Stille sitzen können ohne dass es sich seltsam anfühlt, und das ist etwas das ich gelernt habe mehr zu schätzen als jede große Geste.",
    "fr": "Je travaille comme pharmacienne dans une pharmacie de quartier à Saint-Gilles, un de ces quartiers bruxellois où l''on peut entendre cinq langues dans une seule rue, et j''aime que mes patients soient aussi divers que mon propre parcours — j''ai grandi à Casablanca et j''ai déménagé à Bruxelles à vingt ans pour étudier la pharmacie, et d''une manière ou d''une autre ce petit pays pluvieux est devenu l''endroit où j''ai construit ma vie d''adulte. Le Maroc reste l''endroit qui m''a façonnée le plus profondément, les sons et les odeurs de la médina, ma grand-mère préparant des msemen un samedi matin, la façon dont les inconnus te parlent comme s''ils t''avaient toujours connue — je porte tout cela en moi et ça ressort de manières que je n''attends pas toujours, comme quand j''offre instinctivement du thé à quiconque entre dans mon appartement ou quand je ne peux pas m''empêcher de nourrir les gens même s''ils disent qu''ils n''ont pas faim. Bruxelles m''a surprise parce que sous son extérieur gris il y a tellement de chaleur, surtout dans les communautés qui ont des racines en Afrique du Nord et en Méditerranée — j''ai trouvé une deuxième famille ici, et mes week-ends se passent généralement entre de longs brunchs avec des amis, l''exploration des marchés aux puces dans les Marolles, et essayer de me convaincre que le temps belge n''est pas si terrible même si ça l''est évidemment. Je suis passionnée par le bien-être naturel et je développe lentement un petit projet parallèle de création de produits de soin inspirés par des ingrédients marocains traditionnels comme l''huile d''argan et l''eau de rose, parce que ma grand-mère disait toujours que les meilleurs secrets de beauté sont ceux qui se transmettent de génération en génération. Je pense que la vraie connexion arrive quand deux personnes peuvent s''asseoir ensemble en silence sans que ce soit étrange, et c''est quelque chose que j''ai appris à valoriser plus que n''importe quel grand geste.",
    "es": "Trabajo como farmacéutica en una farmacia de barrio en Saint-Gilles, uno de esos barrios de Bruselas donde puedes escuchar cinco idiomas en una sola calle, y me encanta que mis pacientes sean tan diversos como mi propio origen — crecí en Casablanca y me mudé a Bruselas a los veinte para estudiar farmacia, y de alguna manera este pequeño país lluvioso se convirtió en el lugar donde construí mi vida adulta. Marruecos sigue siendo el lugar que me moldeó más profundamente, los sonidos y olores de la medina, mi abuela haciendo msemen un sábado por la mañana, la forma en que los desconocidos te hablan como si te conocieran de toda la vida — llevo todo eso conmigo y sale de maneras que no siempre espero, como cuando instintivamente ofrezco té a todo el que entra en mi apartamento o cuando no puedo evitar dar de comer a la gente aunque digan que no tienen hambre. Bruselas me sorprendió porque bajo su exterior gris hay tanta calidez, especialmente en las comunidades que tienen raíces en el norte de África y el Mediterráneo — encontré una segunda familia aquí, y mis fines de semana suelen transcurrir entre largos brunchs con amigos, explorar mercados de pulgas en los Marolles, y tratar de convencerme de que el clima belga no es tan malo aunque obviamente lo es. Me apasiona el bienestar natural y he estado desarrollando lentamente un pequeño proyecto paralelo creando productos para el cuidado de la piel inspirados en ingredientes marroquíes tradicionales como el aceite de argán y el agua de rosas, porque mi abuela siempre decía que los mejores secretos de belleza son los que se transmiten de generación en generación. Creo que la conexión real sucede cuando dos personas pueden sentarse juntas en silencio sin que se sienta extraño, y eso es algo que he aprendido a valorar más que cualquier gran gesto."
  }'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/leila_amrani_1.jpg'],
  country_code = 'MA',
  city_id = 'casablanca',
  city_name = 'Casablanca',
  current_country_code = 'BE',
  current_city_id = 'brussels',
  current_city_name = 'Brussels',
  interface_language = 'fr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000129';
