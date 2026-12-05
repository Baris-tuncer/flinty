-- Seed profile: Selin Aktaş — Antalya, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000054',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'selin.aktas.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000054',
  'a0000000-0000-0000-0000-000000000054',
  'selin.aktas.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000054', 'email', 'selin.aktas.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Selin Aktaş',
  date_of_birth = '1999-09-17',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Bir ortaokulda İngilizce öğretmeniyim ve işimi gerçekten seviyorum — çocuklara yeni bir dil öğretmek, onların gözlerindeki o "anladım!" anını görmek benim için dünyanın en güzel şeyi. Okul çıkışı en sevdiğim kafede oturup kitap okumak günlük ritüelim. Hafta sonları arkadaşlarımla brunch yapmayı, sahilde yürüyüş yapmayı ve yeni mekanlar keşfetmeyi seviyorum. Seyahat etmeye bayılıyorum, özellikle Avrupa şehirlerini tek başıma keşfetmek bana ayrı bir özgüven veriyor. Hayatında ne istediğini bilen, espri anlayışı olan ve güzel sohbetin kıymetini bilen birini tanımak isterim.',
  bio_translations = '{"en": "I''m an English teacher at a middle school and I truly love my job — teaching kids a new language and seeing that ''I got it!'' moment in their eyes is the most beautiful thing in the world to me. Sitting at my favorite café with a book after school is my daily ritual. On weekends I love having brunch with friends, walking along the seaside, and discovering new spots. I''m passionate about traveling, and exploring European cities solo gives me a special kind of confidence. I''d like to meet someone who knows what they want in life, has a good sense of humor, and appreciates the value of a great conversation.", "tr": "Bir ortaokulda İngilizce öğretmeniyim ve işimi gerçekten seviyorum — çocuklara yeni bir dil öğretmek, onların gözlerindeki o \"anladım!\" anını görmek benim için dünyanın en güzel şeyi. Okul çıkışı en sevdiğim kafede oturup kitap okumak günlük ritüelim. Hafta sonları arkadaşlarımla brunch yapmayı, sahilde yürüyüş yapmayı ve yeni mekanlar keşfetmeyi seviyorum. Seyahat etmeye bayılıyorum, özellikle Avrupa şehirlerini tek başıma keşfetmek bana ayrı bir özgüven veriyor. Hayatında ne istediğini bilen, espri anlayışı olan ve güzel sohbetin kıymetini bilen birini tanımak isterim.", "de": "Ich bin Englischlehrerin an einer Mittelschule und liebe meinen Job wirklich — Kindern eine neue Sprache beizubringen und diesen ''Ich hab''s!''–Moment in ihren Augen zu sehen, ist für mich das Schönste auf der Welt. Nach der Schule in meinem Lieblingscafé zu sitzen und zu lesen ist mein tägliches Ritual. Am Wochenende liebe ich es, mit Freunden zu brunchen, am Meer spazieren zu gehen und neue Orte zu entdecken. Ich reise leidenschaftlich gern, besonders europäische Städte allein zu erkunden gibt mir ein besonderes Selbstvertrauen. Ich möchte jemanden kennenlernen, der weiß was er will, Humor hat und den Wert eines guten Gesprächs zu schätzen weiß.", "fr": "Je suis professeure d''anglais dans un collège et j''aime vraiment mon métier — enseigner une nouvelle langue aux enfants et voir ce moment de ''j''ai compris !'' dans leurs yeux, c''est la plus belle chose au monde pour moi. M''asseoir dans mon café préféré avec un livre après l''école est mon rituel quotidien. Le week-end, j''adore bruncher avec des amies, me promener en bord de mer et découvrir de nouveaux endroits. Je suis passionnée de voyage, et explorer les villes européennes en solo me donne une confiance particulière. J''aimerais rencontrer quelqu''un qui sait ce qu''il veut, qui a de l''humour et qui apprécie la valeur d''une belle conversation.", "es": "Soy profesora de inglés en una escuela secundaria y realmente amo mi trabajo — enseñar a los niños un nuevo idioma y ver ese momento de ''¡lo entendí!'' en sus ojos es lo más bonito del mundo para mí. Sentarme en mi café favorito con un libro después de clase es mi ritual diario. Los fines de semana me encanta hacer brunch con amigas, caminar por la costa y descubrir lugares nuevos. Me apasiona viajar, y explorar ciudades europeas sola me da una confianza especial. Me gustaría conocer a alguien que sepa lo que quiere, con sentido del humor y que aprecie el valor de una buena conversación."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/selin_aktas_1.jpg'],
  country_code = 'TR',
  city_id = 'antalya',
  city_name = 'Antalya',
  current_country_code = 'TR',
  current_city_id = 'antalya',
  current_city_name = 'Antalya',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000054';
