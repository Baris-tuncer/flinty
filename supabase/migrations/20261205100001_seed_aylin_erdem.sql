-- Seed profile: Aylin Erdem — Amsterdam, Netherlands / from Istanbul (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000049',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'aylin.erdem.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000049',
  'a0000000-0000-0000-0000-000000000049',
  'aylin.erdem.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000049', 'email', 'aylin.erdem.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Aylin Erdem',
  date_of_birth = '1991-04-12',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Amsterdam''da yaşayan bir iç mimarım. Hollanda''ya beş yıl önce bir proje için gelmiştim, kanalların ve bisikletlerin büyüsüne kapılıp kaldım. Evleri sadece güzel değil, yaşanabilir mekanlara dönüştürmeyi seviyorum — her detayın bir hikayesi olmalı. Boş zamanlarımda çiçek pazarlarında kayboluyorum, küçük kafelerde saatlerce oturup insanları izliyorum ya da Vondelpark''ta uzun yürüyüşler yapıyorum. Türk kahvesi yapma konusunda Amsterdam''ın en iyisiyim diye iddia ediyorum. Hayata merakla bakan, sıcak ve samimi birini tanımak istiyorum — dış görünüşten çok iç dünyası zengin olan birini.',
  bio_translations = '{"en": "I''m an interior designer living in Amsterdam. I came to the Netherlands five years ago for a project and fell under the spell of the canals and bicycles. I love transforming homes into spaces that aren''t just beautiful, but livable — every detail should tell a story. In my free time I get lost in flower markets, spend hours people-watching in small cafés, or take long walks in Vondelpark. I claim to make the best Turkish coffee in all of Amsterdam. I''d like to meet someone who looks at life with curiosity, warm and genuine — someone whose inner world is richer than their appearance.", "tr": "Amsterdam''da yaşayan bir iç mimarım. Hollanda''ya beş yıl önce bir proje için gelmiştim, kanalların ve bisikletlerin büyüsüne kapılıp kaldım. Evleri sadece güzel değil, yaşanabilir mekanlara dönüştürmeyi seviyorum — her detayın bir hikayesi olmalı. Boş zamanlarımda çiçek pazarlarında kayboluyorum, küçük kafelerde saatlerce oturup insanları izliyorum ya da Vondelpark''ta uzun yürüyüşler yapıyorum. Türk kahvesi yapma konusunda Amsterdam''ın en iyisiyim diye iddia ediyorum. Hayata merakla bakan, sıcak ve samimi birini tanımak istiyorum — dış görünüşten çok iç dünyası zengin olan birini.", "de": "Ich bin Innenarchitektin und lebe in Amsterdam. Ich kam vor fünf Jahren für ein Projekt in die Niederlande und verfiel dem Zauber der Grachten und Fahrräder. Ich liebe es, Häuser in Räume zu verwandeln, die nicht nur schön, sondern auch bewohnbar sind — jedes Detail sollte eine Geschichte erzählen. In meiner Freizeit verliere ich mich auf Blumenmärkten, sitze stundenlang in kleinen Cafés und beobachte Menschen oder mache lange Spaziergänge im Vondelpark. Ich behaupte, den besten türkischen Kaffee in ganz Amsterdam zu machen. Ich möchte jemanden kennenlernen, der neugierig auf das Leben blickt, warmherzig und aufrichtig ist — jemanden, dessen innere Welt reicher ist als sein Äußeres.", "fr": "Je suis architecte d''intérieur à Amsterdam. Je suis venue aux Pays-Bas il y a cinq ans pour un projet et je suis tombée sous le charme des canaux et des vélos. J''adore transformer des maisons en espaces non seulement beaux, mais vivables — chaque détail doit raconter une histoire. Pendant mon temps libre, je me perds dans les marchés aux fleurs, je passe des heures dans de petits cafés à observer les gens ou je fais de longues promenades dans le Vondelpark. Je prétends faire le meilleur café turc de tout Amsterdam. J''aimerais rencontrer quelqu''un qui regarde la vie avec curiosité, chaleureux et sincère — quelqu''un dont le monde intérieur est plus riche que son apparence.", "es": "Soy diseñadora de interiores y vivo en Ámsterdam. Vine a los Países Bajos hace cinco años para un proyecto y caí bajo el hechizo de los canales y las bicicletas. Me encanta transformar casas en espacios que no solo son bonitos, sino habitables — cada detalle debe contar una historia. En mi tiempo libre me pierdo en los mercados de flores, paso horas en pequeños cafés observando a la gente o doy largos paseos por el Vondelpark. Afirmo que hago el mejor café turco de todo Ámsterdam. Me gustaría conocer a alguien que mire la vida con curiosidad, cálido y genuino — alguien cuyo mundo interior sea más rico que su apariencia."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/aylin_erdem_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'Istanbul',
  current_country_code = 'NL',
  current_city_id = 'amsterdam',
  current_city_name = 'Amsterdam',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000049';
