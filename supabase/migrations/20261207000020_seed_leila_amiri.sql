-- Seed profile: Leila Amiri — Vienna, Austria (Iranian origin, AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000109',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'leila.amiri.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000109',
  'a0000000-0000-0000-0000-000000000109',
  'leila.amiri.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000109', 'email', 'leila.amiri.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Leila Amiri',
  date_of_birth = '1998-09-16',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a dentist in Vienna and even though most people dread going to the dentist I actually think I am pretty good at making my patients feel comfortable — I always try to have a conversation with them and make the experience as stress-free as possible, and the feedback I get tells me it is working. I moved here from Tehran when I was seventeen to finish school and then studied dentistry, and Vienna has been my home ever since; it is one of those cities that gets more beautiful the longer you live in it, and I discover something new almost every week even after more than a decade. I am passionate about classical music which is hard to avoid in Vienna honestly, and I try to go to concerts at the Musikverein or the Konzerthaus at least twice a month — there is nothing like hearing a live orchestra in one of those halls. I also love the Viennese cafe culture and I have my favorite spots where I go to read or just sit and think, usually with a Melange and a slice of Sachertorte which I know is a cliché but I do not care because it is delicious. Outside of that I enjoy yoga which I practice a few mornings a week, long walks through the Prater and along the Danube, and cooking Persian food for my friends which always turns into a big event because I tend to make way too much. I am looking for someone kind and genuine, someone who is comfortable with who they are and wants to build something meaningful together.',
  bio_translations = '{"en": "I work as a dentist in Vienna and even though most people dread going to the dentist I actually think I am pretty good at making my patients feel comfortable — I always try to have a conversation with them and make the experience as stress-free as possible, and the feedback I get tells me it is working. I moved here from Tehran when I was seventeen to finish school and then studied dentistry, and Vienna has been my home ever since; it is one of those cities that gets more beautiful the longer you live in it, and I discover something new almost every week even after more than a decade. I am passionate about classical music which is hard to avoid in Vienna honestly, and I try to go to concerts at the Musikverein or the Konzerthaus at least twice a month — there is nothing like hearing a live orchestra in one of those halls. I also love the Viennese cafe culture and I have my favorite spots where I go to read or just sit and think, usually with a Melange and a slice of Sachertorte which I know is a cliché but I do not care because it is delicious. Outside of that I enjoy yoga which I practice a few mornings a week, long walks through the Prater and along the Danube, and cooking Persian food for my friends which always turns into a big event because I tend to make way too much. I am looking for someone kind and genuine, someone who is comfortable with who they are and wants to build something meaningful together.", "tr": "Viyana''da diş hekimi olarak çalışıyorum ve çoğu insan diş hekimine gitmekten korksa da aslında hastalarımı rahat ettirme konusunda oldukça iyi olduğumu düşünüyorum — her zaman onlarla sohbet etmeye ve deneyimi mümkün olduğunca stressiz hale getirmeye çalışıyorum ve aldığım geri bildirimler bunun işe yaradığını gösteriyor. On yedi yaşımda Tahran''dan buraya liseyi bitirmek için taşındım ve sonra diş hekimliği okudum, ve Viyana o zamandan beri evim oldu; ne kadar uzun yaşarsan o kadar güzelleşen şehirlerden biri ve on yıldan fazla bir süre sonra bile neredeyse her hafta yeni bir şey keşfediyorum. Klasik müziğe tutkuyla bağlıyım ki Viyana''da bundan kaçınmak zor açıkçası, ve ayda en az iki kez Musikverein veya Konzerthaus''ta konsere gitmeye çalışıyorum — o salonlardan birinde canlı bir orkestra dinlemek gibi bir şey yok. Viyana kafe kültürünü de çok seviyorum ve okumaya ya da sadece oturup düşünmeye gittiğim favori mekanlarım var, genellikle bir Melange ve bir dilim Sachertorte ile ki bunun klişe olduğunu biliyorum ama umurumda değil çünkü lezzetli. Bunun dışında haftada birkaç sabah yaptığım yogayı, Prater''de ve Tuna boyunca uzun yürüyüşleri ve arkadaşlarıma Pers yemekleri yapmayı seviyorum ki bu her zaman büyük bir etkinliğe dönüşüyor çünkü çok fazla yapmaya meyilliyim. Nazik ve samimi birini arıyorum, kendisiyle barışık olan ve birlikte anlamlı bir şey inşa etmek isteyen birini.", "de": "Ich arbeite als Zahnärztin in Wien und obwohl die meisten Leute sich vor dem Zahnarzt fürchten glaube ich tatsächlich dass ich ziemlich gut darin bin meine Patienten sich wohl fühlen zu lassen — ich versuche immer ein Gespräch mit ihnen zu führen und die Erfahrung so stressfrei wie möglich zu machen, und das Feedback das ich bekomme zeigt mir dass es funktioniert. Ich bin mit siebzehn aus Teheran hierher gezogen um die Schule zu beenden und habe dann Zahnmedizin studiert, und Wien ist seitdem mein Zuhause; es ist eine dieser Städte die immer schöner wird je länger man in ihr lebt, und ich entdecke fast jede Woche etwas Neues selbst nach mehr als einem Jahrzehnt. Ich bin leidenschaftlich für klassische Musik was in Wien ehrlich gesagt schwer zu vermeiden ist, und ich versuche mindestens zweimal im Monat zu Konzerten im Musikverein oder Konzerthaus zu gehen — es gibt nichts Vergleichbares als ein Live-Orchester in einem dieser Säle zu hören. Ich liebe auch die Wiener Kaffeehauskultur und habe meine Lieblingsorte wo ich zum Lesen hingehe oder einfach sitze und nachdenke, meistens mit einer Melange und einem Stück Sachertorte was ich weiß ein Klischee ist aber es ist mir egal weil es köstlich ist. Ansonsten genieße ich Yoga das ich ein paar Morgen pro Woche praktiziere, lange Spaziergänge durch den Prater und entlang der Donau, und persisches Essen für Freunde zu kochen was immer zu einem großen Event wird weil ich dazu neige viel zu viel zu machen. Ich suche jemanden Freundliches und Echtes, jemanden der mit sich selbst im Reinen ist und zusammen etwas Bedeutungsvolles aufbauen möchte.", "fr": "Je travaille comme dentiste à Vienne et même si la plupart des gens redoutent d''aller chez le dentiste je pense que je suis plutôt douée pour mettre mes patients à l''aise — j''essaie toujours d''avoir une conversation avec eux et de rendre l''expérience aussi détendue que possible, et les retours que je reçois me disent que ça marche. J''ai déménagé de Téhéran à dix-sept ans pour finir le lycée puis j''ai étudié la médecine dentaire, et Vienne est mon foyer depuis ; c''est une de ces villes qui devient plus belle plus longtemps on y vit, et je découvre quelque chose de nouveau presque chaque semaine même après plus d''une décennie. Je suis passionnée de musique classique ce qui est difficile à éviter à Vienne honnêtement, et j''essaie d''aller à des concerts au Musikverein ou au Konzerthaus au moins deux fois par mois — il n''y a rien de comparable à entendre un orchestre en direct dans une de ces salles. J''adore aussi la culture des cafés viennois et j''ai mes endroits préférés où je vais lire ou juste m''asseoir et réfléchir, généralement avec un Mélange et une part de Sachertorte ce que je sais être un cliché mais je m''en fiche parce que c''est délicieux. En dehors de ça j''aime le yoga que je pratique quelques matins par semaine, les longues promenades dans le Prater et le long du Danube, et cuisiner de la nourriture persane pour mes amis ce qui se transforme toujours en grand événement parce que j''ai tendance à faire beaucoup trop. Je cherche quelqu''un de gentil et sincère, quelqu''un qui est à l''aise avec qui il est et veut construire quelque chose de significatif ensemble.", "es": "Trabajo como dentista en Viena y aunque la mayoría de la gente teme ir al dentista creo que soy bastante buena haciendo que mis pacientes se sientan cómodos — siempre intento tener una conversación con ellos y hacer la experiencia lo menos estresante posible, y los comentarios que recibo me dicen que funciona. Me mudé desde Teherán a los diecisiete para terminar el colegio y luego estudié odontología, y Viena ha sido mi hogar desde entonces; es una de esas ciudades que se vuelve más hermosa cuanto más tiempo vives en ella, y descubro algo nuevo casi cada semana incluso después de más de una década. Soy apasionada de la música clásica lo cual es difícil de evitar en Viena honestamente, e intento ir a conciertos en el Musikverein o el Konzerthaus al menos dos veces al mes — no hay nada como escuchar una orquesta en vivo en una de esas salas. También me encanta la cultura de los cafés vieneses y tengo mis lugares favoritos donde voy a leer o simplemente sentarme y pensar, generalmente con un Mélange y un trozo de Sachertorte que sé que es un cliché pero no me importa porque es delicioso. Aparte de eso disfruto del yoga que practico algunas mañanas por semana, largas caminatas por el Prater y a lo largo del Danubio, y cocinar comida persa para mis amigos lo que siempre se convierte en un gran evento porque tiendo a hacer demasiado. Busco a alguien amable y genuino, alguien que esté cómodo con quien es y quiera construir algo significativo juntos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/leila_amiri_1.jpg'],
  country_code = 'AT',
  city_id = 'vienna',
  city_name = 'Vienna',
  current_country_code = 'AT',
  current_city_id = 'vienna',
  current_city_name = 'Vienna',
  interface_language = 'de',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000109';
