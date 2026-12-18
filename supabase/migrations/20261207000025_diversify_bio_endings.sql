-- Diversify bio endings: replace repetitive "I am looking for someone..." pattern
-- with unique, personality-fitting closings for each profile

CREATE OR REPLACE FUNCTION _replace_last_sentence(original text, new_ending text)
RETURNS text AS $$
DECLARE
  last_period_pos int := 0;
  i int;
BEGIN
  IF original IS NULL OR length(original) < 3 THEN
    RETURN COALESCE(original, new_ending);
  END IF;
  FOR i IN REVERSE (length(original) - 2)..1 LOOP
    IF substring(original from i for 2) = '. ' THEN
      last_period_pos := i;
      EXIT;
    END IF;
  END LOOP;
  IF last_period_pos > 0 THEN
    RETURN left(original, last_period_pos + 1) || new_ending;
  ELSE
    RETURN original;
  END IF;
END;
$$ LANGUAGE plpgsql;

-- 1. Yassine El Amrani (084) — Brussels, DJ/producer
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Music is probably the most honest language there is because you cannot fake how a beat makes you feel, and that is why I trust it more than words.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Music is probably the most honest language there is because you cannot fake how a beat makes you feel, and that is why I trust it more than words.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Müzik muhtemelen var olan en dürüst dil çünkü bir ritmin sana nasıl hissettirdiğini taklit edemezsin ve bu yüzden ona kelimelerden daha çok güveniyorum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Musik ist wahrscheinlich die ehrlichste Sprache die es gibt weil man nicht vortäuschen kann wie einen ein Beat fühlen lässt und deshalb vertraue ich ihr mehr als Worten.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'La musique est probablement le langage le plus honnête qui existe parce qu''on ne peut pas simuler ce qu''un beat te fait ressentir et c''est pour ça que je lui fais plus confiance qu''aux mots.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'La música es probablemente el lenguaje más honesto que existe porque no puedes fingir cómo te hace sentir un beat y por eso confío más en ella que en las palabras.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000084';

-- 2. Giulia Ferretti (085) — Rome, food blogger
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'My nonna always said that the secret to a good life is to eat well and laugh often, and honestly I have never found better advice than that.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'My nonna always said that the secret to a good life is to eat well and laugh often, and honestly I have never found better advice than that.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Nonna''m her zaman iyi bir hayatın sırrının iyi yemek yemek ve sık sık gülmek olduğunu söylerdi ve dürüst olmak gerekirse bundan daha iyi bir tavsiye bulamadım.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Meine Nonna hat immer gesagt das Geheimnis eines guten Lebens ist gut zu essen und oft zu lachen und ehrlich gesagt habe ich nie einen besseren Rat gefunden.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Ma nonna disait toujours que le secret d''une bonne vie c''est de bien manger et de rire souvent et honnêtement je n''ai jamais trouvé de meilleur conseil.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Mi nonna siempre decía que el secreto de una buena vida es comer bien y reír seguido y honestamente nunca he encontrado un mejor consejo.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000085';

-- 3. Nour El-Masri (086) — Berlin, artist
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Berlin is probably the only city in the world where you can go to a gallery opening in Mitte, grab döner in Kreuzberg, and end up at an underground techno night in Friedrichshain all in the same evening, and I love that about this place.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Berlin is probably the only city in the world where you can go to a gallery opening in Mitte, grab döner in Kreuzberg, and end up at an underground techno night in Friedrichshain all in the same evening, and I love that about this place.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Berlin muhtemelen dünyada bir akşamda Mitte''de galeri açılışına gidip Kreuzberg''de döner alıp Friedrichshain''de yeraltı techno gecesinde bitirebileceğin tek şehir ve bu yerin bu yanını çok seviyorum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Berlin ist wahrscheinlich die einzige Stadt der Welt in der man an einem Abend zu einer Galerieeröffnung in Mitte gehen, Döner in Kreuzberg holen und in einer Underground-Techno-Nacht in Friedrichshain landen kann und ich liebe das an diesem Ort.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Berlin est probablement la seule ville au monde où tu peux aller à un vernissage à Mitte, prendre un döner à Kreuzberg et finir à une soirée techno underground à Friedrichshain le même soir et j''adore ça de cet endroit.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Berlín es probablemente la única ciudad del mundo donde puedes ir a una inauguración de galería en Mitte, agarrar un döner en Kreuzberg y terminar en una noche techno underground en Friedrichshain todo en la misma noche y amo eso de este lugar.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000086';

