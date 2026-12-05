-- Seed profile: Jelena Petrović — Belgrade, Serbia (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000074',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'jelena.petrovic.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000074',
  'a0000000-0000-0000-0000-000000000074',
  'jelena.petrovic.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000074', 'email', 'jelena.petrovic.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Jelena Petrović',
  date_of_birth = '1969-07-21',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I''ve been a veterinarian in Belgrade for over thirty years — I opened my own clinic in Vračar when I was in my late twenties and it''s still going strong. Animals have always been my greatest love, especially dogs and cats, though I''ve treated everything from parrots to turtles over the years. Outside the clinic I''m someone who enjoys the simple pleasures in life — a good coffee at my favorite café on Knez Mihailova, a long walk along the Danube, cooking traditional Serbian dishes for friends and family on weekends. I raised two sons on my own and I''m proud of the people they''ve become. Now that they''re grown and living their own lives, I finally have time for myself. I travel when I can, I recently started painting again after years of not touching a brush, and I''m rediscovering what it means to live for myself. I''m looking for someone mature and honest who knows what they want from life — someone with warmth, a good sense of humor, and the confidence that comes with age.',
  bio_translations = '{"en": "I''ve been a veterinarian in Belgrade for over thirty years — I opened my own clinic in Vračar when I was in my late twenties and it''s still going strong. Animals have always been my greatest love, especially dogs and cats, though I''ve treated everything from parrots to turtles over the years. Outside the clinic I''m someone who enjoys the simple pleasures in life — a good coffee at my favorite café on Knez Mihailova, a long walk along the Danube, cooking traditional Serbian dishes for friends and family on weekends. I raised two sons on my own and I''m proud of the people they''ve become. Now that they''re grown and living their own lives, I finally have time for myself. I travel when I can, I recently started painting again after years of not touching a brush, and I''m rediscovering what it means to live for myself. I''m looking for someone mature and honest who knows what they want from life — someone with warmth, a good sense of humor, and the confidence that comes with age.", "tr": "Otuz yılı aşkın süredir Belgrad''da veterinerim — yirmili yaşlarımın sonunda Vračar''da kendi kliniğimi açtım ve hâlâ güçlü bir şekilde devam ediyor. Hayvanlar her zaman en büyük aşkım oldu, özellikle köpekler ve kediler, ama yıllar içinde papağandan kaplumbağaya kadar her şeyi tedavi ettim. Klinik dışında hayatın basit zevklerinden keyif alan biriyim — Knez Mihailova''daki favori kafemde güzel bir kahve, Tuna boyunca uzun bir yürüyüş, hafta sonları arkadaşlara ve aileye geleneksel Sırp yemekleri pişirmek. İki oğlumu tek başıma büyüttüm ve oldukları insanlarla gurur duyuyorum. Artık büyüdüler ve kendi hayatlarını yaşıyorlar, sonunda kendime zaman ayırabiliyorum. Fırsat buldukça seyahat ediyorum, yıllarca fırçaya dokunmadıktan sonra yeniden resim yapmaya başladım ve kendim için yaşamanın ne demek olduğunu yeniden keşfediyorum. Olgun ve dürüst, hayattan ne istediğini bilen birini arıyorum — sıcak, iyi bir espri anlayışına sahip ve yaşla gelen özgüvene sahip birini.", "de": "Ich bin seit über dreißig Jahren Tierärztin in Belgrad — ich habe meine eigene Praxis in Vračar eröffnet, als ich Ende zwanzig war, und sie läuft immer noch gut. Tiere waren schon immer meine größte Liebe, besonders Hunde und Katzen, obwohl ich im Laufe der Jahre alles von Papageien bis Schildkröten behandelt habe. Außerhalb der Praxis bin ich jemand, der die einfachen Freuden des Lebens genießt — einen guten Kaffee in meinem Lieblingscafé auf der Knez Mihailova, einen langen Spaziergang an der Donau, am Wochenende traditionelle serbische Gerichte für Freunde und Familie kochen. Ich habe zwei Söhne alleine großgezogen und bin stolz auf die Menschen, die sie geworden sind. Jetzt, wo sie erwachsen sind und ihr eigenes Leben leben, habe ich endlich Zeit für mich. Ich reise wenn ich kann, habe kürzlich nach Jahren wieder angefangen zu malen, und entdecke neu, was es bedeutet, für sich selbst zu leben. Ich suche jemanden Reifes und Ehrliches, der weiß, was er vom Leben will — jemanden mit Wärme, gutem Humor und der Selbstsicherheit, die mit dem Alter kommt.", "fr": "Je suis vétérinaire à Belgrade depuis plus de trente ans — j''ai ouvert ma propre clinique à Vračar à la fin de ma vingtaine et elle tourne toujours bien. Les animaux ont toujours été mon plus grand amour, surtout les chiens et les chats, bien que j''aie soigné de tout, des perroquets aux tortues au fil des ans. En dehors de la clinique, je suis quelqu''un qui apprécie les plaisirs simples de la vie — un bon café dans mon café préféré sur Knez Mihailova, une longue promenade le long du Danube, cuisiner des plats serbes traditionnels pour les amis et la famille le week-end. J''ai élevé deux fils toute seule et je suis fière des personnes qu''ils sont devenus. Maintenant qu''ils sont grands et vivent leur propre vie, j''ai enfin du temps pour moi. Je voyage quand je peux, j''ai récemment recommencé à peindre après des années sans toucher un pinceau, et je redécouvre ce que signifie vivre pour soi-même. Je cherche quelqu''un de mature et honnête qui sait ce qu''il veut de la vie — quelqu''un avec de la chaleur, un bon sens de l''humour et la confiance qui vient avec l''âge.", "es": "Soy veterinaria en Belgrado desde hace más de treinta años — abrí mi propia clínica en Vračar cuando tenía casi treinta y todavía sigue funcionando. Los animales siempre han sido mi mayor amor, especialmente perros y gatos, aunque a lo largo de los años he tratado de todo, desde loros hasta tortugas. Fuera de la clínica soy alguien que disfruta de los placeres simples de la vida — un buen café en mi cafetería favorita en Knez Mihailova, un largo paseo por el Danubio, cocinar platos serbios tradicionales para amigos y familia los fines de semana. Crié a dos hijos sola y estoy orgullosa de las personas en las que se han convertido. Ahora que son adultos y viven sus propias vidas, finalmente tengo tiempo para mí. Viajo cuando puedo, recientemente volví a pintar después de años sin tocar un pincel, y estoy redescubriendo lo que significa vivir para una misma. Busco a alguien maduro y honesto que sepa lo que quiere de la vida — alguien con calidez, buen sentido del humor y la confianza que viene con la edad."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/jelena_petrovic_1.jpg'],
  country_code = 'RS',
  city_id = 'belgrade',
  city_name = 'Belgrade',
  current_country_code = 'RS',
  current_city_id = 'belgrade',
  current_city_name = 'Belgrade',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000074';
