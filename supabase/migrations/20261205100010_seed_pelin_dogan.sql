-- Seed profile: Pelin Doğan — Muğla (Bodrum), Turkey (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000058',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'pelin.dogan.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000058',
  'a0000000-0000-0000-0000-000000000058',
  'pelin.dogan.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000058', 'email', 'pelin.dogan.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Pelin Doğan',
  date_of_birth = '1997-07-14',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Bodrum''da emlakçılık yapıyorum — yazlık villalardan yıl boyu yaşanacak taş evlere kadar her türlü mülkle ilgileniyorum. İstanbul''da büyüdüm ama beş yıl önce Bodrum''a taşındım ve bir daha geri dönmeyi düşünmedim. Sabahları denize girip ardından spor yapmak günlük rutinim, bu enerjiyle güne başlamak beni bambaşka bir insan yapıyor. Hafta sonları tekne turları, doğa yürüyüşleri ya da arkadaşlarla sahilde mangal — Bodrum hayatı böyle bir şey. Enerjik, pozitif ve hayattan keyif alan biriyim. Kendi ayakları üzerinde duran, sporu seven ve deniz kenarında sakin bir akşam yemeğinden keyif alabilen birini tanımak isterim.',
  bio_translations = '{"en": "I work in real estate in Bodrum — from summer villas to year-round stone houses, I deal with all kinds of properties. I grew up in Istanbul but moved to Bodrum five years ago and never thought about going back. My morning routine is a swim in the sea followed by a workout — starting the day with that energy makes me a completely different person. Weekends mean boat trips, nature hikes, or barbecues on the beach with friends — that''s the Bodrum life. I''m energetic, positive, and someone who enjoys life. I''d like to meet someone independent, who loves sports and can enjoy a quiet dinner by the sea.", "tr": "Bodrum''da emlakçılık yapıyorum — yazlık villalardan yıl boyu yaşanacak taş evlere kadar her türlü mülkle ilgileniyorum. İstanbul''da büyüdüm ama beş yıl önce Bodrum''a taşındım ve bir daha geri dönmeyi düşünmedim. Sabahları denize girip ardından spor yapmak günlük rutinim, bu enerjiyle güne başlamak beni bambaşka bir insan yapıyor. Hafta sonları tekne turları, doğa yürüyüşleri ya da arkadaşlarla sahilde mangal — Bodrum hayatı böyle bir şey. Enerjik, pozitif ve hayattan keyif alan biriyim. Kendi ayakları üzerinde duran, sporu seven ve deniz kenarında sakin bir akşam yemeğinden keyif alabilen birini tanımak isterim.", "de": "Ich arbeite als Immobilienmaklerin in Bodrum — von Sommervillen bis zu ganzjährig bewohnbaren Steinhäusern, ich kümmere mich um alle Arten von Immobilien. Ich bin in Istanbul aufgewachsen, aber vor fünf Jahren nach Bodrum gezogen und habe nie daran gedacht, zurückzukehren. Morgens im Meer schwimmen und danach Sport machen ist meine tägliche Routine — mit dieser Energie in den Tag zu starten macht mich zu einem völlig anderen Menschen. Wochenenden bedeuten Bootsausflüge, Wanderungen in der Natur oder Grillen am Strand mit Freunden — so ist das Leben in Bodrum. Ich bin energiegeladen, positiv und genieße das Leben. Ich möchte jemanden kennenlernen, der auf eigenen Beinen steht, Sport liebt und ein ruhiges Abendessen am Meer genießen kann.", "fr": "Je travaille dans l''immobilier à Bodrum — des villas d''été aux maisons en pierre habitables toute l''année, je m''occupe de toutes sortes de propriétés. J''ai grandi à Istanbul mais j''ai déménagé à Bodrum il y a cinq ans et je n''ai jamais pensé à revenir. Ma routine matinale c''est une baignade dans la mer suivie d''une séance de sport — commencer la journée avec cette énergie fait de moi une tout autre personne. Les week-ends c''est sorties en bateau, randonnées ou barbecue sur la plage entre amis — c''est ça la vie à Bodrum. Je suis énergique, positive et j''aime profiter de la vie. J''aimerais rencontrer quelqu''un d''indépendant, qui aime le sport et qui sait apprécier un dîner tranquille au bord de la mer.", "es": "Trabajo en el sector inmobiliario en Bodrum — desde villas de verano hasta casas de piedra para todo el año, me ocupo de todo tipo de propiedades. Crecí en Estambul pero me mudé a Bodrum hace cinco años y nunca pensé en volver. Mi rutina matutina es nadar en el mar y luego hacer ejercicio — empezar el día con esa energía me convierte en una persona completamente diferente. Los fines de semana son paseos en barco, caminatas por la naturaleza o barbacoas en la playa con amigos — así es la vida en Bodrum. Soy enérgica, positiva y disfruto de la vida. Me gustaría conocer a alguien independiente, que ame el deporte y que pueda disfrutar de una cena tranquila junto al mar."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/pelin_dogan_1.jpg'],
  country_code = 'TR',
  city_id = 'mugla',
  city_name = 'Muğla',
  current_country_code = 'TR',
  current_city_id = 'mugla',
  current_city_name = 'Muğla',
  interface_language = 'tr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000058';
