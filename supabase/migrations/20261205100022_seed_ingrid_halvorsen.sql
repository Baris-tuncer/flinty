-- Seed profile: Ingrid Halvorsen — Oslo, Norway (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000070',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'ingrid.halvorsen.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000070',
  'a0000000-0000-0000-0000-000000000070',
  'ingrid.halvorsen.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000070', 'email', 'ingrid.halvorsen.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Ingrid Halvorsen',
  date_of_birth = '1997-03-18',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as a financial advisor at a bank in Oslo, helping people plan their savings and investments. I studied economics in Bergen and moved to Oslo after graduation because that''s where the opportunities were — but I still miss the fjords and the quieter pace of the west coast. Outside of work I''m pretty active, I go hiking in Nordmarka on weekends, cross-country ski in winter, and I''ve recently gotten into bouldering at a climbing gym near Grünerløkka. I also love baking, especially kanelboller and skillingsboller, and my coworkers have learned to show up early on Mondays when I bring leftovers. I''m looking for someone genuine who enjoys both a cozy night in with a movie and a spontaneous weekend trip to the mountains — someone who values honesty and doesn''t play games.',
  bio_translations = '{"en": "I work as a financial advisor at a bank in Oslo, helping people plan their savings and investments. I studied economics in Bergen and moved to Oslo after graduation because that''s where the opportunities were — but I still miss the fjords and the quieter pace of the west coast. Outside of work I''m pretty active, I go hiking in Nordmarka on weekends, cross-country ski in winter, and I''ve recently gotten into bouldering at a climbing gym near Grünerløkka. I also love baking, especially kanelboller and skillingsboller, and my coworkers have learned to show up early on Mondays when I bring leftovers. I''m looking for someone genuine who enjoys both a cozy night in with a movie and a spontaneous weekend trip to the mountains — someone who values honesty and doesn''t play games.", "tr": "Oslo''da bir bankada finansal danışman olarak çalışıyorum, insanların birikim ve yatırımlarını planlamalarına yardımcı oluyorum. Bergen''de ekonomi okudum ve mezuniyet sonrası fırsatlar burada olduğu için Oslo''ya taşındım — ama hâlâ fiyortları ve batı kıyısının daha sakin temposunu özlüyorum. İş dışında oldukça aktifim, hafta sonları Nordmarka''da yürüyüş yapıyorum, kışın kros kayağı yapıyorum ve son zamanlarda Grünerløkka yakınlarındaki bir tırmanma salonunda boulder yapmaya başladım. Ayrıca fırıncılığı çok seviyorum, özellikle kanelboller ve skillingsboller, ve iş arkadaşlarım artakalan getirdiğim pazartesileri erkenden gelmeyi öğrendiler. İçten, hem bir filmle geçirilen rahat bir akşamdan hem de dağlara spontan bir hafta sonu gezisinden keyif alan birini arıyorum — dürüstlüğe değer veren ve oyun oynamayan birini.", "de": "Ich arbeite als Finanzberaterin bei einer Bank in Oslo und helfe Menschen bei der Planung ihrer Ersparnisse und Investitionen. Ich habe in Bergen Wirtschaft studiert und bin nach dem Abschluss nach Oslo gezogen, weil dort die Möglichkeiten waren — aber ich vermisse immer noch die Fjorde und das ruhigere Tempo der Westküste. Außerhalb der Arbeit bin ich ziemlich aktiv, ich wandere am Wochenende in Nordmarka, fahre im Winter Langlauf und habe vor kurzem mit Bouldern in einer Kletterhalle in der Nähe von Grünerløkka angefangen. Ich backe auch sehr gerne, besonders Kanelboller und Skillingsboller, und meine Kollegen haben gelernt, montags früh zu kommen, wenn ich Reste mitbringe. Ich suche jemanden Aufrichtiges, der sowohl einen gemütlichen Abend mit einem Film als auch einen spontanen Wochenendtrip in die Berge genießt — jemanden, der Ehrlichkeit schätzt und keine Spielchen spielt.", "fr": "Je travaille comme conseillère financière dans une banque à Oslo, j''aide les gens à planifier leur épargne et leurs investissements. J''ai étudié l''économie à Bergen et j''ai déménagé à Oslo après mon diplôme parce que c''est là que se trouvaient les opportunités — mais les fjords et le rythme plus calme de la côte ouest me manquent toujours. En dehors du travail je suis assez active, je fais de la randonnée à Nordmarka le week-end, du ski de fond en hiver, et je me suis récemment mise au bloc dans une salle d''escalade près de Grünerløkka. J''adore aussi la pâtisserie, surtout les kanelboller et skillingsboller, et mes collègues ont appris à arriver tôt le lundi quand j''apporte les restes. Je cherche quelqu''un de sincère qui apprécie autant une soirée cocooning devant un film qu''une escapade spontanée en montagne le week-end — quelqu''un qui valorise l''honnêteté et ne joue pas de jeux.", "es": "Trabajo como asesora financiera en un banco en Oslo, ayudando a las personas a planificar sus ahorros e inversiones. Estudié economía en Bergen y me mudé a Oslo después de graduarme porque ahí estaban las oportunidades — pero todavía extraño los fiordos y el ritmo más tranquilo de la costa oeste. Fuera del trabajo soy bastante activa, hago senderismo en Nordmarka los fines de semana, esquí de fondo en invierno, y recientemente empecé a hacer búlder en un rocódromo cerca de Grünerløkka. También me encanta hornear, especialmente kanelboller y skillingsboller, y mis compañeros de trabajo han aprendido a llegar temprano los lunes cuando llevo sobras. Busco a alguien genuino que disfrute tanto de una noche acogedora viendo una película como de una escapada espontánea a las montañas — alguien que valore la honestidad y no juegue juegos."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/ingrid_halvorsen_1.jpg'],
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
WHERE id = 'a0000000-0000-0000-0000-000000000070';
