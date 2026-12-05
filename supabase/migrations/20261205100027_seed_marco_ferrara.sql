-- Seed profile: Marco Ferrara — Naples, Italy (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000075',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'marco.ferrara.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000075',
  'a0000000-0000-0000-0000-000000000075',
  'marco.ferrara.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000075', 'email', 'marco.ferrara.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Marco Ferrara',
  date_of_birth = '1984-02-11',
  gender = 'man',
  orientation = 'straight',
  bio = 'Dirigo un boutique hotel sulla costiera sorrentina da quasi dieci anni — è un lavoro che non smette mai di sorprendermi perché ogni ospite porta una storia diversa. Sono cresciuto a Napoli, ho studiato gestione alberghiera e ho lavorato in diversi hotel tra Roma e Firenze prima di tornare al sud per aprire il mio. Le mie giornate sono un misto di organizzazione, accoglienza e risoluzione di problemi creativi, ma la sera il mio momento preferito è sedermi in terrazza con un bicchiere di vino e guardare il tramonto sul Golfo. Fuori dal lavoro sono un appassionato di vela, cucino la pasta con le vongole meglio di chiunque conosca, e il sabato mattina vado sempre al mercato di Porta Nolana a comprare il pesce fresco. Cerco una persona autentica che sappia godersi le cose semplici della vita — una cena preparata insieme, una passeggiata sul lungomare, una conversazione che dura fino a tardi senza guardare l''orologio.',
  bio_translations = '{"en": "I''ve been running a boutique hotel on the Sorrento coast for almost ten years — it''s a job that never stops surprising me because every guest brings a different story. I grew up in Naples, studied hotel management, and worked at several hotels between Rome and Florence before coming back south to open my own. My days are a mix of organizing, welcoming guests, and creative problem-solving, but in the evening my favorite moment is sitting on the terrace with a glass of wine and watching the sunset over the Gulf. Outside of work I''m passionate about sailing, I make pasta with clams better than anyone I know, and on Saturday mornings I always go to the Porta Nolana market to buy fresh fish. I''m looking for someone authentic who knows how to enjoy the simple things in life — a dinner cooked together, a walk along the seafront, a conversation that lasts until late without checking the clock.", "tr": "Sorrento kıyısında yaklaşık on yıldır bir butik otel yönetiyorum — bu iş beni şaşırtmayı asla bırakmıyor çünkü her misafir farklı bir hikaye getiriyor. Napoli''de büyüdüm, otel işletmeciliği okudum ve güneye kendi otelimi açmak için dönmeden önce Roma ile Floransa arasında birçok otelde çalıştım. Günlerim organizasyon, misafir karşılama ve yaratıcı problem çözmenin karışımı ama akşamları en sevdiğim an terasta bir kadeh şarapla oturup Körfez üzerinden gün batımını izlemek. İş dışında yelkene tutkuyla bağlıyım, vongole makarnayı tanıdığım herkesten daha iyi yapıyorum ve cumartesi sabahları taze balık almak için her zaman Porta Nolana pazarına gidiyorum. Hayatın basit şeylerinin tadını çıkarmayı bilen otantik birini arıyorum — birlikte hazırlanan bir akşam yemeği, sahil boyunca bir yürüyüş, saate bakmadan geç saatlere kadar süren bir sohbet.", "de": "Ich leite seit fast zehn Jahren ein Boutique-Hotel an der Küste von Sorrent — es ist ein Job, der mich nie aufhört zu überraschen, weil jeder Gast eine andere Geschichte mitbringt. Ich bin in Neapel aufgewachsen, habe Hotelmanagement studiert und in verschiedenen Hotels zwischen Rom und Florenz gearbeitet, bevor ich in den Süden zurückkehrte, um mein eigenes zu eröffnen. Meine Tage sind eine Mischung aus Organisation, Gästeempfang und kreativer Problemlösung, aber abends ist mein Lieblingsmoment, auf der Terrasse mit einem Glas Wein zu sitzen und den Sonnenuntergang über dem Golf zu beobachten. Außerhalb der Arbeit bin ich leidenschaftlicher Segler, ich mache Pasta mit Venusmuscheln besser als jeder den ich kenne, und samstagsmorgens gehe ich immer zum Porta-Nolana-Markt, um frischen Fisch zu kaufen. Ich suche jemanden Authentisches, der die einfachen Dinge des Lebens zu genießen weiß — ein gemeinsam gekochtes Abendessen, ein Spaziergang an der Strandpromenade, ein Gespräch das bis spät dauert ohne auf die Uhr zu schauen.", "fr": "Je dirige un hôtel boutique sur la côte de Sorrente depuis presque dix ans — c''est un travail qui ne cesse de me surprendre parce que chaque client apporte une histoire différente. J''ai grandi à Naples, étudié la gestion hôtelière et travaillé dans plusieurs hôtels entre Rome et Florence avant de revenir dans le sud pour ouvrir le mien. Mes journées sont un mélange d''organisation, d''accueil et de résolution créative de problèmes, mais le soir mon moment préféré c''est de m''asseoir sur la terrasse avec un verre de vin et regarder le coucher de soleil sur le Golfe. En dehors du travail je suis passionné de voile, je fais les pâtes aux palourdes mieux que quiconque, et le samedi matin je vais toujours au marché de Porta Nolana acheter du poisson frais. Je cherche quelqu''un d''authentique qui sait apprécier les choses simples de la vie — un dîner préparé ensemble, une promenade sur le front de mer, une conversation qui dure jusqu''à tard sans regarder l''heure.", "es": "Dirijo un hotel boutique en la costa de Sorrento desde hace casi diez años — es un trabajo que nunca deja de sorprenderme porque cada huésped trae una historia diferente. Crecí en Nápoles, estudié gestión hotelera y trabajé en varios hoteles entre Roma y Florencia antes de volver al sur para abrir el mío. Mis días son una mezcla de organización, recibir huéspedes y resolución creativa de problemas, pero por la noche mi momento favorito es sentarme en la terraza con una copa de vino y ver la puesta de sol sobre el Golfo. Fuera del trabajo soy apasionado de la vela, hago pasta con almejas mejor que cualquiera que conozca, y los sábados por la mañana siempre voy al mercado de Porta Nolana a comprar pescado fresco. Busco a alguien auténtico que sepa disfrutar de las cosas simples de la vida — una cena cocinada juntos, un paseo por el paseo marítimo, una conversación que dura hasta tarde sin mirar el reloj.", "it": "Dirigo un boutique hotel sulla costiera sorrentina da quasi dieci anni — è un lavoro che non smette mai di sorprendermi perché ogni ospite porta una storia diversa. Sono cresciuto a Napoli, ho studiato gestione alberghiera e ho lavorato in diversi hotel tra Roma e Firenze prima di tornare al sud per aprire il mio. Le mie giornate sono un misto di organizzazione, accoglienza e risoluzione di problemi creativi, ma la sera il mio momento preferito è sedermi in terrazza con un bicchiere di vino e guardare il tramonto sul Golfo. Fuori dal lavoro sono un appassionato di vela, cucino la pasta con le vongole meglio di chiunque conosca, e il sabato mattina vado sempre al mercato di Porta Nolana a comprare il pesce fresco. Cerco una persona autentica che sappia godersi le cose semplici della vita — una cena preparata insieme, una passeggiata sul lungomare, una conversazione che dura fino a tardi senza guardare l''orologio."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/marco_ferrara_1.jpg'],
  country_code = 'IT',
  city_id = 'naples',
  city_name = 'Naples',
  current_country_code = 'IT',
  current_city_id = 'naples',
  current_city_name = 'Naples',
  interface_language = 'it',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000075';
