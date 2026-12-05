-- Seed profile: Rajesh Nair — London, UK / from Bangalore, India (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000072',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'rajesh.nair.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000072',
  'a0000000-0000-0000-0000-000000000072',
  'rajesh.nair.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000072', 'email', 'rajesh.nair.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Rajesh Nair',
  date_of_birth = '1993-09-25',
  gender = 'man',
  orientation = 'straight',
  bio = 'I work as a software engineer at a fintech company in London — I moved here from Bangalore about three years ago and it still feels a bit surreal sometimes. I studied computer science back home and worked at a couple of startups before making the jump to the UK. My days are mostly spent writing code, reviewing pull requests, and drinking too much coffee, but outside of work I''m a completely different person. I love exploring London''s food scene, especially the South Indian places in Tooting that remind me of home. I go for runs along the Thames on weekends, play cricket with a local club in the summer, and I''ve recently started cooking more — my dal is getting pretty good if I say so myself. I''m looking for someone warm and genuine who enjoys deep conversations, doesn''t mind my terrible jokes, and is up for trying a new restaurant every weekend.',
  bio_translations = '{"en": "I work as a software engineer at a fintech company in London — I moved here from Bangalore about three years ago and it still feels a bit surreal sometimes. I studied computer science back home and worked at a couple of startups before making the jump to the UK. My days are mostly spent writing code, reviewing pull requests, and drinking too much coffee, but outside of work I''m a completely different person. I love exploring London''s food scene, especially the South Indian places in Tooting that remind me of home. I go for runs along the Thames on weekends, play cricket with a local club in the summer, and I''ve recently started cooking more — my dal is getting pretty good if I say so myself. I''m looking for someone warm and genuine who enjoys deep conversations, doesn''t mind my terrible jokes, and is up for trying a new restaurant every weekend.", "tr": "Londra''da bir fintek şirketinde yazılım mühendisi olarak çalışıyorum — yaklaşık üç yıl önce Bangalore''dan buraya taşındım ve bazen hâlâ biraz gerçek dışı hissettiriyor. Memlekette bilgisayar bilimleri okudum ve İngiltere''ye geçmeden önce birkaç startup''ta çalıştım. Günlerimin çoğu kod yazarak, pull request''leri inceleyerek ve çok fazla kahve içerek geçiyor ama iş dışında bambaşka biriyim. Londra''nın yemek sahnesini keşfetmeyi seviyorum, özellikle Tooting''deki bana evi hatırlatan Güney Hint mekanlarını. Hafta sonları Thames boyunca koşuya çıkıyorum, yazın yerel bir kulüpte kriket oynuyorum ve son zamanlarda daha çok yemek yapmaya başladım — dal''ım kendim söylersem oldukça iyi oluyor. Sıcak ve samimi, derin sohbetlerden keyif alan, berbat esprilerime aldırmayan ve her hafta sonu yeni bir restoran denemeye hazır birini arıyorum.", "de": "Ich arbeite als Softwareentwickler bei einem Fintech-Unternehmen in London — ich bin vor etwa drei Jahren aus Bangalore hierher gezogen und es fühlt sich manchmal immer noch etwas surreal an. Zu Hause habe ich Informatik studiert und bei ein paar Startups gearbeitet, bevor ich den Sprung nach Großbritannien gewagt habe. Meine Tage bestehen hauptsächlich aus Code schreiben, Pull Requests reviewen und viel zu viel Kaffee trinken, aber außerhalb der Arbeit bin ich ein völlig anderer Mensch. Ich liebe es, Londons Food-Szene zu erkunden, besonders die südindischen Restaurants in Tooting, die mich an zu Hause erinnern. Am Wochenende laufe ich an der Themse entlang, spiele im Sommer Cricket in einem lokalen Verein und habe kürzlich angefangen, mehr zu kochen — mein Dal wird ziemlich gut, wenn ich das so sagen darf. Ich suche jemanden Warmherziges und Authentisches, der tiefe Gespräche genießt, meine schlechten Witze erträgt und Lust hat, jedes Wochenende ein neues Restaurant auszuprobieren.", "fr": "Je travaille comme ingénieur logiciel dans une entreprise fintech à Londres — j''ai déménagé de Bangalore il y a environ trois ans et ça me semble encore un peu surréaliste parfois. J''ai étudié l''informatique chez moi et j''ai travaillé dans quelques startups avant de faire le saut vers le Royaume-Uni. Mes journées se passent surtout à écrire du code, reviewer des pull requests et boire trop de café, mais en dehors du travail je suis une personne complètement différente. J''adore explorer la scène culinaire de Londres, surtout les restaurants sud-indiens à Tooting qui me rappellent la maison. Je cours le long de la Tamise le week-end, je joue au cricket avec un club local en été, et j''ai récemment commencé à cuisiner davantage — mon dal devient plutôt bon si je puis me permettre. Je cherche quelqu''un de chaleureux et sincère qui apprécie les conversations profondes, supporte mes blagues nulles et est partant pour essayer un nouveau restaurant chaque week-end.", "es": "Trabajo como ingeniero de software en una empresa fintech en Londres — me mudé desde Bangalore hace unos tres años y a veces todavía se siente un poco surrealista. Estudié informática en casa y trabajé en un par de startups antes de dar el salto al Reino Unido. Mis días los paso mayormente escribiendo código, revisando pull requests y tomando demasiado café, pero fuera del trabajo soy una persona completamente diferente. Me encanta explorar la escena gastronómica de Londres, especialmente los lugares de comida del sur de India en Tooting que me recuerdan a casa. Los fines de semana corro a lo largo del Támesis, juego cricket con un club local en verano, y recientemente empecé a cocinar más — mi dal está quedando bastante bien si me permiten decirlo. Busco a alguien cálido y genuino que disfrute de conversaciones profundas, tolere mis chistes terribles y esté dispuesto a probar un restaurante nuevo cada fin de semana."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/rajesh_nair_1.jpg'],
  country_code = 'IN',
  city_id = 'bangalore',
  city_name = 'Bangalore',
  current_country_code = 'GB',
  current_city_id = 'london',
  current_city_name = 'London',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000072';
