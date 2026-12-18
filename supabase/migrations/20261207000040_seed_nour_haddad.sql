-- Seed profile: Nour Haddad — Paris, France / from Lebanon (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000127',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'nour.haddad.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000127',
  'a0000000-0000-0000-0000-000000000127',
  'nour.haddad.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000127', 'email', 'nour.haddad.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Nour Haddad',
  date_of_birth = '1997-08-23',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I work in PR and communications for a luxury events agency in Paris, which basically means my job is to make beautiful things happen and then make sure the right people know about it — it sounds glamorous and sometimes it is, but mostly it is a lot of late nights, last-minute crises, and running across the city in heels which I have gotten surprisingly good at. I grew up in Beirut and moved to Paris for university when I was eighteen, and even though Lebanon has been through so much pain and uncertainty, it gave me everything that matters — my sense of humor, my love for food, my ability to find joy in chaos, and a stubbornness that my mother says will either save me or destroy me. Paris taught me a different kind of beauty, the kind that is quiet and deliberate, and I think carrying both cultures inside me is what makes me who I am — I can go from a formal champagne reception at a gallery in Saint-Germain to making tabbouleh and kebbe in my tiny kitchen in Le Marais while blasting Fairuz, and both feel equally like home. I am obsessed with vintage fashion and I spend half my weekends hunting through flea markets and secondhand shops because I believe the most interesting pieces are the ones with a story already built into them. My friends say I am the person who always knows where to eat, and they are right — I have mapped every good Lebanese restaurant in Paris and also every bistro that serves a perfect steak tartare, because why choose when you can have both. I think the most attractive thing about a person is curiosity, the kind that makes you want to understand the world rather than just move through it.',
  bio_translations = '{
    "en": "I work in PR and communications for a luxury events agency in Paris, which basically means my job is to make beautiful things happen and then make sure the right people know about it — it sounds glamorous and sometimes it is, but mostly it is a lot of late nights, last-minute crises, and running across the city in heels which I have gotten surprisingly good at. I grew up in Beirut and moved to Paris for university when I was eighteen, and even though Lebanon has been through so much pain and uncertainty, it gave me everything that matters — my sense of humor, my love for food, my ability to find joy in chaos, and a stubbornness that my mother says will either save me or destroy me. Paris taught me a different kind of beauty, the kind that is quiet and deliberate, and I think carrying both cultures inside me is what makes me who I am — I can go from a formal champagne reception at a gallery in Saint-Germain to making tabbouleh and kebbe in my tiny kitchen in Le Marais while blasting Fairuz, and both feel equally like home. I am obsessed with vintage fashion and I spend half my weekends hunting through flea markets and secondhand shops because I believe the most interesting pieces are the ones with a story already built into them. My friends say I am the person who always knows where to eat, and they are right — I have mapped every good Lebanese restaurant in Paris and also every bistro that serves a perfect steak tartare, because why choose when you can have both. I think the most attractive thing about a person is curiosity, the kind that makes you want to understand the world rather than just move through it.",
    "tr": "Paris''te lüks etkinlik ajansında PR ve iletişim alanında çalışıyorum, bu da temelde güzel şeylerin gerçekleşmesini sağlamak ve sonra doğru insanların bunu bildiğinden emin olmak demek — kulağa gösterişli geliyor ve bazen öyle, ama çoğunlukla geç saatlere kadar çalışmak, son dakika krizleri ve topuklu ayakkabılarla şehrin bir ucundan diğerine koşmak demek ki bunda şaşırtıcı derecede iyi oldum. Beyrut''ta büyüdüm ve on sekiz yaşında üniversite için Paris''e taşındım, ve Lübnan bu kadar çok acı ve belirsizlik yaşamış olsa da bana önemli olan her şeyi verdi — mizah anlayışımı, yemek aşkımı, kaosun içinde neşe bulma yeteneğimi ve annemin beni ya kurtaracak ya da mahvedecek dediği inadımı. Paris bana farklı bir güzellik öğretti, sessiz ve bilinçli olan türden, ve iki kültürü içimde taşımanın beni ben yapan şey olduğunu düşünüyorum — Saint-Germain''deki bir galeride resmi şampanya resepsiyonundan Le Marais''deki küçücük mutfağımda Fairuz dinleyerek tabule ve kebbe yapmaya geçebiliyorum, ve ikisi de eşit derecede ev gibi hissettiriyor. Vintage modaya takıntılıyım ve hafta sonlarımın yarısını bit pazarlarında ve ikinci el dükkânlarında avlanarak geçiriyorum çünkü en ilginç parçaların içinde zaten bir hikâye barındıranlar olduğuna inanıyorum. Arkadaşlarım nerede yenmesi gerektiğini her zaman bilen kişi olduğumu söylüyor ve haklılar — Paris''teki her iyi Lübnan restoranını ve ayrıca mükemmel bir steak tartare sunan her bistroyu haritaladım, çünkü ikisine de sahip olabilecekken neden seçesin ki. Bence bir insandaki en çekici şey merak, dünyayı sadece içinden geçmek yerine anlamak istemenizi sağlayan türden.",
    "de": "Ich arbeite in der PR und Kommunikation für eine Luxus-Eventagentur in Paris, was im Grunde bedeutet dass mein Job darin besteht schöne Dinge geschehen zu lassen und dann sicherzustellen dass die richtigen Leute davon erfahren — es klingt glamourös und manchmal ist es das auch, aber meistens sind es viele späte Nächte, Last-Minute-Krisen und das Rennen durch die Stadt in Absatzschuhen worin ich überraschend gut geworden bin. Ich bin in Beirut aufgewachsen und mit achtzehn für die Uni nach Paris gezogen, und obwohl der Libanon so viel Schmerz und Unsicherheit durchgemacht hat gab er mir alles was zählt — meinen Humor, meine Liebe zum Essen, meine Fähigkeit im Chaos Freude zu finden und eine Sturheit von der meine Mutter sagt sie wird mich entweder retten oder zerstören. Paris hat mir eine andere Art von Schönheit gelehrt, die stille und bewusste Art, und ich denke beide Kulturen in mir zu tragen macht mich zu der die ich bin — ich kann von einem formellen Champagner-Empfang in einer Galerie in Saint-Germain dazu übergehen in meiner winzigen Küche im Marais Tabbouleh und Kebbe zu machen während Fairuz läuft, und beides fühlt sich gleichermaßen wie Zuhause an. Ich bin besessen von Vintage-Mode und verbringe die Hälfte meiner Wochenenden damit auf Flohmärkten und in Secondhand-Läden zu stöbern weil ich glaube dass die interessantesten Stücke die sind die bereits eine Geschichte in sich tragen. Meine Freunde sagen ich bin die Person die immer weiß wo man essen sollte und sie haben recht — ich habe jedes gute libanesische Restaurant in Paris kartiert und auch jedes Bistro das ein perfektes Steak Tartare serviert, denn warum wählen wenn man beides haben kann. Ich denke das Attraktivste an einem Menschen ist Neugier, die Art die einen dazu bringt die Welt verstehen zu wollen anstatt nur durch sie hindurchzugehen.",
    "fr": "Je travaille dans les relations publiques et la communication pour une agence événementielle de luxe à Paris, ce qui signifie en gros que mon métier est de faire en sorte que de belles choses se produisent et ensuite de m''assurer que les bonnes personnes en entendent parler — ça semble glamour et parfois ça l''est, mais la plupart du temps c''est beaucoup de nuits tardives, de crises de dernière minute et de courses à travers la ville en talons ce en quoi je suis devenue étonnamment douée. J''ai grandi à Beyrouth et j''ai déménagé à Paris pour l''université à dix-huit ans, et même si le Liban a traversé tant de douleur et d''incertitude, il m''a donné tout ce qui compte — mon sens de l''humour, mon amour de la nourriture, ma capacité à trouver la joie dans le chaos et une obstination dont ma mère dit qu''elle me sauvera ou me détruira. Paris m''a appris un autre type de beauté, celle qui est calme et délibérée, et je pense que porter les deux cultures en moi est ce qui fait de moi ce que je suis — je peux passer d''une réception formelle au champagne dans une galerie à Saint-Germain à la préparation de taboulé et de kebbé dans ma minuscule cuisine du Marais en écoutant Fairuz à fond, et les deux me font me sentir chez moi de la même façon. Je suis obsédée par la mode vintage et je passe la moitié de mes week-ends à chiner dans les marchés aux puces et les friperies parce que je crois que les pièces les plus intéressantes sont celles qui ont déjà une histoire intégrée. Mes amis disent que je suis la personne qui sait toujours où manger et ils ont raison — j''ai cartographié chaque bon restaurant libanais de Paris et aussi chaque bistro qui sert un steak tartare parfait, parce que pourquoi choisir quand on peut avoir les deux. Je pense que la chose la plus attirante chez une personne c''est la curiosité, celle qui te donne envie de comprendre le monde plutôt que de simplement le traverser.",
    "es": "Trabajo en relaciones públicas y comunicación para una agencia de eventos de lujo en París, lo que básicamente significa que mi trabajo es hacer que cosas hermosas sucedan y luego asegurarme de que las personas correctas se enteren — suena glamuroso y a veces lo es, pero la mayoría del tiempo son muchas noches tardías, crisis de último minuto y correr por la ciudad en tacones en lo que me he vuelto sorprendentemente buena. Crecí en Beirut y me mudé a París para la universidad a los dieciocho, y aunque el Líbano ha pasado por tanto dolor e incertidumbre, me dio todo lo que importa — mi sentido del humor, mi amor por la comida, mi capacidad de encontrar alegría en el caos y una terquedad que mi madre dice que me salvará o me destruirá. París me enseñó un tipo diferente de belleza, del tipo que es silenciosa y deliberada, y creo que llevar ambas culturas dentro de mí es lo que me hace quien soy — puedo pasar de una recepción formal con champán en una galería en Saint-Germain a preparar tabule y kebbe en mi diminuta cocina en Le Marais mientras escucho Fairuz a todo volumen, y ambos se sienten igualmente como hogar. Estoy obsesionada con la moda vintage y paso la mitad de mis fines de semana buscando en mercados de pulgas y tiendas de segunda mano porque creo que las piezas más interesantes son las que ya tienen una historia incorporada. Mis amigos dicen que soy la persona que siempre sabe dónde comer y tienen razón — he mapeado cada buen restaurante libanés en París y también cada bistró que sirve un steak tartare perfecto, porque para qué elegir cuando puedes tener ambos. Creo que lo más atractivo de una persona es la curiosidad, del tipo que te hace querer entender el mundo en lugar de solo pasar por él."
  }'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/nour_haddad_1.jpg'],
  country_code = 'LB',
  city_id = 'paris',
  city_name = 'Paris',
  current_country_code = 'FR',
  current_city_id = 'paris',
  current_city_name = 'Paris',
  interface_language = 'fr',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000127';
