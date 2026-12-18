-- Seed profile: Amara Okafor — London, UK / from Nigeria (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000128',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'amara.okafor.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000128',
  'a0000000-0000-0000-0000-000000000128',
  'amara.okafor.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000128', 'email', 'amara.okafor.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Amara Okafor',
  date_of_birth = '1994-03-11',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a corporate law consultant at a firm in the City of London, which sounds very serious and it is, but it also means I spend a lot of my time reading contracts that could put anyone to sleep and somehow finding it genuinely interesting — there is something about the precision of legal language that appeals to the part of my brain that likes solving puzzles, and I have accepted that this makes me a specific type of person. I grew up in Lagos and moved to London when I was nineteen for university, and that transition was one of the most disorienting and transformative experiences of my life — going from the noise and color and intensity of Lagos to the grey politeness of England taught me how to hold two entirely different worlds inside myself and feel at home in both. I still cook my mother''s recipes on Sunday afternoons, and I will defend Nigerian jollof rice against any Ghanaian who dares to challenge it because this is not a matter of opinion it is a matter of fact, and if you disagree we can have that argument over a plate and let the food speak for itself. London is the only city outside Nigeria where I have ever felt like I truly belong, because it is full of people who come from somewhere else and have built something new without forgetting where they started, and I see myself in that story every single day. I run along the Thames three mornings a week and I have done the Hackney Half Marathon twice, not because I am fast but because I like proving to myself that I can finish things even when my legs are telling me to stop — and honestly there is no better feeling than crossing a finish line you were not sure you would reach.',
  bio_translations = '{
    "en": "I work as a corporate law consultant at a firm in the City of London, which sounds very serious and it is, but it also means I spend a lot of my time reading contracts that could put anyone to sleep and somehow finding it genuinely interesting — there is something about the precision of legal language that appeals to the part of my brain that likes solving puzzles, and I have accepted that this makes me a specific type of person. I grew up in Lagos and moved to London when I was nineteen for university, and that transition was one of the most disorienting and transformative experiences of my life — going from the noise and color and intensity of Lagos to the grey politeness of England taught me how to hold two entirely different worlds inside myself and feel at home in both. I still cook my mother''s recipes on Sunday afternoons, and I will defend Nigerian jollof rice against any Ghanaian who dares to challenge it because this is not a matter of opinion it is a matter of fact, and if you disagree we can have that argument over a plate and let the food speak for itself. London is the only city outside Nigeria where I have ever felt like I truly belong, because it is full of people who come from somewhere else and have built something new without forgetting where they started, and I see myself in that story every single day. I run along the Thames three mornings a week and I have done the Hackney Half Marathon twice, not because I am fast but because I like proving to myself that I can finish things even when my legs are telling me to stop — and honestly there is no better feeling than crossing a finish line you were not sure you would reach.",
    "tr": "Londra''nın City bölgesindeki bir firmada kurumsal hukuk danışmanı olarak çalışıyorum, bu çok ciddi bir iş gibi görünüyor ve öyle de, ama aynı zamanda zamanımın büyük kısmını herkesi uyutabilecek sözleşmeleri okuyarak ve bunu gerçekten ilginç bularak geçirdiğim anlamına geliyor — hukuk dilinin hassasiyetinde bulmaca çözmeyi seven beynimin o kısmına hitap eden bir şey var ve bunun beni belirli bir tip insan yaptığını kabul ettim. Lagos''ta büyüdüm ve on dokuz yaşında üniversite için Londra''ya taşındım, ve bu geçiş hayatımın en sarsıcı ve dönüştürücü deneyimlerinden biriydi — Lagos''un gürültüsünden, renginden ve yoğunluğundan İngiltere''nin gri kibarlığına geçmek bana iki tamamen farklı dünyayı içimde taşımayı ve ikisinde de kendimi evimde hissetmeyi öğretti. Pazar öğleden sonraları hâlâ annemin tariflerini pişiriyorum ve Nijerya jollof pilavını meydan okumaya cesaret eden herhangi bir Ganalıya karşı savunacağım çünkü bu bir görüş meselesi değil bir gerçek meselesi, ve katılmıyorsan bu tartışmayı bir tabak üzerinden yapabiliriz ve yemeğin kendi adına konuşmasına izin verebiliriz. Londra, Nijerya dışında gerçekten ait olduğumu hissettiğim tek şehir, çünkü başka bir yerden gelmiş ve nereden başladıklarını unutmadan yeni bir şey inşa etmiş insanlarla dolu, ve kendimi her gün o hikâyede görüyorum. Haftada üç sabah Thames boyunca koşuyorum ve Hackney Yarı Maratonu''nu iki kez koştum, hızlı olduğum için değil bacaklarım durmamı söylediğinde bile bir şeyleri bitirebileceğimi kendime kanıtlamayı sevdiğim için — ve dürüst olmak gerekirse ulaşacağından emin olmadığın bir bitiş çizgisini geçmekten daha iyi bir his yok.",
    "de": "Ich arbeite als Unternehmensrechtsberaterin in einer Kanzlei in der City of London, was sehr ernst klingt und das ist es auch, aber es bedeutet auch dass ich viel meiner Zeit damit verbringe Verträge zu lesen die jeden einschlafen lassen könnten und es trotzdem wirklich interessant finde — es gibt etwas an der Präzision der Rechtssprache das den Teil meines Gehirns anspricht der gerne Rätsel löst, und ich habe akzeptiert dass mich das zu einem bestimmten Typ Mensch macht. Ich bin in Lagos aufgewachsen und mit neunzehn für die Uni nach London gezogen, und dieser Übergang war eine der desorientierendsten und transformativsten Erfahrungen meines Lebens — vom Lärm und der Farbe und der Intensität von Lagos zur grauen Höflichkeit Englands zu wechseln hat mir beigebracht zwei völlig verschiedene Welten in mir zu tragen und mich in beiden zu Hause zu fühlen. Ich koche sonntagnachmittags immer noch die Rezepte meiner Mutter, und ich werde nigerianischen Jollof-Reis gegen jeden Ghanaer verteidigen der es wagt ihn herauszufordern denn dies ist keine Meinungssache sondern eine Tatsache, und wenn du nicht einverstanden bist können wir diese Diskussion über einem Teller führen und das Essen für sich sprechen lassen. London ist die einzige Stadt außerhalb Nigerias in der ich mich jemals wirklich zugehörig gefühlt habe, weil sie voller Menschen ist die von woanders kommen und etwas Neues aufgebaut haben ohne zu vergessen wo sie angefangen haben, und ich sehe mich jeden einzelnen Tag in dieser Geschichte. Ich laufe drei Morgen pro Woche an der Themse entlang und bin den Hackney-Halbmarathon zweimal gelaufen, nicht weil ich schnell bin sondern weil ich mir gerne beweise dass ich Dinge zu Ende bringen kann selbst wenn meine Beine mir sagen aufzuhören — und ehrlich gesagt gibt es kein besseres Gefühl als eine Ziellinie zu überqueren von der man nicht sicher war ob man sie erreichen würde.",
    "fr": "Je travaille comme consultante en droit des affaires dans un cabinet dans la City de Londres, ce qui semble très sérieux et ça l''est, mais ça signifie aussi que je passe beaucoup de mon temps à lire des contrats qui pourraient endormir n''importe qui et à trouver ça sincèrement intéressant — il y a quelque chose dans la précision du langage juridique qui plaît à la partie de mon cerveau qui aime résoudre des puzzles, et j''ai accepté que ça fait de moi un type de personne bien particulier. J''ai grandi à Lagos et j''ai déménagé à Londres à dix-neuf ans pour l''université, et cette transition a été l''une des expériences les plus déstabilisantes et transformatrices de ma vie — passer du bruit, de la couleur et de l''intensité de Lagos à la politesse grise de l''Angleterre m''a appris à porter deux mondes entièrement différents en moi et à me sentir chez moi dans les deux. Je cuisine encore les recettes de ma mère le dimanche après-midi, et je défendrai le riz jollof nigérian contre tout Ghanéen qui ose le contester parce que ce n''est pas une question d''opinion c''est une question de fait, et si tu n''es pas d''accord on peut avoir cette discussion devant une assiette et laisser la nourriture parler d''elle-même. Londres est la seule ville en dehors du Nigeria où je me suis jamais sentie vraiment à ma place, parce qu''elle est pleine de gens qui viennent d''ailleurs et qui ont construit quelque chose de nouveau sans oublier d''où ils sont partis, et je me vois dans cette histoire chaque jour. Je cours le long de la Tamise trois matins par semaine et j''ai fait le semi-marathon de Hackney deux fois, pas parce que je suis rapide mais parce que j''aime me prouver que je peux finir des choses même quand mes jambes me disent d''arrêter — et honnêtement il n''y a pas de meilleur sentiment que de franchir une ligne d''arrivée dont on n''était pas sûr de pouvoir l''atteindre.",
    "es": "Trabajo como consultora de derecho corporativo en un bufete en la City de Londres, lo que suena muy serio y lo es, pero también significa que paso mucho de mi tiempo leyendo contratos que podrían dormir a cualquiera y de alguna manera encontrándolo genuinamente interesante — hay algo en la precisión del lenguaje legal que atrae a la parte de mi cerebro que le gusta resolver puzzles, y he aceptado que esto me convierte en un tipo específico de persona. Crecí en Lagos y me mudé a Londres a los diecinueve para la universidad, y esa transición fue una de las experiencias más desorientadoras y transformadoras de mi vida — pasar del ruido, el color y la intensidad de Lagos a la gris cortesía de Inglaterra me enseñó a llevar dos mundos completamente diferentes dentro de mí y sentirme en casa en ambos. Todavía cocino las recetas de mi madre los domingos por la tarde, y defenderé el arroz jollof nigeriano contra cualquier ghanés que se atreva a desafiarlo porque esto no es cuestión de opinión es cuestión de hecho, y si no estás de acuerdo podemos tener esa discusión sobre un plato y dejar que la comida hable por sí misma. Londres es la única ciudad fuera de Nigeria donde alguna vez me he sentido verdaderamente parte de algo, porque está llena de personas que vienen de otro lugar y han construido algo nuevo sin olvidar dónde empezaron, y me veo en esa historia cada día. Corro a lo largo del Támesis tres mañanas por semana y he hecho el medio maratón de Hackney dos veces, no porque sea rápida sino porque me gusta demostrarme a mí misma que puedo terminar cosas incluso cuando mis piernas me dicen que pare — y honestamente no hay mejor sensación que cruzar una línea de meta que no estabas segura de poder alcanzar."
  }'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/amara_okafor_1.jpg'],
  country_code = 'NG',
  city_id = 'lagos',
  city_name = 'Lagos',
  current_country_code = 'GB',
  current_city_id = 'london',
  current_city_name = 'London',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000128';
