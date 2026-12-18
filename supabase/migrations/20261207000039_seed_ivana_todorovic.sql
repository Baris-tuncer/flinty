-- Seed profile: Ivana Todorović — Belgrade, Serbia (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000126',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'ivana.todorovic.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000126',
  'a0000000-0000-0000-0000-000000000126',
  'ivana.todorovic.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000126', 'email', 'ivana.todorovic.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Ivana Todorović',
  date_of_birth = '1993-04-17',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a dentist at a private clinic in Belgrade where I do both general and aesthetic dentistry, and after almost ten years of looking into people''s mouths I can honestly say I still find it satisfying when someone leaves my chair with a smile they actually want to show off. I grew up in Novi Sad and moved to Belgrade for dental school, and even though I love this city with all its chaos and energy, Novi Sad will always feel like home — I try to go back at least once a month to see my family and walk along the Danube the way I used to when I was a teenager with nothing on my mind. Pilates has become a non-negotiable part of my life and I go every morning before work because it is the only thing that keeps me sane and my back in one piece after spending all day hunched over patients, and my friends make fun of me for my morning routine but I genuinely believe that how you start your day determines everything that follows. I am obsessed with cooking and especially with keeping my grandmother''s recipes alive — she taught me how to make sarma and gibanica and ajvar from scratch, and every autumn I spend an entire weekend roasting peppers on the balcony like some kind of ritual that connects me to every woman in my family who did the same thing before me. On weekends I love escaping to Fruška Gora with friends for wine tasting and long lunches at a salaš, and every July I make it to Exit festival in Novi Sad because no matter how old I get there is something about dancing until sunrise at the fortress that makes me feel completely free. I have reached a point in my life where I know exactly what I want and I am not interested in wasting time on anything that does not feel real.',
  bio_translations = '{
    "en": "I work as a dentist at a private clinic in Belgrade where I do both general and aesthetic dentistry, and after almost ten years of looking into people''s mouths I can honestly say I still find it satisfying when someone leaves my chair with a smile they actually want to show off. I grew up in Novi Sad and moved to Belgrade for dental school, and even though I love this city with all its chaos and energy, Novi Sad will always feel like home — I try to go back at least once a month to see my family and walk along the Danube the way I used to when I was a teenager with nothing on my mind. Pilates has become a non-negotiable part of my life and I go every morning before work because it is the only thing that keeps me sane and my back in one piece after spending all day hunched over patients, and my friends make fun of me for my morning routine but I genuinely believe that how you start your day determines everything that follows. I am obsessed with cooking and especially with keeping my grandmother''s recipes alive — she taught me how to make sarma and gibanica and ajvar from scratch, and every autumn I spend an entire weekend roasting peppers on the balcony like some kind of ritual that connects me to every woman in my family who did the same thing before me. On weekends I love escaping to Fruška Gora with friends for wine tasting and long lunches at a salaš, and every July I make it to Exit festival in Novi Sad because no matter how old I get there is something about dancing until sunrise at the fortress that makes me feel completely free. I have reached a point in my life where I know exactly what I want and I am not interested in wasting time on anything that does not feel real.",
    "tr": "Belgrad''da özel bir klinikte hem genel hem estetik diş hekimliği yapıyorum ve neredeyse on yıldır insanların ağızlarına baktıktan sonra dürüst olmak gerekirse birisi koltuğumdan gerçekten göstermek istediği bir gülümsemeyle ayrıldığında hâlâ tatmin edici buluyorum. Novi Sad''da büyüdüm ve diş hekimliği fakültesi için Belgrad''a taşındım, ve bu şehri tüm kaosu ve enerjisiyle çok sevsem de Novi Sad her zaman ev gibi hissedilecek — ailemi görmek ve gençliğimde kafamda hiçbir şey yokken yaptığım gibi Tuna boyunca yürümek için ayda en az bir kez gitmeye çalışıyorum. Pilates hayatımın vazgeçilmez bir parçası oldu ve her sabah işten önce gidiyorum çünkü bütün gün hastaların üzerine eğildikten sonra aklımı başımda ve sırtımı sağlam tutan tek şey bu, arkadaşlarım sabah rutinim yüzünden benimle dalga geçiyor ama güne nasıl başladığının sonrasındaki her şeyi belirlediğine gerçekten inanıyorum. Yemek yapmaya ve özellikle babaannemin tariflerini yaşatmaya takıntılıyım — bana sıfırdan sarma, gibanica ve ajvar yapmayı öğretti, ve her sonbaharda balkonda biber kavurarak bütün bir hafta sonunu geçiriyorum, sanki benden önce aynı şeyi yapan ailemdeki her kadınla beni birleştiren bir ritüel gibi. Hafta sonları arkadaşlarla Fruška Gora''ya kaçıp şarap tadımı ve salaš''ta uzun öğle yemekleri yapmayı çok seviyorum, ve her temmuzda Novi Sad''daki Exit festivaline gidiyorum çünkü kaç yaşına gelirsem geleyim kalede güneş doğana kadar dans etmenin beni tamamen özgür hissettiren bir şeyi var. Hayatımda tam olarak ne istediğimi bildiğim bir noktaya geldim ve gerçek hissettirmeyen hiçbir şeye zaman harcamakla ilgilenmiyorum.",
    "de": "Ich arbeite als Zahnärztin in einer Privatklinik in Belgrad wo ich sowohl allgemeine als auch ästhetische Zahnheilkunde mache, und nach fast zehn Jahren in denen ich in die Münder der Leute geschaut habe kann ich ehrlich sagen dass es mich immer noch zufriedenstellt wenn jemand meinen Stuhl mit einem Lächeln verlässt das er tatsächlich zeigen möchte. Ich bin in Novi Sad aufgewachsen und für das Zahnmedizinstudium nach Belgrad gezogen, und obwohl ich diese Stadt mit all ihrem Chaos und ihrer Energie liebe wird sich Novi Sad immer wie Zuhause anfühlen — ich versuche mindestens einmal im Monat zurückzufahren um meine Familie zu besuchen und an der Donau entlangzulaufen wie ich es als Teenager getan habe als ich nichts im Kopf hatte. Pilates ist ein unverzichtbarer Teil meines Lebens geworden und ich gehe jeden Morgen vor der Arbeit weil es das Einzige ist was mich bei Verstand hält und meinen Rücken zusammenhält nachdem ich den ganzen Tag über Patienten gebeugt war, und meine Freunde machen sich über meine Morgenroutine lustig aber ich glaube wirklich dass die Art wie man den Tag beginnt alles bestimmt was danach kommt. Ich bin besessen vom Kochen und besonders davon die Rezepte meiner Großmutter am Leben zu erhalten — sie hat mir beigebracht wie man Sarma Gibanica und Ajvar von Grund auf macht, und jeden Herbst verbringe ich ein ganzes Wochenende damit auf dem Balkon Paprika zu rösten wie eine Art Ritual das mich mit jeder Frau in meiner Familie verbindet die dasselbe vor mir getan hat. Am Wochenende liebe ich es mit Freunden nach Fruška Gora zu fliehen zum Weinverkosten und langen Mittagessen in einem Salaš, und jeden Juli schaffe ich es zum Exit-Festival in Novi Sad weil egal wie alt ich werde das Tanzen bis zum Sonnenaufgang an der Festung etwas hat das mich völlig frei fühlen lässt. Ich habe einen Punkt in meinem Leben erreicht an dem ich genau weiß was ich will und ich bin nicht daran interessiert Zeit mit irgendetwas zu verschwenden das sich nicht echt anfühlt.",
    "fr": "Je travaille comme dentiste dans une clinique privée à Belgrade où je fais de la dentisterie générale et esthétique, et après presque dix ans à regarder dans la bouche des gens je peux honnêtement dire que je trouve toujours ça satisfaisant quand quelqu''un quitte mon fauteuil avec un sourire qu''il veut vraiment montrer. J''ai grandi à Novi Sad et j''ai déménagé à Belgrade pour mes études dentaires, et même si j''adore cette ville avec tout son chaos et son énergie, Novi Sad sera toujours comme chez moi — j''essaie d''y retourner au moins une fois par mois pour voir ma famille et marcher le long du Danube comme je le faisais quand j''étais adolescente sans rien en tête. Le pilates est devenu une partie non négociable de ma vie et j''y vais chaque matin avant le travail parce que c''est la seule chose qui me garde saine d''esprit et mon dos en un morceau après avoir passé toute la journée penchée sur des patients, et mes amis se moquent de ma routine matinale mais je crois sincèrement que la façon dont tu commences ta journée détermine tout ce qui suit. Je suis obsédée par la cuisine et surtout par le fait de garder vivantes les recettes de ma grand-mère — elle m''a appris à faire le sarma la gibanica et l''ajvar à partir de zéro, et chaque automne je passe un week-end entier à griller des poivrons sur le balcon comme une sorte de rituel qui me connecte à chaque femme de ma famille qui a fait la même chose avant moi. Le week-end j''adore m''échapper à Fruška Gora avec des amis pour des dégustations de vin et de longs déjeuners dans un salaš, et chaque juillet je vais au festival Exit à Novi Sad parce que peu importe mon âge il y a quelque chose dans le fait de danser jusqu''au lever du soleil à la forteresse qui me fait me sentir complètement libre. J''ai atteint un point dans ma vie où je sais exactement ce que je veux et je ne suis pas intéressée à perdre du temps sur quoi que ce soit qui ne semble pas réel.",
    "es": "Trabajo como dentista en una clínica privada en Belgrado donde hago tanto odontología general como estética, y después de casi diez años mirando dentro de la boca de la gente puedo decir honestamente que todavía me resulta satisfactorio cuando alguien sale de mi silla con una sonrisa que realmente quiere mostrar. Crecí en Novi Sad y me mudé a Belgrado para estudiar odontología, y aunque amo esta ciudad con todo su caos y energía, Novi Sad siempre se sentirá como mi hogar — intento volver al menos una vez al mes para ver a mi familia y caminar a lo largo del Danubio como solía hacer cuando era adolescente sin nada en la cabeza. El pilates se ha convertido en una parte innegociable de mi vida y voy cada mañana antes del trabajo porque es lo único que me mantiene cuerda y mi espalda en una pieza después de pasar todo el día encorvada sobre los pacientes, y mis amigos se burlan de mi rutina matutina pero genuinamente creo que cómo empiezas tu día determina todo lo que sigue. Estoy obsesionada con cocinar y especialmente con mantener vivas las recetas de mi abuela — ella me enseñó a hacer sarma gibanica y ajvar desde cero, y cada otoño paso un fin de semana entero asando pimientos en el balcón como una especie de ritual que me conecta con cada mujer de mi familia que hizo lo mismo antes que yo. Los fines de semana me encanta escaparme a Fruška Gora con amigos para catas de vino y almuerzos largos en un salaš, y cada julio voy al festival Exit en Novi Sad porque sin importar la edad que tenga hay algo en bailar hasta el amanecer en la fortaleza que me hace sentir completamente libre. He llegado a un punto en mi vida donde sé exactamente lo que quiero y no estoy interesada en perder tiempo en nada que no se sienta real."
  }'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/ivana_todorovic_1.jpg'],
  country_code = 'RS',
  city_id = 'belgrade',
  city_name = 'Belgrade',
  current_country_code = 'RS',
  current_city_id = 'belgrade',
  current_city_name = 'Belgrade',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000126';
