-- Seed profile: Giulia Ferretti — Rome, Italy (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000085',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'giulia.ferretti.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000085',
  'a0000000-0000-0000-0000-000000000085',
  'giulia.ferretti.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000085', 'email', 'giulia.ferretti.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Giulia Ferretti',
  date_of_birth = '2000-03-22',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a pharmacist at a family-owned pharmacy near Trastevere and I genuinely enjoy what I do — people come in stressed or worried and I get to help them feel a little better, even if it is just by explaining something clearly or recommending the right product. I studied pharmaceutical sciences at La Sapienza and stayed in Rome because honestly I cannot imagine living anywhere else; this city has its chaos but that is part of what makes it beautiful. Outside of work I spend a lot of time walking around the city with no plan at all, discovering tiny trattorias I somehow never noticed before, or sitting in a piazza with an espresso and a book. I am obsessed with skincare and my friends always come to me for product recommendations, which I secretly love. On weekends I usually drive down to the coast near Sperlonga with friends or cook a big Sunday lunch at my apartment — my nonna''s cacio e pepe recipe is my signature dish and I am very proud of it. I am looking for someone who is kind and present, someone who actually listens when you talk and who enjoys the simple things like a long dinner conversation or a walk with no destination.',
  bio_translations = '{"en": "I work as a pharmacist at a family-owned pharmacy near Trastevere and I genuinely enjoy what I do — people come in stressed or worried and I get to help them feel a little better, even if it is just by explaining something clearly or recommending the right product. I studied pharmaceutical sciences at La Sapienza and stayed in Rome because honestly I cannot imagine living anywhere else; this city has its chaos but that is part of what makes it beautiful. Outside of work I spend a lot of time walking around the city with no plan at all, discovering tiny trattorias I somehow never noticed before, or sitting in a piazza with an espresso and a book. I am obsessed with skincare and my friends always come to me for product recommendations, which I secretly love. On weekends I usually drive down to the coast near Sperlonga with friends or cook a big Sunday lunch at my apartment — my nonna''s cacio e pepe recipe is my signature dish and I am very proud of it. I am looking for someone who is kind and present, someone who actually listens when you talk and who enjoys the simple things like a long dinner conversation or a walk with no destination.", "tr": "Trastevere yakınlarında aile eczanesinde eczacı olarak çalışıyorum ve yaptığım işten gerçekten keyif alıyorum — insanlar stresli ya da endişeli geliyorlar ve onların biraz daha iyi hissetmelerine yardımcı olabiliyorum, bir şeyi açıkça anlatarak ya da doğru ürünü önererek olsa bile. La Sapienza''da eczacılık okudum ve Roma''da kaldım çünkü dürüst olmak gerekirse başka bir yerde yaşamayı hayal edemiyorum; bu şehrin kaosu var ama onu güzel yapan şeyin bir parçası da bu. İş dışında zamanımın çoğunu hiçbir plan yapmadan şehirde yürüyerek, daha önce fark etmediğim minik trattorialara rastlayarak ya da bir meydanda espresso ve kitapla oturarak geçiriyorum. Cilt bakımına takıntılıyım ve arkadaşlarım ürün tavsiyesi için hep bana geliyorlar, bunu gizliden gizliye çok seviyorum. Hafta sonları genelde arkadaşlarla Sperlonga yakınlarındaki sahile araba sürüyorum ya da evimde büyük bir pazar yemeği pişiriyorum — nonemin cacio e pepe tarifi benim imza yemeğim ve bundan çok gurur duyuyorum. Nazik ve yanında olan birini arıyorum, konuştuğunda gerçekten dinleyen ve uzun bir akşam yemeği sohbeti ya da hedefsiz bir yürüyüş gibi basit şeylerden keyif alan birini.", "de": "Ich arbeite als Apothekerin in einer familiengeführten Apotheke in der Nähe von Trastevere und genieße meine Arbeit wirklich — die Leute kommen gestresst oder besorgt herein und ich kann ihnen helfen, sich ein bisschen besser zu fühlen, selbst wenn es nur darum geht, etwas klar zu erklären oder das richtige Produkt zu empfehlen. Ich habe Pharmazie an der La Sapienza studiert und bin in Rom geblieben, weil ich mir ehrlich gesagt nicht vorstellen kann, woanders zu leben; diese Stadt hat ihr Chaos, aber das ist ein Teil dessen, was sie schön macht. Außerhalb der Arbeit verbringe ich viel Zeit damit, planlos durch die Stadt zu laufen, winzige Trattorien zu entdecken, die mir vorher nie aufgefallen sind, oder auf einer Piazza mit einem Espresso und einem Buch zu sitzen. Ich bin besessen von Hautpflege und meine Freunde kommen immer zu mir für Produktempfehlungen, was ich insgeheim liebe. An Wochenenden fahre ich meistens mit Freunden an die Küste bei Sperlonga oder koche ein großes Sonntagsessen in meiner Wohnung — das Cacio e Pepe Rezept meiner Nonna ist mein Signature-Gericht und ich bin sehr stolz darauf. Ich suche jemanden, der freundlich und präsent ist, jemanden der wirklich zuhört wenn man spricht und der die einfachen Dinge genießt wie ein langes Abendessen-Gespräch oder einen Spaziergang ohne Ziel.", "fr": "Je travaille comme pharmacienne dans une pharmacie familiale près du Trastevere et j''apprécie vraiment ce que je fais — les gens arrivent stressés ou inquiets et je peux les aider à se sentir un peu mieux, même si c''est juste en expliquant quelque chose clairement ou en recommandant le bon produit. J''ai étudié les sciences pharmaceutiques à La Sapienza et je suis restée à Rome parce qu''honnêtement je ne peux pas imaginer vivre ailleurs ; cette ville a son chaos mais c''est ce qui fait partie de sa beauté. En dehors du travail je passe beaucoup de temps à marcher dans la ville sans aucun plan, à découvrir de minuscules trattorias que je n''avais jamais remarquées, ou à m''asseoir sur une piazza avec un espresso et un livre. Je suis obsédée par les soins de la peau et mes amies viennent toujours me voir pour des recommandations de produits, ce que j''adore secrètement. Les week-ends je descends généralement vers la côte près de Sperlonga avec des amis ou je cuisine un grand déjeuner du dimanche chez moi — la recette de cacio e pepe de ma nonna est mon plat signature et j''en suis très fière. Je cherche quelqu''un de gentil et présent, quelqu''un qui écoute vraiment quand on parle et qui apprécie les choses simples comme une longue conversation au dîner ou une promenade sans destination.", "es": "Trabajo como farmacéutica en una farmacia familiar cerca de Trastevere y realmente disfruto lo que hago — la gente llega estresada o preocupada y puedo ayudarles a sentirse un poco mejor, aunque sea solo explicando algo claramente o recomendando el producto correcto. Estudié ciencias farmacéuticas en La Sapienza y me quedé en Roma porque honestamente no puedo imaginarme viviendo en otro lugar; esta ciudad tiene su caos pero eso es parte de lo que la hace hermosa. Fuera del trabajo paso mucho tiempo caminando por la ciudad sin ningún plan, descubriendo pequeñas trattorias que nunca había notado, o sentada en una piazza con un espresso y un libro. Estoy obsesionada con el cuidado de la piel y mis amigas siempre vienen a mí para recomendaciones de productos, lo cual secretamente me encanta. Los fines de semana generalmente bajo a la costa cerca de Sperlonga con amigos o cocino un gran almuerzo dominical en mi apartamento — la receta de cacio e pepe de mi nonna es mi plato estrella y estoy muy orgullosa de él. Busco a alguien amable y presente, alguien que realmente escuche cuando hablas y que disfrute las cosas simples como una larga conversación durante la cena o un paseo sin destino."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/giulia_ferretti_1.jpg'],
  country_code = 'IT',
  city_id = 'rome',
  city_name = 'Rome',
  current_country_code = 'IT',
  current_city_id = 'rome',
  current_city_name = 'Rome',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000085';