-- 4. Ana Petrović (087) — Zagreb, psychologist
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Being a psychologist has made me a much better listener than I ever expected to become, and my friends joke that having coffee with me is like a free therapy session which I take as a compliment.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Being a psychologist has made me a much better listener than I ever expected to become, and my friends joke that having coffee with me is like a free therapy session which I take as a compliment.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Psikolog olmak beni beklemediğim kadar iyi bir dinleyici yaptı ve arkadaşlarım benimle kahve içmenin ücretsiz terapi seansı gibi olduğunu söylüyor ki bunu iltifat olarak alıyorum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Psychologin zu sein hat mich zu einer viel besseren Zuhörerin gemacht als ich je erwartet hätte und meine Freunde scherzen dass ein Kaffee mit mir wie eine kostenlose Therapiesitzung ist was ich als Kompliment nehme.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Être psychologue m''a rendue bien meilleure auditrice que je ne l''aurais jamais imaginé et mes amis plaisantent en disant que prendre un café avec moi c''est comme une séance de thérapie gratuite ce que je prends comme un compliment.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Ser psicóloga me ha convertido en mucho mejor oyente de lo que nunca esperé y mis amigos bromean diciendo que tomar un café conmigo es como una sesión de terapia gratis lo cual me lo tomo como un cumplido.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000087';

-- 5. Fatima Al-Khalil (088) — Istanbul, language teacher
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Speaking four languages has shown me that the same thought can feel completely different depending on which language you express it in, and I find that endlessly fascinating.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Speaking four languages has shown me that the same thought can feel completely different depending on which language you express it in, and I find that endlessly fascinating.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Dört dil konuşmak bana aynı düşüncenin hangi dilde ifade ettiğine bağlı olarak tamamen farklı hissettirebildiğini gösterdi ve bunu sonsuz derecede büyüleyici buluyorum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Vier Sprachen zu sprechen hat mir gezeigt dass derselbe Gedanke sich je nach Sprache in der man ihn ausdrückt völlig anders anfühlen kann und das finde ich endlos faszinierend.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Parler quatre langues m''a montré que la même pensée peut sembler complètement différente selon la langue dans laquelle on l''exprime et je trouve ça infiniment fascinant.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Hablar cuatro idiomas me ha mostrado que el mismo pensamiento puede sentirse completamente diferente dependiendo del idioma en que lo expreses y encuentro eso infinitamente fascinante.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000088';

-- 6. Sofia Nikolaidis (089) — London, dancer
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Dance taught me that vulnerability is not weakness but the bravest thing you can do, and I try to carry that lesson into every part of my life.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Dance taught me that vulnerability is not weakness but the bravest thing you can do, and I try to carry that lesson into every part of my life.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Dans bana savunmasızlığın zayıflık değil yapabileceğin en cesur şey olduğunu öğretti ve bu dersi hayatımın her alanına taşımaya çalışıyorum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Tanzen hat mir beigebracht dass Verletzlichkeit keine Schwäche ist sondern das Mutigste was man tun kann und ich versuche diese Lektion in jeden Teil meines Lebens mitzunehmen.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'La danse m''a appris que la vulnérabilité n''est pas de la faiblesse mais la chose la plus courageuse qu''on puisse faire et j''essaie de porter cette leçon dans chaque partie de ma vie.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'La danza me enseñó que la vulnerabilidad no es debilidad sino lo más valiente que puedes hacer e intento llevar esa lección a cada parte de mi vida.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000089';

-- 7. Clara Dubois (090) — Bordeaux, veterinarian
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'There is nothing quite like the feeling of helping a nervous farmer at three in the morning deliver a calf safely and then driving home through the vineyards as the sun comes up — those are the moments that remind me why I chose this life.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'There is nothing quite like the feeling of helping a nervous farmer at three in the morning deliver a calf safely and then driving home through the vineyards as the sun comes up — those are the moments that remind me why I chose this life.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Gece üçte gergin bir çiftçiye güvenli bir şekilde buzağı doğurtup sonra güneş doğarken üzüm bağlarının arasından eve sürmek gibi bir his yok — bu anlar bu hayatı neden seçtiğimi hatırlatıyor.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Es gibt nichts Vergleichbares als einem nervösen Bauern um drei Uhr morgens bei der sicheren Geburt eines Kalbes zu helfen und dann im Sonnenaufgang durch die Weinberge nach Hause zu fahren — das sind die Momente die mich daran erinnern warum ich dieses Leben gewählt habe.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Il n''y a rien de comparable au sentiment d''aider un fermier nerveux à trois heures du matin à mettre bas un veau en sécurité puis de rentrer à travers les vignobles au lever du soleil — ce sont ces moments qui me rappellent pourquoi j''ai choisi cette vie.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'No hay nada como la sensación de ayudar a un granjero nervioso a las tres de la mañana a que nazca un ternero sano y luego conducir a casa entre los viñedos mientras sale el sol — esos son los momentos que me recuerdan por qué elegí esta vida.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000090';

-- 8. Khalid Bazzi (091) — Doha, businessman
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'My father taught me that true success is not about what you accumulate but about what you build that lasts, and I carry that philosophy with me in everything I do.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'My father taught me that true success is not about what you accumulate but about what you build that lasts, and I carry that philosophy with me in everything I do.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Babam bana gerçek başarının biriktirdiklerin değil kalıcı olan şeyi inşa etmen olduğunu öğretti ve bu felsefeyi yaptığım her şeyde yanımda taşıyorum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Mein Vater hat mir beigebracht dass wahrer Erfolg nicht darin besteht was man ansammelt sondern was man aufbaut das Bestand hat und ich trage diese Philosophie in allem was ich tue mit mir.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Mon père m''a appris que le vrai succès n''est pas ce qu''on accumule mais ce qu''on construit qui dure et je porte cette philosophie avec moi dans tout ce que je fais.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Mi padre me enseñó que el verdadero éxito no se trata de lo que acumulas sino de lo que construyes que perdura y llevo esa filosofía conmigo en todo lo que hago.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000091';

