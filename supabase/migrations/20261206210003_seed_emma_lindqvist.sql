-- Seed profile: Emma Lindqvist — Stockholm, Sweden (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000082',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'emma.lindqvist.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000082',
  'a0000000-0000-0000-0000-000000000082',
  'emma.lindqvist.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000082', 'email', 'emma.lindqvist.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Emma Lindqvist',
  date_of_birth = '1997-04-15',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a marketing manager at a tech startup in Södermalm and I absolutely love the energy of building something from the ground up. I studied communications at Stockholm University and spent a semester abroad in Barcelona, which gave me a lifelong obsession with Spanish food and warm weather. Outside of work I''m either at my local CrossFit gym, binge-watching Nordic noir series, or dragging my friends to some new brunch place I found on Instagram. I''m a morning person who somehow always ends up staying out way too late on Fridays. I''m looking for someone easygoing and genuine — someone who can hold a real conversation, doesn''t mind a spontaneous weekend trip to Gotland, and preferably knows how to make a decent cup of coffee.',
  bio_translations = '{"en": "I work as a marketing manager at a tech startup in Södermalm and I absolutely love the energy of building something from the ground up. I studied communications at Stockholm University and spent a semester abroad in Barcelona, which gave me a lifelong obsession with Spanish food and warm weather. Outside of work I''m either at my local CrossFit gym, binge-watching Nordic noir series, or dragging my friends to some new brunch place I found on Instagram. I''m a morning person who somehow always ends up staying out way too late on Fridays. I''m looking for someone easygoing and genuine — someone who can hold a real conversation, doesn''t mind a spontaneous weekend trip to Gotland, and preferably knows how to make a decent cup of coffee.", "tr": "Södermalm''da bir teknoloji girişiminde pazarlama müdürü olarak çalışıyorum ve sıfırdan bir şey inşa etmenin enerjisini gerçekten çok seviyorum. Stockholm Üniversitesi''nde iletişim okudum ve bir dönem Barselona''da değişim öğrencisi oldum — bu bana ömür boyu sürecek bir İspanyol yemekleri ve sıcak hava takıntısı bıraktı. İş dışında ya mahallemizdeki CrossFit salonundayım, ya İskandinav polisiye dizileri izliyorum, ya da Instagram''da bulduğum yeni bir brunch mekanına arkadaşlarımı sürüklüyorum. Sabah insanıyım ama bir şekilde cuma geceleri hep çok geç saatlere kadar dışarıda kalıyorum. Rahat ve samimi birini arıyorum — düzgün bir sohbet edebilen, Gotland''a spontane bir hafta sonu gezisine hayır demeyen ve tercihen iyi bir kahve yapmayı bilen biri.", "de": "Ich arbeite als Marketingmanagerin bei einem Tech-Startup in Södermalm und liebe die Energie, etwas von Grund auf aufzubauen. Ich habe Kommunikation an der Stockholmer Universität studiert und ein Semester in Barcelona verbracht, was mir eine lebenslange Obsession für spanisches Essen und warmes Wetter beschert hat. Außerhalb der Arbeit bin ich entweder in meinem CrossFit-Studio, schaue Nordic-Noir-Serien am Stück, oder schleppe meine Freunde zu irgendeinem neuen Brunch-Laden, den ich auf Instagram gefunden habe. Ich bin ein Morgenmensch, der es freitags irgendwie immer schafft, viel zu lange wegzubleiben. Ich suche jemanden Entspanntes und Echtes — jemanden, der ein richtiges Gespräch führen kann, nichts gegen einen spontanen Wochenendtrip nach Gotland hat und vorzugsweise weiß, wie man einen anständigen Kaffee macht.", "fr": "Je travaille comme responsable marketing dans une startup tech à Södermalm et j''adore l''énergie de construire quelque chose à partir de zéro. J''ai étudié la communication à l''université de Stockholm et passé un semestre à Barcelone, ce qui m''a donné une obsession à vie pour la cuisine espagnole et le beau temps. En dehors du travail, je suis soit à ma salle de CrossFit, soit en train de binge-watcher des séries policières nordiques, soit en train de traîner mes amis dans un nouveau brunch que j''ai trouvé sur Instagram. Je suis du matin mais je finis toujours par rentrer beaucoup trop tard le vendredi soir. Je cherche quelqu''un de décontracté et sincère — quelqu''un qui sait tenir une vraie conversation, qui ne dit pas non à un weekend spontané à Gotland, et qui sait de préférence faire un bon café.", "es": "Trabajo como directora de marketing en una startup tecnológica en Södermalm y me encanta la energía de construir algo desde cero. Estudié comunicación en la Universidad de Estocolmo y pasé un semestre en Barcelona, lo que me dejó una obsesión de por vida con la comida española y el clima cálido. Fuera del trabajo estoy en mi gimnasio de CrossFit, viendo series nórdicas de suspense, o arrastrando a mis amigos a algún nuevo lugar de brunch que encontré en Instagram. Soy de mañanas pero de alguna manera siempre termino quedándome fuera demasiado tarde los viernes. Busco a alguien relajado y genuino — alguien que sepa mantener una conversación real, no le importe un viaje espontáneo de fin de semana a Gotland, y preferiblemente sepa hacer un buen café."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/emma_lindqvist_1.jpg'],
  country_code = 'SE',
  city_id = 'stockholm',
  city_name = 'Stockholm',
  current_country_code = 'SE',
  current_city_id = 'stockholm',
  current_city_name = 'Stockholm',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000082';
