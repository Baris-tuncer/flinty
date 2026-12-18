-- Seed profile: Mariam Al-Rashidi — Abu Dhabi, UAE (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000083',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'mariam.alrashidi.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000083',
  'a0000000-0000-0000-0000-000000000083',
  'mariam.alrashidi.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000083', 'email', 'mariam.alrashidi.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Mariam Al-Rashidi',
  date_of_birth = '1997-08-19',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work in corporate banking at one of the major banks in Abu Dhabi, mostly handling trade finance and client relationships for large businesses. I studied finance at Zayed University and did my master''s in London, which was honestly the best two years of my life — I still miss the city all the time. Outside of work I''m pretty active; I do yoga three times a week, go paddleboarding on the Corniche when the weather is right, and I''m trying to get better at cooking because I''m tired of eating out every single night. I love traveling and I try to take at least two proper trips a year — last year it was Japan and Portugal, both completely different but equally amazing. I''m looking for someone ambitious and grounded, someone who has their own thing going on but still makes time for the people they care about.',
  bio_translations = '{"en": "I work in corporate banking at one of the major banks in Abu Dhabi, mostly handling trade finance and client relationships for large businesses. I studied finance at Zayed University and did my master''s in London, which was honestly the best two years of my life — I still miss the city all the time. Outside of work I''m pretty active; I do yoga three times a week, go paddleboarding on the Corniche when the weather is right, and I''m trying to get better at cooking because I''m tired of eating out every single night. I love traveling and I try to take at least two proper trips a year — last year it was Japan and Portugal, both completely different but equally amazing. I''m looking for someone ambitious and grounded, someone who has their own thing going on but still makes time for the people they care about.", "tr": "Abu Dhabi''deki büyük bankalardan birinde kurumsal bankacılık bölümünde çalışıyorum, ağırlıklı olarak ticaret finansmanı ve büyük şirketlerle müşteri ilişkileriyle ilgileniyorum. Zayed Üniversitesi''nde finans okudum ve yüksek lisansımı Londra''da yaptım — dürüst olmak gerekirse hayatımın en güzel iki yılıydı, hâlâ sürekli o şehri özlüyorum. İş dışında oldukça aktifim; haftada üç kez yoga yapıyorum, hava uygun olduğunda Corniche''de paddleboard yapıyorum ve her gece dışarıda yemekten bıktığım için yemek yapmayı öğrenmeye çalışıyorum. Seyahat etmeyi çok seviyorum ve yılda en az iki düzgün tatil yapmaya çalışıyorum — geçen yıl Japonya ve Portekiz''e gittim, ikisi tamamen farklı ama aynı derecede harikaydı. Hırslı ve ayakları yere basan birini arıyorum — kendi hayatı olan ama yine de önem verdiği insanlara vakit ayıran biri.", "de": "Ich arbeite im Corporate Banking bei einer der großen Banken in Abu Dhabi, hauptsächlich im Bereich Handelsfinanzierung und Kundenbeziehungen für große Unternehmen. Ich habe Finanzen an der Zayed University studiert und meinen Master in London gemacht, was ehrlich gesagt die besten zwei Jahre meines Lebens waren — ich vermisse die Stadt immer noch ständig. Außerhalb der Arbeit bin ich ziemlich aktiv; ich mache dreimal pro Woche Yoga, gehe Paddleboarden an der Corniche wenn das Wetter passt, und versuche besser kochen zu lernen, weil ich es leid bin, jeden Abend auswärts zu essen. Ich liebe Reisen und versuche mindestens zwei richtige Reisen pro Jahr zu machen — letztes Jahr waren es Japan und Portugal, beide komplett unterschiedlich aber gleichermaßen fantastisch. Ich suche jemanden Ambitioniertes und Bodenständiges, jemanden der sein eigenes Ding macht aber trotzdem Zeit für die Menschen findet, die ihm wichtig sind.", "fr": "Je travaille dans la banque d''entreprise dans l''une des grandes banques d''Abu Dhabi, principalement dans le financement du commerce et les relations clients pour les grandes entreprises. J''ai étudié la finance à l''université Zayed et fait mon master à Londres, ce qui était honnêtement les deux meilleures années de ma vie — la ville me manque encore tout le temps. En dehors du travail je suis assez active ; je fais du yoga trois fois par semaine, du paddleboard sur la Corniche quand le temps le permet, et j''essaie de m''améliorer en cuisine parce que j''en ai marre de manger dehors tous les soirs. J''adore voyager et j''essaie de faire au moins deux vrais voyages par an — l''année dernière c''était le Japon et le Portugal, complètement différents mais tout aussi incroyables. Je cherche quelqu''un d''ambitieux et ancré, quelqu''un qui a sa propre vie mais qui trouve quand même du temps pour les personnes qui comptent.", "es": "Trabajo en banca corporativa en uno de los grandes bancos de Abu Dhabi, principalmente manejando financiamiento comercial y relaciones con clientes de grandes empresas. Estudié finanzas en la Universidad Zayed e hice mi máster en Londres, que fueron honestamente los dos mejores años de mi vida — todavía extraño esa ciudad constantemente. Fuera del trabajo soy bastante activa; hago yoga tres veces por semana, paddleboard en la Corniche cuando el clima lo permite, y estoy intentando mejorar en la cocina porque estoy cansada de comer fuera todas las noches. Me encanta viajar e intento hacer al menos dos viajes importantes al año — el año pasado fueron Japón y Portugal, completamente diferentes pero igualmente increíbles. Busco a alguien ambicioso y con los pies en la tierra, alguien que tenga su propia vida pero que aún así haga tiempo para las personas que le importan."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/mariam_al_rashidi_1.jpg'],
  country_code = 'AE',
  city_id = 'abu-dhabi',
  city_name = 'Abu Dhabi',
  current_country_code = 'AE',
  current_city_id = 'abu-dhabi',
  current_city_name = 'Abu Dhabi',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000083';
