-- Seed profile: Tereza Nováková — Prague, Czech Republic (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000116',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'tereza.novakova.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000116',
  'a0000000-0000-0000-0000-000000000116',
  'tereza.novakova.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000116', 'email', 'tereza.novakova.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Tereza Nováková',
  date_of_birth = '1989-11-28',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I have been working as an architect in Prague for over twelve years now and the thing I love most about this profession is that every building tells a story — when I walk through Malá Strana or Vinohrady I read the city like a book and I never get tired of discovering details I missed before. My specialty is the restoration and adaptive reuse of historical buildings, which in a city like Prague means I get to work with some of the most beautiful structures in Europe and the responsibility of that is something I never take lightly. Outside of work I am a bit of a wine enthusiast and I make regular trips to the Moravia wine region where I have gotten to know several small family winemakers whose wines you will never find in a shop but which are absolutely extraordinary. I love hiking in the Czech countryside, especially in Český ráj and the Šumava mountains where the forests feel ancient and untouched and you can walk for hours without seeing another person. On weekends in the city I spend a lot of time at galleries and exhibitions, cooking elaborate dinners for friends at my apartment in Vinohrady, or just sitting at my favorite café on Náměstí Míru watching people go by. There is a particular kind of beauty in Prague that only reveals itself to people who live here long enough to look past the tourist crowds, and after all these years I feel like I am still only scratching the surface.',
  bio_translations = '{"en": "I have been working as an architect in Prague for over twelve years now and the thing I love most about this profession is that every building tells a story — when I walk through Malá Strana or Vinohrady I read the city like a book and I never get tired of discovering details I missed before. My specialty is the restoration and adaptive reuse of historical buildings, which in a city like Prague means I get to work with some of the most beautiful structures in Europe and the responsibility of that is something I never take lightly. Outside of work I am a bit of a wine enthusiast and I make regular trips to the Moravia wine region where I have gotten to know several small family winemakers whose wines you will never find in a shop but which are absolutely extraordinary. I love hiking in the Czech countryside, especially in Český ráj and the Šumava mountains where the forests feel ancient and untouched and you can walk for hours without seeing another person. On weekends in the city I spend a lot of time at galleries and exhibitions, cooking elaborate dinners for friends at my apartment in Vinohrady, or just sitting at my favorite café on Náměstí Míru watching people go by. There is a particular kind of beauty in Prague that only reveals itself to people who live here long enough to look past the tourist crowds, and after all these years I feel like I am still only scratching the surface.", "tr": "On iki yılı aşkın süredir Prag''da mimar olarak çalışıyorum ve bu meslekte en çok sevdiğim şey her binanın bir hikaye anlatması — Malá Strana''da veya Vinohrady''de yürürken şehri bir kitap gibi okuyorum ve daha önce kaçırdığım detayları keşfetmekten asla sıkılmıyorum. Uzmanlık alanım tarihi binaların restorasyonu ve yeniden işlevlendirilmesi, ki Prag gibi bir şehirde bu Avrupa''nın en güzel yapılarından bazılarıyla çalışma fırsatı demek ve bu sorumluluğu asla hafife almıyorum. İş dışında biraz şarap meraklısıyım ve düzenli olarak Moravya şarap bölgesine gidiyorum, orada dükkanlarda asla bulamayacağınız ama olağanüstü şaraplar üreten birkaç küçük aile şarapçısını tanıdım. Çek kırsalında yürüyüş yapmayı çok seviyorum, özellikle Český ráj ve Šumava dağlarında ormanlar kadim ve el değmemiş hissettiriyor ve saatlerce başka birini görmeden yürüyebiliyorsunuz. Şehirde hafta sonları zamanımın çoğunu galerilerde ve sergilerde, Vinohrady''deki dairemde arkadaşlarım için özenli akşam yemekleri hazırlayarak veya Náměstí Míru''daki favori kafemde oturup insanları izleyerek geçiriyorum. Prag''da kendini sadece turist kalabalığının ötesine bakacak kadar uzun süre yaşayan insanlara gösteren kendine özgü bir güzellik var ve bunca yıldan sonra hâlâ yüzeyi ancak çizdiğimi hissediyorum.", "de": "Ich arbeite seit über zwölf Jahren als Architektin in Prag und was ich an diesem Beruf am meisten liebe ist dass jedes Gebäude eine Geschichte erzählt — wenn ich durch Malá Strana oder Vinohrady laufe lese ich die Stadt wie ein Buch und es wird mir nie langweilig Details zu entdecken die ich vorher übersehen habe. Meine Spezialität ist die Restaurierung und Umnutzung historischer Gebäude, was in einer Stadt wie Prag bedeutet dass ich mit einigen der schönsten Bauwerke Europas arbeiten darf und die Verantwortung dafür ist etwas das ich nie auf die leichte Schulter nehme. Außerhalb der Arbeit bin ich eine Weinliebhaberin und mache regelmäßig Ausflüge in die mährische Weinregion wo ich mehrere kleine Familienwinzer kennengelernt habe deren Weine man nie in einem Laden finden wird die aber absolut außergewöhnlich sind. Ich liebe Wanderungen in der tschechischen Landschaft, besonders in Český ráj und im Šumava-Gebirge wo die Wälder sich uralt und unberührt anfühlen und man stundenlang laufen kann ohne einen anderen Menschen zu sehen. An Wochenenden in der Stadt verbringe ich viel Zeit in Galerien und Ausstellungen, koche aufwendige Abendessen für Freunde in meiner Wohnung in Vinohrady oder sitze einfach in meinem Lieblingscafé am Náměstí Míru und beobachte die Menschen. Es gibt eine besondere Art von Schönheit in Prag die sich nur Menschen offenbart die lange genug hier leben um über die Touristenmassen hinwegzusehen, und nach all diesen Jahren habe ich das Gefühl dass ich immer noch nur an der Oberfläche kratze.", "fr": "Je travaille comme architecte à Prague depuis plus de douze ans et ce que j''aime le plus dans ce métier c''est que chaque bâtiment raconte une histoire — quand je me promène dans Malá Strana ou Vinohrady je lis la ville comme un livre et je ne me lasse jamais de découvrir des détails que j''avais manqués avant. Ma spécialité est la restauration et la reconversion de bâtiments historiques, ce qui dans une ville comme Prague signifie que je travaille avec certaines des plus belles structures d''Europe et la responsabilité que cela implique est quelque chose que je ne prends jamais à la légère. En dehors du travail je suis un peu passionnée de vin et je fais régulièrement des voyages dans la région viticole de Moravie où j''ai appris à connaître plusieurs petits vignerons familiaux dont les vins ne se trouvent jamais en magasin mais qui sont absolument extraordinaires. J''adore randonner dans la campagne tchèque, surtout à Český ráj et dans les montagnes de Šumava où les forêts semblent anciennes et intouchées et où on peut marcher des heures sans voir personne. Les week-ends en ville je passe beaucoup de temps dans les galeries et expositions, à préparer des dîners élaborés pour mes amis dans mon appartement à Vinohrady ou simplement assise à mon café préféré sur Náměstí Míru à regarder les passants. Il y a une beauté particulière à Prague qui ne se révèle qu''aux gens qui y vivent assez longtemps pour voir au-delà des foules de touristes, et après toutes ces années j''ai l''impression de n''en être encore qu''à la surface.", "es": "Llevo más de doce años trabajando como arquitecta en Praga y lo que más me gusta de esta profesión es que cada edificio cuenta una historia — cuando camino por Malá Strana o Vinohrady leo la ciudad como un libro y nunca me canso de descubrir detalles que antes me había perdido. Mi especialidad es la restauración y reutilización adaptativa de edificios históricos, lo que en una ciudad como Praga significa que trabajo con algunas de las estructuras más hermosas de Europa y la responsabilidad de eso es algo que nunca me tomo a la ligera. Fuera del trabajo soy un poco entusiasta del vino y hago viajes regulares a la región vinícola de Moravia donde he conocido a varios pequeños vinicultores familiares cuyos vinos nunca encontrarás en una tienda pero que son absolutamente extraordinarios. Me encanta hacer senderismo por el campo checo, especialmente en Český ráj y las montañas de Šumava donde los bosques se sienten antiguos e intocados y puedes caminar durante horas sin ver a otra persona. Los fines de semana en la ciudad paso mucho tiempo en galerías y exposiciones, cocinando cenas elaboradas para amigos en mi apartamento en Vinohrady o simplemente sentada en mi café favorito en Náměstí Míru viendo pasar a la gente. Hay un tipo particular de belleza en Praga que solo se revela a las personas que viven aquí el tiempo suficiente para mirar más allá de las multitudes de turistas, y después de todos estos años siento que todavía solo estoy arañando la superficie."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/tereza_novakova_1.jpg'],
  country_code = 'CZ',
  city_id = 'prague',
  city_name = 'Prague',
  current_country_code = 'CZ',
  current_city_id = 'prague',
  current_city_name = 'Prague',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000116';
