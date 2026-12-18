-- Seed profile: Nazanin Rahimi — Dubai, UAE (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000080',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'nazanin.rahimi.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000080',
  'a0000000-0000-0000-0000-000000000080',
  'nazanin.rahimi.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000080', 'email', 'nazanin.rahimi.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Nazanin Rahimi',
  date_of_birth = '1999-03-21',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I''m a clinical dietitian working at a wellness center in Dubai Marina. I moved here from Tehran about three years ago and completely fell in love with how multicultural this city is — every day I meet people from a different corner of the world. Outside of work I''m usually at the gym or experimenting with new healthy recipes in my kitchen; my açaí bowls have become pretty famous among my friends. I love hiking and whenever I get the chance I explore the mountains in Ras Al Khaimah or take a weekend trip to Oman. I''m a huge bookworm too — I always have at least two books going at the same time, usually one in Farsi and one in English. I''m looking for someone genuine who takes care of themselves, has a good sense of humor, and doesn''t take life too seriously.',
  bio_translations = '{"en": "I''m a clinical dietitian working at a wellness center in Dubai Marina. I moved here from Tehran about three years ago and completely fell in love with how multicultural this city is — every day I meet people from a different corner of the world. Outside of work I''m usually at the gym or experimenting with new healthy recipes in my kitchen; my açaí bowls have become pretty famous among my friends. I love hiking and whenever I get the chance I explore the mountains in Ras Al Khaimah or take a weekend trip to Oman. I''m a huge bookworm too — I always have at least two books going at the same time, usually one in Farsi and one in English. I''m looking for someone genuine who takes care of themselves, has a good sense of humor, and doesn''t take life too seriously.", "tr": "Dubai Marina''da bir sağlık merkezinde klinik diyetisyen olarak çalışıyorum. Yaklaşık üç yıl önce Tahran''dan buraya taşındım ve bu şehrin çok kültürlü yapısına tamamen âşık oldum — her gün dünyanın farklı bir köşesinden insanlarla tanışıyorum. İş dışında genelde spordayım ya da mutfakta yeni sağlıklı tarifler deniyorum; açai kaselerim arkadaşlarım arasında epeyce ünlü oldu. Doğa yürüyüşüne bayılıyorum, fırsat buldukça Ras Al Khaimah''taki dağları keşfediyorum ya da hafta sonu Umman''a kısa bir gezi yapıyorum. Aynı zamanda kitap kurtsuyum — her zaman aynı anda en az iki kitap okurum, genelde biri Farsça biri İngilizce. Kendine bakan, espri anlayışı olan ve hayatı fazla ciddiye almayan samimi birini arıyorum.", "de": "Ich bin klinische Ernährungsberaterin in einem Wellnesscenter in Dubai Marina. Vor etwa drei Jahren bin ich aus Teheran hierher gezogen und habe mich total in die multikulturelle Atmosphäre dieser Stadt verliebt — jeden Tag treffe ich Menschen aus einem anderen Teil der Welt. Außerhalb der Arbeit bin ich meistens im Fitnessstudio oder experimentiere in meiner Küche mit neuen gesunden Rezepten; meine Açaí-Bowls sind unter meinen Freunden ziemlich berühmt geworden. Ich liebe Wandern und wann immer ich die Gelegenheit habe, erkunde ich die Berge in Ras Al Khaimah oder mache einen Wochenendausflug in den Oman. Ich bin auch eine riesige Leseratte — ich lese immer mindestens zwei Bücher gleichzeitig, meistens eins auf Farsi und eins auf Englisch. Ich suche jemanden Aufrichtiges, der auf sich achtet, Humor hat und das Leben nicht zu ernst nimmt.", "fr": "Je suis diététicienne clinique dans un centre de bien-être à Dubai Marina. J''ai déménagé de Téhéran il y a environ trois ans et je suis complètement tombée amoureuse du côté multiculturel de cette ville — chaque jour je rencontre des gens d''un coin différent du monde. En dehors du travail, je suis généralement à la salle de sport ou en train d''expérimenter de nouvelles recettes saines dans ma cuisine ; mes açaí bowls sont devenus assez célèbres parmi mes amis. J''adore la randonnée et dès que j''en ai l''occasion j''explore les montagnes de Ras Al Khaimah ou je fais un weekend à Oman. Je suis aussi une grande dévoreuse de livres — j''ai toujours au moins deux livres en cours en même temps, généralement un en farsi et un en anglais. Je cherche quelqu''un de sincère qui prend soin de soi, qui a le sens de l''humour et qui ne prend pas la vie trop au sérieux.", "es": "Soy dietista clínica en un centro de bienestar en Dubai Marina. Me mudé desde Teherán hace unos tres años y me enamoré por completo de lo multicultural que es esta ciudad — cada día conozco a personas de un rincón diferente del mundo. Fuera del trabajo generalmente estoy en el gimnasio o experimentando con nuevas recetas saludables en mi cocina; mis açaí bowls se han hecho bastante famosos entre mis amigos. Me encanta el senderismo y siempre que tengo la oportunidad exploro las montañas de Ras Al Khaimah o hago una escapada de fin de semana a Omán. También soy una gran lectora — siempre tengo al menos dos libros a la vez, normalmente uno en farsi y otro en inglés. Busco a alguien genuino que se cuide, tenga buen sentido del humor y no se tome la vida demasiado en serio."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/nazanin_rahimi_1.jpg'],
  country_code = 'AE',
  city_id = 'dubai',
  city_name = 'Dubai',
  current_country_code = 'AE',
  current_city_id = 'dubai',
  current_city_name = 'Dubai',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000080';
