-- Seed profile: Lena Vogt — Berlin, Germany (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000115',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'lena.vogt.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000115',
  'a0000000-0000-0000-0000-000000000115',
  'lena.vogt.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000115', 'email', 'lena.vogt.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Lena Vogt',
  date_of_birth = '2000-09-15',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Ich bin freiberufliche Grafikdesignerin und Illustratorin und lebe seit fünf Jahren in Kreuzberg, das für mich der einzige Ort in Berlin ist an dem ich mir vorstellen kann zu wohnen — diese Mischung aus Kulturen, Sprachen und verrückten Ideen inspiriert mich jeden Tag aufs Neue. Neben meiner Arbeit am Bildschirm zeichne ich auch Tattoo-Entwürfe für ein Studio in Friedrichshain, was angefangen hat als Gefallen für eine Freundin und sich zu einer richtigen Leidenschaft entwickelt hat weil es etwas Besonderes ist Kunst zu schaffen die jemand für immer auf seiner Haut trägt. Meine Wochenenden bestehen meistens aus Flohmärkten am Mauerpark, Vinyl-Shopping in Neukölln und abends irgendein Konzert oder eine offene Jam-Session in einer Bar wo man nie weiß was einen erwartet. Ich sammle Schallplatten seit ich sechzehn bin, hauptsächlich Post-Punk, Shoegaze und Indie, und meine Sammlung nimmt mittlerweile eine ganze Wand in meiner Wohnung ein was mein Vermieter wahrscheinlich nicht so toll findet. Wenn ich mal nicht zeichne oder Musik höre, bin ich meistens mit meinem Fahrrad unterwegs und erkunde Ecken von Berlin die ich noch nicht kenne, und nach sechs Jahren hier entdecke ich immer noch neue Orte was diese Stadt einfach unschlagbar macht.',
  bio_translations = '{"en": "I am a freelance graphic designer and illustrator and I have been living in Kreuzberg for five years, which for me is the only place in Berlin where I can imagine living — this mix of cultures, languages, and wild ideas inspires me every single day. Besides my screen work I also draw tattoo designs for a studio in Friedrichshain, which started as a favor for a friend and turned into a real passion because there is something special about creating art that someone wears on their skin forever. My weekends usually consist of flea markets at Mauerpark, vinyl shopping in Neukölln, and in the evening some concert or open jam session at a bar where you never know what to expect. I have been collecting records since I was sixteen, mostly post-punk, shoegaze, and indie, and my collection now takes up an entire wall of my apartment which my landlord probably does not appreciate. When I am not drawing or listening to music I am usually cycling around Berlin exploring corners I have not seen yet, and after six years here I still discover new places which is what makes this city unbeatable.", "tr": "Serbest grafik tasarımcı ve illüstratörüm ve beş yıldır Kreuzberg''de yaşıyorum, burası benim için Berlin''de yaşamayı hayal edebileceğim tek yer — bu kültür, dil ve çılgın fikir karışımı bana her gün yeniden ilham veriyor. Ekran başındaki işimin yanı sıra Friedrichshain''daki bir stüdyo için dövme tasarımları da çiziyorum, bu bir arkadaşıma iyilik olarak başladı ve gerçek bir tutkuya dönüştü çünkü birinin sonsuza dek teninde taşıyacağı bir sanat eseri yaratmanın özel bir yanı var. Hafta sonlarım genellikle Mauerpark''ta bit pazarı, Neukölln''de plak alışverişi ve akşam ne bekleyeceğinizi asla bilemediğiniz bir barda konser veya açık jam session''dan oluşuyor. On altı yaşımdan beri plak topluyorum, çoğunlukla post-punk, shoegaze ve indie, ve koleksiyonum artık dairemdeki bütün bir duvarı kaplıyor ki ev sahibim muhtemelen bunu pek beğenmiyor. Çizmediğim veya müzik dinlemediğim zamanlarda genellikle bisikletimle Berlin''in henüz görmediğim köşelerini keşfediyorum ve altı yıldan sonra hâlâ yeni yerler keşfediyorum ki bu şehri yenilmez yapan da tam olarak bu.", "de": "Ich bin freiberufliche Grafikdesignerin und Illustratorin und lebe seit fünf Jahren in Kreuzberg, das für mich der einzige Ort in Berlin ist an dem ich mir vorstellen kann zu wohnen — diese Mischung aus Kulturen, Sprachen und verrückten Ideen inspiriert mich jeden Tag aufs Neue. Neben meiner Arbeit am Bildschirm zeichne ich auch Tattoo-Entwürfe für ein Studio in Friedrichshain, was angefangen hat als Gefallen für eine Freundin und sich zu einer richtigen Leidenschaft entwickelt hat weil es etwas Besonderes ist Kunst zu schaffen die jemand für immer auf seiner Haut trägt. Meine Wochenenden bestehen meistens aus Flohmärkten am Mauerpark, Vinyl-Shopping in Neukölln und abends irgendein Konzert oder eine offene Jam-Session in einer Bar wo man nie weiß was einen erwartet. Ich sammle Schallplatten seit ich sechzehn bin, hauptsächlich Post-Punk, Shoegaze und Indie, und meine Sammlung nimmt mittlerweile eine ganze Wand in meiner Wohnung ein was mein Vermieter wahrscheinlich nicht so toll findet. Wenn ich mal nicht zeichne oder Musik höre, bin ich meistens mit meinem Fahrrad unterwegs und erkunde Ecken von Berlin die ich noch nicht kenne, und nach sechs Jahren hier entdecke ich immer noch neue Orte was diese Stadt einfach unschlagbar macht.", "fr": "Je suis graphiste et illustratrice freelance et je vis à Kreuzberg depuis cinq ans, qui est pour moi le seul endroit à Berlin où je peux imaginer vivre — ce mélange de cultures, de langues et d''idées folles m''inspire chaque jour. En plus de mon travail à l''écran je dessine aussi des modèles de tatouages pour un studio à Friedrichshain, ce qui a commencé comme un service pour une amie et est devenu une vraie passion parce qu''il y a quelque chose de spécial à créer un art que quelqu''un porte sur sa peau pour toujours. Mes week-ends se composent généralement de marchés aux puces à Mauerpark, de shopping de vinyles à Neukölln et le soir d''un concert ou d''une jam session ouverte dans un bar où on ne sait jamais à quoi s''attendre. Je collectionne les disques depuis mes seize ans, surtout du post-punk, du shoegaze et de l''indie, et ma collection occupe maintenant un mur entier de mon appartement ce que mon propriétaire n''apprécie probablement pas. Quand je ne dessine pas ou n''écoute pas de musique je suis généralement à vélo en train d''explorer des coins de Berlin que je ne connais pas encore, et après six ans ici je découvre toujours de nouveaux endroits ce qui rend cette ville tout simplement imbattable.", "es": "Soy diseñadora gráfica e ilustradora freelance y llevo cinco años viviendo en Kreuzberg, que para mí es el único lugar en Berlín donde puedo imaginar vivir — esta mezcla de culturas, idiomas e ideas locas me inspira cada día. Además de mi trabajo en pantalla también dibujo diseños de tatuajes para un estudio en Friedrichshain, lo que empezó como un favor para una amiga y se convirtió en una verdadera pasión porque hay algo especial en crear arte que alguien lleva en su piel para siempre. Mis fines de semana suelen consistir en mercados de pulgas en Mauerpark, compras de vinilos en Neukölln y por la noche algún concierto o jam session abierta en un bar donde nunca sabes qué esperar. Colecciono discos desde los dieciséis años, principalmente post-punk, shoegaze e indie, y mi colección ahora ocupa una pared entera de mi apartamento lo cual a mi casero probablemente no le hace mucha gracia. Cuando no estoy dibujando o escuchando música suelo estar en bicicleta explorando rincones de Berlín que aún no conozco, y después de seis años aquí sigo descubriendo lugares nuevos que es lo que hace a esta ciudad insuperable."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/lena_vogt_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000115';
