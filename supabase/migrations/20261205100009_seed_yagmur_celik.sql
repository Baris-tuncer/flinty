-- Seed profile: Yağmur Çelik — Istanbul, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000057',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'yagmur.celik.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000057',
  'a0000000-0000-0000-0000-000000000057',
  'yagmur.celik.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000057', 'email', 'yagmur.celik.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Yağmur Çelik',
  date_of_birth = '2002-05-30',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Geçen sene üniversiteden mezun oldum, grafik tasarım okudum ama şu an kendime bir yön çizmeye çalışıyorum. Acelem yok, doğru işi bulmak benim için herhangi bir işte çalışmaktan daha önemli. Boş zamanlarımda İstanbul''un eski semtlerinde kaybolmayı, kahve içip insanları izlemeyi ve vintage kıyafet avlamayı seviyorum. Balat ve Kadıköy favorilerim — oralarda saatlerce dolaşabilirim. Müzik zevkim karışık, bir gün Radiohead dinlerim ertesi gün Türkçe pop. Samimi, kasmayan ve hayata biraz farklı açıdan bakan birini tanımak isterim.',
  bio_translations = '{"en": "I graduated from university last year — studied graphic design but right now I''m trying to figure out my direction. I''m in no rush, finding the right thing matters more to me than just having any job. In my free time I love getting lost in Istanbul''s old neighborhoods, drinking coffee and people-watching, and hunting for vintage clothes. Balat and Kadıköy are my favorites — I can wander around there for hours. My music taste is all over the place, one day Radiohead and the next day Turkish pop. I''d like to meet someone genuine, laid-back, and who sees life from a slightly different angle.", "tr": "Geçen sene üniversiteden mezun oldum, grafik tasarım okudum ama şu an kendime bir yön çizmeye çalışıyorum. Acelem yok, doğru işi bulmak benim için herhangi bir işte çalışmaktan daha önemli. Boş zamanlarımda İstanbul''un eski semtlerinde kaybolmayı, kahve içip insanları izlemeyi ve vintage kıyafet avlamayı seviyorum. Balat ve Kadıköy favorilerim — oralarda saatlerce dolaşabilirim. Müzik zevkim karışık, bir gün Radiohead dinlerim ertesi gün Türkçe pop. Samimi, kasmayan ve hayata biraz farklı açıdan bakan birini tanımak isterim.", "de": "Letztes Jahr habe ich mein Studium abgeschlossen — Grafikdesign studiert, aber gerade versuche ich, meine Richtung zu finden. Ich habe es nicht eilig, das Richtige zu finden ist mir wichtiger als einfach irgendeinen Job zu haben. In meiner Freizeit liebe ich es, mich in Istanbuls alten Vierteln zu verlieren, Kaffee zu trinken und Menschen zu beobachten, und nach Vintage-Kleidung zu stöbern. Balat und Kadıköy sind meine Favoriten — dort kann ich stundenlang herumschlendern. Mein Musikgeschmack ist bunt gemischt, an einem Tag Radiohead, am nächsten türkischer Pop. Ich möchte jemanden kennenlernen, der echt ist, entspannt und das Leben aus einem etwas anderen Blickwinkel sieht.", "fr": "J''ai obtenu mon diplôme l''année dernière — j''ai étudié le design graphique mais en ce moment j''essaie de trouver ma voie. Je ne suis pas pressée, trouver la bonne chose compte plus pour moi que d''avoir n''importe quel travail. Pendant mon temps libre, j''adore me perdre dans les vieux quartiers d''Istanbul, boire un café en observant les gens et chiner des vêtements vintage. Balat et Kadıköy sont mes favoris — je peux y flâner pendant des heures. Mes goûts musicaux sont éclectiques, un jour Radiohead et le lendemain de la pop turque. J''aimerais rencontrer quelqu''un de sincère, décontracté et qui voit la vie sous un angle un peu différent.", "es": "Me gradué de la universidad el año pasado — estudié diseño gráfico pero ahora mismo estoy tratando de encontrar mi camino. No tengo prisa, encontrar lo correcto importa más que tener cualquier trabajo. En mi tiempo libre me encanta perderme por los barrios antiguos de Estambul, tomar café observando a la gente y cazar ropa vintage. Balat y Kadıköy son mis favoritos — puedo pasear por ahí durante horas. Mi gusto musical es variado, un día Radiohead y al siguiente pop turco. Me gustaría conocer a alguien genuino, relajado y que vea la vida desde un ángulo un poco diferente."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/yagmur_celik_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'Istanbul',
  current_country_code = 'TR',
  current_city_id = 'istanbul',
  current_city_name = 'Istanbul',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000057';
