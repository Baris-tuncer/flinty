-- Seed profile: Sevgi Arslan — Brussels, Belgium / from Istanbul (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000067',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'sevgi.arslan.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000067',
  'a0000000-0000-0000-0000-000000000067',
  'sevgi.arslan.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000067', 'email', 'sevgi.arslan.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Sevgi Arslan',
  date_of_birth = '1983-05-16',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Brüksel''de muhasebeci olarak çalışıyorum — sayılar benim dilim, bir bilançoyu okumak benim için roman okumak gibi. İstanbul''da doğdum, on beş yıl önce iş için Belçika''ya geldim ve burada kök saldım. Hafta içleri ofiste geçiyor ama hafta sonları bambaşka biriyim — Grand Place''te kahve içmeyi, Marolles bit pazarında antika avlamayı ve evde uzun uzun yemek yapmayı seviyorum. İki kültür arasında büyümek bana hem esneklik hem de ne istediğimi bilme cesareti verdi. Türkçe, Fransızca ve İngilizce konuşuyorum. Ayakları yere basan, hayattan keyif alan ve güzel bir sofranın kıymetini bilen birini tanımak isterim — yaş sadece bir sayı, önemli olan insanın enerjisi.',
  bio_translations = '{"en": "I work as an accountant in Brussels — numbers are my language, reading a balance sheet is like reading a novel to me. I was born in Istanbul and came to Belgium fifteen years ago for work, and I put down roots here. Weekdays are spent at the office but on weekends I''m a completely different person — I love having coffee at Grand Place, hunting for antiques at the Marolles flea market, and cooking elaborate meals at home. Growing up between two cultures gave me both flexibility and the courage to know what I want. I speak Turkish, French and English. I''d like to meet someone grounded, who enjoys life and appreciates the value of a good table — age is just a number, what matters is a person''s energy.", "tr": "Brüksel''de muhasebeci olarak çalışıyorum — sayılar benim dilim, bir bilançoyu okumak benim için roman okumak gibi. İstanbul''da doğdum, on beş yıl önce iş için Belçika''ya geldim ve burada kök saldım. Hafta içleri ofiste geçiyor ama hafta sonları bambaşka biriyim — Grand Place''te kahve içmeyi, Marolles bit pazarında antika avlamayı ve evde uzun uzun yemek yapmayı seviyorum. İki kültür arasında büyümek bana hem esneklik hem de ne istediğimi bilme cesareti verdi. Türkçe, Fransızca ve İngilizce konuşuyorum. Ayakları yere basan, hayattan keyif alan ve güzel bir sofranın kıymetini bilen birini tanımak isterim — yaş sadece bir sayı, önemli olan insanın enerjisi.", "de": "Ich arbeite als Buchhalterin in Brüssel — Zahlen sind meine Sprache, eine Bilanz zu lesen ist für mich wie einen Roman zu lesen. Ich wurde in Istanbul geboren und kam vor fünfzehn Jahren beruflich nach Belgien, wo ich Wurzeln geschlagen habe. Unter der Woche bin ich im Büro, aber am Wochenende bin ich ein völlig anderer Mensch — ich trinke gerne Kaffee am Grand Place, jage Antiquitäten auf dem Flohmarkt in Marolles und koche ausgiebig zu Hause. Zwischen zwei Kulturen aufzuwachsen hat mir Flexibilität und den Mut gegeben zu wissen, was ich will. Ich spreche Türkisch, Französisch und Englisch. Ich möchte jemanden kennenlernen, der mit beiden Beinen im Leben steht, das Leben genießt und den Wert eines guten Tisches zu schätzen weiß — Alter ist nur eine Zahl, was zählt ist die Energie eines Menschen.", "fr": "Je travaille comme comptable à Bruxelles — les chiffres sont mon langage, lire un bilan c''est comme lire un roman pour moi. Je suis née à Istanbul et je suis venue en Belgique il y a quinze ans pour le travail, et j''y ai pris racine. La semaine se passe au bureau mais le week-end je suis une toute autre personne — j''aime prendre un café sur la Grand-Place, chiner des antiquités au marché aux puces des Marolles et cuisiner longuement à la maison. Grandir entre deux cultures m''a donné de la flexibilité et le courage de savoir ce que je veux. Je parle turc, français et anglais. J''aimerais rencontrer quelqu''un de posé, qui profite de la vie et qui apprécie la valeur d''une bonne table — l''âge n''est qu''un chiffre, ce qui compte c''est l''énergie d''une personne.", "es": "Trabajo como contable en Bruselas — los números son mi idioma, leer un balance es como leer una novela para mí. Nací en Estambul y vine a Bélgica hace quince años por trabajo, y eché raíces aquí. Entre semana estoy en la oficina pero los fines de semana soy una persona completamente diferente — me encanta tomar café en la Grand Place, buscar antigüedades en el mercadillo de Marolles y cocinar largo y tendido en casa. Crecer entre dos culturas me dio flexibilidad y el coraje de saber lo que quiero. Hablo turco, francés e inglés. Me gustaría conocer a alguien con los pies en la tierra, que disfrute de la vida y que aprecie el valor de una buena mesa — la edad es solo un número, lo que importa es la energía de una persona."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/sevgi_arslan_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'Istanbul',
  current_country_code = 'BE',
  current_city_id = 'brussels',
  current_city_name = 'Brussels',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000067';
