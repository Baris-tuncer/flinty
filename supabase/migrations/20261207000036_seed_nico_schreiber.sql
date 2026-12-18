-- Seed profile: Nico Schreiber — Berlin, Germany (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000123',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'nico.schreiber.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000123',
  'a0000000-0000-0000-0000-000000000123',
  'nico.schreiber.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000123', 'email', 'nico.schreiber.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Nico Schreiber',
  date_of_birth = '2003-08-29',
  gender = 'man',
  orientation = 'gay',
  bio = 'Ich arbeite als Barkeeper in einer Cocktailbar in Kreuzberg und es ist ehrlich gesagt der perfekte Job für mich weil ich gerne mit Leuten rede, gerne kreativ bin und mein bester Zustand irgendwann nach Mitternacht ist wenn die meisten normalen Menschen schon schlafen. Ich bin in einer Kleinstadt in Sachsen aufgewachsen wo ich als femininer Junge nicht gerade den einfachsten Start hatte, aber als ich mit achtzehn nach Berlin gezogen bin hat sich alles verändert — diese Stadt hat mir gezeigt dass ich genau so sein kann wie ich bin und dafür geliebt werde, und die queere Community hier ist wie eine zweite Familie für mich geworden. Mode ist für mich eine Form von Selbstausdruck und ich liebe es Grenzen zu verwischen — an manchen Tagen trage ich Oversized-Hoodies und Cargohosen und an anderen Tagen Crop-Tops und Glitzer, und ich finde es schön dass in Berlin niemand auch nur mit der Wimper zuckt egal was du anhast. Tagsüber wenn ich nicht arbeite mache ich viel Yoga und Pilates was angefangen hat weil ein Freund mich mitgeschleppt hat und jetzt ist es das Einzige was mich nach einer langen Nacht hinter der Bar wieder zusammensetzt. Ich bin auch total in Skincare und Selbstpflege versunken, meine Badezimmerroutine dauert länger als die der meisten Frauen die ich kenne und ich bin nicht im Geringsten verlegen deswegen. Ich suche einen Mann der selbstbewusst genug ist um mit jemandem zusammen zu sein der nicht in eine Schublade passt, und der versteht dass Verletzlichkeit keine Schwäche ist sondern die mutigste Sache die es gibt.',
  bio_translations = '{"en": "I work as a bartender at a cocktail bar in Kreuzberg and it is honestly the perfect job for me because I like talking to people, I like being creative, and my best state of mind is somewhere after midnight when most normal people are already asleep. I grew up in a small town in Saxony where being a feminine boy was not exactly the easiest start, but when I moved to Berlin at eighteen everything changed — this city showed me that I can be exactly who I am and be loved for it, and the queer community here has become like a second family to me. Fashion for me is a form of self-expression and I love blurring boundaries — some days I wear oversized hoodies and cargo pants and other days crop tops and glitter, and I think it is beautiful that in Berlin nobody even blinks no matter what you are wearing. During the day when I am not working I do a lot of yoga and pilates which started because a friend dragged me along and now it is the only thing that puts me back together after a long night behind the bar. I am also completely immersed in skincare and self-care, my bathroom routine takes longer than most women I know and I am not the least bit embarrassed about it. I am looking for a man who is confident enough to be with someone who does not fit into a box, and who understands that vulnerability is not weakness but the bravest thing there is.", "tr": "Kreuzberg''deki bir kokteyl barda barmen olarak çalışıyorum ve dürüst olmak gerekirse benim için mükemmel bir iş çünkü insanlarla konuşmayı seviyorum, yaratıcı olmayı seviyorum ve en iyi halim çoğu normal insanın çoktan uyuduğu gece yarısından sonraki bir saatte oluyor. Saksonya''da küçük bir kasabada büyüdüm ve feminen bir erkek çocuk olarak tam olarak en kolay başlangıcı yapmadım, ama on sekizimde Berlin''e taşındığımda her şey değişti — bu şehir bana tam olarak olduğum gibi olabileceğimi ve bunun için sevilebileceğimi gösterdi, ve buradaki queer topluluk benim için ikinci bir aile oldu. Moda benim için bir kendini ifade biçimi ve sınırları bulanıklaştırmayı seviyorum — bazı günler oversize kapüşonlu ve kargo pantolon giyiyorum, diğer günler crop top ve parıltı, ve Berlin''de ne giyersen giy kimsenin gözünü bile kırpmaması çok güzel bir şey bence. Gündüzleri çalışmadığım zamanlarda çok yoga ve pilates yapıyorum, bir arkadaşım beni sürüklediği için başladı ve şimdi barda uzun bir geceden sonra beni tekrar toparlayan tek şey bu. Skincare ve öz bakıma da tamamen gömüldüm, banyo rutinim tanıdığım çoğu kadından uzun sürüyor ve bundan en ufak bir utanç duymuyorum. Bir kalıba sığmayan biriyle birlikte olmak için yeterince özgüvenli olan ve kırılganlığın zayıflık değil var olan en cesur şey olduğunu anlayan bir erkek arıyorum.", "de": "Ich arbeite als Barkeeper in einer Cocktailbar in Kreuzberg und es ist ehrlich gesagt der perfekte Job für mich weil ich gerne mit Leuten rede, gerne kreativ bin und mein bester Zustand irgendwann nach Mitternacht ist wenn die meisten normalen Menschen schon schlafen. Ich bin in einer Kleinstadt in Sachsen aufgewachsen wo ich als femininer Junge nicht gerade den einfachsten Start hatte, aber als ich mit achtzehn nach Berlin gezogen bin hat sich alles verändert — diese Stadt hat mir gezeigt dass ich genau so sein kann wie ich bin und dafür geliebt werde, und die queere Community hier ist wie eine zweite Familie für mich geworden. Mode ist für mich eine Form von Selbstausdruck und ich liebe es Grenzen zu verwischen — an manchen Tagen trage ich Oversized-Hoodies und Cargohosen und an anderen Tagen Crop-Tops und Glitzer, und ich finde es schön dass in Berlin niemand auch nur mit der Wimper zuckt egal was du anhast. Tagsüber wenn ich nicht arbeite mache ich viel Yoga und Pilates was angefangen hat weil ein Freund mich mitgeschleppt hat und jetzt ist es das Einzige was mich nach einer langen Nacht hinter der Bar wieder zusammensetzt. Ich bin auch total in Skincare und Selbstpflege versunken, meine Badezimmerroutine dauert länger als die der meisten Frauen die ich kenne und ich bin nicht im Geringsten verlegen deswegen. Ich suche einen Mann der selbstbewusst genug ist um mit jemandem zusammen zu sein der nicht in eine Schublade passt, und der versteht dass Verletzlichkeit keine Schwäche ist sondern die mutigste Sache die es gibt.", "fr": "Je travaille comme barman dans un bar à cocktails à Kreuzberg et c''est honnêtement le job parfait pour moi parce que j''aime parler aux gens, j''aime être créatif et mon meilleur état d''esprit se situe quelque part après minuit quand la plupart des gens normaux dorment déjà. J''ai grandi dans une petite ville en Saxe où être un garçon féminin n''était pas exactement le départ le plus facile, mais quand j''ai déménagé à Berlin à dix-huit ans tout a changé — cette ville m''a montré que je peux être exactement qui je suis et être aimé pour ça, et la communauté queer ici est devenue comme une seconde famille pour moi. La mode pour moi est une forme d''expression personnelle et j''adore brouiller les frontières — certains jours je porte des hoodies oversize et des cargos et d''autres jours des crop tops et des paillettes, et je trouve beau qu''à Berlin personne ne sourcille quoi que tu portes. En journée quand je ne travaille pas je fais beaucoup de yoga et de pilates ce qui a commencé parce qu''un ami m''a traîné et maintenant c''est la seule chose qui me remet en place après une longue nuit derrière le bar. Je suis aussi complètement plongé dans le skincare et le soin de soi, ma routine de salle de bain dure plus longtemps que celle de la plupart des femmes que je connais et je n''en suis pas le moins du monde gêné. Je cherche un homme qui soit assez confiant pour être avec quelqu''un qui ne rentre pas dans une case, et qui comprenne que la vulnérabilité n''est pas une faiblesse mais la chose la plus courageuse qui existe.", "es": "Trabajo como barman en un bar de cócteles en Kreuzberg y honestamente es el trabajo perfecto para mí porque me gusta hablar con la gente, me gusta ser creativo y mi mejor estado mental es en algún momento después de medianoche cuando la mayoría de la gente normal ya está dormida. Crecí en un pueblo pequeño en Sajonia donde ser un chico femenino no fue exactamente el comienzo más fácil, pero cuando me mudé a Berlín a los dieciocho todo cambió — esta ciudad me mostró que puedo ser exactamente quien soy y ser amado por ello, y la comunidad queer aquí se convirtió en una segunda familia para mí. La moda para mí es una forma de expresión personal y me encanta difuminar los límites — algunos días llevo sudaderas oversize y pantalones cargo y otros días crop tops y brillos, y creo que es hermoso que en Berlín nadie pestañee sin importar lo que lleves puesto. Durante el día cuando no estoy trabajando hago mucho yoga y pilates que empecé porque un amigo me arrastró y ahora es lo único que me recompone después de una larga noche detrás de la barra. También estoy completamente sumergido en el skincare y el cuidado personal, mi rutina de baño dura más que la de la mayoría de las mujeres que conozco y no me avergüenzo lo más mínimo. Busco un hombre que sea lo suficientemente seguro de sí mismo para estar con alguien que no encaja en una casilla, y que entienda que la vulnerabilidad no es debilidad sino la cosa más valiente que existe."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/nico_schreiber_1.jpg'],
  country_code = 'DE',
  city_id = 'berlin',
  city_name = 'Berlin',
  current_country_code = 'DE',
  current_city_id = 'berlin',
  current_city_name = 'Berlin',
  interface_language = 'de',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000123';
