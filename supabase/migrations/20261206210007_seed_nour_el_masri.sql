-- Seed profile: Nour El-Masri — Beirut, Lebanon (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000086',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'nour.elmasri.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000086',
  'a0000000-0000-0000-0000-000000000086',
  'nour.elmasri.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000086', 'email', 'nour.elmasri.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Nour El-Masri',
  date_of_birth = '2001-07-03',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I was born and raised in Beirut and even though this city tests your patience every single day I honestly would not trade it for anywhere else — there is a certain energy here that you just cannot find in other places. I work as an event organizer, mostly handling private parties, weddings, and brand launches around Gemmayzeh and Downtown. I got into it because I love bringing people together and making sure everyone has a good time, and honestly it does not even feel like work most days. When I am not running around setting up venues I am usually at a rooftop bar with my friends, trying out a new restaurant, or doing pilates to balance out all the late nights. I have a serious obsession with perfume — I probably own way too many bottles but each one has a different mood and I am not apologizing for it. I also love road trips up to the mountains, especially Faraya in winter and the Cedars in summer. I am looking for someone confident and fun who does not take themselves too seriously, someone who can keep up with my energy and also knows when to just sit back and enjoy a quiet evening together.',
  bio_translations = '{"en": "I was born and raised in Beirut and even though this city tests your patience every single day I honestly would not trade it for anywhere else — there is a certain energy here that you just cannot find in other places. I work as an event organizer, mostly handling private parties, weddings, and brand launches around Gemmayzeh and Downtown. I got into it because I love bringing people together and making sure everyone has a good time, and honestly it does not even feel like work most days. When I am not running around setting up venues I am usually at a rooftop bar with my friends, trying out a new restaurant, or doing pilates to balance out all the late nights. I have a serious obsession with perfume — I probably own way too many bottles but each one has a different mood and I am not apologizing for it. I also love road trips up to the mountains, especially Faraya in winter and the Cedars in summer. I am looking for someone confident and fun who does not take themselves too seriously, someone who can keep up with my energy and also knows when to just sit back and enjoy a quiet evening together.", "tr": "Beyrut''ta doğdum büyüdüm ve bu şehir her gün sabrını sınasa da dürüst olmak gerekirse başka hiçbir yerle değişmezdim — burada başka yerlerde bulamayacağın bir enerji var. Etkinlik organizatörü olarak çalışıyorum, çoğunlukla Gemmayzeh ve Downtown civarında özel partiler, düğünler ve marka lansmanları organize ediyorum. Bu işe girdim çünkü insanları bir araya getirmeyi ve herkesin iyi vakit geçirmesini sağlamayı seviyorum, çoğu gün iş gibi bile hissettirmiyor açıkçası. Mekan hazırlıkları için koşturmadığım zamanlarda genelde arkadaşlarımla bir çatı bar''da, yeni bir restoran denerken ya da geç saatleri dengelemek için pilates yaparken bulursunuz beni. Parfüme ciddi bir takıntım var — muhtemelen çok fazla şişem var ama her birinin farklı bir havası var ve bunun için özür dilemiyorum. Dağlara yol gezileri yapmayı da çok seviyorum, özellikle kışın Faraya''ya ve yazın Sedir ormanlarına. Kendini çok ciddiye almayan, özgüvenli ve eğlenceli birini arıyorum — enerjime ayak uydurabilecek ama aynı zamanda oturup sessiz bir akşamın tadını çıkarmayı da bilen birini.", "de": "Ich bin in Beirut geboren und aufgewachsen und obwohl diese Stadt jeden Tag deine Geduld auf die Probe stellt, würde ich sie ehrlich gesagt gegen keinen anderen Ort eintauschen — es gibt hier eine bestimmte Energie, die man woanders einfach nicht findet. Ich arbeite als Eventorganisatorin, hauptsächlich für private Partys, Hochzeiten und Marken-Launches rund um Gemmayzeh und Downtown. Ich bin da reingerutscht weil ich es liebe, Menschen zusammenzubringen und dafür zu sorgen dass alle eine gute Zeit haben, und ehrlich gesagt fühlt es sich die meisten Tage nicht mal wie Arbeit an. Wenn ich nicht gerade Locations einrichte, bin ich meistens mit meinen Freunden in einer Rooftop-Bar, probiere ein neues Restaurant aus oder mache Pilates um die vielen späten Nächte auszugleichen. Ich habe eine ernsthafte Parfüm-Obsession — ich besitze wahrscheinlich viel zu viele Flaschen aber jede hat eine andere Stimmung und ich entschuldige mich nicht dafür. Ich liebe auch Roadtrips in die Berge, besonders nach Faraya im Winter und zu den Zedern im Sommer. Ich suche jemanden Selbstbewusstes und Lustiges, der sich nicht zu ernst nimmt, jemanden der mit meiner Energie mithalten kann und auch weiß wann man sich einfach zurücklehnen und einen ruhigen Abend zusammen genießen kann.", "fr": "Je suis née et j''ai grandi à Beyrouth et même si cette ville met ta patience à l''épreuve chaque jour, honnêtement je ne l''échangerais contre aucun autre endroit — il y a une certaine énergie ici qu''on ne trouve tout simplement pas ailleurs. Je travaille comme organisatrice d''événements, principalement des soirées privées, des mariages et des lancements de marques autour de Gemmayzeh et Downtown. Je me suis lancée là-dedans parce que j''adore rassembler les gens et m''assurer que tout le monde passe un bon moment, et honnêtement la plupart des jours ça ne ressemble même pas à du travail. Quand je ne cours pas partout pour préparer des lieux, je suis généralement dans un bar rooftop avec mes amies, en train d''essayer un nouveau restaurant, ou de faire du pilates pour compenser toutes les nuits tardives. J''ai une obsession sérieuse pour le parfum — je possède probablement beaucoup trop de flacons mais chacun a une ambiance différente et je ne m''en excuse pas. J''adore aussi les road trips dans les montagnes, surtout Faraya en hiver et les Cèdres en été. Je cherche quelqu''un de confiant et amusant qui ne se prend pas trop au sérieux, quelqu''un qui peut suivre mon énergie et qui sait aussi quand s''asseoir et profiter d''une soirée tranquille ensemble.", "es": "Nací y crecí en Beirut y aunque esta ciudad pone a prueba tu paciencia todos los días, honestamente no la cambiaría por ningún otro lugar — hay una cierta energía aquí que simplemente no encuentras en otros sitios. Trabajo como organizadora de eventos, principalmente fiestas privadas, bodas y lanzamientos de marcas por Gemmayzeh y Downtown. Me metí en esto porque me encanta reunir a la gente y asegurarme de que todos la pasen bien, y honestamente la mayoría de los días ni siquiera se siente como trabajo. Cuando no estoy corriendo preparando locales, generalmente estoy en un bar rooftop con mis amigas, probando un restaurante nuevo, o haciendo pilates para compensar todas las trasnochadas. Tengo una obsesión seria con el perfume — probablemente tengo demasiados frascos pero cada uno tiene un mood diferente y no me disculpo por eso. También me encantan los viajes por carretera a las montañas, especialmente Faraya en invierno y los Cedros en verano. Busco a alguien seguro y divertido que no se tome demasiado en serio, alguien que pueda seguir mi energía y que también sepa cuándo sentarse y disfrutar de una noche tranquila juntos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/nour_el_masri_1.jpg'],
  country_code = 'LB',
  city_id = 'beirut',
  city_name = 'Beirut',
  current_country_code = 'LB',
  current_city_id = 'beirut',
  current_city_name = 'Beirut',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000086';
