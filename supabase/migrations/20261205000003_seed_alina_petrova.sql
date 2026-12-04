-- Seed profile: Alina Petrova — Frankfurt, Germany / from Moscow (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000045',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'alina.petrova.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000045',
  'a0000000-0000-0000-0000-000000000045',
  'alina.petrova.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000045', 'email', 'alina.petrova.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Alina Petrova',
  date_of_birth = '1999-02-14',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Originally from Moscow, now calling Frankfurt home. I work in event management and PR — my job is basically turning ideas into unforgettable nights. I love a good conversation over wine, discovering hidden restaurants, and weekend trips to new cities. I speak Russian, English and a bit of German that I''m still working on. Looking for someone genuine who doesn''t take life too seriously but knows what they want.',
  bio_translations = '{"en": "Originally from Moscow, now calling Frankfurt home. I work in event management and PR — my job is basically turning ideas into unforgettable nights. I love a good conversation over wine, discovering hidden restaurants, and weekend trips to new cities. I speak Russian, English and a bit of German that I''m still working on. Looking for someone genuine who doesn''t take life too seriously but knows what they want.", "tr": "Aslen Moskovalıyım, şimdi Frankfurt''u evim olarak görüyorum. Etkinlik yönetimi ve PR alanında çalışıyorum — işim fikirleri unutulmaz gecelere dönüştürmek. Şarap eşliğinde güzel bir sohbeti, gizli restoranları keşfetmeyi ve hafta sonu yeni şehirlere kaçmayı seviyorum. Rusça, İngilizce ve hâlâ üzerinde çalıştığım biraz Almanca konuşuyorum. Hayatı çok ciddiye almayan ama ne istediğini bilen samimi birini arıyorum.", "de": "Ursprünglich aus Moskau, jetzt ist Frankfurt mein Zuhause. Ich arbeite im Eventmanagement und in der PR — mein Job ist es, Ideen in unvergessliche Abende zu verwandeln. Ich liebe gute Gespräche bei Wein, versteckte Restaurants zu entdecken und Wochenendtrips in neue Städte. Ich spreche Russisch, Englisch und ein bisschen Deutsch, an dem ich noch arbeite. Ich suche jemanden Echten, der das Leben nicht zu ernst nimmt, aber weiß, was er will.", "fr": "Originaire de Moscou, Frankfurt est maintenant chez moi. Je travaille dans l''événementiel et les RP — mon métier consiste à transformer des idées en soirées inoubliables. J''aime les bonnes conversations autour d''un verre de vin, découvrir des restaurants cachés et les escapades du week-end. Je parle russe, anglais et un peu d''allemand. Je cherche quelqu''un d''authentique qui ne prend pas la vie trop au sérieux mais qui sait ce qu''il veut.", "es": "Originaria de Moscú, ahora Frankfurt es mi hogar. Trabajo en gestión de eventos y relaciones públicas — mi trabajo es convertir ideas en noches inolvidables. Me encanta una buena conversación con vino, descubrir restaurantes escondidos y escapadas de fin de semana a nuevas ciudades. Hablo ruso, inglés y un poco de alemán que sigo mejorando. Busco a alguien genuino que no se tome la vida demasiado en serio pero que sepa lo que quiere."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/alina_petrova_1.jpg'],
  country_code = 'RU',
  city_id = 'moscow',
  city_name = 'Moscow',
  current_country_code = 'DE',
  current_city_id = 'frankfurt',
  current_city_name = 'Frankfurt',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000045';