-- 9. Min-Jun Park (092) — Seoul, CS/game dev
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Seoul at two in the morning is honestly one of my favorite versions of this city — the neon lights, the smell of tteokbokki from the street vendors, the energy of people still out living their lives, it just hits different.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Seoul at two in the morning is honestly one of my favorite versions of this city — the neon lights, the smell of tteokbokki from the street vendors, the energy of people still out living their lives, it just hits different.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Sabahın ikisinde Seul dürüst olmak gerekirse bu şehrin en sevdiğim hallerinden biri — neon ışıklar, sokak satıcılarından gelen tteokbokki kokusu, hâlâ dışarıda hayatını yaşayan insanların enerjisi, bambaşka bir his.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Seoul um zwei Uhr morgens ist ehrlich gesagt eine meiner Lieblingsversionen dieser Stadt — die Neonlichter, der Geruch von Tteokbokki von den Straßenständen, die Energie der Leute die immer noch draußen sind und ihr Leben leben, das trifft einfach anders.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Séoul à deux heures du matin est honnêtement une de mes versions préférées de cette ville — les néons, l''odeur de tteokbokki des vendeurs de rue, l''énergie des gens encore dehors à vivre leur vie, c''est juste différent.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Seúl a las dos de la mañana es honestamente una de mis versiones favoritas de esta ciudad — las luces de neón, el olor a tteokbokki de los vendedores callejeros, la energía de la gente todavía afuera viviendo sus vidas, simplemente se siente diferente.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000092';

-- 10. Matti Korhonen (093) — Helsinki, graphic designer
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Finnish people have this concept called sisu which roughly means quiet determination and inner strength, and I think that describes me pretty well — I am not the loudest person in the room but I always finish what I start.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Finnish people have this concept called sisu which roughly means quiet determination and inner strength, and I think that describes me pretty well — I am not the loudest person in the room but I always finish what I start.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Finlilerin sisu diye bir kavramı var ki kabaca sessiz kararlılık ve iç güç anlamına gelir ve bence bu beni oldukça iyi tanımlıyor — odadaki en gürültülü kişi değilim ama başladığım şeyi her zaman bitiririm.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Finnen haben dieses Konzept namens Sisu was ungefähr stille Entschlossenheit und innere Stärke bedeutet und ich denke das beschreibt mich ziemlich gut — ich bin nicht die lauteste Person im Raum aber ich bringe immer zu Ende was ich anfange.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Les Finlandais ont ce concept appelé sisu qui signifie à peu près détermination tranquille et force intérieure et je pense que ça me décrit plutôt bien — je ne suis pas la personne la plus bruyante de la pièce mais je finis toujours ce que je commence.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Los finlandeses tienen este concepto llamado sisu que significa aproximadamente determinación silenciosa y fuerza interior y creo que me describe bastante bien — no soy la persona más ruidosa del salón pero siempre termino lo que empiezo.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000093';

-- 11. Alejandro Vidal (094) — Buenos Aires, economist
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Buenos Aires is a city that teaches you to argue passionately about everything from politics to football to the best way to make an asado, and I would not have it any other way.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Buenos Aires is a city that teaches you to argue passionately about everything from politics to football to the best way to make an asado, and I would not have it any other way.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Buenos Aires sana politikadan futbola, en iyi asado yapma şekline kadar her konuda tutkuyla tartışmayı öğreten bir şehir ve başka türlü olmasını istemezdim.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Buenos Aires ist eine Stadt die einem beibringt leidenschaftlich über alles zu diskutieren von Politik über Fußball bis zur besten Art ein Asado zuzubereiten und ich würde es nicht anders wollen.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Buenos Aires est une ville qui t''apprend à débattre passionnément de tout de la politique au football en passant par la meilleure façon de faire un asado et je ne voudrais pas qu''il en soit autrement.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Buenos Aires es una ciudad que te enseña a discutir apasionadamente sobre todo desde la política hasta el fútbol y la mejor manera de hacer un asado y no lo querría de ninguna otra forma.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000094';

