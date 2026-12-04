-- Seed profile: Defne Çelik — Crossdresser (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000042',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'defne.celik.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000042',
  'a0000000-0000-0000-0000-000000000042',
  'defne.celik.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000042', 'email', 'defne.celik.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Defne Çelik',
  date_of_birth = '1996-11-05',
  gender = 'crossdresser',
  orientation = 'bisexual',
  bio = 'Müzik prodüktörü. Gündüz stüdyoda beat yapıyorum, akşam gardırobumun renkli tarafına geçiyorum. Kendimi ifade etmenin en güzel yolu kıyafetlerden geçiyor benim için. Önyargısız, açık fikirli insanlarla tanışmak istiyorum.',
  bio_translations = '{"en": "Music producer. By day I make beats in the studio, by evening I switch to the colorful side of my wardrobe. For me, the best way to express myself is through fashion. I want to meet open-minded people without prejudice.", "tr": "Müzik prodüktörü. Gündüz stüdyoda beat yapıyorum, akşam gardırobumun renkli tarafına geçiyorum. Kendimi ifade etmenin en güzel yolu kıyafetlerden geçiyor benim için. Önyargısız, açık fikirli insanlarla tanışmak istiyorum.", "de": "Musikproduzent. Tagsüber mache ich Beats im Studio, abends wechsle ich zur bunten Seite meines Kleiderschranks. Für mich ist Mode der schönste Weg, mich auszudrücken. Ich möchte offene Menschen ohne Vorurteile kennenlernen.", "fr": "Producteur de musique. Le jour je fais des beats en studio, le soir je passe au côté coloré de ma garde-robe. Pour moi, la mode est la plus belle façon de m''exprimer. Je veux rencontrer des gens ouverts d''esprit.", "es": "Productor musical. De día hago beats en el estudio, por la noche paso al lado colorido de mi armario. Para mí, la mejor forma de expresarme es a través de la moda. Quiero conocer gente abierta y sin prejuicios."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/defne_celik_1.jpg'],
  country_code = 'TR',
  city_id = 'ankara',
  city_name = 'Ankara',
  current_country_code = 'TR',
  current_city_id = 'ankara',
  current_city_name = 'Ankara',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000042';
