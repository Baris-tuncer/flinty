-- Seed profile: Betül Şen — München, Germany (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000044',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'betul.sen.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000044',
  'a0000000-0000-0000-0000-000000000044',
  'betul.sen.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000044', 'email', 'betul.sen.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Betül Şen',
  date_of_birth = '2000-07-19',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Münih''te moda tasarımı okudum ve şimdi kendi markamı kurmanın hayalini kuruyorum. Tarzımı oluştururken hem geleneklerime hem de modern çizgilere sadık kalıyorum. Güçlü bir kadın olmak demek, kendin olma cesaretini göstermek demek bence. Hafta sonları vintage pazarlarda kaybolmayı, akşamları da güzel bir restoranda yeni lezzetler keşfetmeyi seviyorum. Hayatında hem derinlik hem de estetik arayan, saygılı ve kendinden emin birini tanışmak istiyorum.',
  bio_translations = '{"en": "I studied fashion design in Munich and now I dream of launching my own brand. When building my style, I stay true to both my traditions and modern lines. Being a strong woman means having the courage to be yourself, I think. On weekends I love getting lost in vintage markets, and in the evenings discovering new flavors at a nice restaurant. I want to meet someone respectful and confident who seeks both depth and aesthetics in life.", "tr": "Münih''te moda tasarımı okudum ve şimdi kendi markamı kurmanın hayalini kuruyorum. Tarzımı oluştururken hem geleneklerime hem de modern çizgilere sadık kalıyorum. Güçlü bir kadın olmak demek, kendin olma cesaretini göstermek demek bence. Hafta sonları vintage pazarlarda kaybolmayı, akşamları da güzel bir restoranda yeni lezzetler keşfetmeyi seviyorum. Hayatında hem derinlik hem de estetik arayan, saygılı ve kendinden emin birini tanışmak istiyorum.", "de": "Ich habe Modedesign in München studiert und träume davon, meine eigene Marke zu gründen. Bei meinem Stil bleibe ich sowohl meinen Traditionen als auch modernen Linien treu. Eine starke Frau zu sein bedeutet für mich, den Mut zu haben, man selbst zu sein. Am Wochenende verliere ich mich gerne auf Vintage-Märkten und abends entdecke ich neue Geschmäcker in schönen Restaurants. Ich möchte jemanden kennenlernen, der respektvoll und selbstbewusst ist und sowohl Tiefe als auch Ästhetik im Leben sucht.", "fr": "J''ai étudié le design de mode à Munich et je rêve maintenant de lancer ma propre marque. Dans mon style, je reste fidèle à mes traditions et aux lignes modernes. Être une femme forte, c''est avoir le courage d''être soi-même. Le week-end, j''aime me perdre dans les marchés vintage et le soir découvrir de nouvelles saveurs au restaurant. Je cherche quelqu''un de respectueux et confiant qui recherche profondeur et esthétique dans la vie.", "es": "Estudié diseño de moda en Múnich y ahora sueño con lanzar mi propia marca. Al crear mi estilo, me mantengo fiel tanto a mis tradiciones como a las líneas modernas. Ser una mujer fuerte es tener el coraje de ser una misma. Los fines de semana me encanta perderme en mercados vintage y por las noches descubrir nuevos sabores en buenos restaurantes. Quiero conocer a alguien respetuoso y seguro que busque profundidad y estética en la vida."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/betul_sen_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'Istanbul',
  current_country_code = 'DE',
  current_city_id = 'munich',
  current_city_name = 'München',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000044';
