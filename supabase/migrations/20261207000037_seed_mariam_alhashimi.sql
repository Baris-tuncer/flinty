-- Seed profile: Mariam Al-Hashimi — Dubai, UAE (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000124',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'mariam.alhashimi.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000124',
  'a0000000-0000-0000-0000-000000000124',
  'mariam.alhashimi.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000124', 'email', 'mariam.alhashimi.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Mariam Al-Hashimi',
  date_of_birth = '1994-01-30',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work in real estate development in Dubai and after almost ten years in this industry I have learned that the most important thing about any space is not how it looks but how it makes people feel — a lesson that applies to buildings and to life in general. I was born in Abu Dhabi and grew up between there and London where I went to boarding school and then university, and this mix of cultures shaped who I am — I feel equally at home having afternoon tea at a hotel in Mayfair or eating machboos with my family on the floor during Ramadan. Dubai is a city that people love to have opinions about without ever really understanding it, but if you look past the skyscrapers and the malls there is a real community here, especially in the older neighborhoods like Al Fahidi and Jumeirah where the pace of life is completely different from what you see on Instagram. I am passionate about Arabic calligraphy and I have been taking classes for three years now, there is something deeply meditative about the way the pen moves across the paper and I find it connects me to my heritage in a way that nothing else does. On weekends I love driving up to Hatta or Ras Al Khaimah to escape the city and hike in the mountains where the air is cooler and the silence is incredible, and those moments remind me that this country has so much more to offer than what tourists see. My faith is an important part of who I am and I carry it with me in everything I do, not as a limitation but as a compass that gives my life direction and meaning.',
  bio_translations = '{"en": "I work in real estate development in Dubai and after almost ten years in this industry I have learned that the most important thing about any space is not how it looks but how it makes people feel — a lesson that applies to buildings and to life in general. I was born in Abu Dhabi and grew up between there and London where I went to boarding school and then university, and this mix of cultures shaped who I am — I feel equally at home having afternoon tea at a hotel in Mayfair or eating machboos with my family on the floor during Ramadan. Dubai is a city that people love to have opinions about without ever really understanding it, but if you look past the skyscrapers and the malls there is a real community here, especially in the older neighborhoods like Al Fahidi and Jumeirah where the pace of life is completely different from what you see on Instagram. I am passionate about Arabic calligraphy and I have been taking classes for three years now, there is something deeply meditative about the way the pen moves across the paper and I find it connects me to my heritage in a way that nothing else does. On weekends I love driving up to Hatta or Ras Al Khaimah to escape the city and hike in the mountains where the air is cooler and the silence is incredible, and those moments remind me that this country has so much more to offer than what tourists see. My faith is an important part of who I am and I carry it with me in everything I do, not as a limitation but as a compass that gives my life direction and meaning.", "tr": "Dubai''de gayrimenkul geliştirme sektöründe çalışıyorum ve bu sektörde neredeyse on yıldan sonra herhangi bir mekan hakkında en önemli şeyin nasıl göründüğü değil insanlara nasıl hissettirdiği olduğunu öğrendim — binalar ve genel olarak hayat için geçerli bir ders. Abu Dabi''de doğdum ve orayla Londra arasında büyüdüm, Londra''da yatılı okula ve sonra üniversiteye gittim, ve bu kültür karışımı beni şekillendirdi — Mayfair''deki bir otelde ikindi çayı içerken de Ramazan''da ailemle yerde oturup machboos yerken de kendimi eşit derecede evimde hissediyorum. Dubai insanların onu gerçekten anlamadan hakkında fikir sahibi olmayı çok sevdiği bir şehir, ama gökdelenlerin ve alışveriş merkezlerinin ötesine bakarsanız burada gerçek bir topluluk var, özellikle Al Fahidi ve Jumeirah gibi eski mahallelerde hayatın temposu Instagram''da gördüğünüzden tamamen farklı. Arap kaligrasisine tutkuyla bağlıyım ve üç yıldır ders alıyorum, kalemin kağıt üzerinde hareket etme biçiminde derinden meditatif bir şey var ve beni mirasıma başka hiçbir şeyin yapamayacağı bir şekilde bağlıyor. Hafta sonları şehirden kaçıp Hatta''ya veya Ras Al Khaimah''a arabayla gidip havanın daha serin ve sessizliğin inanılmaz olduğu dağlarda yürüyüş yapmayı çok seviyorum, ve o anlar bana bu ülkenin turistlerin gördüğünden çok daha fazlasını sunduğunu hatırlatıyor. İnancım kim olduğumun önemli bir parçası ve yaptığım her şeyde onu yanımda taşıyorum, bir kısıtlama olarak değil hayatıma yön ve anlam veren bir pusula olarak.", "de": "Ich arbeite in der Immobilienentwicklung in Dubai und nach fast zehn Jahren in dieser Branche habe ich gelernt dass das Wichtigste an jedem Raum nicht ist wie er aussieht sondern wie er Menschen fühlen lässt — eine Lektion die für Gebäude und fürs Leben allgemein gilt. Ich wurde in Abu Dhabi geboren und bin zwischen dort und London aufgewachsen wo ich ins Internat und dann zur Uni ging, und diese Kulturmischung hat mich geprägt — ich fühle mich genauso zuhause beim Afternoon Tea in einem Hotel in Mayfair wie beim Machboos-Essen mit meiner Familie auf dem Boden während Ramadan. Dubai ist eine Stadt über die Leute gerne Meinungen haben ohne sie jemals wirklich zu verstehen, aber wenn man über die Wolkenkratzer und Einkaufszentren hinausschaut gibt es hier eine echte Gemeinschaft, besonders in den älteren Vierteln wie Al Fahidi und Jumeirah wo das Lebenstempo völlig anders ist als das was man auf Instagram sieht. Ich bin leidenschaftlich für arabische Kalligrafie und nehme seit drei Jahren Unterricht, es gibt etwas zutiefst Meditatives in der Art wie sich der Stift über das Papier bewegt und ich finde es verbindet mich mit meinem Erbe auf eine Weise wie nichts anderes. Am Wochenende fahre ich gerne nach Hatta oder Ras Al Khaimah um der Stadt zu entkommen und in den Bergen zu wandern wo die Luft kühler ist und die Stille unglaublich, und diese Momente erinnern mich daran dass dieses Land so viel mehr zu bieten hat als Touristen sehen. Mein Glaube ist ein wichtiger Teil von dem wer ich bin und ich trage ihn in allem was ich tue mit mir, nicht als Einschränkung sondern als Kompass der meinem Leben Richtung und Bedeutung gibt.", "fr": "Je travaille dans le développement immobilier à Dubaï et après presque dix ans dans cette industrie j''ai appris que la chose la plus importante dans tout espace ce n''est pas son apparence mais comment il fait ressentir les gens — une leçon qui s''applique aux bâtiments et à la vie en général. Je suis née à Abu Dhabi et j''ai grandi entre là-bas et Londres où j''ai fait un internat puis l''université, et ce mélange de cultures m''a façonnée — je me sens aussi chez moi en prenant le thé de l''après-midi dans un hôtel à Mayfair qu''en mangeant du machboos avec ma famille par terre pendant le Ramadan. Dubaï est une ville sur laquelle les gens adorent avoir des opinions sans jamais vraiment la comprendre, mais si on regarde au-delà des gratte-ciels et des centres commerciaux il y a une vraie communauté ici, surtout dans les quartiers plus anciens comme Al Fahidi et Jumeirah où le rythme de vie est complètement différent de ce qu''on voit sur Instagram. Je suis passionnée par la calligraphie arabe et je prends des cours depuis trois ans, il y a quelque chose de profondément méditatif dans la façon dont le stylo se déplace sur le papier et je trouve que ça me connecte à mon héritage d''une manière que rien d''autre ne fait. Le week-end j''adore conduire jusqu''à Hatta ou Ras Al Khaimah pour échapper à la ville et randonner dans les montagnes où l''air est plus frais et le silence incroyable, et ces moments me rappellent que ce pays a tellement plus à offrir que ce que les touristes voient. Ma foi est une partie importante de qui je suis et je la porte avec moi dans tout ce que je fais, non pas comme une limitation mais comme une boussole qui donne à ma vie direction et sens.", "es": "Trabajo en desarrollo inmobiliario en Dubái y después de casi diez años en esta industria he aprendido que lo más importante de cualquier espacio no es cómo se ve sino cómo hace sentir a las personas — una lección que aplica a los edificios y a la vida en general. Nací en Abu Dabi y crecí entre allí y Londres donde fui a un internado y luego a la universidad, y esta mezcla de culturas me moldeó — me siento igualmente en casa tomando el té de la tarde en un hotel en Mayfair o comiendo machboos con mi familia en el suelo durante Ramadán. Dubái es una ciudad sobre la que a la gente le encanta opinar sin realmente entenderla, pero si miras más allá de los rascacielos y los centros comerciales hay una comunidad real aquí, especialmente en los barrios más antiguos como Al Fahidi y Jumeirah donde el ritmo de vida es completamente diferente a lo que ves en Instagram. Me apasiona la caligrafía árabe y llevo tres años tomando clases, hay algo profundamente meditativo en la forma en que la pluma se mueve por el papel y encuentro que me conecta con mi herencia de una manera que nada más lo hace. Los fines de semana me encanta conducir hasta Hatta o Ras Al Khaimah para escapar de la ciudad y hacer senderismo en las montañas donde el aire es más fresco y el silencio es increíble, y esos momentos me recuerdan que este país tiene mucho más que ofrecer de lo que los turistas ven. Mi fe es una parte importante de quien soy y la llevo conmigo en todo lo que hago, no como una limitación sino como una brújula que le da dirección y significado a mi vida."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/mariam_alhashimi_1.jpg'],
  country_code = 'AE',
  city_id = 'dubai',
  city_name = 'Dubai',
  current_country_code = 'AE',
  current_city_id = 'dubai',
  current_city_name = 'Dubai',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000124';
