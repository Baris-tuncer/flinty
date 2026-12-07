-- Seed profile: Clara Dubois — Brussels, Belgium (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000090',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'clara.dubois.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000090',
  'a0000000-0000-0000-0000-000000000090',
  'clara.dubois.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000090', 'email', 'clara.dubois.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Clara Dubois',
  date_of_birth = '1995-08-14',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I am a veterinarian working at a small animal clinic just outside Brussels and honestly I cannot imagine doing anything else with my life — there is nothing better than helping a sick animal get better and seeing the relief on their owner''s face. I grew up in the Wallonian countryside near Namur which is probably why I have always felt more at home around farms and open fields than in big cities, but Brussels has its charm and I have found my rhythm here over the years. Outside of work I spend a lot of time outdoors; I go horseback riding on weekends at a stable in the Ardennes, I love hiking through the Sonian Forest, and in the summer I grow my own vegetables and herbs in my little garden which makes me feel like a proper countryside grandma and I am completely fine with that. I also volunteer at an animal shelter once a month because I genuinely believe every animal deserves a good home. My friends always joke that my apartment smells like a pet shop because I have two cats and a rescue dog, but I would not have it any other way. I am looking for someone down to earth and genuine, someone who does not mind getting their boots dirty on a weekend walk and who appreciates the quieter side of life as much as the fun nights out.',
  bio_translations = '{"en": "I am a veterinarian working at a small animal clinic just outside Brussels and honestly I cannot imagine doing anything else with my life — there is nothing better than helping a sick animal get better and seeing the relief on their owner''s face. I grew up in the Wallonian countryside near Namur which is probably why I have always felt more at home around farms and open fields than in big cities, but Brussels has its charm and I have found my rhythm here over the years. Outside of work I spend a lot of time outdoors; I go horseback riding on weekends at a stable in the Ardennes, I love hiking through the Sonian Forest, and in the summer I grow my own vegetables and herbs in my little garden which makes me feel like a proper countryside grandma and I am completely fine with that. I also volunteer at an animal shelter once a month because I genuinely believe every animal deserves a good home. My friends always joke that my apartment smells like a pet shop because I have two cats and a rescue dog, but I would not have it any other way. I am looking for someone down to earth and genuine, someone who does not mind getting their boots dirty on a weekend walk and who appreciates the quieter side of life as much as the fun nights out.", "tr": "Brüksel''in hemen dışında küçük bir hayvan kliniğinde veteriner olarak çalışıyorum ve dürüst olmak gerekirse hayatımda başka bir şey yapmayı hayal edemiyorum — hasta bir hayvanın iyileşmesine yardımcı olmaktan ve sahibinin yüzündeki rahatlığı görmekten daha iyi bir şey yok. Namur yakınlarında Valon kırsalında büyüdüm, muhtemelen bu yüzden çiftliklerin ve açık alanların arasında kendimi büyük şehirlerden daha çok evimde hissettim, ama Brüksel''in kendine has bir çekiciliği var ve yıllar içinde burada kendi ritmimi buldum. İş dışında zamanımın çoğunu açık havada geçiriyorum; hafta sonları Ardenler''deki bir ahırda ata biniyorum, Sonian Ormanı''nda yürüyüş yapmayı seviyorum ve yazın küçük bahçemde kendi sebzelerimi ve bitkilerimi yetiştiriyorum ki bu beni tam bir köylü nine gibi hissettiriyor ve bununla tamamen barışığım. Ayda bir hayvan barınağında gönüllülük yapıyorum çünkü her hayvanın iyi bir yuvayı hak ettiğine gerçekten inanıyorum. Arkadaşlarım dairemim pet shop gibi koktuğunu söylüyor çünkü iki kedim ve bir sahiplendiğim köpeğim var, ama başka türlüsünü istemezdim. Ayakları yere basan ve samimi birini arıyorum, hafta sonu yürüyüşünde botlarını kirletmekten çekinmeyen ve hayatın sessiz tarafını eğlenceli geceler kadar takdir eden birini.", "de": "Ich bin Tierärztin und arbeite in einer kleinen Tierklinik etwas außerhalb von Brüssel und ehrlich gesagt kann ich mir nicht vorstellen etwas anderes mit meinem Leben zu machen — es gibt nichts Besseres als einem kranken Tier zu helfen und die Erleichterung im Gesicht des Besitzers zu sehen. Ich bin auf dem wallonischen Land in der Nähe von Namur aufgewachsen, weshalb ich mich zwischen Bauernhöfen und offenen Feldern wahrscheinlich immer wohler gefühlt habe als in Großstädten, aber Brüssel hat seinen Charme und ich habe über die Jahre meinen Rhythmus hier gefunden. Außerhalb der Arbeit verbringe ich viel Zeit draußen; ich gehe am Wochenende in einem Stall in den Ardennen reiten, ich liebe Wanderungen durch den Sonianwald und im Sommer baue ich in meinem kleinen Garten eigenes Gemüse und Kräuter an was mich wie eine richtige Landoma fühlen lässt und ich bin völlig okay damit. Ich arbeite auch einmal im Monat ehrenamtlich in einem Tierheim weil ich wirklich glaube dass jedes Tier ein gutes Zuhause verdient. Meine Freunde scherzen immer dass meine Wohnung wie eine Zoohandlung riecht weil ich zwei Katzen und einen Hund aus dem Tierheim habe, aber ich würde es nicht anders wollen. Ich suche jemanden Bodenständiges und Echtes, jemanden dem es nichts ausmacht bei einem Wochenendspaziergang dreckige Stiefel zu bekommen und der die ruhigere Seite des Lebens genauso schätzt wie die lustigen Abende unterwegs.", "fr": "Je suis vétérinaire dans une petite clinique animale juste en dehors de Bruxelles et honnêtement je ne peux pas imaginer faire autre chose de ma vie — il n''y a rien de mieux que d''aider un animal malade à se rétablir et de voir le soulagement sur le visage de son propriétaire. J''ai grandi à la campagne wallonne près de Namur ce qui explique probablement pourquoi je me suis toujours sentie plus chez moi entourée de fermes et de champs que dans les grandes villes, mais Bruxelles a son charme et j''ai trouvé mon rythme ici au fil des années. En dehors du travail je passe beaucoup de temps dehors ; je fais de l''équitation le week-end dans un manège dans les Ardennes, j''adore randonner dans la Forêt de Soignes, et en été je cultive mes propres légumes et herbes dans mon petit jardin ce qui me donne l''impression d''être une vraie mamie de campagne et ça me va très bien. Je fais aussi du bénévolat dans un refuge animalier une fois par mois parce que je crois sincèrement que chaque animal mérite un bon foyer. Mes amis plaisantent toujours en disant que mon appartement sent l''animalerie parce que j''ai deux chats et un chien adopté, mais je ne changerais rien. Je cherche quelqu''un de terre-à-terre et sincère, quelqu''un qui ne craint pas de salir ses bottes lors d''une balade du week-end et qui apprécie le côté calme de la vie autant que les soirées animées.", "es": "Soy veterinaria y trabajo en una pequeña clínica de animales a las afueras de Bruselas y honestamente no puedo imaginarme haciendo otra cosa con mi vida — no hay nada mejor que ayudar a un animal enfermo a recuperarse y ver el alivio en la cara de su dueño. Crecí en el campo valón cerca de Namur, lo que probablemente explica por qué siempre me he sentido más en casa rodeada de granjas y campos abiertos que en grandes ciudades, pero Bruselas tiene su encanto y he encontrado mi ritmo aquí con los años. Fuera del trabajo paso mucho tiempo al aire libre; monto a caballo los fines de semana en un establo en las Ardenas, me encanta hacer senderismo por el Bosque de Soignes, y en verano cultivo mis propias verduras y hierbas en mi pequeño jardín lo que me hace sentir como una abuela de campo y estoy completamente bien con eso. También hago voluntariado en un refugio de animales una vez al mes porque genuinamente creo que cada animal merece un buen hogar. Mis amigos siempre bromean diciendo que mi apartamento huele a tienda de mascotas porque tengo dos gatos y un perro adoptado, pero no lo cambiaría por nada. Busco a alguien con los pies en la tierra y genuino, alguien a quien no le importe ensuciarse las botas en un paseo de fin de semana y que aprecie el lado tranquilo de la vida tanto como las noches divertidas."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/clara_dubois_1.jpg'],
  country_code = 'BE',
  city_id = 'brussels',
  city_name = 'Brussels',
  current_country_code = 'BE',
  current_city_id = 'brussels',
  current_city_name = 'Brussels',
  interface_language = 'fr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000090';
