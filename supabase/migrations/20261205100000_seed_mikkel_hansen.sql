-- Seed profile: Mikkel Hansen — Copenhagen, Denmark (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000048',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'mikkel.hansen.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000048',
  'a0000000-0000-0000-0000-000000000048',
  'mikkel.hansen.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000048', 'email', 'mikkel.hansen.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Mikkel Hansen',
  date_of_birth = '1995-03-28',
  gender = 'man',
  orientation = 'straight',
  bio = 'UX designer based in Copenhagen. I spend my days making apps feel intuitive and my evenings making dinner feel like an event. I''m the guy who rearranges furniture at 11pm because the room suddenly doesn''t feel right. I cycle everywhere — rain, snow, doesn''t matter — it''s the Danish way. Big fan of natural wine, weekend flea markets, and conversations that go deeper than surface level. Not looking for perfection, just someone real who''s curious about the world and doesn''t mind a bit of comfortable silence.',
  bio_translations = '{"en": "UX designer based in Copenhagen. I spend my days making apps feel intuitive and my evenings making dinner feel like an event. I''m the guy who rearranges furniture at 11pm because the room suddenly doesn''t feel right. I cycle everywhere — rain, snow, doesn''t matter — it''s the Danish way. Big fan of natural wine, weekend flea markets, and conversations that go deeper than surface level. Not looking for perfection, just someone real who''s curious about the world and doesn''t mind a bit of comfortable silence.", "tr": "Kopenhag''da yaşayan bir UX tasarımcısıyım. Gündüzleri uygulamaları sezgisel hale getiriyorum, akşamları da yemek yapmayı bir etkinliğe dönüştürüyorum. Gece 11''de mobilyaları yeniden dizme krizi geçiren tipim ben. Her yere bisikletle gidiyorum — yağmur, kar fark etmez — Danimarka usulü. Doğal şarap, hafta sonu bit pazarları ve yüzeysel olmayan sohbetlerin büyük hayranıyım. Mükemmellik aramıyorum, sadece dünyaya meraklı ve rahat bir sessizlikten rahatsız olmayan gerçek birini arıyorum.", "de": "UX-Designer aus Kopenhagen. Tagsüber mache ich Apps intuitiv, abends mache ich aus dem Abendessen ein Event. Ich bin der Typ, der um 23 Uhr Möbel umstellt, weil sich der Raum plötzlich falsch anfühlt. Ich fahre überall mit dem Rad — Regen, Schnee, egal — das ist der dänische Weg. Großer Fan von Naturwein, Wochenend-Flohmärkten und Gesprächen mit Tiefgang. Ich suche keine Perfektion, nur jemand Echtes, der neugierig auf die Welt ist und mit gemütlicher Stille umgehen kann.", "fr": "Designer UX basé à Copenhague. Je passe mes journées à rendre les apps intuitives et mes soirées à transformer le dîner en événement. Je suis le gars qui réarrange les meubles à 23h parce que la pièce ne semble plus juste. Je fais tout à vélo — pluie, neige, peu importe — c''est la manière danoise. Grand fan de vin naturel, de marchés aux puces le week-end et de conversations profondes. Je ne cherche pas la perfection, juste quelqu''un de vrai, curieux du monde et à l''aise avec un silence confortable.", "es": "Diseñador UX en Copenhague. Paso mis días haciendo apps intuitivas y mis noches convirtiendo la cena en un evento. Soy el tipo que reorganiza los muebles a las 11pm porque la habitación de repente no se siente bien. Voy en bici a todos lados — lluvia, nieve, da igual — es el estilo danés. Gran fan del vino natural, mercadillos de fin de semana y conversaciones con profundidad. No busco la perfección, solo alguien real que sea curioso y que no le moleste un silencio cómodo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/mikkel_hansen_1.jpg'],
  country_code = 'DK',
  city_id = 'copenhagen',
  city_name = 'Copenhagen',
  current_country_code = 'DK',
  current_city_id = 'copenhagen',
  current_city_name = 'Copenhagen',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000048';
