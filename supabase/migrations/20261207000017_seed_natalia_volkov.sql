-- Seed profile: Natalia Volkov — Istanbul, Turkey (Ukrainian origin, AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000106',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'natalia.volkov.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000106',
  'a0000000-0000-0000-0000-000000000106',
  'natalia.volkov.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000106', 'email', 'natalia.volkov.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Natalia Volkov',
  date_of_birth = '2002-08-14',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a social media manager for a fashion brand in Istanbul and I genuinely love what I do — creating content strategies, shooting campaigns, and watching an account grow because of something I planned is incredibly satisfying. I moved here from Kyiv about three years ago and Istanbul quickly became home; there is something about this city that just pulls you in with its energy, the mix of old and new, the food on every corner, and the fact that you can have breakfast by the Bosphorus and feel like you are on vacation even on a workday. I live in Cihangir which I think is the perfect neighborhood — full of cute cafes, vintage shops, and cats everywhere which makes me very happy because I am absolutely a cat person. Outside of work I spend a lot of time in cafes with my laptop or a good book, I love exploring different neighborhoods for the best coffee, and I have become a bit obsessed with Turkish breakfast culture which is so much better than anything I was used to back home. I am really into photography, mostly street and portrait work, and Istanbul is probably the most photogenic city I have ever lived in. I also enjoy cooking and I have been learning to make both Ukrainian and Turkish dishes — my borscht and my mercimek çorbası are both pretty solid at this point. I am looking for someone creative and thoughtful, someone who is curious about the world and enjoys long walks and good conversations as much as I do.',
  bio_translations = '{"en": "I work as a social media manager for a fashion brand in Istanbul and I genuinely love what I do — creating content strategies, shooting campaigns, and watching an account grow because of something I planned is incredibly satisfying. I moved here from Kyiv about three years ago and Istanbul quickly became home; there is something about this city that just pulls you in with its energy, the mix of old and new, the food on every corner, and the fact that you can have breakfast by the Bosphorus and feel like you are on vacation even on a workday. I live in Cihangir which I think is the perfect neighborhood — full of cute cafes, vintage shops, and cats everywhere which makes me very happy because I am absolutely a cat person. Outside of work I spend a lot of time in cafes with my laptop or a good book, I love exploring different neighborhoods for the best coffee, and I have become a bit obsessed with Turkish breakfast culture which is so much better than anything I was used to back home. I am really into photography, mostly street and portrait work, and Istanbul is probably the most photogenic city I have ever lived in. I also enjoy cooking and I have been learning to make both Ukrainian and Turkish dishes — my borscht and my mercimek çorbası are both pretty solid at this point. I am looking for someone creative and thoughtful, someone who is curious about the world and enjoys long walks and good conversations as much as I do.", "tr": "İstanbul''da bir moda markasının sosyal medya yöneticisi olarak çalışıyorum ve yaptığım işi gerçekten seviyorum — içerik stratejileri oluşturmak, kampanyalar çekmek ve planladığım bir şey sayesinde bir hesabın büyümesini izlemek inanılmaz tatmin edici. Yaklaşık üç yıl önce Kiev''den buraya taşındım ve İstanbul çabucak evim oldu; bu şehrin enerjisiyle sizi çeken, eski ve yeninin karışımı, her köşede yemek ve iş günü bile Boğaz kenarında kahvaltı yapıp tatildeymiş gibi hissedebilmeniz gibi bir şeyi var. Cihangir''de yaşıyorum ki bence mükemmel bir mahalle — tatlı kafeler, vintage dükkanlar ve her yerde kediler ile dolu ki bu beni çok mutlu ediyor çünkü kesinlikle bir kedi insanıyım. İş dışında zamanımın çoğunu kafelerde laptopumla veya güzel bir kitapla geçiriyorum, en iyi kahve için farklı mahalleleri keşfetmeyi seviyorum ve Türk kahvaltı kültürüne biraz takıntılı oldum ki evde alışık olduğum her şeyden çok daha iyi. Fotoğrafçılığa çok meraklıyım, çoğunlukla sokak ve portre çalışmaları, ve İstanbul muhtemelen şimdiye kadar yaşadığım en fotojenik şehir. Yemek yapmayı da seviyorum ve hem Ukrayna hem Türk yemekleri yapmayı öğreniyorum — borşçum ve mercimek çorbam bu noktada ikisi de oldukça iyi. Yaratıcı ve düşünceli birini arıyorum, dünyaya meraklı ve uzun yürüyüşlerden ve güzel sohbetlerden benim kadar keyif alan birini.", "de": "Ich arbeite als Social-Media-Managerin für eine Modemarke in Istanbul und liebe wirklich was ich mache — Content-Strategien erstellen, Kampagnen drehen und zusehen wie ein Account wächst wegen etwas das ich geplant habe ist unglaublich befriedigend. Ich bin vor etwa drei Jahren aus Kiew hierher gezogen und Istanbul wurde schnell mein Zuhause; diese Stadt hat etwas das einen mit ihrer Energie einfach anzieht, die Mischung aus Alt und Neu, das Essen an jeder Ecke und die Tatsache dass man am Bosporus frühstücken kann und sich wie im Urlaub fühlt selbst an einem Arbeitstag. Ich lebe in Cihangir was meiner Meinung nach das perfekte Viertel ist — voller süßer Cafés, Vintage-Läden und überall Katzen was mich sehr glücklich macht weil ich absolut ein Katzenmensch bin. Außerhalb der Arbeit verbringe ich viel Zeit in Cafés mit meinem Laptop oder einem guten Buch, ich liebe es verschiedene Viertel nach dem besten Kaffee zu erkunden und bin ein bisschen besessen von der türkischen Frühstückskultur geworden die so viel besser ist als alles was ich von zuhause gewohnt war. Ich bin sehr in Fotografie, hauptsächlich Straßen- und Porträtarbeit, und Istanbul ist wahrscheinlich die fotogenste Stadt in der ich je gelebt habe. Ich koche auch gerne und lerne sowohl ukrainische als auch türkische Gerichte zu machen — mein Borschtsch und meine Mercimek Çorbası sind beide mittlerweile ziemlich gut. Ich suche jemanden Kreatives und Nachdenkliches, jemanden der neugierig auf die Welt ist und lange Spaziergänge und gute Gespräche genauso genießt wie ich.", "fr": "Je travaille comme community manager pour une marque de mode à Istanbul et j''aime vraiment ce que je fais — créer des stratégies de contenu, tourner des campagnes et voir un compte grandir grâce à quelque chose que j''ai planifié est incroyablement satisfaisant. J''ai déménagé de Kyiv il y a environ trois ans et Istanbul est vite devenue chez moi ; il y a quelque chose dans cette ville qui vous attire avec son énergie, le mélange d''ancien et de nouveau, la nourriture à chaque coin de rue et le fait qu''on peut prendre le petit-déjeuner au bord du Bosphore et se sentir en vacances même un jour de travail. Je vis à Cihangir qui est je pense le quartier parfait — plein de cafés mignons, de boutiques vintage et de chats partout ce qui me rend très heureuse parce que je suis absolument une personne à chats. En dehors du travail je passe beaucoup de temps dans les cafés avec mon ordinateur ou un bon livre, j''adore explorer différents quartiers pour le meilleur café et je suis devenue un peu obsédée par la culture du petit-déjeuner turc qui est tellement mieux que tout ce à quoi j''étais habituée chez moi. Je suis très branchée photographie, surtout le travail de rue et de portrait, et Istanbul est probablement la ville la plus photogénique dans laquelle j''ai jamais vécu. J''aime aussi cuisiner et j''apprends à faire des plats ukrainiens et turcs — mon bortsch et ma mercimek çorbası sont tous les deux assez solides à ce stade. Je cherche quelqu''un de créatif et réfléchi, quelqu''un qui est curieux du monde et qui apprécie les longues promenades et les bonnes conversations autant que moi.", "es": "Trabajo como community manager de una marca de moda en Estambul y genuinamente amo lo que hago — crear estrategias de contenido, filmar campañas y ver crecer una cuenta gracias a algo que planifiqué es increíblemente satisfactorio. Me mudé desde Kiev hace unos tres años y Estambul rápidamente se convirtió en mi hogar; hay algo en esta ciudad que te atrae con su energía, la mezcla de lo antiguo y lo nuevo, la comida en cada esquina y el hecho de que puedes desayunar junto al Bósforo y sentirte de vacaciones incluso un día laboral. Vivo en Cihangir que creo que es el barrio perfecto — lleno de cafés bonitos, tiendas vintage y gatos por todas partes lo que me hace muy feliz porque soy absolutamente una persona de gatos. Fuera del trabajo paso mucho tiempo en cafés con mi laptop o un buen libro, me encanta explorar diferentes barrios buscando el mejor café y me he obsesionado un poco con la cultura del desayuno turco que es mucho mejor que cualquier cosa a la que estaba acostumbrada en casa. Me gusta mucho la fotografía, sobre todo callejera y retratos, y Estambul es probablemente la ciudad más fotogénica en la que he vivido. También disfruto cocinar y he estado aprendiendo a hacer platos tanto ucranianos como turcos — mi borscht y mi mercimek çorbası están bastante bien a estas alturas. Busco a alguien creativo y reflexivo, alguien que sea curioso sobre el mundo y disfrute de largas caminatas y buenas conversaciones tanto como yo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/natalia_volkov_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'Istanbul',
  current_country_code = 'TR',
  current_city_id = 'istanbul',
  current_city_name = 'Istanbul',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000106';
