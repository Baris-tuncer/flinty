-- Seed profile: Jan van der Berg — Amsterdam, Netherlands (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000076',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'jan.vanderberg.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000076',
  'a0000000-0000-0000-0000-000000000076',
  'jan.vanderberg.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000076', 'email', 'jan.vanderberg.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Jan van der Berg',
  date_of_birth = '1975-08-04',
  gender = 'man',
  orientation = 'straight',
  bio = 'I work as an HR manager at a tech company in Amsterdam — I''ve spent the last twenty years helping people find the right roles and building teams that actually work well together. I studied psychology in Utrecht and somehow ended up in human resources, which turned out to be the perfect combination of understanding people and solving organizational puzzles. Outside of work I''m not the typical corporate type at all — I cycle everywhere of course because this is Amsterdam, I spend my Sundays browsing the Noordermarkt flea market, and I''m a regular at the jazz cafés along the canals. I cook Indonesian food surprisingly well thanks to my grandmother''s recipes, and I recently started taking pottery classes in De Pijp which I find incredibly relaxing. I have two teenage daughters who keep me young and humble. I''m looking for someone intelligent and down-to-earth who can hold a real conversation, enjoys a glass of wine on a rainy afternoon, and doesn''t mind that I still listen to vinyl records.',
  bio_translations = '{"en": "I work as an HR manager at a tech company in Amsterdam — I''ve spent the last twenty years helping people find the right roles and building teams that actually work well together. I studied psychology in Utrecht and somehow ended up in human resources, which turned out to be the perfect combination of understanding people and solving organizational puzzles. Outside of work I''m not the typical corporate type at all — I cycle everywhere of course because this is Amsterdam, I spend my Sundays browsing the Noordermarkt flea market, and I''m a regular at the jazz cafés along the canals. I cook Indonesian food surprisingly well thanks to my grandmother''s recipes, and I recently started taking pottery classes in De Pijp which I find incredibly relaxing. I have two teenage daughters who keep me young and humble. I''m looking for someone intelligent and down-to-earth who can hold a real conversation, enjoys a glass of wine on a rainy afternoon, and doesn''t mind that I still listen to vinyl records.", "tr": "Amsterdam''da bir teknoloji şirketinde İK müdürü olarak çalışıyorum — son yirmi yılımı insanların doğru rolleri bulmasına ve gerçekten iyi çalışan ekipler kurmaya yardımcı olarak geçirdim. Utrecht''te psikoloji okudum ve bir şekilde insan kaynaklarına yöneldim, bu da insanları anlama ve organizasyonel bulmacaları çözme kombinasyonu olarak mükemmel çıktı. İş dışında tipik kurumsal tip değilim — tabii ki her yere bisikletle gidiyorum çünkü burası Amsterdam, pazar günlerimi Noordermarkt bit pazarını gezerek geçiriyorum ve kanal boyundaki caz kafelerinin müdavimiyim. Büyükannemin tarifleri sayesinde şaşırtıcı derecede iyi Endonezya yemekleri yapıyorum ve son zamanlarda De Pijp''te çömlekçilik derslerine başladım, inanılmaz rahatlatıcı buluyorum. Beni genç ve alçakgönüllü tutan iki ergen kızım var. Zeki ve ayakları yere basan, gerçek bir sohbet yürütebilen, yağmurlu bir öğleden sonra bir kadeh şaraptan keyif alan ve hâlâ plak dinlediğime aldırmayan birini arıyorum.", "de": "Ich arbeite als HR-Manager bei einem Technologieunternehmen in Amsterdam — die letzten zwanzig Jahre habe ich damit verbracht, Menschen zu helfen, die richtigen Rollen zu finden und Teams aufzubauen, die wirklich gut zusammenarbeiten. Ich habe Psychologie in Utrecht studiert und bin irgendwie im Personalwesen gelandet, was sich als perfekte Kombination aus Menschenverständnis und organisatorischem Puzzlelösen herausstellte. Außerhalb der Arbeit bin ich überhaupt nicht der typische Unternehmenstyp — ich fahre natürlich überall mit dem Rad weil das hier Amsterdam ist, verbringe meine Sonntage auf dem Noordermarkt-Flohmarkt und bin Stammgast in den Jazz-Cafés an den Grachten. Ich koche dank der Rezepte meiner Großmutter überraschend gut indonesisch, und ich habe kürzlich mit Töpferkursen in De Pijp angefangen, was ich unglaublich entspannend finde. Ich habe zwei Teenager-Töchter, die mich jung und bescheiden halten. Ich suche jemanden Intelligentes und Bodenständiges, der ein echtes Gespräch führen kann, ein Glas Wein an einem verregneten Nachmittag genießt und nichts dagegen hat, dass ich immer noch Schallplatten höre.", "fr": "Je travaille comme responsable RH dans une entreprise tech à Amsterdam — j''ai passé les vingt dernières années à aider les gens à trouver les bons postes et à construire des équipes qui fonctionnent vraiment bien ensemble. J''ai étudié la psychologie à Utrecht et j''ai fini dans les ressources humaines, ce qui s''est avéré être la combinaison parfaite entre comprendre les gens et résoudre des puzzles organisationnels. En dehors du travail je ne suis pas du tout le type corporate — je fais du vélo partout évidemment parce que c''est Amsterdam, je passe mes dimanches au marché aux puces du Noordermarkt et je suis un habitué des cafés jazz le long des canaux. Je cuisine étonnamment bien indonésien grâce aux recettes de ma grand-mère, et j''ai récemment commencé des cours de poterie à De Pijp que je trouve incroyablement relaxants. J''ai deux filles adolescentes qui me gardent jeune et humble. Je cherche quelqu''un d''intelligent et de terre-à-terre qui peut tenir une vraie conversation, apprécie un verre de vin par un après-midi pluvieux et ne s''offusque pas que j''écoute encore des vinyles.", "es": "Trabajo como gerente de RRHH en una empresa de tecnología en Ámsterdam — he pasado los últimos veinte años ayudando a personas a encontrar los roles adecuados y construyendo equipos que realmente funcionan bien juntos. Estudié psicología en Utrecht y de alguna manera terminé en recursos humanos, que resultó ser la combinación perfecta de entender a las personas y resolver puzzles organizacionales. Fuera del trabajo no soy para nada el tipo corporativo — voy en bici a todas partes por supuesto porque esto es Ámsterdam, paso mis domingos en el mercadillo de Noordermarkt y soy habitual de los cafés de jazz a lo largo de los canales. Cocino comida indonesia sorprendentemente bien gracias a las recetas de mi abuela, y recientemente empecé clases de cerámica en De Pijp que encuentro increíblemente relajantes. Tengo dos hijas adolescentes que me mantienen joven y humilde. Busco a alguien inteligente y con los pies en la tierra que pueda mantener una conversación real, disfrute de una copa de vino en una tarde lluviosa y no le importe que todavía escuche discos de vinilo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/jan_van_der_berg_1.jpg'],
  country_code = 'NL',
  city_id = 'amsterdam',
  city_name = 'Amsterdam',
  current_country_code = 'NL',
  current_city_id = 'amsterdam',
  current_city_name = 'Amsterdam',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000076';
