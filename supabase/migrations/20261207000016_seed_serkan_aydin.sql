-- Seed profile: Serkan Aydın — Izmir, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000105',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'serkan.aydin.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000105',
  'a0000000-0000-0000-0000-000000000105',
  'serkan.aydin.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000105', 'email', 'serkan.aydin.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Serkan Aydın',
  date_of_birth = '1983-06-20',
  gender = 'man',
  orientation = 'straight',
  bio = 'İzmir''de bir reklam ajansında kreatif direktör olarak çalışıyorum ve bu işi neredeyse yirmi yıldır yapıyorum ama hâlâ her yeni projeye ilk günkü heyecanla yaklaşıyorum — bir markanın hikayesini görsel bir dile çevirmek benim için sadece iş değil, gerçek bir tutku. Kariyerime İstanbul''da başladım ama birkaç yıl önce İzmir''e döndüm çünkü bu şehrin ritmi bana çok daha uygun; daha sakin, daha samimi ve deniz her zaman iki adım ötede. Kordon''da akşam yürüyüşleri yapmak günümün en güzel kısmı, özellikle gün batımında kahve alıp sahil boyunca yürümek kafamı dinlendirmenin en iyi yolu. Hafta sonları sık sık Alaçatı''ya veya Çeşme''ye gidiyorum, bazen windsurf yapmak için bazen de sadece güzel bir restoranda oturup deniz ürünleri yemek için. Yemek konusunda çok seçiciyim ve İzmir mutfağının dünyanın en iyi mutfaklarından biri olduğunu düşünüyorum — boyoz, kumru, gevrek, midye, bunlar olmadan bir hafta bile geçiremem. Fotoğrafçılığa da meraklıyım, özellikle sokak fotoğrafçılığı, ve İzmir''in eski mahallelerini keşfedip fotoğraflamak benim için bir terapi gibi. Zeki ve kendine güvenen birini arıyorum, hayatın tadını çıkarmayı bilen ama aynı zamanda derin sohbetlerden de keyif alan birini.',
  bio_translations = '{"en": "I work as a creative director at an advertising agency in Izmir and I have been doing this for almost twenty years but I still approach every new project with the same excitement as the first day — translating a brand''s story into a visual language is not just a job for me, it is a genuine passion. I started my career in Istanbul but moved back to Izmir a few years ago because the rhythm of this city suits me much better; it is calmer, more sincere, and the sea is always just two steps away. Evening walks along the Kordon are the best part of my day, especially grabbing a coffee at sunset and walking along the waterfront to clear my head. On weekends I often go to Alaçatı or Çeşme, sometimes for windsurfing and sometimes just to sit at a nice restaurant and eat seafood. I am very particular about food and I think Izmir''s cuisine is one of the best in the world — boyoz, kumru, simit, stuffed mussels, I cannot go a week without them. I am also into photography, especially street photography, and exploring and photographing the old neighborhoods of Izmir is like therapy for me. I am looking for someone smart and confident, someone who knows how to enjoy life but also appreciates deep conversations.", "tr": "İzmir''de bir reklam ajansında kreatif direktör olarak çalışıyorum ve bu işi neredeyse yirmi yıldır yapıyorum ama hâlâ her yeni projeye ilk günkü heyecanla yaklaşıyorum — bir markanın hikayesini görsel bir dile çevirmek benim için sadece iş değil, gerçek bir tutku. Kariyerime İstanbul''da başladım ama birkaç yıl önce İzmir''e döndüm çünkü bu şehrin ritmi bana çok daha uygun; daha sakin, daha samimi ve deniz her zaman iki adım ötede. Kordon''da akşam yürüyüşleri yapmak günümün en güzel kısmı, özellikle gün batımında kahve alıp sahil boyunca yürümek kafamı dinlendirmenin en iyi yolu. Hafta sonları sık sık Alaçatı''ya veya Çeşme''ye gidiyorum, bazen windsurf yapmak için bazen de sadece güzel bir restoranda oturup deniz ürünleri yemek için. Yemek konusunda çok seçiciyim ve İzmir mutfağının dünyanın en iyi mutfaklarından biri olduğunu düşünüyorum — boyoz, kumru, gevrek, midye, bunlar olmadan bir hafta bile geçiremem. Fotoğrafçılığa da meraklıyım, özellikle sokak fotoğrafçılığı, ve İzmir''in eski mahallelerini keşfedip fotoğraflamak benim için bir terapi gibi. Zeki ve kendine güvenen birini arıyorum, hayatın tadını çıkarmayı bilen ama aynı zamanda derin sohbetlerden de keyif alan birini.", "de": "Ich arbeite als Kreativdirektor in einer Werbeagentur in Izmir und mache das seit fast zwanzig Jahren aber gehe immer noch an jedes neue Projekt mit der gleichen Begeisterung wie am ersten Tag heran — die Geschichte einer Marke in eine visuelle Sprache zu übersetzen ist für mich nicht nur ein Job, es ist eine echte Leidenschaft. Ich habe meine Karriere in Istanbul begonnen aber bin vor ein paar Jahren nach Izmir zurückgezogen weil der Rhythmus dieser Stadt viel besser zu mir passt; es ist ruhiger, aufrichtiger und das Meer ist immer nur zwei Schritte entfernt. Abendliche Spaziergänge entlang des Kordon sind der beste Teil meines Tages, besonders bei Sonnenuntergang einen Kaffee holen und an der Uferpromenade entlanglaufen um den Kopf frei zu bekommen. Am Wochenende fahre ich oft nach Alaçatı oder Çeşme, manchmal zum Windsurfen und manchmal einfach um in einem schönen Restaurant zu sitzen und Meeresfrüchte zu essen. Ich bin sehr wählerisch beim Essen und denke dass die Küche von Izmir eine der besten der Welt ist — Boyoz, Kumru, Simit, gefüllte Muscheln, ich kann keine Woche ohne sie auskommen. Ich bin auch in Fotografie interessiert, besonders Straßenfotografie, und die alten Viertel von Izmir zu erkunden und zu fotografieren ist wie Therapie für mich. Ich suche jemanden Kluges und Selbstbewusstes, jemanden der weiß wie man das Leben genießt aber auch tiefe Gespräche schätzt.", "fr": "Je travaille comme directeur créatif dans une agence de publicité à Izmir et je fais ça depuis presque vingt ans mais j''aborde toujours chaque nouveau projet avec la même excitation que le premier jour — traduire l''histoire d''une marque dans un langage visuel n''est pas juste un travail pour moi, c''est une vraie passion. J''ai commencé ma carrière à Istanbul mais je suis revenu à Izmir il y a quelques années parce que le rythme de cette ville me convient beaucoup mieux ; c''est plus calme, plus sincère et la mer est toujours à deux pas. Les promenades du soir le long du Kordon sont la meilleure partie de ma journée, surtout prendre un café au coucher du soleil et marcher le long du front de mer pour me vider la tête. Le week-end je vais souvent à Alaçatı ou Çeşme, parfois pour faire du windsurf et parfois juste pour m''asseoir dans un bon restaurant et manger des fruits de mer. Je suis très exigeant avec la nourriture et je pense que la cuisine d''Izmir est l''une des meilleures au monde — boyoz, kumru, simit, moules farcies, je ne peux pas passer une semaine sans eux. Je suis aussi passionné de photographie, surtout la photo de rue, et explorer et photographier les vieux quartiers d''Izmir est comme une thérapie pour moi. Je cherche quelqu''un d''intelligent et confiant, quelqu''un qui sait profiter de la vie mais qui apprécie aussi les conversations profondes.", "es": "Trabajo como director creativo en una agencia de publicidad en Esmirna y llevo haciendo esto casi veinte años pero todavía abordo cada nuevo proyecto con la misma emoción que el primer día — traducir la historia de una marca a un lenguaje visual no es solo un trabajo para mí, es una pasión genuina. Empecé mi carrera en Estambul pero volví a Esmirna hace unos años porque el ritmo de esta ciudad me va mucho mejor; es más tranquila, más sincera y el mar siempre está a dos pasos. Los paseos por la tarde a lo largo del Kordon son la mejor parte de mi día, especialmente tomar un café al atardecer y caminar por el malecón para despejarme. Los fines de semana voy seguido a Alaçatı o Çeşme, a veces para hacer windsurf y a veces solo para sentarme en un buen restaurante y comer mariscos. Soy muy exigente con la comida y creo que la cocina de Esmirna es una de las mejores del mundo — boyoz, kumru, simit, mejillones rellenos, no puedo pasar una semana sin ellos. También me interesa la fotografía, especialmente la fotografía callejera, y explorar y fotografiar los barrios antiguos de Esmirna es como terapia para mí. Busco a alguien inteligente y seguro de sí mismo, alguien que sepa disfrutar la vida pero que también aprecie las conversaciones profundas."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/serkan_aydin_1.jpg'],
  country_code = 'TR',
  city_id = 'izmir',
  city_name = 'Izmir',
  current_country_code = 'TR',
  current_city_id = 'izmir',
  current_city_name = 'Izmir',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000105';
