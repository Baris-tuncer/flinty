-- Seed profile: Anastasia Volkova — Moscow, Russia / from Saint Petersburg (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000133',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'anastasia.volkova.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000133',
  'a0000000-0000-0000-0000-000000000133',
  'anastasia.volkova.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000133', 'email', 'anastasia.volkova.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Anastasia Volkova',
  date_of_birth = '1994-02-07',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work as an accountant at a consulting firm in Moscow, and I know that is not the most exciting opening line but the truth is I genuinely enjoy what I do — there is a satisfaction in making numbers balance that most people will never understand, and I have accepted that my idea of a good day at work involves spreadsheets and a third cup of tea rather than anything remotely glamorous. I grew up in Saint Petersburg and that city will always have my heart — the white nights in June, the canals, the way the whole city feels like a museum you are allowed to live inside — but Moscow is where my career took me and I have come to love its relentless energy, the way it never really sleeps and always feels like something is about to happen. I am a serious reader and I always have at least two books going at once, usually one novel and one nonfiction, and my apartment has more bookshelves than any reasonable person needs but I refuse to get rid of a single one because every book I own carries a memory of where I was when I read it. Winter is my favorite season and I know that sounds insane to most people but I grew up with Russian winters so anything above minus ten feels practically tropical to me — I love cross-country skiing on weekends outside the city and coming back to a warm apartment and a bowl of my grandmother''s borsch, which I have spent years trying to replicate and have finally gotten close enough that she would probably approve. I think the most underrated quality in a person is consistency — not the boring kind, but the kind where someone shows up the same way every time, says what they mean, and does what they say they will do.',
  bio_translations = '{
    "en": "I work as an accountant at a consulting firm in Moscow, and I know that is not the most exciting opening line but the truth is I genuinely enjoy what I do — there is a satisfaction in making numbers balance that most people will never understand, and I have accepted that my idea of a good day at work involves spreadsheets and a third cup of tea rather than anything remotely glamorous. I grew up in Saint Petersburg and that city will always have my heart — the white nights in June, the canals, the way the whole city feels like a museum you are allowed to live inside — but Moscow is where my career took me and I have come to love its relentless energy, the way it never really sleeps and always feels like something is about to happen. I am a serious reader and I always have at least two books going at once, usually one novel and one nonfiction, and my apartment has more bookshelves than any reasonable person needs but I refuse to get rid of a single one because every book I own carries a memory of where I was when I read it. Winter is my favorite season and I know that sounds insane to most people but I grew up with Russian winters so anything above minus ten feels practically tropical to me — I love cross-country skiing on weekends outside the city and coming back to a warm apartment and a bowl of my grandmother''s borsch, which I have spent years trying to replicate and have finally gotten close enough that she would probably approve. I think the most underrated quality in a person is consistency — not the boring kind, but the kind where someone shows up the same way every time, says what they mean, and does what they say they will do.",
    "tr": "Moskova''da bir danışmanlık firmasında muhasebeci olarak çalışıyorum ve bunun en heyecan verici açılış cümlesi olmadığını biliyorum ama gerçek şu ki yaptığım işten gerçekten keyif alıyorum — sayıları dengelemenin çoğu insanın asla anlamayacağı bir tatmini var ve işteki iyi bir gün fikrimin gösterişli bir şeyler yerine elektronik tablolar ve üçüncü fincan çayı içerdiğini kabul ettim. Saint Petersburg''da büyüdüm ve o şehir her zaman kalbimde olacak — Haziran''daki beyaz geceler, kanallar, tüm şehrin içinde yaşamanıza izin verilen bir müze gibi hissettirmesi — ama Moskova kariyerimin beni götürdüğü yer ve onun amansız enerjisini, asla gerçekten uyumamasını ve her zaman bir şeyler olacakmış gibi hissettirmesini sevmeye başladım. Ciddi bir okuyucuyum ve her zaman aynı anda en az iki kitap okuyorum, genellikle bir roman ve bir kurgu dışı, ve dairemde makul bir insanın ihtiyaç duyacağından fazla kitaplık var ama tek birinden bile kurtulmayı reddediyorum çünkü sahip olduğum her kitap onu okuduğumda nerede olduğumun bir anısını taşıyor. Kış en sevdiğim mevsim ve bunun çoğu insana çılgınca geldiğini biliyorum ama Rus kışlarıyla büyüdüm yani eksi onun üzerindeki her şey bana neredeyse tropikal geliyor — hafta sonları şehir dışında kros kayağı yapmayı ve sıcak bir daireye ve babaannemin borşçunun bir kasesine dönmeyi seviyorum, yıllardır onu taklit etmeye çalışıyorum ve sonunda muhtemelen onaylayacağı kadar yaklaştım. Bence bir insandaki en hafife alınan özellik tutarlılık — sıkıcı türden değil, birinin her seferinde aynı şekilde ortaya çıktığı, ne demek istediğini söylediği ve yapacağını söylediği şeyi yaptığı türden.",
    "de": "Ich arbeite als Buchhalterin bei einer Beratungsfirma in Moskau, und ich weiß dass das nicht die aufregendste Eröffnung ist aber die Wahrheit ist dass mir meine Arbeit wirklich Spaß macht — es gibt eine Zufriedenheit darin Zahlen ins Gleichgewicht zu bringen die die meisten Menschen nie verstehen werden, und ich habe akzeptiert dass meine Vorstellung von einem guten Arbeitstag Tabellen und eine dritte Tasse Tee beinhaltet statt irgendetwas auch nur annähernd Glamouröses. Ich bin in Sankt Petersburg aufgewachsen und diese Stadt wird immer mein Herz haben — die weißen Nächte im Juni, die Kanäle, die Art wie sich die ganze Stadt wie ein Museum anfühlt in dem man leben darf — aber Moskau ist wohin meine Karriere mich gebracht hat und ich habe seine unermüdliche Energie lieben gelernt, die Art wie es nie wirklich schläft und sich immer anfühlt als würde gleich etwas passieren. Ich bin eine ernsthafte Leserin und habe immer mindestens zwei Bücher gleichzeitig laufen, normalerweise einen Roman und ein Sachbuch, und meine Wohnung hat mehr Bücherregale als jede vernünftige Person braucht aber ich weigere mich auch nur eins loszuwerden weil jedes Buch das ich besitze eine Erinnerung daran trägt wo ich war als ich es gelesen habe. Winter ist meine Lieblingsjahreszeit und ich weiß das klingt für die meisten Menschen verrückt aber ich bin mit russischen Wintern aufgewachsen also fühlt sich alles über minus zehn für mich praktisch tropisch an — ich liebe es an Wochenenden außerhalb der Stadt Langlauf zu machen und in eine warme Wohnung zurückzukommen mit einer Schüssel Borschtsch meiner Großmutter, den ich jahrelang versucht habe nachzumachen und endlich nah genug dran bin dass sie wahrscheinlich zustimmen würde. Ich denke die am meisten unterschätzte Eigenschaft bei einem Menschen ist Beständigkeit — nicht die langweilige Art, sondern die Art wo jemand jedes Mal auf die gleiche Weise auftaucht, sagt was er meint und tut was er sagt.",
    "fr": "Je travaille comme comptable dans un cabinet de conseil à Moscou, et je sais que ce n''est pas l''accroche la plus excitante mais la vérité c''est que j''aime vraiment ce que je fais — il y a une satisfaction à équilibrer les chiffres que la plupart des gens ne comprendront jamais, et j''ai accepté que mon idée d''une bonne journée de travail implique des tableurs et une troisième tasse de thé plutôt que quoi que ce soit de glamour. J''ai grandi à Saint-Pétersbourg et cette ville aura toujours mon cœur — les nuits blanches en juin, les canaux, la façon dont toute la ville ressemble à un musée dans lequel on a le droit de vivre — mais Moscou est là où ma carrière m''a menée et j''ai appris à aimer son énergie implacable, la façon dont elle ne dort jamais vraiment et donne toujours l''impression que quelque chose est sur le point de se passer. Je suis une lectrice sérieuse et j''ai toujours au moins deux livres en cours en même temps, généralement un roman et un essai, et mon appartement a plus d''étagères que toute personne raisonnable n''en a besoin mais je refuse de me débarrasser d''un seul parce que chaque livre que je possède porte le souvenir de l''endroit où j''étais quand je l''ai lu. L''hiver est ma saison préférée et je sais que ça semble fou pour la plupart des gens mais j''ai grandi avec les hivers russes donc tout ce qui est au-dessus de moins dix me semble pratiquement tropical — j''adore faire du ski de fond le week-end en dehors de la ville et revenir dans un appartement chaud avec un bol du bortsch de ma grand-mère, que j''ai passé des années à essayer de reproduire et dont je me suis enfin assez approchée pour qu''elle approuverait probablement. Je pense que la qualité la plus sous-estimée chez une personne c''est la constance — pas le genre ennuyeux, mais le genre où quelqu''un se montre de la même façon à chaque fois, dit ce qu''il pense et fait ce qu''il dit qu''il fera.",
    "es": "Trabajo como contadora en una firma de consultoría en Moscú, y sé que no es la frase de apertura más emocionante pero la verdad es que genuinamente disfruto lo que hago — hay una satisfacción en hacer que los números cuadren que la mayoría de las personas nunca entenderán, y he aceptado que mi idea de un buen día de trabajo involucra hojas de cálculo y una tercera taza de té en lugar de algo remotamente glamuroso. Crecí en San Petersburgo y esa ciudad siempre tendrá mi corazón — las noches blancas en junio, los canales, la forma en que toda la ciudad se siente como un museo dentro del cual te permiten vivir — pero Moscú es donde mi carrera me llevó y he llegado a amar su energía implacable, la forma en que nunca realmente duerme y siempre se siente como si algo estuviera a punto de pasar. Soy una lectora seria y siempre tengo al menos dos libros en marcha al mismo tiempo, generalmente una novela y uno de no ficción, y mi apartamento tiene más estanterías de las que cualquier persona razonable necesita pero me niego a deshacerme de una sola porque cada libro que tengo lleva un recuerdo de dónde estaba cuando lo leí. El invierno es mi estación favorita y sé que eso suena loco para la mayoría pero crecí con los inviernos rusos así que cualquier cosa por encima de menos diez me parece prácticamente tropical — me encanta hacer esquí de fondo los fines de semana fuera de la ciudad y volver a un apartamento cálido con un tazón del borsch de mi abuela, que he pasado años intentando replicar y finalmente me he acercado lo suficiente como para que probablemente aprobaría. Creo que la cualidad más subestimada en una persona es la consistencia — no del tipo aburrido, sino del tipo donde alguien se presenta de la misma manera cada vez, dice lo que quiere decir y hace lo que dice que hará."
  }'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/anastasia_volkova_1.jpg'],
  country_code = 'RU',
  city_id = 'saint-petersburg',
  city_name = 'Saint Petersburg',
  current_country_code = 'RU',
  current_city_id = 'moscow',
  current_city_name = 'Moscow',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000133';