-- 12. Nikos Papadopoulos (095) — Athens, hotel manager
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Working in hospitality taught me that the small details are what people remember most — a warm welcome, a perfectly timed drink, remembering someone''s name — and I try to bring that same attention to everything I do in life.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Working in hospitality taught me that the small details are what people remember most — a warm welcome, a perfectly timed drink, remembering someone''s name — and I try to bring that same attention to everything I do in life.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Otelcilik sektöründe çalışmak bana insanların en çok küçük detayları hatırladığını öğretti — sıcak bir karşılama, tam zamanında gelen bir içecek, birinin adını hatırlamak — ve hayattaki her şeye aynı özeni göstermeye çalışıyorum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'In der Hotellerie zu arbeiten hat mir beigebracht dass die kleinen Details das sind was die Leute am meisten in Erinnerung behalten — ein herzlicher Empfang, ein perfekt getimter Drink, sich an jemandes Namen erinnern — und ich versuche dieselbe Aufmerksamkeit auf alles zu übertragen was ich im Leben tue.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Travailler dans l''hôtellerie m''a appris que ce sont les petits détails dont les gens se souviennent le plus — un accueil chaleureux, un verre au bon moment, se souvenir du nom de quelqu''un — et j''essaie d''apporter cette même attention à tout ce que je fais dans la vie.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Trabajar en hotelería me enseñó que los pequeños detalles son lo que la gente más recuerda — una bienvenida cálida, una bebida en el momento perfecto, recordar el nombre de alguien — e intento llevar esa misma atención a todo lo que hago en la vida.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000095';

-- 13. Aigerim Sultanova (096) — Dubai, real estate
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Dubai is a city of reinvention and I think that is why I feel so at home here — I have reinvented myself a few times already and I am still not done.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Dubai is a city of reinvention and I think that is why I feel so at home here — I have reinvented myself a few times already and I am still not done.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Dubai yeniden keşfetme şehri ve sanırım burada kendimi bu kadar evimde hissetmemin sebebi de bu — kendimi birkaç kez yeniden keşfettim ve daha işim bitmedi.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Dubai ist eine Stadt der Neuerfindung und ich glaube deshalb fühle ich mich hier so zuhause — ich habe mich schon ein paar Mal neu erfunden und bin immer noch nicht fertig.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Dubaï est une ville de réinvention et je pense que c''est pour ça que je me sens tellement chez moi ici — je me suis réinventée plusieurs fois déjà et je n''ai pas encore fini.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Dubái es una ciudad de reinvención y creo que por eso me siento tan en casa aquí — me he reinventado varias veces y todavía no he terminado.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000096';

-- 14. Priya Reyes (097) — Barcelona, UX designer
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Barcelona taught me that life is too short to rush through — here people actually sit down and enjoy their coffee, their food, their conversations, and I think that is the most beautiful thing about this city.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Barcelona taught me that life is too short to rush through — here people actually sit down and enjoy their coffee, their food, their conversations, and I think that is the most beautiful thing about this city.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Barselona bana hayatın aceleyle geçirilmek için çok kısa olduğunu öğretti — burada insanlar gerçekten oturup kahvelerinin, yemeklerinin, sohbetlerinin keyfini çıkarıyor ve bence bu şehrin en güzel yanı bu.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Barcelona hat mir beigebracht dass das Leben zu kurz ist um es zu hetzen — hier setzen sich die Leute wirklich hin und genießen ihren Kaffee, ihr Essen, ihre Gespräche und ich finde das ist das Schönste an dieser Stadt.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Barcelone m''a appris que la vie est trop courte pour la presser — ici les gens s''assoient vraiment et profitent de leur café, de leur repas, de leurs conversations et je pense que c''est la plus belle chose de cette ville.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Barcelona me enseñó que la vida es demasiado corta para vivirla con prisa — aquí la gente realmente se sienta y disfruta de su café, su comida, sus conversaciones y creo que eso es lo más bonito de esta ciudad.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000097';

-- 15. Elena Martín (098) — Madrid, cosmetics
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Madrid is one of those cities where you can have dinner at eleven at night and nobody thinks it is late, and after all these years that rhythm is so deeply part of me that I cannot imagine living any other way.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Madrid is one of those cities where you can have dinner at eleven at night and nobody thinks it is late, and after all these years that rhythm is so deeply part of me that I cannot imagine living any other way.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Madrid gece on birde akşam yemeği yiyip kimsenin bunu geç bulmadığı şehirlerden biri ve bunca yıldan sonra bu ritim o kadar derinlemesine parçam oldu ki başka türlü yaşamayı hayal bile edemiyorum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Madrid ist eine dieser Städte in denen man um elf Uhr abends zu Abend essen kann und niemand das spät findet und nach all den Jahren ist dieser Rhythmus so tief ein Teil von mir dass ich mir nicht vorstellen kann anders zu leben.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Madrid est une de ces villes où tu peux dîner à onze heures du soir et personne ne trouve ça tard et après toutes ces années ce rythme fait tellement partie de moi que je ne peux pas imaginer vivre autrement.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Madrid es una de esas ciudades donde puedes cenar a las once de la noche y nadie piensa que es tarde y después de todos estos años ese ritmo es tan profundamente parte de mí que no puedo imaginar vivir de otra manera.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000098';

