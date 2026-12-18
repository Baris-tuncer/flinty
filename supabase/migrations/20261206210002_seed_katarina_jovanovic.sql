-- Seed profile: Katarina Jovanović — Belgrade, Serbia (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000081',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'katarina.jovanovic.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000081',
  'a0000000-0000-0000-0000-000000000081',
  'katarina.jovanovic.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000081', 'email', 'katarina.jovanovic.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Katarina Jovanović',
  date_of_birth = '1988-09-05',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I''ve been working in real estate in Belgrade for over ten years now and I genuinely love what I do — there''s something incredibly satisfying about helping people find the right place to call home. I grew up in Novi Sad but moved to Belgrade for university and never left. When I''m not showing apartments or negotiating deals, I''m usually at a wine bar in Dorćol with friends or trying to keep up with my Pilates routine, which I''m honestly not great at but I enjoy anyway. I have a weakness for good perfume, old black-and-white movies, and weekend road trips to the Serbian countryside. I''m at a point in my life where I know exactly what I want — someone confident, honest, and kind, who doesn''t play games and appreciates a woman who has her life together.',
  bio_translations = '{"en": "I''ve been working in real estate in Belgrade for over ten years now and I genuinely love what I do — there''s something incredibly satisfying about helping people find the right place to call home. I grew up in Novi Sad but moved to Belgrade for university and never left. When I''m not showing apartments or negotiating deals, I''m usually at a wine bar in Dorćol with friends or trying to keep up with my Pilates routine, which I''m honestly not great at but I enjoy anyway. I have a weakness for good perfume, old black-and-white movies, and weekend road trips to the Serbian countryside. I''m at a point in my life where I know exactly what I want — someone confident, honest, and kind, who doesn''t play games and appreciates a woman who has her life together.", "tr": "On yılı aşkın süredir Belgrad''da emlak sektöründe çalışıyorum ve yaptığım işi gerçekten seviyorum — insanların ev diyebilecekleri doğru yeri bulmalarına yardımcı olmak inanılmaz tatmin edici bir şey. Novi Sad''da büyüdüm ama üniversite için Belgrad''a taşındım ve bir daha ayrılmadım. Daire göstermediğim ya da anlaşma yapmadığım zamanlarda genelde Dorćol''da arkadaşlarımla bir şarap barda oluyorum ya da aslında pek iyi olmadığım ama yine de keyif aldığım pilates rutinime ayak uydurmaya çalışıyorum. Güzel parfümlere, eski siyah-beyaz filmlere ve hafta sonu Sırbistan kırsalına yapılan yol gezilerine karşı zaafım var. Hayatımda tam olarak ne istediğimi bildiğim bir noktadayım — özgüvenli, dürüst ve nazik, oyun oynamayan ve hayatını düzene koymuş bir kadını takdir eden birini arıyorum.", "de": "Ich arbeite seit über zehn Jahren in der Immobilienbranche in Belgrad und liebe meinen Job wirklich — es ist unglaublich befriedigend, Menschen dabei zu helfen, den richtigen Ort zu finden, den sie Zuhause nennen können. Aufgewachsen bin ich in Novi Sad, aber für die Universität nach Belgrad gezogen und nie wieder weggegangen. Wenn ich nicht gerade Wohnungen zeige oder Deals verhandle, bin ich meistens in einer Weinbar in Dorćol mit Freunden oder versuche, mit meiner Pilates-Routine mitzuhalten, worin ich ehrlich gesagt nicht besonders gut bin, aber trotzdem Spaß daran habe. Ich habe eine Schwäche für gutes Parfum, alte Schwarz-Weiß-Filme und Wochenend-Roadtrips durch die serbische Landschaft. Ich bin an einem Punkt in meinem Leben, an dem ich genau weiß, was ich will — jemanden Selbstbewusstes, Ehrliches und Freundliches, der keine Spielchen spielt und eine Frau zu schätzen weiß, die ihr Leben im Griff hat.", "fr": "Je travaille dans l''immobilier à Belgrade depuis plus de dix ans et j''adore vraiment ce que je fais — il y a quelque chose d''incroyablement satisfaisant à aider les gens à trouver l''endroit qu''ils pourront appeler chez eux. J''ai grandi à Novi Sad mais j''ai déménagé à Belgrade pour l''université et je n''en suis jamais repartie. Quand je ne fais pas visiter des appartements ou ne négocie pas des contrats, je suis généralement dans un bar à vin à Dorćol avec des amis ou j''essaie de suivre ma routine Pilates, dans laquelle je ne suis honnêtement pas très douée mais que j''apprécie quand même. J''ai un faible pour les bons parfums, les vieux films en noir et blanc et les road trips du week-end dans la campagne serbe. J''en suis à un point de ma vie où je sais exactement ce que je veux — quelqu''un de confiant, honnête et gentil, qui ne joue pas de jeux et qui apprécie une femme qui a sa vie en main.", "es": "Llevo más de diez años trabajando en el sector inmobiliario en Belgrado y realmente amo lo que hago — hay algo increíblemente satisfactorio en ayudar a las personas a encontrar el lugar adecuado para llamar hogar. Crecí en Novi Sad pero me mudé a Belgrado para la universidad y nunca me fui. Cuando no estoy mostrando apartamentos o negociando acuerdos, generalmente estoy en un bar de vinos en Dorćol con amigos o intentando mantener mi rutina de Pilates, en la que honestamente no soy muy buena pero disfruto de todos modos. Tengo debilidad por los buenos perfumes, las películas antiguas en blanco y negro y los viajes por carretera de fin de semana por el campo serbio. Estoy en un punto de mi vida donde sé exactamente lo que quiero — alguien seguro, honesto y amable, que no juegue juegos y aprecie a una mujer que tiene su vida en orden."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/katarina_jovanovic_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000081';
