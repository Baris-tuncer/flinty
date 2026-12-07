-- Seed profile: Sofia Restrepo — Miami, USA (Colombian origin, AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000110',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'sofia.restrepo.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000110',
  'a0000000-0000-0000-0000-000000000110',
  'sofia.restrepo.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000110', 'email', 'sofia.restrepo.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Sofia Restrepo',
  date_of_birth = '2002-01-30',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I am studying fashion design in Miami and working as a freelance stylist on the side, and honestly it feels like I am living my dream right now because I get to spend every day doing what I am most passionate about — putting looks together, understanding fabrics and silhouettes, and helping people express themselves through what they wear. My family moved here from Medellín when I was twelve and Miami has been home ever since; I love how multicultural this city is and how you can hear Spanish and English in the same sentence and nobody thinks twice about it. Outside of school and work I am a total beach person — I try to get to South Beach or Key Biscayne at least once a week because there is nothing better than salt water and sunshine to reset your mood. I am really into fitness and I do pilates four times a week and hot yoga on weekends which keeps me feeling strong and centered. I love brunch culture and I know every good brunch spot in Wynwood and Brickell, so if you need recommendations I am your girl. I also enjoy going out dancing, especially to spots that play reggaeton and Latin music, and my friends and I have a tradition of going out every other Saturday which we never skip. I love cooking Colombian food at home, especially arepas and bandeja paisa, and my empanadas have become famous in my friend group. I am looking for someone confident and driven, someone who has goals and works towards them but also knows how to have fun and does not take life too seriously.',
  bio_translations = '{"en": "I am studying fashion design in Miami and working as a freelance stylist on the side, and honestly it feels like I am living my dream right now because I get to spend every day doing what I am most passionate about — putting looks together, understanding fabrics and silhouettes, and helping people express themselves through what they wear. My family moved here from Medellín when I was twelve and Miami has been home ever since; I love how multicultural this city is and how you can hear Spanish and English in the same sentence and nobody thinks twice about it. Outside of school and work I am a total beach person — I try to get to South Beach or Key Biscayne at least once a week because there is nothing better than salt water and sunshine to reset your mood. I am really into fitness and I do pilates four times a week and hot yoga on weekends which keeps me feeling strong and centered. I love brunch culture and I know every good brunch spot in Wynwood and Brickell, so if you need recommendations I am your girl. I also enjoy going out dancing, especially to spots that play reggaeton and Latin music, and my friends and I have a tradition of going out every other Saturday which we never skip. I love cooking Colombian food at home, especially arepas and bandeja paisa, and my empanadas have become famous in my friend group. I am looking for someone confident and driven, someone who has goals and works towards them but also knows how to have fun and does not take life too seriously.", "tr": "Miami''de moda tasarımı okuyorum ve yanında freelance stylist olarak çalışıyorum, ve dürüst olmak gerekirse şu an hayalimi yaşıyormuş gibi hissediyorum çünkü her günümü en tutkulu olduğum şeyi yaparak geçiriyorum — kombinler oluşturmak, kumaşları ve siluetleri anlamak ve insanların giydikleriyle kendilerini ifade etmelerine yardımcı olmak. Ailem ben on iki yaşındayken Medellín''den buraya taşındı ve o zamandan beri Miami evim oldu; bu şehrin ne kadar çok kültürlü olduğunu ve aynı cümlede İspanyolca ve İngilizce duyabilmenizi ve kimsenin bunu garip bulmadığını seviyorum. Okul ve iş dışında tam bir plaj insanıyım — haftada en az bir kez South Beach''e veya Key Biscayne''e gitmeye çalışıyorum çünkü ruh halinizi sıfırlamak için tuzlu su ve güneşten daha iyi bir şey yok. Fitness''a çok meraklıyım ve haftada dört kez pilates, hafta sonları da hot yoga yapıyorum ki bu beni güçlü ve dengeli hissettiriyor. Brunch kültürünü çok seviyorum ve Wynwood ve Brickell''daki her iyi brunch mekanını biliyorum, tavsiye lazımsa doğru kişiye geldiniz. Dansa çıkmayı da seviyorum, özellikle reggaeton ve Latin müziği çalan yerlere, ve arkadaşlarımla iki haftada bir cumartesi çıkma geleneğimiz var ki bunu asla atlamıyoruz. Evde Kolombiya yemekleri yapmayı seviyorum, özellikle arepas ve bandeja paisa, ve empanada''larım arkadaş grubumda meşhur oldu. Kendine güvenen ve azimli birini arıyorum, hedefleri olan ve onlara doğru çalışan ama aynı zamanda eğlenmeyi bilen ve hayatı çok ciddiye almayan birini.", "de": "Ich studiere Modedesign in Miami und arbeite nebenbei als freiberufliche Stylistin, und ehrlich gesagt fühlt es sich so an als würde ich gerade meinen Traum leben weil ich jeden Tag mit dem verbringen kann wofür ich am meisten brenne — Looks zusammenstellen, Stoffe und Silhouetten verstehen und Menschen helfen sich durch ihre Kleidung auszudrücken. Meine Familie ist aus Medellín hierher gezogen als ich zwölf war und Miami ist seitdem mein Zuhause; ich liebe wie multikulturell diese Stadt ist und wie man Spanisch und Englisch im selben Satz hören kann und niemand sich etwas dabei denkt. Außerhalb von Uni und Arbeit bin ich ein totaler Strandmensch — ich versuche mindestens einmal pro Woche an den South Beach oder Key Biscayne zu kommen weil es nichts Besseres gibt als Salzwasser und Sonnenschein um die Stimmung zu resetten. Ich bin sehr in Fitness und mache viermal pro Woche Pilates und am Wochenende Hot Yoga was mich stark und zentriert fühlen lässt. Ich liebe Brunchkultur und kenne jeden guten Brunchspot in Wynwood und Brickell, also wenn Empfehlungen gebraucht werden bin ich die Richtige. Ich gehe auch gerne tanzen, besonders in Clubs die Reggaeton und lateinamerikanische Musik spielen, und meine Freundinnen und ich haben die Tradition jeden zweiten Samstag auszugehen die wir nie auslassen. Ich koche gerne kolumbianisches Essen zuhause, besonders Arepas und Bandeja Paisa, und meine Empanadas sind in meinem Freundeskreis berühmt geworden. Ich suche jemanden Selbstbewusstes und Zielstrebiges, jemanden der Ziele hat und darauf hinarbeitet aber auch weiß wie man Spaß hat und das Leben nicht zu ernst nimmt.", "fr": "J''étudie le design de mode à Miami et je travaille comme styliste freelance à côté, et honnêtement j''ai l''impression de vivre mon rêve en ce moment parce que je passe chaque jour à faire ce qui me passionne le plus — créer des looks, comprendre les tissus et les silhouettes, et aider les gens à s''exprimer à travers ce qu''ils portent. Ma famille a déménagé de Medellín quand j''avais douze ans et Miami est ma maison depuis ; j''adore à quel point cette ville est multiculturelle et comment on peut entendre l''espagnol et l''anglais dans la même phrase sans que personne n''y pense deux fois. En dehors de l''école et du travail je suis totalement une fille de plage — j''essaie d''aller à South Beach ou Key Biscayne au moins une fois par semaine parce qu''il n''y a rien de mieux que l''eau salée et le soleil pour remettre son humeur à zéro. Je suis très fitness et je fais du pilates quatre fois par semaine et du hot yoga le week-end ce qui me fait sentir forte et centrée. J''adore la culture brunch et je connais chaque bon spot de brunch à Wynwood et Brickell, donc si vous avez besoin de recommandations je suis votre fille. J''aime aussi sortir danser, surtout dans les endroits qui passent du reggaeton et de la musique latine, et mes amies et moi avons la tradition de sortir un samedi sur deux qu''on ne saute jamais. J''adore cuisiner de la nourriture colombienne à la maison, surtout des arepas et bandeja paisa, et mes empanadas sont devenues célèbres dans mon groupe d''amis. Je cherche quelqu''un de confiant et motivé, quelqu''un qui a des objectifs et travaille pour les atteindre mais qui sait aussi s''amuser et ne prend pas la vie trop au sérieux.", "es": "Estudio diseño de moda en Miami y trabajo como estilista freelance por el lado, y honestamente siento que estoy viviendo mi sueño ahora mismo porque paso cada día haciendo lo que más me apasiona — armar looks, entender telas y siluetas, y ayudar a la gente a expresarse a través de lo que usa. Mi familia se mudó desde Medellín cuando tenía doce y Miami ha sido mi hogar desde entonces; me encanta lo multicultural que es esta ciudad y cómo puedes escuchar español e inglés en la misma oración y nadie lo piensa dos veces. Fuera de la escuela y el trabajo soy totalmente de playa — intento ir a South Beach o Key Biscayne al menos una vez por semana porque no hay nada mejor que el agua salada y el sol para resetear el ánimo. Me gusta mucho el fitness y hago pilates cuatro veces por semana y hot yoga los fines de semana lo que me mantiene sintiéndome fuerte y centrada. Me encanta la cultura del brunch y conozco cada buen lugar de brunch en Wynwood y Brickell, así que si necesitan recomendaciones soy su chica. También disfruto salir a bailar, especialmente a lugares que ponen reggaetón y música latina, y mis amigas y yo tenemos la tradición de salir cada dos sábados que nunca nos saltamos. Me encanta cocinar comida colombiana en casa, especialmente arepas y bandeja paisa, y mis empanadas se han vuelto famosas en mi grupo de amigos. Busco a alguien seguro de sí mismo y motivado, alguien que tenga metas y trabaje por ellas pero que también sepa divertirse y no se tome la vida demasiado en serio."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/sofia_restrepo_1.jpg'],
  country_code = 'US',
  city_id = 'miami',
  city_name = 'Miami',
  current_country_code = 'US',
  current_city_id = 'miami',
  current_city_name = 'Miami',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000110';