-- 16. Thomas Brenner (099) — Zurich, wealth management
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'After all these years in finance I have learned that the most valuable things in life are the ones you cannot put a price on — a great meal with good company, a beautiful sunset over the lake, and a conversation that makes you see the world differently.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'After all these years in finance I have learned that the most valuable things in life are the ones you cannot put a price on — a great meal with good company, a beautiful sunset over the lake, and a conversation that makes you see the world differently.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Finansta bunca yıldan sonra hayattaki en değerli şeylerin fiyat biçemeyeceğin şeyler olduğunu öğrendim — iyi bir arkadaşlıkla harika bir yemek, göl üzerinde güzel bir gün batımı ve dünyayı farklı görmenizi sağlayan bir sohbet.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Nach all den Jahren in der Finanzbranche habe ich gelernt dass die wertvollsten Dinge im Leben die sind denen man keinen Preis geben kann — ein großartiges Essen in guter Gesellschaft, ein wunderschöner Sonnenuntergang über dem See und ein Gespräch das einen die Welt anders sehen lässt.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Après toutes ces années dans la finance j''ai appris que les choses les plus précieuses dans la vie sont celles auxquelles on ne peut pas mettre de prix — un excellent repas en bonne compagnie, un beau coucher de soleil sur le lac et une conversation qui te fait voir le monde différemment.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Después de todos estos años en finanzas he aprendido que las cosas más valiosas en la vida son las que no tienen precio — una gran comida con buena compañía, una hermosa puesta de sol sobre el lago y una conversación que te hace ver el mundo de manera diferente.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000099';

-- 17. Emre Yılmaz (100) — Istanbul, real estate [Turkish bio]
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'İstanbul insanı asla sıkmaz ve başka bir yerde yaşayamamamın sebebi de bu bence — her şeyi gördüğünü düşündükten sonra bile bu şehir seni her gün şaşırtmanın bir yolunu buluyor.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Istanbul never lets you get bored and I think that is why I could never live anywhere else — this city has a way of surprising you every single day even after you think you have seen it all.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'İstanbul insanı asla sıkmaz ve başka bir yerde yaşayamamamın sebebi de bu bence — her şeyi gördüğünü düşündükten sonra bile bu şehir seni her gün şaşırtmanın bir yolunu buluyor.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Istanbul lässt einen nie langweilen und ich glaube deshalb könnte ich nie woanders leben — diese Stadt hat eine Art einen jeden einzelnen Tag zu überraschen selbst wenn man denkt man hätte alles gesehen.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Istanbul ne te laisse jamais t''ennuyer et je pense que c''est pour ça que je ne pourrais jamais vivre ailleurs — cette ville a une façon de te surprendre chaque jour même quand tu penses avoir tout vu.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Estambul nunca te deja aburrirte y creo que por eso nunca podría vivir en otro lugar — esta ciudad tiene una forma de sorprenderte cada día incluso después de que piensas que lo has visto todo.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000100';

-- 18. Camila Rodríguez (101) — São Paulo, content creator
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'The best part of my job is that no two days are the same — one day I am shooting at a rooftop in Jardins, the next I am editing at a cafe in Vila Madalena, and I would not trade that freedom for anything.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'The best part of my job is that no two days are the same — one day I am shooting at a rooftop in Jardins, the next I am editing at a cafe in Vila Madalena, and I would not trade that freedom for anything.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'İşimin en güzel yanı hiçbir günün birbirine benzememesi — bir gün Jardins''de bir çatıda çekim yapıyorum, ertesi gün Vila Madalena''da bir kafede kurgu yapıyorum ve bu özgürlüğü hiçbir şeyle değişmem.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Das Beste an meinem Job ist dass kein Tag dem anderen gleicht — an einem Tag fotografiere ich auf einem Dach in Jardins, am nächsten schneide ich in einem Café in Vila Madalena und ich würde diese Freiheit gegen nichts eintauschen.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Le meilleur dans mon travail c''est qu''aucun jour ne se ressemble — un jour je tourne sur un rooftop à Jardins, le lendemain je monte dans un café à Vila Madalena et je n''échangerais cette liberté pour rien au monde.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Lo mejor de mi trabajo es que ningún día es igual — un día estoy filmando en una azotea en Jardins, al siguiente estoy editando en un café en Vila Madalena y no cambiaría esa libertad por nada.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000101';

-- 19. Kaan Demir (102) — Ankara, engineer [Turkish bio]
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'İş arkadaşlarım Ankara''yı İstanbul''a tercih ettiğim için deli olduğumu düşünüyor ama buradaki yaşam ritmini gerçekten seviyorum — düşünmek için sana alan veriyor ve ben her zaman buna ihtiyaç duyan biri oldum.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'My colleagues think I am crazy for preferring Ankara over Istanbul but I genuinely love the pace of life here — it gives you space to think and I have always been someone who needs that.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'İş arkadaşlarım Ankara''yı İstanbul''a tercih ettiğim için deli olduğumu düşünüyor ama buradaki yaşam ritmini gerçekten seviyorum — düşünmek için sana alan veriyor ve ben her zaman buna ihtiyaç duyan biri oldum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Meine Kollegen denken ich bin verrückt weil ich Ankara gegenüber Istanbul bevorzuge aber ich liebe wirklich das Lebenstempo hier — es gibt einem Raum zum Nachdenken und ich war schon immer jemand der das braucht.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Mes collègues pensent que je suis fou de préférer Ankara à Istanbul mais j''aime vraiment le rythme de vie ici — ça te donne de l''espace pour réfléchir et j''ai toujours été quelqu''un qui a besoin de ça.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Mis colegas piensan que estoy loco por preferir Ankara a Estambul pero genuinamente amo el ritmo de vida aquí — te da espacio para pensar y siempre he sido alguien que necesita eso.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000102';

