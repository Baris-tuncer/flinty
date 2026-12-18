-- Seed profile: Lucía Fernández — Buenos Aires, Argentina (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000117',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'lucia.fernandez.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000117',
  'a0000000-0000-0000-0000-000000000117',
  'lucia.fernandez.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000117', 'email', 'lucia.fernandez.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Lucía Fernández',
  date_of_birth = '1982-07-03',
  gender = 'woman',
  orientation = 'straight',
  bio = 'Nací y crecí en Buenos Aires y aunque viajé bastante por el mundo siempre vuelvo a esta ciudad porque tiene algo que no encontré en ningún otro lugar — esa energía que se siente caminando por Palermo a las once de la noche un martes cualquiera, con los restaurantes llenos y la gente charlando en las veredas como si el tiempo no existiera. Trabajo como directora de arte en publicidad y es un trabajo que me apasiona porque cada proyecto es un mundo nuevo, y después de casi veinte años en la industria sigo sintiendo esa adrenalina cuando una idea finalmente cobra forma y la ves en la calle. El tango es parte de mi vida desde que tengo memoria porque mi abuela me llevaba a las milongas de San Telmo cuando era chica, y aunque no bailo tanto como antes todavía voy a escuchar orquestas en vivo y esa música me sigue emocionando como el primer día. Los domingos son sagrados para mí — mercado de San Telmo por la mañana, asado en casa de mis viejos al mediodía donde se junta toda la familia, y a la tarde mate en la terraza con un buen libro o simplemente mirando el cielo de Buenos Aires que tiene esos atardeceres rosados que no existen en ningún otro lado. Me encanta el cine, especialmente el cine argentino e italiano, y tengo la costumbre de ir sola al cine entre semana que es uno de mis pequeños placeres secretos. Los porteños tenemos fama de hablar mucho y es verdad, pero lo que más me gusta de una buena conversación es cuando alguien te cuenta algo que te cambia la forma de ver las cosas, y esos momentos son los que más valoro.',
  bio_translations = '{"en": "I was born and raised in Buenos Aires and although I have traveled quite a bit around the world I always come back to this city because it has something I have not found anywhere else — that energy you feel walking through Palermo at eleven at night on any random Tuesday, with the restaurants full and people chatting on the sidewalks as if time did not exist. I work as an art director in advertising and it is a job I am passionate about because every project is a new world, and after almost twenty years in the industry I still feel that adrenaline when an idea finally takes shape and you see it on the street. Tango has been part of my life for as long as I can remember because my grandmother used to take me to the milongas in San Telmo when I was a little girl, and although I do not dance as much as I used to I still go to listen to live orchestras and that music still moves me like the first day. Sundays are sacred to me — San Telmo market in the morning, asado at my parents'' house at noon where the whole family gets together, and in the afternoon mate on the terrace with a good book or just watching the Buenos Aires sky with those pink sunsets that do not exist anywhere else. I love cinema, especially Argentine and Italian cinema, and I have a habit of going to the movies alone during the week which is one of my little secret pleasures. We porteños have a reputation for talking a lot and it is true, but what I love most about a good conversation is when someone tells you something that changes the way you see things, and those moments are the ones I value the most.", "tr": "Buenos Aires''te doğup büyüdüm ve dünyayı epeyce gezmiş olmama rağmen her zaman bu şehre geri dönüyorum çünkü başka hiçbir yerde bulamadığım bir şeyi var — herhangi bir salı gecesi saat on birde Palermo''da yürürken hissettiğiniz o enerji, restoranlar dolu, insanlar kaldırımlarda zaman yokmuş gibi sohbet ediyor. Reklamcılıkta sanat yönetmeni olarak çalışıyorum ve bu işe tutkuyla bağlıyım çünkü her proje yeni bir dünya, ve sektörde neredeyse yirmi yıldan sonra bir fikir nihayet şekillenip sokakta gördüğünüzde hâlâ o adrenalini hissediyorum. Tango hatırlayabildiğim günden beri hayatımın bir parçası çünkü büyükannem beni küçükken San Telmo''daki milongalara götürürdü, ve eskisi kadar dans etmesem de hâlâ canlı orkestra dinlemeye gidiyorum ve o müzik beni ilk günkü gibi duygulandırmaya devam ediyor. Pazar günleri benim için kutsal — sabah San Telmo pazarı, öğlen ailemin evinde tüm ailenin toplandığı asado, öğleden sonra terasta iyi bir kitapla mate ya da sadece başka hiçbir yerde olmayan o pembe gün batımlarıyla Buenos Aires gökyüzünü seyretmek. Sinemayı çok seviyorum, özellikle Arjantin ve İtalyan sinemasını, ve hafta içi tek başıma sinemaya gitme alışkanlığım var ki bu benim küçük gizli zevklerimden biri. Biz porteñoların çok konuşmakla ünü var ve bu doğru, ama iyi bir sohbette en çok sevdiğim şey birinin size bir şeylere bakış açınızı değiştiren bir şey anlatması ve bu anlar benim en çok değer verdiğim anlar.", "de": "Ich bin in Buenos Aires geboren und aufgewachsen und obwohl ich ziemlich viel um die Welt gereist bin komme ich immer wieder in diese Stadt zurück weil sie etwas hat das ich nirgendwo anders gefunden habe — diese Energie die man spürt wenn man an einem beliebigen Dienstag um elf Uhr nachts durch Palermo läuft, die Restaurants voll und die Leute auf den Gehwegen plaudernd als ob es keine Zeit gäbe. Ich arbeite als Art Directorin in der Werbung und es ist ein Job der mich begeistert weil jedes Projekt eine neue Welt ist, und nach fast zwanzig Jahren in der Branche spüre ich immer noch dieses Adrenalin wenn eine Idee endlich Form annimmt und man sie auf der Straße sieht. Tango ist Teil meines Lebens solange ich mich erinnern kann weil meine Großmutter mich als kleines Mädchen zu den Milongas in San Telmo mitnahm, und obwohl ich nicht mehr so viel tanze wie früher gehe ich immer noch Live-Orchester hören und diese Musik bewegt mich immer noch wie am ersten Tag. Sonntage sind mir heilig — San Telmo Markt am Morgen, Asado bei meinen Eltern zu Mittag wo die ganze Familie zusammenkommt, und am Nachmittag Mate auf der Terrasse mit einem guten Buch oder einfach den Himmel von Buenos Aires beobachten mit diesen rosa Sonnenuntergängen die es nirgendwo anders gibt. Ich liebe Kino, besonders argentinisches und italienisches Kino, und ich habe die Gewohnheit unter der Woche alleine ins Kino zu gehen was eines meiner kleinen geheimen Vergnügen ist. Wir Porteños haben den Ruf viel zu reden und das stimmt, aber was ich an einem guten Gespräch am meisten liebe ist wenn jemand dir etwas erzählt das deine Sichtweise verändert, und diese Momente sind die die ich am meisten schätze.", "fr": "Je suis née et j''ai grandi à Buenos Aires et bien que j''aie pas mal voyagé à travers le monde je reviens toujours dans cette ville parce qu''elle a quelque chose que je n''ai trouvé nulle part ailleurs — cette énergie que l''on ressent en marchant dans Palermo à onze heures du soir un mardi quelconque, les restaurants pleins et les gens qui discutent sur les trottoirs comme si le temps n''existait pas. Je travaille comme directrice artistique dans la publicité et c''est un métier qui me passionne parce que chaque projet est un nouveau monde, et après presque vingt ans dans l''industrie je ressens toujours cette adrénaline quand une idée prend enfin forme et qu''on la voit dans la rue. Le tango fait partie de ma vie depuis toujours parce que ma grand-mère m''emmenait aux milongas de San Telmo quand j''étais petite, et même si je ne danse plus autant qu''avant je vais toujours écouter des orchestres en direct et cette musique m''émeut toujours comme au premier jour. Les dimanches sont sacrés pour moi — marché de San Telmo le matin, asado chez mes parents à midi où toute la famille se réunit, et l''après-midi maté sur la terrasse avec un bon livre ou simplement en regardant le ciel de Buenos Aires avec ces couchers de soleil roses qui n''existent nulle part ailleurs. J''adore le cinéma, surtout le cinéma argentin et italien, et j''ai l''habitude d''aller au cinéma seule en semaine ce qui est un de mes petits plaisirs secrets. Nous les porteños avons la réputation de beaucoup parler et c''est vrai, mais ce que j''aime le plus dans une bonne conversation c''est quand quelqu''un te raconte quelque chose qui change ta façon de voir les choses, et ces moments sont ceux que je valorise le plus.", "es": "Nací y crecí en Buenos Aires y aunque viajé bastante por el mundo siempre vuelvo a esta ciudad porque tiene algo que no encontré en ningún otro lugar — esa energía que se siente caminando por Palermo a las once de la noche un martes cualquiera, con los restaurantes llenos y la gente charlando en las veredas como si el tiempo no existiera. Trabajo como directora de arte en publicidad y es un trabajo que me apasiona porque cada proyecto es un mundo nuevo, y después de casi veinte años en la industria sigo sintiendo esa adrenalina cuando una idea finalmente cobra forma y la ves en la calle. El tango es parte de mi vida desde que tengo memoria porque mi abuela me llevaba a las milongas de San Telmo cuando era chica, y aunque no bailo tanto como antes todavía voy a escuchar orquestas en vivo y esa música me sigue emocionando como el primer día. Los domingos son sagrados para mí — mercado de San Telmo por la mañana, asado en casa de mis viejos al mediodía donde se junta toda la familia, y a la tarde mate en la terraza con un buen libro o simplemente mirando el cielo de Buenos Aires que tiene esos atardeceres rosados que no existen en ningún otro lado. Me encanta el cine, especialmente el cine argentino e italiano, y tengo la costumbre de ir sola al cine entre semana que es uno de mis pequeños placeres secretos. Los porteños tenemos fama de hablar mucho y es verdad, pero lo que más me gusta de una buena conversación es cuando alguien te cuenta algo que te cambia la forma de ver las cosas, y esos momentos son los que más valoro."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/lucia_fernandez_1.jpg'],
  country_code = 'AR',
  city_id = 'buenos_aires',
  city_name = 'Buenos Aires',
  current_country_code = 'AR',
  current_city_id = 'buenos_aires',
  current_city_name = 'Buenos Aires',
  interface_language = 'es',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000117';
