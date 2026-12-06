export interface Country {
  code: string;
  name: string;
  cities: City[];
}

export interface City {
  id: string;
  name: string;
  countryCode: string;
}

export const TARGET_COUNTRIES: Country[] = [
  // --- Turkey ---
  {
    code: 'TR',
    name: 'Turkey',
    cities: [
      { id: 'istanbul', name: 'Istanbul', countryCode: 'TR' },
      { id: 'ankara', name: 'Ankara', countryCode: 'TR' },
      { id: 'izmir', name: 'Izmir', countryCode: 'TR' },
      { id: 'antalya', name: 'Antalya', countryCode: 'TR' },
      { id: 'bursa', name: 'Bursa', countryCode: 'TR' },
      { id: 'adana', name: 'Adana', countryCode: 'TR' },
      { id: 'gaziantep', name: 'Gaziantep', countryCode: 'TR' },
      { id: 'konya', name: 'Konya', countryCode: 'TR' },
      { id: 'mersin', name: 'Mersin', countryCode: 'TR' },
      { id: 'eskisehir', name: 'Eskisehir', countryCode: 'TR' },
    ],
  },
  // --- North America ---
  {
    code: 'US',
    name: 'United States',
    cities: [
      { id: 'new-york', name: 'New York', countryCode: 'US' },
      { id: 'los-angeles', name: 'Los Angeles', countryCode: 'US' },
      { id: 'chicago', name: 'Chicago', countryCode: 'US' },
      { id: 'houston', name: 'Houston', countryCode: 'US' },
      { id: 'miami', name: 'Miami', countryCode: 'US' },
      { id: 'san-francisco', name: 'San Francisco', countryCode: 'US' },
      { id: 'seattle', name: 'Seattle', countryCode: 'US' },
      { id: 'boston', name: 'Boston', countryCode: 'US' },
      { id: 'dallas', name: 'Dallas', countryCode: 'US' },
      { id: 'atlanta', name: 'Atlanta', countryCode: 'US' },
    ],
  },
  {
    code: 'CA',
    name: 'Canada',
    cities: [
      { id: 'toronto', name: 'Toronto', countryCode: 'CA' },
      { id: 'vancouver', name: 'Vancouver', countryCode: 'CA' },
      { id: 'montreal', name: 'Montreal', countryCode: 'CA' },
      { id: 'calgary', name: 'Calgary', countryCode: 'CA' },
      { id: 'ottawa', name: 'Ottawa', countryCode: 'CA' },
      { id: 'edmonton', name: 'Edmonton', countryCode: 'CA' },
    ],
  },
  // --- Europe ---
  {
    code: 'GB',
    name: 'United Kingdom',
    cities: [
      { id: 'london', name: 'London', countryCode: 'GB' },
      { id: 'manchester', name: 'Manchester', countryCode: 'GB' },
      { id: 'birmingham', name: 'Birmingham', countryCode: 'GB' },
      { id: 'edinburgh', name: 'Edinburgh', countryCode: 'GB' },
      { id: 'glasgow', name: 'Glasgow', countryCode: 'GB' },
      { id: 'liverpool', name: 'Liverpool', countryCode: 'GB' },
    ],
  },
  {
    code: 'DE',
    name: 'Germany',
    cities: [
      { id: 'berlin', name: 'Berlin', countryCode: 'DE' },
      { id: 'munich', name: 'Munich', countryCode: 'DE' },
      { id: 'hamburg', name: 'Hamburg', countryCode: 'DE' },
      { id: 'frankfurt', name: 'Frankfurt', countryCode: 'DE' },
      { id: 'cologne', name: 'Cologne', countryCode: 'DE' },
      { id: 'dusseldorf', name: 'Dusseldorf', countryCode: 'DE' },
      { id: 'stuttgart', name: 'Stuttgart', countryCode: 'DE' },
    ],
  },
  {
    code: 'FR',
    name: 'France',
    cities: [
      { id: 'paris', name: 'Paris', countryCode: 'FR' },
      { id: 'marseille', name: 'Marseille', countryCode: 'FR' },
      { id: 'lyon', name: 'Lyon', countryCode: 'FR' },
      { id: 'toulouse', name: 'Toulouse', countryCode: 'FR' },
      { id: 'nice', name: 'Nice', countryCode: 'FR' },
      { id: 'bordeaux', name: 'Bordeaux', countryCode: 'FR' },
    ],
  },
  {
    code: 'ES',
    name: 'Spain',
    cities: [
      { id: 'madrid', name: 'Madrid', countryCode: 'ES' },
      { id: 'barcelona', name: 'Barcelona', countryCode: 'ES' },
      { id: 'valencia', name: 'Valencia', countryCode: 'ES' },
      { id: 'seville', name: 'Seville', countryCode: 'ES' },
      { id: 'malaga', name: 'Malaga', countryCode: 'ES' },
      { id: 'bilbao', name: 'Bilbao', countryCode: 'ES' },
    ],
  },
  {
    code: 'IT',
    name: 'Italy',
    cities: [
      { id: 'rome', name: 'Rome', countryCode: 'IT' },
      { id: 'milan', name: 'Milan', countryCode: 'IT' },
      { id: 'naples', name: 'Naples', countryCode: 'IT' },
      { id: 'florence', name: 'Florence', countryCode: 'IT' },
      { id: 'turin', name: 'Turin', countryCode: 'IT' },
      { id: 'venice', name: 'Venice', countryCode: 'IT' },
    ],
  },
  {
    code: 'PT',
    name: 'Portugal',
    cities: [
      { id: 'lisbon', name: 'Lisbon', countryCode: 'PT' },
      { id: 'porto', name: 'Porto', countryCode: 'PT' },
      { id: 'faro', name: 'Faro', countryCode: 'PT' },
    ],
  },
  {
    code: 'NL',
    name: 'Netherlands',
    cities: [
      { id: 'amsterdam', name: 'Amsterdam', countryCode: 'NL' },
      { id: 'rotterdam', name: 'Rotterdam', countryCode: 'NL' },
      { id: 'the-hague', name: 'The Hague', countryCode: 'NL' },
      { id: 'utrecht', name: 'Utrecht', countryCode: 'NL' },
      { id: 'eindhoven', name: 'Eindhoven', countryCode: 'NL' },
    ],
  },
  {
    code: 'BE',
    name: 'Belgium',
    cities: [
      { id: 'brussels', name: 'Brussels', countryCode: 'BE' },
      { id: 'antwerp', name: 'Antwerp', countryCode: 'BE' },
      { id: 'ghent', name: 'Ghent', countryCode: 'BE' },
    ],
  },
  {
    code: 'CH',
    name: 'Switzerland',
    cities: [
      { id: 'zurich', name: 'Zurich', countryCode: 'CH' },
      { id: 'geneva', name: 'Geneva', countryCode: 'CH' },
      { id: 'basel', name: 'Basel', countryCode: 'CH' },
      { id: 'bern', name: 'Bern', countryCode: 'CH' },
    ],
  },
  {
    code: 'AT',
    name: 'Austria',
    cities: [
      { id: 'vienna', name: 'Vienna', countryCode: 'AT' },
      { id: 'salzburg', name: 'Salzburg', countryCode: 'AT' },
      { id: 'graz', name: 'Graz', countryCode: 'AT' },
      { id: 'innsbruck', name: 'Innsbruck', countryCode: 'AT' },
    ],
  },
  {
    code: 'IE',
    name: 'Ireland',
    cities: [
      { id: 'dublin', name: 'Dublin', countryCode: 'IE' },
      { id: 'cork', name: 'Cork', countryCode: 'IE' },
      { id: 'galway', name: 'Galway', countryCode: 'IE' },
    ],
  },
  {
    code: 'PL',
    name: 'Poland',
    cities: [
      { id: 'warsaw', name: 'Warsaw', countryCode: 'PL' },
      { id: 'krakow', name: 'Krakow', countryCode: 'PL' },
      { id: 'gdansk', name: 'Gdansk', countryCode: 'PL' },
      { id: 'wroclaw', name: 'Wroclaw', countryCode: 'PL' },
      { id: 'poznan', name: 'Poznan', countryCode: 'PL' },
    ],
  },
  {
    code: 'CZ',
    name: 'Czech Republic',
    cities: [
      { id: 'prague', name: 'Prague', countryCode: 'CZ' },
      { id: 'brno', name: 'Brno', countryCode: 'CZ' },
    ],
  },
  {
    code: 'SK',
    name: 'Slovakia',
    cities: [
      { id: 'bratislava', name: 'Bratislava', countryCode: 'SK' },
      { id: 'kosice', name: 'Kosice', countryCode: 'SK' },
    ],
  },
  {
    code: 'HU',
    name: 'Hungary',
    cities: [
      { id: 'budapest', name: 'Budapest', countryCode: 'HU' },
      { id: 'debrecen', name: 'Debrecen', countryCode: 'HU' },
    ],
  },
  {
    code: 'RO',
    name: 'Romania',
    cities: [
      { id: 'bucharest', name: 'Bucharest', countryCode: 'RO' },
      { id: 'cluj-napoca', name: 'Cluj-Napoca', countryCode: 'RO' },
      { id: 'timisoara', name: 'Timisoara', countryCode: 'RO' },
    ],
  },
  {
    code: 'BG',
    name: 'Bulgaria',
    cities: [
      { id: 'sofia', name: 'Sofia', countryCode: 'BG' },
      { id: 'plovdiv', name: 'Plovdiv', countryCode: 'BG' },
    ],
  },
  {
    code: 'GR',
    name: 'Greece',
    cities: [
      { id: 'athens', name: 'Athens', countryCode: 'GR' },
      { id: 'thessaloniki', name: 'Thessaloniki', countryCode: 'GR' },
    ],
  },
  {
    code: 'HR',
    name: 'Croatia',
    cities: [
      { id: 'zagreb', name: 'Zagreb', countryCode: 'HR' },
      { id: 'split', name: 'Split', countryCode: 'HR' },
      { id: 'dubrovnik', name: 'Dubrovnik', countryCode: 'HR' },
    ],
  },
  {
    code: 'SI',
    name: 'Slovenia',
    cities: [
      { id: 'ljubljana', name: 'Ljubljana', countryCode: 'SI' },
      { id: 'maribor', name: 'Maribor', countryCode: 'SI' },
    ],
  },
  {
    code: 'RS',
    name: 'Serbia',
    cities: [
      { id: 'belgrade', name: 'Belgrade', countryCode: 'RS' },
      { id: 'novi-sad', name: 'Novi Sad', countryCode: 'RS' },
      { id: 'nis', name: 'Niš', countryCode: 'RS' },
    ],
  },
  {
    code: 'BA',
    name: 'Bosnia and Herzegovina',
    cities: [
      { id: 'sarajevo', name: 'Sarajevo', countryCode: 'BA' },
      { id: 'banja-luka', name: 'Banja Luka', countryCode: 'BA' },
      { id: 'mostar', name: 'Mostar', countryCode: 'BA' },
    ],
  },
  {
    code: 'ME',
    name: 'Montenegro',
    cities: [
      { id: 'podgorica', name: 'Podgorica', countryCode: 'ME' },
      { id: 'budva', name: 'Budva', countryCode: 'ME' },
    ],
  },
  {
    code: 'MK',
    name: 'North Macedonia',
    cities: [
      { id: 'skopje', name: 'Skopje', countryCode: 'MK' },
    ],
  },
  {
    code: 'AL',
    name: 'Albania',
    cities: [
      { id: 'tirana', name: 'Tirana', countryCode: 'AL' },
      { id: 'durres', name: 'Durres', countryCode: 'AL' },
    ],
  },
  {
    code: 'XK',
    name: 'Kosovo',
    cities: [
      { id: 'pristina', name: 'Pristina', countryCode: 'XK' },
    ],
  },
  {
    code: 'UA',
    name: 'Ukraine',
    cities: [
      { id: 'kyiv', name: 'Kyiv', countryCode: 'UA' },
      { id: 'lviv', name: 'Lviv', countryCode: 'UA' },
      { id: 'odesa', name: 'Odesa', countryCode: 'UA' },
      { id: 'kharkiv', name: 'Kharkiv', countryCode: 'UA' },
    ],
  },
  {
    code: 'MD',
    name: 'Moldova',
    cities: [
      { id: 'chisinau', name: 'Chisinau', countryCode: 'MD' },
    ],
  },
  {
    code: 'RU',
    name: 'Russia',
    cities: [
      { id: 'moscow', name: 'Moscow', countryCode: 'RU' },
      { id: 'saint-petersburg', name: 'Saint Petersburg', countryCode: 'RU' },
      { id: 'novosibirsk', name: 'Novosibirsk', countryCode: 'RU' },
      { id: 'yekaterinburg', name: 'Yekaterinburg', countryCode: 'RU' },
      { id: 'kazan', name: 'Kazan', countryCode: 'RU' },
    ],
  },
  {
    code: 'DK',
    name: 'Denmark',
    cities: [
      { id: 'copenhagen', name: 'Copenhagen', countryCode: 'DK' },
      { id: 'aarhus', name: 'Aarhus', countryCode: 'DK' },
      { id: 'odense', name: 'Odense', countryCode: 'DK' },
    ],
  },
  {
    code: 'SE',
    name: 'Sweden',
    cities: [
      { id: 'stockholm', name: 'Stockholm', countryCode: 'SE' },
      { id: 'gothenburg', name: 'Gothenburg', countryCode: 'SE' },
      { id: 'malmo', name: 'Malmö', countryCode: 'SE' },
    ],
  },
  {
    code: 'NO',
    name: 'Norway',
    cities: [
      { id: 'oslo', name: 'Oslo', countryCode: 'NO' },
      { id: 'bergen', name: 'Bergen', countryCode: 'NO' },
      { id: 'trondheim', name: 'Trondheim', countryCode: 'NO' },
    ],
  },
  {
    code: 'FI',
    name: 'Finland',
    cities: [
      { id: 'helsinki', name: 'Helsinki', countryCode: 'FI' },
      { id: 'tampere', name: 'Tampere', countryCode: 'FI' },
      { id: 'turku', name: 'Turku', countryCode: 'FI' },
    ],
  },
  {
    code: 'IS',
    name: 'Iceland',
    cities: [
      { id: 'reykjavik', name: 'Reykjavik', countryCode: 'IS' },
    ],
  },
  {
    code: 'LT',
    name: 'Lithuania',
    cities: [
      { id: 'vilnius', name: 'Vilnius', countryCode: 'LT' },
      { id: 'kaunas', name: 'Kaunas', countryCode: 'LT' },
    ],
  },
  {
    code: 'LV',
    name: 'Latvia',
    cities: [
      { id: 'riga', name: 'Riga', countryCode: 'LV' },
    ],
  },
  {
    code: 'EE',
    name: 'Estonia',
    cities: [
      { id: 'tallinn', name: 'Tallinn', countryCode: 'EE' },
    ],
  },
  {
    code: 'LU',
    name: 'Luxembourg',
    cities: [
      { id: 'luxembourg-city', name: 'Luxembourg City', countryCode: 'LU' },
    ],
  },
  {
    code: 'MT',
    name: 'Malta',
    cities: [
      { id: 'valletta', name: 'Valletta', countryCode: 'MT' },
    ],
  },
  {
    code: 'CY',
    name: 'Cyprus',
    cities: [
      { id: 'nicosia', name: 'Nicosia', countryCode: 'CY' },
      { id: 'limassol', name: 'Limassol', countryCode: 'CY' },
    ],
  },
  // --- Middle East ---
  {
    code: 'AE',
    name: 'United Arab Emirates',
    cities: [
      { id: 'dubai', name: 'Dubai', countryCode: 'AE' },
      { id: 'abu-dhabi', name: 'Abu Dhabi', countryCode: 'AE' },
      { id: 'sharjah', name: 'Sharjah', countryCode: 'AE' },
    ],
  },
  {
    code: 'LB',
    name: 'Lebanon',
    cities: [
      { id: 'beirut', name: 'Beirut', countryCode: 'LB' },
      { id: 'tripoli-lb', name: 'Tripoli', countryCode: 'LB' },
    ],
  },
  {
    code: 'IR',
    name: 'Iran',
    cities: [
      { id: 'tehran', name: 'Tehran', countryCode: 'IR' },
      { id: 'isfahan', name: 'Isfahan', countryCode: 'IR' },
      { id: 'shiraz', name: 'Shiraz', countryCode: 'IR' },
      { id: 'tabriz', name: 'Tabriz', countryCode: 'IR' },
      { id: 'mashhad', name: 'Mashhad', countryCode: 'IR' },
    ],
  },
  // --- Asia ---
  {
    code: 'IN',
    name: 'India',
    cities: [
      { id: 'mumbai', name: 'Mumbai', countryCode: 'IN' },
      { id: 'delhi', name: 'Delhi', countryCode: 'IN' },
      { id: 'bangalore', name: 'Bangalore', countryCode: 'IN' },
      { id: 'hyderabad', name: 'Hyderabad', countryCode: 'IN' },
      { id: 'chennai', name: 'Chennai', countryCode: 'IN' },
      { id: 'kolkata', name: 'Kolkata', countryCode: 'IN' },
      { id: 'pune', name: 'Pune', countryCode: 'IN' },
      { id: 'ahmedabad', name: 'Ahmedabad', countryCode: 'IN' },
    ],
  },
  {
    code: 'PH',
    name: 'Philippines',
    cities: [
      { id: 'manila', name: 'Manila', countryCode: 'PH' },
      { id: 'cebu', name: 'Cebu', countryCode: 'PH' },
      { id: 'davao', name: 'Davao', countryCode: 'PH' },
      { id: 'quezon-city', name: 'Quezon City', countryCode: 'PH' },
      { id: 'makati', name: 'Makati', countryCode: 'PH' },
    ],
  },
  {
    code: 'TH',
    name: 'Thailand',
    cities: [
      { id: 'bangkok', name: 'Bangkok', countryCode: 'TH' },
      { id: 'chiang-mai', name: 'Chiang Mai', countryCode: 'TH' },
      { id: 'phuket', name: 'Phuket', countryCode: 'TH' },
      { id: 'pattaya', name: 'Pattaya', countryCode: 'TH' },
    ],
  },
  {
    code: 'VN',
    name: 'Vietnam',
    cities: [
      { id: 'ho-chi-minh-city', name: 'Ho Chi Minh City', countryCode: 'VN' },
      { id: 'hanoi', name: 'Hanoi', countryCode: 'VN' },
      { id: 'da-nang', name: 'Da Nang', countryCode: 'VN' },
    ],
  },
  {
    code: 'KR',
    name: 'South Korea',
    cities: [
      { id: 'seoul', name: 'Seoul', countryCode: 'KR' },
      { id: 'busan', name: 'Busan', countryCode: 'KR' },
      { id: 'incheon', name: 'Incheon', countryCode: 'KR' },
    ],
  },
  // --- South America ---
  {
    code: 'BR',
    name: 'Brazil',
    cities: [
      { id: 'sao-paulo', name: 'Sao Paulo', countryCode: 'BR' },
      { id: 'rio-de-janeiro', name: 'Rio de Janeiro', countryCode: 'BR' },
      { id: 'brasilia', name: 'Brasilia', countryCode: 'BR' },
      { id: 'salvador', name: 'Salvador', countryCode: 'BR' },
      { id: 'fortaleza', name: 'Fortaleza', countryCode: 'BR' },
      { id: 'belo-horizonte', name: 'Belo Horizonte', countryCode: 'BR' },
    ],
  },
  {
    code: 'AR',
    name: 'Argentina',
    cities: [
      { id: 'buenos-aires', name: 'Buenos Aires', countryCode: 'AR' },
      { id: 'cordoba', name: 'Cordoba', countryCode: 'AR' },
      { id: 'rosario', name: 'Rosario', countryCode: 'AR' },
      { id: 'mendoza', name: 'Mendoza', countryCode: 'AR' },
      { id: 'la-plata', name: 'La Plata', countryCode: 'AR' },
    ],
  },
  {
    code: 'CL',
    name: 'Chile',
    cities: [
      { id: 'santiago', name: 'Santiago', countryCode: 'CL' },
      { id: 'valparaiso', name: 'Valparaiso', countryCode: 'CL' },
      { id: 'concepcion', name: 'Concepcion', countryCode: 'CL' },
      { id: 'la-serena', name: 'La Serena', countryCode: 'CL' },
    ],
  },
  {
    code: 'CO',
    name: 'Colombia',
    cities: [
      { id: 'bogota', name: 'Bogota', countryCode: 'CO' },
      { id: 'medellin', name: 'Medellin', countryCode: 'CO' },
      { id: 'cali', name: 'Cali', countryCode: 'CO' },
      { id: 'cartagena', name: 'Cartagena', countryCode: 'CO' },
    ],
  },
  {
    code: 'PE',
    name: 'Peru',
    cities: [
      { id: 'lima', name: 'Lima', countryCode: 'PE' },
      { id: 'cusco', name: 'Cusco', countryCode: 'PE' },
      { id: 'arequipa', name: 'Arequipa', countryCode: 'PE' },
    ],
  },
  {
    code: 'EC',
    name: 'Ecuador',
    cities: [
      { id: 'quito', name: 'Quito', countryCode: 'EC' },
      { id: 'guayaquil', name: 'Guayaquil', countryCode: 'EC' },
    ],
  },
  {
    code: 'VE',
    name: 'Venezuela',
    cities: [
      { id: 'caracas', name: 'Caracas', countryCode: 'VE' },
      { id: 'maracaibo', name: 'Maracaibo', countryCode: 'VE' },
    ],
  },
  {
    code: 'UY',
    name: 'Uruguay',
    cities: [
      { id: 'montevideo', name: 'Montevideo', countryCode: 'UY' },
    ],
  },
  {
    code: 'PY',
    name: 'Paraguay',
    cities: [
      { id: 'asuncion', name: 'Asuncion', countryCode: 'PY' },
    ],
  },
  {
    code: 'BO',
    name: 'Bolivia',
    cities: [
      { id: 'la-paz', name: 'La Paz', countryCode: 'BO' },
      { id: 'santa-cruz', name: 'Santa Cruz', countryCode: 'BO' },
    ],
  },
  // --- Africa ---
  {
    code: 'CI',
    name: 'Ivory Coast',
    cities: [
      { id: 'abidjan', name: 'Abidjan', countryCode: 'CI' },
      { id: 'yamoussoukro', name: 'Yamoussoukro', countryCode: 'CI' },
    ],
  },
  {
    code: 'NG',
    name: 'Nigeria',
    cities: [
      { id: 'lagos', name: 'Lagos', countryCode: 'NG' },
      { id: 'abuja', name: 'Abuja', countryCode: 'NG' },
      { id: 'port-harcourt', name: 'Port Harcourt', countryCode: 'NG' },
    ],
  },
];

export const ALL_CITIES: City[] = TARGET_COUNTRIES.flatMap((c) => c.cities);

export function getCountryByCode(code: string): Country | undefined {
  return TARGET_COUNTRIES.find((c) => c.code === code);
}

export function getCityById(cityId: string): City | undefined {
  return ALL_CITIES.find((c) => c.id === cityId);
}

export function getCitiesByCountry(countryCode: string): City[] {
  return TARGET_COUNTRIES.find((c) => c.code === countryCode)?.cities ?? [];
}
