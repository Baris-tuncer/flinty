-- Seed profile: Maria Santos — Los Angeles, USA / from Manila, Philippines (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000069',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'maria.santos.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000069',
  'a0000000-0000-0000-0000-000000000069',
  'maria.santos.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000069', 'email', 'maria.santos.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Maria Santos',
  date_of_birth = '2002-12-03',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I moved to LA from Manila two years ago and I work as a nanny for a lovely family in Santa Monica. Taking care of kids has always come naturally to me — I''m the oldest of five siblings, so I basically grew up doing this. On my days off I explore the city, go to the beach, try new Filipino restaurants around Eagle Rock, or video call my family back home. I''m saving up to study early childhood education because I want to turn this into a real career. I love cooking adobo and pancit for my friends, singing karaoke way too loud, and watching the sunset at Venice Beach. Looking for someone kind, hardworking, and family-oriented — someone who doesn''t judge a person by their job title but by the way they treat people.',
  bio_translations = '{"en": "I moved to LA from Manila two years ago and I work as a nanny for a lovely family in Santa Monica. Taking care of kids has always come naturally to me — I''m the oldest of five siblings, so I basically grew up doing this. On my days off I explore the city, go to the beach, try new Filipino restaurants around Eagle Rock, or video call my family back home. I''m saving up to study early childhood education because I want to turn this into a real career. I love cooking adobo and pancit for my friends, singing karaoke way too loud, and watching the sunset at Venice Beach. Looking for someone kind, hardworking, and family-oriented — someone who doesn''t judge a person by their job title but by the way they treat people.", "tr": "İki yıl önce Manila''dan LA''ya taşındım ve Santa Monica''da harika bir ailede çocuk bakıcısı olarak çalışıyorum. Çocuklarla ilgilenmek benim için her zaman doğal oldu — beş kardeşin en büyüğüyüm, yani aslında bunu yaparak büyüdüm. İzin günlerimde şehri keşfediyorum, plaja gidiyorum, Eagle Rock civarında yeni Filipin restoranları deniyorum ya da evdeki ailemi görüntülü arıyorum. Erken çocukluk eğitimi okumak için para biriktiriyorum çünkü bunu gerçek bir kariyer yapmak istiyorum. Arkadaşlarıma adobo ve pancit pişirmeyi, karaokede çok yüksek sesle şarkı söylemeyi ve Venice Beach''te gün batımını izlemeyi seviyorum. Nazik, çalışkan ve aile odaklı birini arıyorum — insanları iş unvanlarına göre değil, insanlara nasıl davrandıklarına göre değerlendiren birini.", "de": "Ich bin vor zwei Jahren von Manila nach LA gezogen und arbeite als Nanny für eine tolle Familie in Santa Monica. Mich um Kinder zu kümmern war für mich schon immer selbstverständlich — ich bin die Älteste von fünf Geschwistern, also bin ich quasi damit aufgewachsen. An meinen freien Tagen erkunde ich die Stadt, gehe an den Strand, probiere neue philippinische Restaurants in Eagle Rock oder videotelefoniere mit meiner Familie zu Hause. Ich spare, um Frühpädagogik zu studieren, weil ich daraus eine richtige Karriere machen will. Ich liebe es, Adobo und Pancit für meine Freunde zu kochen, beim Karaoke viel zu laut zu singen und den Sonnenuntergang am Venice Beach zu schauen. Ich suche jemanden Freundliches, Fleißiges und Familiäres — jemanden, der Menschen nicht nach ihrem Jobtitel beurteilt, sondern danach, wie sie andere behandeln.", "fr": "J''ai déménagé de Manille à LA il y a deux ans et je travaille comme nounou pour une adorable famille à Santa Monica. M''occuper d''enfants a toujours été naturel pour moi — je suis l''aînée de cinq frères et sœurs, donc j''ai grandi en faisant ça. Mes jours de congé, j''explore la ville, je vais à la plage, j''essaie de nouveaux restaurants philippins vers Eagle Rock ou j''appelle ma famille en vidéo. J''économise pour étudier l''éducation de la petite enfance parce que je veux en faire une vraie carrière. J''adore cuisiner de l''adobo et du pancit pour mes amis, chanter au karaoké beaucoup trop fort et regarder le coucher de soleil à Venice Beach. Je cherche quelqu''un de gentil, travailleur et orienté famille — quelqu''un qui ne juge pas les gens par leur titre mais par la façon dont ils traitent les autres.", "es": "Me mudé de Manila a LA hace dos años y trabajo como niñera para una familia encantadora en Santa Monica. Cuidar niños siempre fue algo natural para mí — soy la mayor de cinco hermanos, así que básicamente crecí haciendo esto. En mis días libres exploro la ciudad, voy a la playa, pruebo nuevos restaurantes filipinos por Eagle Rock o hago videollamadas con mi familia. Estoy ahorrando para estudiar educación infantil porque quiero convertir esto en una carrera de verdad. Me encanta cocinar adobo y pancit para mis amigos, cantar karaoke demasiado fuerte y ver el atardecer en Venice Beach. Busco a alguien amable, trabajador y familiar — alguien que no juzgue a las personas por su título laboral sino por cómo tratan a los demás."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/maria_santos_1.jpg'],
  country_code = 'PH',
  city_id = 'manila',
  city_name = 'Manila',
  current_country_code = 'US',
  current_city_id = 'los-angeles',
  current_city_name = 'Los Angeles',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000069';