-- 20. James Whitfield (103) — London, marine insurance
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'My mates say I am the only person they know who genuinely looks forward to Monday mornings and they are probably right because when your job involves ships and the sea it never really feels like work.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'My mates say I am the only person they know who genuinely looks forward to Monday mornings and they are probably right because when your job involves ships and the sea it never really feels like work.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Arkadaşlarım pazartesi sabahlarını gerçekten dört gözle bekleyen tanıdıkları tek kişi olduğumu söylüyor ve muhtemelen haklılar çünkü işin gemiler ve denizle ilgiliyse gerçekten iş gibi hissettirmiyor.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Meine Kumpels sagen ich bin die einzige Person die sie kennen die sich wirklich auf Montagmorgen freut und sie haben wahrscheinlich recht weil wenn dein Job mit Schiffen und dem Meer zu tun hat fühlt es sich nie wirklich wie Arbeit an.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Mes potes disent que je suis la seule personne qu''ils connaissent qui attend vraiment les lundis matin avec impatience et ils ont probablement raison parce que quand ton travail implique des navires et la mer ça ne ressemble jamais vraiment à du travail.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Mis amigos dicen que soy la única persona que conocen que realmente espera con ganas los lunes por la mañana y probablemente tienen razón porque cuando tu trabajo involucra barcos y el mar nunca se siente realmente como trabajo.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000103';

-- 21. Adriana Souza (104) — Rio de Janeiro, event planner
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'People always ask me how I have so much energy and the honest answer is that Rio just does that to you — when you live in a city this alive it is impossible not to match its rhythm.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'People always ask me how I have so much energy and the honest answer is that Rio just does that to you — when you live in a city this alive it is impossible not to match its rhythm.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'İnsanlar bana nasıl bu kadar enerjik olduğumu hep soruyor ve dürüst cevap Rio''nun sana bunu yapması — bu kadar canlı bir şehirde yaşadığında onun ritmine ayak uyduramamak imkansız.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Leute fragen mich immer woher ich so viel Energie habe und die ehrliche Antwort ist dass Rio das einfach mit einem macht — wenn man in einer so lebendigen Stadt lebt ist es unmöglich nicht ihren Rhythmus mitzugehen.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Les gens me demandent toujours comment j''ai autant d''énergie et la réponse honnête c''est que Rio fait ça — quand tu vis dans une ville aussi vivante c''est impossible de ne pas suivre son rythme.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'La gente siempre me pregunta cómo tengo tanta energía y la respuesta honesta es que Río simplemente te hace eso — cuando vives en una ciudad tan viva es imposible no seguir su ritmo.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000104';

-- 22. Serkan Aydın (105) — Izmir, creative director [Turkish bio]
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Ege bir kere kanına girdi mi bir daha bırakamazsın diye bir söz vardır, bunca yıldan sonra bunun kesinlikle doğru olduğunu teyit edebilirim.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'There is a saying that once the Aegean gets into your blood you can never leave, and after all these years I can confirm that is absolutely true.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Ege bir kere kanına girdi mi bir daha bırakamazsın diye bir söz vardır, bunca yıldan sonra bunun kesinlikle doğru olduğunu teyit edebilirim.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Es gibt ein Sprichwort dass wenn die Ägäis einmal in dein Blut gelangt du sie nie mehr verlassen kannst und nach all diesen Jahren kann ich bestätigen dass das absolut stimmt.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Il y a un dicton qui dit qu''une fois que l''Égée entre dans ton sang tu ne peux plus jamais partir et après toutes ces années je peux confirmer que c''est absolument vrai.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Hay un dicho que dice que una vez que el Egeo entra en tu sangre nunca puedes irte y después de todos estos años puedo confirmar que es absolutamente cierto.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000105';

-- 23. Natalia Volkov (106) — Istanbul, social media
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Sometimes I still cannot believe that this city is my home now — every time I walk across the Galata Bridge at sunset I get the same feeling I had the very first time and I hope that never goes away.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Sometimes I still cannot believe that this city is my home now — every time I walk across the Galata Bridge at sunset I get the same feeling I had the very first time and I hope that never goes away.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Bazen bu şehrin artık evim olduğuna hâlâ inanamıyorum — her Galata Köprüsü''nden gün batımında geçtiğimde ilk seferki aynı duyguyu yaşıyorum ve umarım bu his hiç kaybolmaz.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Manchmal kann ich immer noch nicht glauben dass diese Stadt jetzt mein Zuhause ist — jedes Mal wenn ich bei Sonnenuntergang über die Galata-Brücke gehe habe ich dasselbe Gefühl wie beim allerersten Mal und ich hoffe das geht nie weg.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Parfois je n''arrive toujours pas à croire que cette ville est maintenant chez moi — chaque fois que je traverse le pont de Galata au coucher du soleil j''ai le même sentiment que la toute première fois et j''espère que ça ne disparaîtra jamais.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'A veces todavía no puedo creer que esta ciudad es mi hogar ahora — cada vez que cruzo el Puente de Galata al atardecer tengo la misma sensación que la primera vez y espero que eso nunca desaparezca.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000106';

