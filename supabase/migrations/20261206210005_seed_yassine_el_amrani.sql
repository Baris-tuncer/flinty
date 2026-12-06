-- Seed profile: Yassine El Amrani — Barcelona, Spain (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000084',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'yassine.elamrani.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000084',
  'a0000000-0000-0000-0000-000000000084',
  'yassine.elamrani.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000084', 'email', 'yassine.elamrani.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Yassine El Amrani',
  date_of_birth = '2004-05-14',
  gender = 'femboy',
  orientation = 'bisexual',
  bio = 'I moved to Barcelona from Casablanca when I was seventeen and it was the best decision I ever made — this city just lets you be whoever you want to be without anyone judging you. I work as a hairdresser at a salon in the Gothic Quarter; I specialize in creative coloring and editorial styles, and honestly there is nothing more satisfying than seeing someone light up when they look in the mirror after a good transformation. Outside of work I spend most of my time thrifting for vintage clothes, doing my own makeup looks for Instagram, or hanging out at the beach in Barceloneta with my friends. I am obsessed with Y2K fashion and I am always putting together outfits that mix feminine and masculine pieces — that is kind of my whole vibe. I love cooking Moroccan food for people, especially my mom''s tagine recipe that I have been perfecting for years. I am looking for someone open-minded and creative, someone who does not care about labels and just wants to have fun and be real with each other.',
  bio_translations = '{"en": "I moved to Barcelona from Casablanca when I was seventeen and it was the best decision I ever made — this city just lets you be whoever you want to be without anyone judging you. I work as a hairdresser at a salon in the Gothic Quarter; I specialize in creative coloring and editorial styles, and honestly there is nothing more satisfying than seeing someone light up when they look in the mirror after a good transformation. Outside of work I spend most of my time thrifting for vintage clothes, doing my own makeup looks for Instagram, or hanging out at the beach in Barceloneta with my friends. I am obsessed with Y2K fashion and I am always putting together outfits that mix feminine and masculine pieces — that is kind of my whole vibe. I love cooking Moroccan food for people, especially my mom''s tagine recipe that I have been perfecting for years. I am looking for someone open-minded and creative, someone who does not care about labels and just wants to have fun and be real with each other.", "tr": "On yedi yaşında Kazablanka''dan Barselona''ya taşındım ve hayatımda verdiğim en iyi karardı — bu şehir sizi kimse yargılamadan istediğiniz kişi olmanıza izin veriyor. Gotik Mahalle''de bir salonda kuaför olarak çalışıyorum; yaratıcı boyama ve editöryal stiller konusunda uzmanım ve dürüst olmak gerekirse iyi bir değişimden sonra birinin aynaya bakıp gülümsediğini görmekten daha tatmin edici bir şey yok. İş dışında zamanımın çoğunu vintage kıyafet arayarak, Instagram için kendi makyaj görünümlerimi yaparak ya da arkadaşlarımla Barceloneta plajında takılarak geçiriyorum. Y2K modasına takıntılıyım ve her zaman kadınsı ve erkeksi parçaları karıştıran kombinler yapıyorum — bu benim tarzım. İnsanlara Fas yemekleri yapmayı seviyorum, özellikle annemin yıllardır mükemmelleştirmeye çalıştığım tajin tarifi. Açık fikirli ve yaratıcı birini arıyorum, etiketleri umursamayan ve sadece eğlenip birbirimize karşı samimi olmak isteyen birini.", "de": "Ich bin mit siebzehn von Casablanca nach Barcelona gezogen und es war die beste Entscheidung meines Lebens — diese Stadt lässt einen einfach sein, wer man sein will, ohne dass jemand urteilt. Ich arbeite als Friseur in einem Salon im Gotischen Viertel; ich bin spezialisiert auf kreative Färbungen und Editorial-Styles, und ehrlich gesagt gibt es nichts Befriedigenderes, als zu sehen, wie jemand strahlt, wenn er nach einer guten Verwandlung in den Spiegel schaut. Außerhalb der Arbeit verbringe ich die meiste Zeit damit, in Vintage-Läden nach Kleidung zu stöbern, meine eigenen Make-up-Looks für Instagram zu machen oder mit meinen Freunden am Strand von Barceloneta abzuhängen. Ich bin besessen von Y2K-Mode und stelle immer Outfits zusammen, die feminine und maskuline Teile mixen — das ist quasi mein ganzer Vibe. Ich liebe es, für Leute marokkanisch zu kochen, besonders das Tajine-Rezept meiner Mutter, das ich seit Jahren perfektioniere. Ich suche jemanden Aufgeschlossenes und Kreatives, jemanden, dem Labels egal sind und der einfach Spaß haben und ehrlich zueinander sein will.", "fr": "J''ai déménagé de Casablanca à Barcelone à dix-sept ans et c''était la meilleure décision de ma vie — cette ville vous laisse être qui vous voulez sans que personne ne vous juge. Je travaille comme coiffeur dans un salon du Quartier Gothique ; je suis spécialisé dans la coloration créative et les styles éditoriaux, et honnêtement il n''y a rien de plus satisfaisant que de voir quelqu''un s''illuminer quand il se regarde dans le miroir après une bonne transformation. En dehors du travail, je passe la plupart de mon temps à chiner des vêtements vintage, à faire mes propres looks maquillage pour Instagram, ou à traîner à la plage de Barceloneta avec mes amis. Je suis obsédé par la mode Y2K et je compose toujours des tenues qui mélangent des pièces féminines et masculines — c''est un peu tout mon style. J''adore cuisiner des plats marocains pour les gens, surtout la recette de tajine de ma mère que je perfectionne depuis des années. Je cherche quelqu''un d''ouvert d''esprit et créatif, quelqu''un qui se fiche des étiquettes et qui veut juste s''amuser et être vrai l''un avec l''autre.", "es": "Me mudé de Casablanca a Barcelona cuando tenía diecisiete años y fue la mejor decisión que tomé en mi vida — esta ciudad te deja ser quien quieras sin que nadie te juzgue. Trabajo como peluquero en un salón del Barrio Gótico; me especializo en coloración creativa y estilos editoriales, y sinceramente no hay nada más satisfactorio que ver a alguien iluminarse cuando se mira al espejo después de una buena transformación. Fuera del trabajo paso la mayor parte del tiempo buscando ropa vintage, haciéndome mis propios looks de maquillaje para Instagram, o pasando el rato en la playa de la Barceloneta con mis amigos. Estoy obsesionado con la moda Y2K y siempre estoy armando outfits que mezclan piezas femeninas y masculinas — esa es básicamente toda mi vibra. Me encanta cocinar comida marroquí para la gente, especialmente la receta de tajín de mi madre que llevo años perfeccionando. Busco a alguien de mente abierta y creativo, alguien a quien no le importen las etiquetas y que solo quiera pasarla bien y ser auténtico el uno con el otro."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/yassine_el_amrani_1.jpg'],
  country_code = 'ES',
  city_id = 'barcelona',
  city_name = 'Barcelona',
  current_country_code = 'ES',
  current_city_id = 'barcelona',
  current_city_name = 'Barcelona',
  interface_language = 'es',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000084';
