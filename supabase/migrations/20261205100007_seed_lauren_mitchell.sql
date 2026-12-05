-- Seed profile: Lauren Mitchell — Miami, USA (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000055',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'lauren.mitchell.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000055',
  'a0000000-0000-0000-0000-000000000055',
  'lauren.mitchell.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000055', 'email', 'lauren.mitchell.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Lauren Mitchell',
  date_of_birth = '1988-11-25',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Real estate agent based in Miami — I specialize in waterfront properties and I genuinely love what I do. There''s nothing like handing someone the keys to their dream home with an ocean view. When I''m not showing houses, you''ll find me on my paddleboard at sunrise, trying a new restaurant in Wynwood, or hosting game nights at my place that always go way too late. I moved here from Atlanta ten years ago and never looked back — the energy of this city just fits me. I''m direct, I laugh loud, and I''ll always tell you what I think. Looking for someone confident who can keep up with my pace but also knows how to slow down and enjoy a lazy Sunday.',
  bio_translations = '{"en": "Real estate agent based in Miami — I specialize in waterfront properties and I genuinely love what I do. There''s nothing like handing someone the keys to their dream home with an ocean view. When I''m not showing houses, you''ll find me on my paddleboard at sunrise, trying a new restaurant in Wynwood, or hosting game nights at my place that always go way too late. I moved here from Atlanta ten years ago and never looked back — the energy of this city just fits me. I''m direct, I laugh loud, and I''ll always tell you what I think. Looking for someone confident who can keep up with my pace but also knows how to slow down and enjoy a lazy Sunday.", "tr": "Miami''de emlakçıyım — sahil mülkleri konusunda uzmanım ve işimi gerçekten seviyorum. Okyanus manzaralı hayalindeki evin anahtarını birine vermek gibi bir his yok. Ev göstermediğim zamanlarda gün doğumunda paddleboard''dayım, Wynwood''da yeni bir restoran deniyorum ya da evimde her zaman çok geç biten oyun geceleri düzenliyorum. On yıl önce Atlanta''dan buraya taşındım ve hiç arkama bakmadım — bu şehrin enerjisi bana tam uyuyor. Doğrudanım, yüksek sesle gülerim ve her zaman ne düşündüğümü söylerim. Kendine güvenen, benim hızıma ayak uydurabilen ama aynı zamanda tembel bir Pazar gününün tadını çıkarmayı da bilen birini arıyorum.", "de": "Immobilienmaklerin in Miami — ich bin auf Waterfront-Immobilien spezialisiert und liebe meinen Job wirklich. Es gibt nichts Schöneres, als jemandem die Schlüssel zu seinem Traumhaus mit Meerblick zu überreichen. Wenn ich keine Häuser zeige, findet man mich bei Sonnenaufgang auf meinem Paddleboard, beim Ausprobieren neuer Restaurants in Wynwood oder beim Veranstalten von Spieleabenden, die immer viel zu spät enden. Vor zehn Jahren bin ich aus Atlanta hergezogen und habe nie zurückgeblickt — die Energie dieser Stadt passt einfach zu mir. Ich bin direkt, lache laut und sage immer, was ich denke. Ich suche jemanden Selbstbewussten, der mit meinem Tempo mithalten kann, aber auch weiß, wie man einen faulen Sonntag genießt.", "fr": "Agent immobilier à Miami — je suis spécialisée dans les propriétés en bord de mer et j''aime vraiment ce que je fais. Rien ne vaut le moment où l''on remet à quelqu''un les clés de sa maison de rêve avec vue sur l''océan. Quand je ne fais pas visiter des maisons, on me trouve sur mon paddleboard au lever du soleil, en train d''essayer un nouveau restaurant à Wynwood ou d''organiser des soirées jeux qui finissent toujours trop tard. J''ai quitté Atlanta il y a dix ans et je n''ai jamais regardé en arrière — l''énergie de cette ville me correspond parfaitement. Je suis directe, je ris fort et je dis toujours ce que je pense. Je cherche quelqu''un de confiant qui peut suivre mon rythme mais qui sait aussi ralentir et profiter d''un dimanche tranquille.", "es": "Agente inmobiliaria en Miami — me especializo en propiedades frente al mar y realmente amo lo que hago. No hay nada como entregarle a alguien las llaves de su casa soñada con vista al océano. Cuando no estoy mostrando casas, me encontrarás en mi paddleboard al amanecer, probando un nuevo restaurante en Wynwood u organizando noches de juegos que siempre terminan demasiado tarde. Me mudé desde Atlanta hace diez años y nunca miré atrás — la energía de esta ciudad simplemente me queda. Soy directa, me río fuerte y siempre digo lo que pienso. Busco a alguien seguro de sí mismo que pueda seguir mi ritmo pero que también sepa disfrutar de un domingo tranquilo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/lauren_mitchell_1.jpg'],
  country_code = 'US',
  city_id = 'miami',
  city_name = 'Miami',
  current_country_code = 'US',
  current_city_id = 'miami',
  current_city_name = 'Miami',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000055';