-- 24. Annelies van Dijk (107) — Amsterdam, HR director
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'At this point in my life I know exactly what makes me happy — a good risotto, a beautiful painting, an interesting conversation, and the company of people who mean what they say.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'At this point in my life I know exactly what makes me happy — a good risotto, a beautiful painting, an interesting conversation, and the company of people who mean what they say.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Hayatımın bu noktasında beni neyin mutlu ettiğini tam olarak biliyorum — iyi bir risotto, güzel bir tablo, ilginç bir sohbet ve söylediklerini kasteden insanların arkadaşlığı.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'An diesem Punkt in meinem Leben weiß ich genau was mich glücklich macht — ein gutes Risotto, ein schönes Gemälde, ein interessantes Gespräch und die Gesellschaft von Menschen die meinen was sie sagen.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'À ce stade de ma vie je sais exactement ce qui me rend heureuse — un bon risotto, un beau tableau, une conversation intéressante et la compagnie de gens qui pensent ce qu''ils disent.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'A estas alturas de mi vida sé exactamente qué me hace feliz — un buen risotto, una pintura hermosa, una conversación interesante y la compañía de personas que dicen lo que piensan.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000107';

-- 25. Henrik Larsson (108) — Gothenburg, landscape architect
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'My darkroom is probably my favorite place in the house — there is something almost meditative about watching an image slowly appear on paper in the red light, and I do not think I will ever trade that for digital no matter how convenient it is.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'My darkroom is probably my favorite place in the house — there is something almost meditative about watching an image slowly appear on paper in the red light, and I do not think I will ever trade that for digital no matter how convenient it is.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Karanlık odam muhtemelen evdeki en sevdiğim yer — kırmızı ışıkta bir görüntünün yavaşça kağıt üzerinde belirmesini izlemenin neredeyse meditatif bir yanı var ve ne kadar pratik olursa olsun bunu dijitalle takas edeceğimi sanmıyorum.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Meine Dunkelkammer ist wahrscheinlich mein Lieblingsplatz im Haus — es hat etwas fast Meditatives wenn man beobachtet wie ein Bild langsam im Rotlicht auf dem Papier erscheint und ich glaube nicht dass ich das jemals gegen Digital eintauschen werde egal wie praktisch es ist.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Ma chambre noire est probablement mon endroit préféré dans la maison — il y a quelque chose de presque méditatif à regarder une image apparaître lentement sur le papier dans la lumière rouge et je ne pense pas que j''échangerai jamais ça contre le numérique peu importe à quel point c''est pratique.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Mi cuarto oscuro es probablemente mi lugar favorito de la casa — hay algo casi meditativo en ver una imagen aparecer lentamente en el papel bajo la luz roja y no creo que nunca cambiaré eso por lo digital sin importar lo práctico que sea.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000108';

-- 26. Leila Amiri (109) — Vienna, dentist
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'My mother keeps telling me I cook too much ghormeh sabzi for one person and honestly she has a point — my portions are always big enough for a dinner party even when it is just me.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'My mother keeps telling me I cook too much ghormeh sabzi for one person and honestly she has a point — my portions are always big enough for a dinner party even when it is just me.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Annem bir kişi için çok fazla ghormeh sabzi pişirdiğimi söyleyip duruyor ve dürüst olmak gerekirse haklı — porsiyonlarım sadece ben olsam bile her zaman bir akşam yemeği partisi için yeterli oluyor.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Meine Mutter sagt mir ständig dass ich zu viel Ghormeh Sabzi für eine Person koche und ehrlich gesagt hat sie recht — meine Portionen reichen immer für eine Dinnerparty auch wenn ich alleine bin.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Ma mère n''arrête pas de me dire que je cuisine trop de ghormeh sabzi pour une seule personne et honnêtement elle n''a pas tort — mes portions sont toujours assez grandes pour un dîner même quand c''est juste moi.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Mi madre me dice constantemente que cocino demasiado ghormeh sabzi para una sola persona y honestamente tiene razón — mis porciones siempre son suficientes para una cena aunque sea solo para mí.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000109';

