-- Seed profile: Lena Hoffmann — Berlin, Germany (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000079',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'lena.hoffmann.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000079',
  'a0000000-0000-0000-0000-000000000079',
  'lena.hoffmann.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000079', 'email', 'lena.hoffmann.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Lena Hoffmann',
  date_of_birth = '1998-06-12',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Ich bin Grafikdesignerin in einer kleinen Agentur in Kreuzberg und liebe es, Markenidentitäten zu entwickeln, die wirklich zu den Menschen dahinter passen. Nach Feierabend findet man mich meistens in einem Café mit einem guten Buch oder auf dem Flohmarkt am Mauerpark, wo ich nach alten Schallplatten und Vintage-Schmuck stöbere. Ich koche unglaublich gerne — am liebsten italienisch, auch wenn es nie ganz so schmeckt wie in Rom. Meine Freunde sagen, ich hätte zu viele Pflanzen in der Wohnung, aber ich finde, man kann nie genug Grün um sich haben. Ich suche jemanden, mit dem man stundenlang reden kann, ohne dass es langweilig wird, und der Lust hat, die kleinen Dinge im Leben genauso zu genießen wie die großen.',
  bio_translations = '{"en": "I''m a graphic designer at a small agency in Kreuzberg and I love building brand identities that truly reflect the people behind them. After work you''ll usually find me in a café with a good book or at the Mauerpark flea market hunting for old vinyl records and vintage jewelry. I love cooking — mostly Italian, even though it never quite tastes like it does in Rome. My friends say I have too many plants in my apartment, but I think you can never have enough green around you. I''m looking for someone you can talk to for hours without it getting boring, someone who enjoys the little things in life just as much as the big ones.", "tr": "Kreuzberg''de küçük bir ajansta grafik tasarımcıyım ve arkasındaki insanları gerçekten yansıtan marka kimlikleri oluşturmayı seviyorum. İş çıkışı genelde bir kafede kitap okurken ya da Mauerpark bit pazarında eski plaklar ve vintage takılar ararken bulursunuz beni. Yemek yapmaya bayılıyorum — en çok İtalyan mutfağı, her ne kadar Roma''daki tadını hiç tutturamam da. Arkadaşlarım evimde çok fazla bitki olduğunu söylüyor ama bence etrafınızda ne kadar yeşillik olsa az. Saatlerce sıkılmadan sohbet edebileceğim, hayattaki küçük şeylerden de büyük şeylerden de aynı keyfi alabilen birini arıyorum.", "de": "Ich bin Grafikdesignerin in einer kleinen Agentur in Kreuzberg und liebe es, Markenidentitäten zu entwickeln, die wirklich zu den Menschen dahinter passen. Nach Feierabend findet man mich meistens in einem Café mit einem guten Buch oder auf dem Flohmarkt am Mauerpark, wo ich nach alten Schallplatten und Vintage-Schmuck stöbere. Ich koche unglaublich gerne — am liebsten italienisch, auch wenn es nie ganz so schmeckt wie in Rom. Meine Freunde sagen, ich hätte zu viele Pflanzen in der Wohnung, aber ich finde, man kann nie genug Grün um sich haben. Ich suche jemanden, mit dem man stundenlang reden kann, ohne dass es langweilig wird, und der Lust hat, die kleinen Dinge im Leben genauso zu genießen wie die großen.", "fr": "Je suis graphiste dans une petite agence à Kreuzberg et j''adore créer des identités de marque qui reflètent vraiment les gens qui se cachent derrière. Après le travail, on me trouve généralement dans un café avec un bon livre ou au marché aux puces de Mauerpark à la recherche de vieux vinyles et de bijoux vintage. J''adore cuisiner — surtout italien, même si ça n''a jamais tout à fait le goût de Rome. Mes amis disent que j''ai trop de plantes dans mon appartement, mais je trouve qu''on ne peut jamais avoir assez de verdure autour de soi. Je cherche quelqu''un avec qui on peut parler des heures sans s''ennuyer, quelqu''un qui apprécie les petites choses de la vie autant que les grandes.", "es": "Soy diseñadora gráfica en una pequeña agencia en Kreuzberg y me encanta crear identidades de marca que realmente reflejen a las personas detrás de ellas. Después del trabajo me encontrarás en un café con un buen libro o en el mercadillo de Mauerpark buscando vinilos antiguos y joyería vintage. Me encanta cocinar — sobre todo italiano, aunque nunca sabe del todo como en Roma. Mis amigos dicen que tengo demasiadas plantas en mi apartamento, pero yo creo que nunca se puede tener suficiente verde alrededor. Busco a alguien con quien puedas hablar durante horas sin aburrirte, alguien que disfrute las pequeñas cosas de la vida tanto como las grandes."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/lena_hoffmann_1.jpg'],
  country_code = 'DE',
  city_id = 'berlin',
  city_name = 'Berlin',
  current_country_code = 'DE',
  current_city_id = 'berlin',
  current_city_name = 'Berlin',
  interface_language = 'de',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000079';
