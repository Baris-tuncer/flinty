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
    code: 'AE',
    name: 'United Arab Emirates',
    cities: [
      { id: 'dubai', name: 'Dubai', countryCode: 'AE' },
      { id: 'abu-dhabi', name: 'Abu Dhabi', countryCode: 'AE' },
      { id: 'sharjah', name: 'Sharjah', countryCode: 'AE' },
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
    code: 'BE',
    name: 'Belgium',
    cities: [
      { id: 'brussels', name: 'Brussels', countryCode: 'BE' },
      { id: 'antwerp', name: 'Antwerp', countryCode: 'BE' },
      { id: 'ghent', name: 'Ghent', countryCode: 'BE' },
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
    code: 'BA',
    name: 'Bosnia and Herzegovina',
    cities: [
      { id: 'sarajevo', name: 'Sarajevo', countryCode: 'BA' },
      { id: 'banja-luka', name: 'Banja Luka', countryCode: 'BA' },
      { id: 'mostar', name: 'Mostar', countryCode: 'BA' },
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