-- 27. Sofia Restrepo (110) — Miami, fashion design
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'My friends say I am the most Colombian person in Miami and honestly I take that as the biggest compliment because it means I never lost where I came from even though I have built a whole new life here.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'My friends say I am the most Colombian person in Miami and honestly I take that as the biggest compliment because it means I never lost where I came from even though I have built a whole new life here.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Arkadaşlarım Miami''deki en Kolombiyalı kişi olduğumu söylüyor ve dürüst olmak gerekirse bunu en büyük iltifat olarak alıyorum çünkü burada tamamen yeni bir hayat kurmuş olmama rağmen nereden geldiğimi hiç kaybetmediğim anlamına geliyor.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Meine Freunde sagen ich bin die kolumbianischste Person in Miami und ehrlich gesagt nehme ich das als größtes Kompliment weil es bedeutet dass ich nie vergessen habe woher ich komme obwohl ich hier ein ganz neues Leben aufgebaut habe.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Mes amis disent que je suis la personne la plus colombienne de Miami et honnêtement je prends ça comme le plus grand compliment parce que ça veut dire que je n''ai jamais perdu d''où je viens même si j''ai construit une toute nouvelle vie ici.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Mis amigos dicen que soy la persona más colombiana de Miami y honestamente lo tomo como el mayor cumplido porque significa que nunca perdí de dónde vengo aunque haya construido una vida completamente nueva aquí.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000110';

-- 28. Hannah Fischer (111) — Hamburg, student
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'If you ever need a recommendation for the best Franzbrötchen in Hamburg or want a running buddy for the Alster, you know where to find me.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'If you ever need a recommendation for the best Franzbrötchen in Hamburg or want a running buddy for the Alster, you know where to find me.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Hamburg''da en iyi Franzbrötchen tavsiyesine ihtiyacın olursa ya da Alster''da birlikte koşacak birini arıyorsan nerede bulacağını biliyorsun.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Falls du jemals eine Empfehlung für das beste Franzbrötchen in Hamburg brauchst oder einen Laufpartner für die Alster suchst weißt du wo du mich findest.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Si tu as besoin d''une recommandation pour le meilleur Franzbrötchen de Hambourg ou d''un partenaire de course pour l''Alster tu sais où me trouver.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Si alguna vez necesitas una recomendación del mejor Franzbrötchen de Hamburgo o un compañero de running para el Alster ya sabes dónde encontrarme.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000111';

-- 29. Stavros Alexopoulos (112) — Athens, restaurateur
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'There is a saying in Greece that the table is the best place to solve any problem, and after twenty years of feeding people I can tell you it is absolutely true.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'There is a saying in Greece that the table is the best place to solve any problem, and after twenty years of feeding people I can tell you it is absolutely true.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Yunanistan''da masanın her sorunu çözmenin en iyi yeri olduğuna dair bir söz vardır ve yirmi yıldır insanları doyurduktan sonra bunun kesinlikle doğru olduğunu söyleyebilirim.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Es gibt in Griechenland ein Sprichwort dass der Tisch der beste Ort ist um jedes Problem zu lösen und nach zwanzig Jahren in denen ich Menschen bekocht habe kann ich sagen dass das absolut stimmt.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Il y a en Grèce un dicton qui dit que la table est le meilleur endroit pour résoudre n''importe quel problème et après vingt ans à nourrir les gens je peux vous dire que c''est absolument vrai.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'Hay un dicho en Grecia que dice que la mesa es el mejor lugar para resolver cualquier problema y después de veinte años alimentando gente puedo decirte que es absolutamente cierto.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000112';

-- 30. Beyza Arslan (113) — Istanbul, content creator [Turkish bio]
UPDATE public.profiles SET
  bio = _replace_last_sentence(bio, 'Bazen telefonumda benden çok bu şehrin fotoğrafı olduğunu düşünüyorum ama dürüst olmak gerekirse başka türlü olmasını istemezdim çünkü İstanbul her açıdan fotoğraflanmayı hak ediyor.'),
  bio_translations = jsonb_build_object(
    'en', _replace_last_sentence(bio_translations->>'en', 'Sometimes I think my phone has more pictures of this city than it has of me, but honestly I would not have it any other way because Istanbul deserves to be photographed from every single angle.'),
    'tr', _replace_last_sentence(bio_translations->>'tr', 'Bazen telefonumda benden çok bu şehrin fotoğrafı olduğunu düşünüyorum ama dürüst olmak gerekirse başka türlü olmasını istemezdim çünkü İstanbul her açıdan fotoğraflanmayı hak ediyor.'),
    'de', _replace_last_sentence(bio_translations->>'de', 'Manchmal denke ich mein Handy hat mehr Fotos von dieser Stadt als von mir aber ehrlich gesagt würde ich es nicht anders wollen weil Istanbul es verdient aus jedem einzelnen Winkel fotografiert zu werden.'),
    'fr', _replace_last_sentence(bio_translations->>'fr', 'Parfois je pense que mon téléphone a plus de photos de cette ville que de moi mais honnêtement je ne voudrais pas qu''il en soit autrement parce qu''Istanbul mérite d''être photographiée sous tous les angles.'),
    'es', _replace_last_sentence(bio_translations->>'es', 'A veces pienso que mi teléfono tiene más fotos de esta ciudad que de mí pero honestamente no lo querría de otra manera porque Estambul merece ser fotografiada desde cada ángulo.')
  )
WHERE id = 'a0000000-0000-0000-0000-000000000113';

-- Cleanup
DROP FUNCTION _replace_last_sentence(text, text);
