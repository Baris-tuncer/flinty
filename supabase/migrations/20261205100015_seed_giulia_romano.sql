-- Seed profile: Giulia Romano — Rome, Italy (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000063',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'giulia.romano.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000063',
  'a0000000-0000-0000-0000-000000000063',
  'giulia.romano.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000063', 'email', 'giulia.romano.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Giulia Romano',
  date_of_birth = '1992-03-27',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Sono un''architetta a Roma, specializzata nel restauro di edifici storici — ogni giorno lavoro con secoli di storia e non smette mai di emozionarmi. Ho studiato al Politecnico di Milano e poi sono tornata nella mia città perché Roma è Roma, non la puoi sostituire. Nel tempo libero mi perdo nei parchi della città, cucino per gli amici il sabato sera, e faccio lunghe passeggiate per Trastevere con un gelato in mano. Amo il cinema italiano d''autore, i mercatini di Porta Portese e le domeniche pigre con un buon libro. Cerco qualcuno con sostanza, che sappia ridere e che apprezzi le cose semplici — una cena fatta in casa vale più di mille ristoranti stellati.',
  bio_translations = '{"en": "I''m an architect in Rome, specializing in the restoration of historic buildings — every day I work with centuries of history and it never stops moving me. I studied at Politecnico di Milano and then came back to my city because Rome is Rome, you can''t replace it. In my free time I get lost in the city''s parks, cook for friends on Saturday nights, and take long walks through Trastevere with a gelato in hand. I love Italian auteur cinema, the Porta Portese flea market, and lazy Sundays with a good book. Looking for someone with substance, who knows how to laugh and appreciates the simple things — a home-cooked dinner is worth more than a thousand Michelin-starred restaurants.", "tr": "Roma''da mimarım, tarihi binaların restorasyonu konusunda uzmanım — her gün yüzyıllık tarihle çalışıyorum ve beni heyecanlandırmayı asla bırakmıyor. Milano Politeknik''te okudum sonra şehrime döndüm çünkü Roma Roma''dır, yerine başka bir şey koyamazsın. Boş zamanlarımda şehrin parklarında kayboluyorum, cumartesi akşamları arkadaşlarıma yemek yapıyorum ve elimde dondurmayla Trastevere''de uzun yürüyüşler yapıyorum. İtalyan sanat sinemasını, Porta Portese bit pazarını ve iyi bir kitapla tembel pazar günlerini seviyorum. Özü olan, gülmeyi bilen ve basit şeylerin kıymetini anlayan birini arıyorum — evde yapılmış bir akşam yemeği bin tane yıldızlı restorandan değerlidir.", "de": "Ich bin Architektin in Rom, spezialisiert auf die Restaurierung historischer Gebäude — jeden Tag arbeite ich mit Jahrhunderten von Geschichte und es hört nie auf, mich zu berühren. Ich habe am Politecnico di Milano studiert und bin dann in meine Stadt zurückgekehrt, weil Rom eben Rom ist, das kann man nicht ersetzen. In meiner Freizeit verliere ich mich in den Parks der Stadt, koche samstagsabends für Freunde und mache lange Spaziergänge durch Trastevere mit einem Gelato in der Hand. Ich liebe italienisches Autorenkino, den Flohmarkt von Porta Portese und faule Sonntage mit einem guten Buch. Ich suche jemanden mit Substanz, der lachen kann und die einfachen Dinge schätzt — ein selbstgekochtes Abendessen ist mehr wert als tausend Sternerestaurants.", "fr": "Je suis architecte à Rome, spécialisée dans la restauration de bâtiments historiques — chaque jour je travaille avec des siècles d''histoire et ça ne cesse jamais de m''émouvoir. J''ai étudié au Politecnico di Milano puis je suis revenue dans ma ville parce que Rome c''est Rome, on ne peut pas la remplacer. Dans mon temps libre, je me perds dans les parcs de la ville, je cuisine pour mes amis le samedi soir et je fais de longues promenades dans le Trastevere avec un gelato à la main. J''adore le cinéma d''auteur italien, le marché aux puces de Porta Portese et les dimanches paresseux avec un bon livre. Je cherche quelqu''un qui a de la substance, qui sait rire et qui apprécie les choses simples — un dîner fait maison vaut plus que mille restaurants étoilés.", "es": "Soy arquitecta en Roma, especializada en la restauración de edificios históricos — cada día trabajo con siglos de historia y nunca deja de emocionarme. Estudié en el Politecnico di Milano y luego volví a mi ciudad porque Roma es Roma, no se puede sustituir. En mi tiempo libre me pierdo por los parques de la ciudad, cocino para los amigos los sábados por la noche y doy largos paseos por Trastevere con un gelato en la mano. Me encanta el cine italiano de autor, el mercadillo de Porta Portese y los domingos perezosos con un buen libro. Busco a alguien con sustancia, que sepa reír y que aprecie las cosas sencillas — una cena casera vale más que mil restaurantes con estrella."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/giulia_romano_1.jpg'],
  country_code = 'IT',
  city_id = 'rome',
  city_name = 'Rome',
  current_country_code = 'IT',
  current_city_id = 'rome',
  current_city_name = 'Rome',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000063';
