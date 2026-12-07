-- Seed profile: James Whitfield — London, United Kingdom (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000103',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'james.whitfield.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000103',
  'a0000000-0000-0000-0000-000000000103',
  'james.whitfield.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000103', 'email', 'james.whitfield.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'James Whitfield',
  date_of_birth = '1997-09-11',
  gender = 'man',
  orientation = 'straight',
  bio = 'I work as a marine insurance broker in the City of London and it is one of those jobs that most people have never heard of but it is actually really interesting once you get into it — essentially I help shipowners and cargo companies protect themselves against risks at sea, and every case is different which keeps things from getting boring. I grew up in a small town on the coast of Devon which is probably why I have always been drawn to the water, and even though I live in London now I try to get out to the coast as often as I can, whether that is sailing on the Solent or just walking along the cliffs in Dorset with a flask of tea. I took up sailing properly about five years ago and it has become a massive part of my life — there is nothing quite like being out on the water with the wind in your sails and no phone signal for hours. Outside of that I am a big rugby fan and I never miss a Six Nations match, I enjoy a proper Sunday roast at a good pub, and I have recently gotten into cooking Italian food at home which started because I got tired of spending money on mediocre pasta in restaurants when I could make better stuff myself. I also love a good quiz night and my mates and I have a team that competes at our local pub every Thursday which we take far too seriously. I am looking for someone warm and down to earth, someone who enjoys a laugh and does not mind the occasional weekend on a boat even if it means getting a bit wet.',
  bio_translations = '{"en": "I work as a marine insurance broker in the City of London and it is one of those jobs that most people have never heard of but it is actually really interesting once you get into it — essentially I help shipowners and cargo companies protect themselves against risks at sea, and every case is different which keeps things from getting boring. I grew up in a small town on the coast of Devon which is probably why I have always been drawn to the water, and even though I live in London now I try to get out to the coast as often as I can, whether that is sailing on the Solent or just walking along the cliffs in Dorset with a flask of tea. I took up sailing properly about five years ago and it has become a massive part of my life — there is nothing quite like being out on the water with the wind in your sails and no phone signal for hours. Outside of that I am a big rugby fan and I never miss a Six Nations match, I enjoy a proper Sunday roast at a good pub, and I have recently gotten into cooking Italian food at home which started because I got tired of spending money on mediocre pasta in restaurants when I could make better stuff myself. I also love a good quiz night and my mates and I have a team that competes at our local pub every Thursday which we take far too seriously. I am looking for someone warm and down to earth, someone who enjoys a laugh and does not mind the occasional weekend on a boat even if it means getting a bit wet.", "tr": "Londra''nın finans merkezinde denizcilik sigortası brokeri olarak çalışıyorum ve çoğu insanın hiç duymadığı işlerden biri ama aslında içine girince gerçekten ilginç — temelde gemi sahiplerine ve kargo şirketlerine denizdeki risklere karşı kendilerini korumalarında yardımcı oluyorum ve her vaka farklı ki bu işlerin sıkıcı olmasını engelliyor. Devon sahilinde küçük bir kasabada büyüdüm, muhtemelen bu yüzden her zaman suya çekilmişimdir, ve şimdi Londra''da yaşasam da mümkün olduğunca sahile çıkmaya çalışıyorum, ister Solent''te yelken yapmak olsun ister Dorset''teki kayalıklar boyunca bir termos çayla yürümek. Yaklaşık beş yıl önce yelkene düzgünce başladım ve hayatımın büyük bir parçası oldu — rüzgarı yelkenlerinde hissederek suda olmak ve saatlerce telefon çekmemesi gibi bir his yok. Bunun dışında büyük bir rugby hayranıyım ve hiçbir Six Nations maçını kaçırmam, iyi bir pub''da düzgün bir pazar rostosu severim, ve son zamanlarda evde İtalyan yemekleri yapmaya başladım ki bu restoranlarda vasat makarnaya para harcamaktan bıktığım için başladı çünkü daha iyisini kendim yapabiliyordum. Ayrıca iyi bir bilgi yarışması gecesini çok seviyorum ve arkadaşlarımla her perşembe mahalle pub''ımızda yarışan bir takımımız var ki bunu çok ciddiye alıyoruz. Sıcak ve ayakları yere basan birini arıyorum, gülmeyi seven ve ara sıra bir hafta sonunu teknede geçirmeye aldırmayan, biraz ıslanmak anlamına gelse bile.", "de": "Ich arbeite als Seeversicherungsmakler in der Londoner City und es ist einer dieser Jobs von denen die meisten Leute nie gehört haben aber der tatsächlich richtig interessant ist wenn man sich darauf einlässt — im Wesentlichen helfe ich Schiffseignern und Frachtunternehmen sich gegen Risiken auf See abzusichern, und jeder Fall ist anders was die Sache spannend hält. Ich bin in einer kleinen Stadt an der Küste von Devon aufgewachsen weshalb ich wahrscheinlich immer vom Wasser angezogen wurde, und obwohl ich jetzt in London lebe versuche ich so oft wie möglich an die Küste zu kommen, ob das Segeln auf dem Solent ist oder einfach mit einer Thermoskanne Tee an den Klippen in Dorset entlangzulaufen. Vor etwa fünf Jahren habe ich richtig mit dem Segeln angefangen und es ist ein riesiger Teil meines Lebens geworden — es gibt nichts Vergleichbares als auf dem Wasser zu sein mit Wind in den Segeln und stundenlang kein Handysignal. Ansonsten bin ich ein großer Rugby-Fan und verpasse nie ein Six-Nations-Spiel, ich genieße einen ordentlichen Sonntagsbraten in einem guten Pub, und ich habe kürzlich angefangen zuhause italienisch zu kochen was damit begann dass ich es satt hatte in Restaurants Geld für mittelmäßige Pasta auszugeben wenn ich besseres selbst machen konnte. Ich liebe auch einen guten Quizabend und meine Kumpels und ich haben ein Team das jeden Donnerstag in unserem Stammpub antritt was wir viel zu ernst nehmen. Ich suche jemanden Herzliches und Bodenständiges, jemanden der gerne lacht und dem ein gelegentliches Wochenende auf einem Boot nichts ausmacht auch wenn es bedeutet ein bisschen nass zu werden.", "fr": "Je travaille comme courtier en assurance maritime dans la City de Londres et c''est un de ces métiers dont la plupart des gens n''ont jamais entendu parler mais qui est en fait vraiment intéressant une fois qu''on s''y met — essentiellement j''aide les armateurs et les entreprises de fret à se protéger contre les risques en mer, et chaque cas est différent ce qui empêche les choses de devenir ennuyeuses. J''ai grandi dans une petite ville sur la côte du Devon ce qui explique probablement pourquoi j''ai toujours été attiré par l''eau, et même si je vis à Londres maintenant j''essaie de sortir sur la côte aussi souvent que possible, que ce soit naviguer sur le Solent ou simplement marcher le long des falaises dans le Dorset avec un thermos de thé. J''ai commencé la voile sérieusement il y a environ cinq ans et c''est devenu une énorme partie de ma vie — il n''y a rien de comparable à être sur l''eau avec le vent dans les voiles et aucun signal téléphonique pendant des heures. En dehors de ça je suis un grand fan de rugby et je ne rate jamais un match du Tournoi des Six Nations, j''apprécie un bon rôti du dimanche dans un bon pub, et je me suis récemment mis à cuisiner italien à la maison ce qui a commencé parce que j''en avais marre de dépenser de l''argent pour des pâtes médiocres au restaurant quand je pouvais faire mieux moi-même. J''adore aussi les soirées quiz et mes potes et moi avons une équipe qui participe dans notre pub local tous les jeudis ce qu''on prend beaucoup trop au sérieux. Je cherche quelqu''un de chaleureux et terre-à-terre, quelqu''un qui aime rire et qui ne voit pas d''inconvénient à passer un week-end occasionnel sur un bateau même si ça veut dire être un peu mouillé.", "es": "Trabajo como corredor de seguros marítimos en la City de Londres y es uno de esos trabajos de los que la mayoría de la gente nunca ha oído hablar pero que en realidad es muy interesante una vez que te metes — básicamente ayudo a armadores y empresas de carga a protegerse contra riesgos en el mar, y cada caso es diferente lo que mantiene las cosas interesantes. Crecí en un pueblo pequeño en la costa de Devon lo que probablemente explica por qué siempre me ha atraído el agua, y aunque ahora vivo en Londres intento salir a la costa tan seguido como puedo, ya sea navegando en el Solent o simplemente caminando por los acantilados en Dorset con un termo de té. Empecé a navegar en serio hace unos cinco años y se ha convertido en una parte enorme de mi vida — no hay nada como estar en el agua con el viento en las velas y sin señal de teléfono durante horas. Aparte de eso soy un gran fan del rugby y nunca me pierdo un partido del Seis Naciones, disfruto de un buen asado dominical en un buen pub, y recientemente me he puesto a cocinar comida italiana en casa lo cual empezó porque me cansé de gastar dinero en pasta mediocre en restaurantes cuando podía hacer algo mejor yo mismo. También me encantan las noches de trivia y mis amigos y yo tenemos un equipo que compite en nuestro pub local todos los jueves lo cual nos tomamos demasiado en serio. Busco a alguien cálido y con los pies en la tierra, alguien que disfrute reírse y no le importe un fin de semana ocasional en un barco aunque signifique mojarse un poco."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/james_whitfield_1.jpg'],
  country_code = 'GB',
  city_id = 'london',
  city_name = 'London',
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
WHERE id = 'a0000000-0000-0000-0000-000000000103';
