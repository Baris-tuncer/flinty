-- Seed profile: Thomas Berg — Oslo, Norway (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000052',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'thomas.berg.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000052',
  'a0000000-0000-0000-0000-000000000052',
  'thomas.berg.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000052', 'email', 'thomas.berg.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Thomas Berg',
  date_of_birth = '1978-03-22',
  gender = 'man',
  orientation = 'straight',
  bio = 'I work as a project director in offshore energy — spent the first half of my career on rigs in the North Sea and the second half managing operations from Oslo. The ocean taught me patience, and the boardroom taught me diplomacy. When I''m not buried in project timelines, I''m out hiking in Nordmarka, skiing in the winter, or grilling on my cabin terrace in Hvaler. I''m a decent cook, an enthusiastic but average guitarist, and I make a mean salmon gravlaks. Divorced, two kids who are my world. Looking for someone genuine, someone who values a real conversation over small talk and doesn''t need to be entertained every minute. Life is better shared with the right person.',
  bio_translations = '{"en": "I work as a project director in offshore energy — spent the first half of my career on rigs in the North Sea and the second half managing operations from Oslo. The ocean taught me patience, and the boardroom taught me diplomacy. When I''m not buried in project timelines, I''m out hiking in Nordmarka, skiing in the winter, or grilling on my cabin terrace in Hvaler. I''m a decent cook, an enthusiastic but average guitarist, and I make a mean salmon gravlaks. Divorced, two kids who are my world. Looking for someone genuine, someone who values a real conversation over small talk and doesn''t need to be entertained every minute. Life is better shared with the right person.", "tr": "Offshore enerji sektöründe proje direktörü olarak çalışıyorum — kariyerimin ilk yarısını Kuzey Denizi''ndeki platformlarda, ikinci yarısını Oslo''dan operasyon yöneterek geçirdim. Okyanus bana sabrı, yönetim kurulu odası ise diplomasiyi öğretti. Proje takvimlerine gömülü olmadığım zamanlarda Nordmarka''da yürüyüş yapıyorum, kışın kayak, yazın Hvaler''deki kulübemin terasında mangal. İyi bir aşçıyım, hevesli ama ortalama bir gitaristim ve mükemmel bir somon gravlaks yapıyorum. Boşandım, iki çocuğum var ve onlar benim dünyam. Samimi birini arıyorum — havadan sudan sohbet yerine gerçek bir konuşmaya değer veren ve her dakika eğlendirilmeye ihtiyaç duymayan birini. Hayat doğru insanla paylaşılınca daha güzel.", "de": "Ich arbeite als Projektdirektor in der Offshore-Energie — die erste Hälfte meiner Karriere habe ich auf Bohrinseln in der Nordsee verbracht, die zweite Hälfte mit dem Management von Operationen aus Oslo. Das Meer hat mir Geduld beigebracht, der Konferenzraum Diplomatie. Wenn ich nicht in Projektzeitplänen vergraben bin, wandere ich in Nordmarka, fahre im Winter Ski oder grille auf meiner Hüttenterrasse in Hvaler. Ich bin ein passabler Koch, ein begeisterter aber durchschnittlicher Gitarrist, und mein Lachs-Gravlaks ist legendär. Geschieden, zwei Kinder, die meine Welt sind. Ich suche jemanden Echten, der echte Gespräche über Smalltalk stellt und nicht jede Minute unterhalten werden muss. Das Leben ist besser, wenn man es mit dem richtigen Menschen teilt.", "fr": "Je suis directeur de projet dans l''énergie offshore — j''ai passé la première moitié de ma carrière sur des plateformes en mer du Nord et la seconde à gérer les opérations depuis Oslo. L''océan m''a appris la patience, et la salle de réunion la diplomatie. Quand je ne suis pas plongé dans les plannings, je randonne à Nordmarka, je skie en hiver ou je fais des grillades sur la terrasse de mon chalet à Hvaler. Je suis un cuisinier correct, un guitariste enthousiaste mais moyen, et mon gravlaks de saumon est redoutable. Divorcé, deux enfants qui sont mon monde. Je cherche quelqu''un d''authentique, qui préfère une vraie conversation au bavardage et qui n''a pas besoin d''être diverti chaque minute. La vie est meilleure partagée avec la bonne personne.", "es": "Trabajo como director de proyectos en energía offshore — pasé la primera mitad de mi carrera en plataformas del Mar del Norte y la segunda gestionando operaciones desde Oslo. El océano me enseñó paciencia y la sala de juntas me enseñó diplomacia. Cuando no estoy enterrado en cronogramas, estoy haciendo senderismo en Nordmarka, esquiando en invierno o asando en la terraza de mi cabaña en Hvaler. Soy un cocinero decente, un guitarrista entusiasta pero mediocre, y hago un gravlaks de salmón increíble. Divorciado, dos hijos que son mi mundo. Busco a alguien genuino, que valore una conversación real por encima de la charla superficial y que no necesite entretenimiento cada minuto. La vida es mejor cuando se comparte con la persona adecuada."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/thomas_berg_1.jpg'],
  country_code = 'NO',
  city_id = 'oslo',
  city_name = 'Oslo',
  current_country_code = 'NO',
  current_city_id = 'oslo',
  current_city_name = 'Oslo',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000052';
