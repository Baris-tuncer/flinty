-- Seed profile: Fatima Al-Khalil — Prague, Czech Republic (AI-generated photo)

INSERT INTO auth.users (
  id, instance_id, aud, role, email, encrypted_password,
  email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
  created_at, updated_at, confirmation_token, recovery_token
) VALUES (
  'a0000000-0000-0000-0000-000000000088',
  '00000000-0000-0000-0000-000000000000',
  'authenticated',
  'authenticated',
  'fatima.alkhalil.test@flinty.app',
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
  'a0000000-0000-0000-0000-000000000088',
  'a0000000-0000-0000-0000-000000000088',
  'fatima.alkhalil.test@flinty.app',
  'email',
  jsonb_build_object('sub', 'a0000000-0000-0000-0000-000000000088', 'email', 'fatima.alkhalil.test@flinty.app'),
  NOW(),
  NOW(),
  NOW()
) ON CONFLICT DO NOTHING;

UPDATE public.profiles SET
  full_name = 'Fatima Al-Khalil',
  date_of_birth = '1994-04-10',
  gender = 'woman',
  orientation = 'straight',
  bio = 'I have been living in Prague for about six years now and I still get amazed by how beautiful this city is, especially in autumn when the leaves change color along the Vltava river. I work as an accountant at a mid-sized firm in the city center, mostly handling corporate tax and financial reporting for international clients. I moved here from Damascus originally to study and ended up building my whole life here — I speak Czech now which still surprises people when they hear it. Outside of work I love exploring the quieter neighborhoods of Prague, finding hidden cafes that most tourists never see, and I spend a lot of my weekends baking because it relaxes me more than anything else. My baklava and knafeh have become legendary among my friends and coworkers and I always bring something homemade to the office on Mondays. I also enjoy reading, mostly historical fiction and memoirs, and I try to visit a new European city at least once every couple of months — last time it was Budapest and I completely fell in love with the thermal baths there. I am looking for someone kind and respectful who values family, has a good sense of humor, and is genuinely interested in getting to know someone on a deeper level.',
  bio_translations = '{"en": "I have been living in Prague for about six years now and I still get amazed by how beautiful this city is, especially in autumn when the leaves change color along the Vltava river. I work as an accountant at a mid-sized firm in the city center, mostly handling corporate tax and financial reporting for international clients. I moved here from Damascus originally to study and ended up building my whole life here — I speak Czech now which still surprises people when they hear it. Outside of work I love exploring the quieter neighborhoods of Prague, finding hidden cafes that most tourists never see, and I spend a lot of my weekends baking because it relaxes me more than anything else. My baklava and knafeh have become legendary among my friends and coworkers and I always bring something homemade to the office on Mondays. I also enjoy reading, mostly historical fiction and memoirs, and I try to visit a new European city at least once every couple of months — last time it was Budapest and I completely fell in love with the thermal baths there. I am looking for someone kind and respectful who values family, has a good sense of humor, and is genuinely interested in getting to know someone on a deeper level.", "tr": "Yaklaşık altı yıldır Prag''da yaşıyorum ve bu şehrin ne kadar güzel olduğuna hâlâ şaşırıyorum, özellikle sonbaharda Vltava nehri boyunca yapraklar renk değiştirdiğinde. Şehir merkezinde orta ölçekli bir firmada muhasebeci olarak çalışıyorum, çoğunlukla uluslararası müşteriler için kurumsal vergi ve finansal raporlama ile ilgileniyorum. Aslında Şam''dan okumak için geldim ve sonunda tüm hayatımı burada kurdum — artık Çekçe konuşuyorum ki insanlar duyduğunda hâlâ şaşırıyor. İş dışında Prag''ın daha sakin mahallelerini keşfetmeyi, çoğu turistin hiç görmediği gizli kafeleri bulmayı seviyorum ve hafta sonlarımın büyük kısmını pasta yaparak geçiriyorum çünkü beni her şeyden daha çok rahatlatıyor. Baklavalarım ve künefelerim arkadaşlarım ve iş arkadaşlarım arasında efsaneleşti ve pazartesileri her zaman ofise ev yapımı bir şeyler getiriyorum. Okumayı da seviyorum, çoğunlukla tarihi kurgu ve anılar, ve birkaç ayda bir yeni bir Avrupa şehrini ziyaret etmeye çalışıyorum — en son Budapeşte''ye gittim ve kaplıcalara tamamen âşık oldum. Aileye değer veren, espri anlayışı olan ve birini daha derin bir seviyede tanımakla gerçekten ilgilenen nazik ve saygılı birini arıyorum.", "de": "Ich lebe jetzt seit etwa sechs Jahren in Prag und bin immer noch fasziniert davon wie schön diese Stadt ist, besonders im Herbst wenn sich die Blätter entlang der Moldau verfärben. Ich arbeite als Buchhalterin in einer mittelgroßen Firma im Stadtzentrum, hauptsächlich mit Unternehmenssteuer und Finanzberichterstattung für internationale Kunden. Ich bin ursprünglich aus Damaskus zum Studieren hergezogen und habe am Ende mein ganzes Leben hier aufgebaut — ich spreche jetzt Tschechisch was die Leute immer noch überrascht wenn sie es hören. Außerhalb der Arbeit liebe ich es die ruhigeren Viertel von Prag zu erkunden, versteckte Cafés zu finden die die meisten Touristen nie sehen, und ich verbringe viele meiner Wochenenden mit Backen weil mich das mehr entspannt als alles andere. Mein Baklava und Knafeh sind unter meinen Freunden und Kollegen legendär geworden und ich bringe montags immer etwas Selbstgemachtes ins Büro mit. Ich lese auch gerne, hauptsächlich historische Romane und Memoiren, und ich versuche alle paar Monate eine neue europäische Stadt zu besuchen — das letzte Mal war Budapest und ich habe mich total in die Thermalbäder dort verliebt. Ich suche jemanden Freundliches und Respektvolles der Familie schätzt, Humor hat und wirklich daran interessiert ist jemanden auf einer tieferen Ebene kennenzulernen.", "fr": "Je vis à Prague depuis environ six ans maintenant et je suis toujours émerveillée par la beauté de cette ville, surtout en automne quand les feuilles changent de couleur le long de la Vltava. Je travaille comme comptable dans une entreprise de taille moyenne au centre-ville, principalement pour la fiscalité des entreprises et les rapports financiers pour des clients internationaux. Je suis venue de Damas à l''origine pour étudier et j''ai fini par construire toute ma vie ici — je parle tchèque maintenant ce qui surprend encore les gens quand ils l''entendent. En dehors du travail j''adore explorer les quartiers plus calmes de Prague, trouver des cafés cachés que la plupart des touristes ne voient jamais, et je passe beaucoup de mes week-ends à pâtisser parce que ça me détend plus que tout. Mon baklava et mon knafeh sont devenus légendaires parmi mes amis et collègues et j''apporte toujours quelque chose de fait maison au bureau le lundi. J''aime aussi lire, surtout de la fiction historique et des mémoires, et j''essaie de visiter une nouvelle ville européenne au moins une fois tous les deux mois — la dernière fois c''était Budapest et je suis complètement tombée amoureuse des bains thermaux. Je cherche quelqu''un de gentil et respectueux qui valorise la famille, qui a le sens de l''humour et qui est sincèrement intéressé à connaître quelqu''un en profondeur.", "es": "Llevo viviendo en Praga unos seis años y todavía me sorprende lo hermosa que es esta ciudad, especialmente en otoño cuando las hojas cambian de color a lo largo del río Moldava. Trabajo como contadora en una empresa mediana en el centro de la ciudad, principalmente manejando impuestos corporativos e informes financieros para clientes internacionales. Me mudé desde Damasco originalmente para estudiar y terminé construyendo toda mi vida aquí — hablo checo ahora lo que todavía sorprende a la gente cuando lo escucha. Fuera del trabajo me encanta explorar los barrios más tranquilos de Praga, encontrar cafés escondidos que la mayoría de los turistas nunca ven, y paso muchos de mis fines de semana horneando porque me relaja más que cualquier otra cosa. Mi baklava y knafeh se han vuelto legendarios entre mis amigos y compañeros de trabajo y siempre llevo algo casero a la oficina los lunes. También disfruto leer, sobre todo ficción histórica y memorias, e intento visitar una nueva ciudad europea al menos una vez cada par de meses — la última vez fue Budapest y me enamoré completamente de los baños termales. Busco a alguien amable y respetuoso que valore la familia, tenga buen sentido del humor y esté genuinamente interesado en conocer a alguien a un nivel más profundo."}'::jsonb,
  photo_urls = ARRAY['https://vrbwdyfiyncffvsrscsz.supabase.co/storage/v1/object/public/profile-photos/seed/fatima_al_khalil_1.jpg'],
  country_code = 'CZ',
  city_id = 'prague',
  city_name = 'Prague',
  current_country_code = 'CZ',
  current_city_id = 'prague',
  current_city_name = 'Prague',
  interface_language = 'en',
  is_active = true,
  is_onboarded = true,
  age_verified = true,
  eula_accepted_at = NOW(),
  privacy_consent_at = NOW(),
  daily_requests_sent = 0,
  daily_requests_reset_at = CURRENT_DATE
WHERE id = 'a0000000-0000-0000-0000-000000000088';
