-- Seed profile: Fatma Bayrak — Istanbul, Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000062',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'fatma.bayrak.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000062',
  'a0000000-0000-0000-0000-000000000062',
  'fatma.bayrak.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000062', 'email', 'fatma.bayrak.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Fatma Bayrak',
  date_of_birth = '1997-01-08',
  gender = 'woman',
  orientation = 'straight',
  bio = 'İstanbul''da kendi takı markamı yönetiyorum — el yapımı altın ve gümüş tasarımlar, her parçanın arkasında bir hikaye var. Güzel Sanatlar''da okudum ama mezun olduktan sonra sanatı giyilebilir bir forma dönüştürmeye karar verdim ve hiç pişman olmadım. Kapalı Çarşı''da atölyem var, orada saatlerce kaybolup yeni koleksiyonlar üzerinde çalışıyorum. İş dışında İstanbul''un tarihi mekanlarını keşfetmeyi, güzel bir çay bahçesinde oturmayı ve aileme vakit ayırmayı seviyorum. Değerlerime bağlıyım ama dünyaya açık biriyim — farklı kültürleri tanımak beni hep heyecanlandırır. Saygılı, kendi işiyle gurur duyan ve hayata güzel bir anlam katmaya çalışan birini tanımak isterim.',
  bio_translations = '{"en": "I run my own jewelry brand in Istanbul — handcrafted gold and silver designs, every piece has a story behind it. I studied Fine Arts but after graduating I decided to turn art into something wearable and I never looked back. I have a workshop in the Grand Bazaar where I can lose myself for hours working on new collections. Outside of work I love exploring Istanbul''s historic sites, sitting in a beautiful tea garden, and spending time with family. I''m true to my values but open to the world — learning about different cultures always excites me. I''d like to meet someone respectful, proud of what they do, and who tries to bring something meaningful to life.", "tr": "İstanbul''da kendi takı markamı yönetiyorum — el yapımı altın ve gümüş tasarımlar, her parçanın arkasında bir hikaye var. Güzel Sanatlar''da okudum ama mezun olduktan sonra sanatı giyilebilir bir forma dönüştürmeye karar verdim ve hiç pişman olmadım. Kapalı Çarşı''da atölyem var, orada saatlerce kaybolup yeni koleksiyonlar üzerinde çalışıyorum. İş dışında İstanbul''un tarihi mekanlarını keşfetmeyi, güzel bir çay bahçesinde oturmayı ve aileme vakit ayırmayı seviyorum. Değerlerime bağlıyım ama dünyaya açık biriyim — farklı kültürleri tanımak beni hep heyecanlandırır. Saygılı, kendi işiyle gurur duyan ve hayata güzel bir anlam katmaya çalışan birini tanımak isterim.", "de": "Ich führe meine eigene Schmuckmarke in Istanbul — handgefertigte Gold- und Silberdesigns, jedes Stück hat eine Geschichte. Ich habe Bildende Kunst studiert, aber nach dem Abschluss beschlossen, Kunst in etwas Tragbares zu verwandeln, und habe es nie bereut. Ich habe eine Werkstatt im Großen Basar, wo ich mich stundenlang verlieren und an neuen Kollektionen arbeiten kann. Außerhalb der Arbeit liebe ich es, Istanbuls historische Orte zu erkunden, in einem schönen Teegarten zu sitzen und Zeit mit meiner Familie zu verbringen. Ich stehe zu meinen Werten, bin aber offen für die Welt — andere Kulturen kennenzulernen begeistert mich immer. Ich möchte jemanden kennenlernen, der respektvoll ist, stolz auf das was er tut, und der versucht dem Leben etwas Schönes zu geben.", "fr": "Je dirige ma propre marque de bijoux à Istanbul — des créations artisanales en or et argent, chaque pièce a une histoire. J''ai étudié les Beaux-Arts mais après mon diplôme j''ai décidé de transformer l''art en quelque chose de portable et je ne l''ai jamais regretté. J''ai un atelier au Grand Bazar où je peux me perdre pendant des heures à travailler sur de nouvelles collections. En dehors du travail, j''aime explorer les sites historiques d''Istanbul, m''asseoir dans un beau jardin de thé et passer du temps en famille. Je suis fidèle à mes valeurs mais ouverte sur le monde — découvrir d''autres cultures m''enthousiasme toujours. J''aimerais rencontrer quelqu''un de respectueux, fier de ce qu''il fait, et qui essaie d''apporter quelque chose de beau à la vie.", "es": "Dirijo mi propia marca de joyería en Estambul — diseños artesanales en oro y plata, cada pieza tiene una historia detrás. Estudié Bellas Artes pero después de graduarme decidí convertir el arte en algo que se pueda llevar puesto y nunca me arrepentí. Tengo un taller en el Gran Bazar donde puedo perderme durante horas trabajando en nuevas colecciones. Fuera del trabajo me encanta explorar los sitios históricos de Estambul, sentarme en un hermoso jardín de té y pasar tiempo con la familia. Soy fiel a mis valores pero abierta al mundo — conocer diferentes culturas siempre me emociona. Me gustaría conocer a alguien respetuoso, orgulloso de lo que hace y que intente aportar algo bonito a la vida."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/fatma_bayrak_1.jpg'],
  country_code = 'TR',
  city_id = 'istanbul',
  city_name = 'Istanbul',
  current_country_code = 'TR',
  current_city_id = 'istanbul',
  current_city_name = 'Istanbul',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000062';
