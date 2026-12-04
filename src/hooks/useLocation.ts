import { useEffect, useState } from 'react';
import * as Location from 'expo-location';
import { TARGET_COUNTRIES, City, Country } from '../constants/locations';

interface LocationResult {
  countryCode: string;
  cityId: string;
  cityName: string;
  country: Country | null;
  city: City | null;
  loading: boolean;
  error: string | null;
}

export function useLocation(): LocationResult {
  const [result, setResult] = useState<LocationResult>({
    countryCode: 'US',
    cityId: 'new-york',
    cityName: 'New York',
    country: null,
    city: null,
    loading: true,
    error: null,
  });

  useEffect(() => {
    detectLocation();
  }, []);

  const detectLocation = async () => {
    try {
      const { status } = await Location.requestForegroundPermissionsAsync();
      if (status !== 'granted') {
        setResult((prev) => ({
          ...prev,
          loading: false,
          error: 'Location permission denied',
        }));
        return;
      }

      const location = await Location.getCurrentPositionAsync({
        accuracy: Location.Accuracy.Low,
      });

      const [geocode] = await Location.reverseGeocodeAsync({
        latitude: location.coords.latitude,
        longitude: location.coords.longitude,
      });

      if (geocode) {
        const isoCountry = (geocode.isoCountryCode ?? 'US').toUpperCase();
        const country = TARGET_COUNTRIES.find((c) => c.code === isoCountry);
        const cityName = geocode.city ?? geocode.subregion ?? '';

        // Try to match to a known city
        let matchedCity: City | undefined;
        if (country) {
          matchedCity = country.cities.find(
            (c) =>
              c.name.toLowerCase() === cityName.toLowerCase() ||
              c.id === cityName.toLowerCase().replace(/\s+/g, '-')
          );
        }

        setResult({
          countryCode: isoCountry,
          cityId: matchedCity?.id ?? cityName.toLowerCase().replace(/\s+/g, '-'),
          cityName: matchedCity?.name ?? cityName,
          country: country ?? null,
          city: matchedCity ?? null,
          loading: false,
          error: null,
        });
      } else {
        setResult((prev) => ({ ...prev, loading: false }));
      }
    } catch (err) {
      setResult((prev) => ({
        ...prev,
        loading: false,
        error: (err as Error).message,
      }));
    }
  };

  return result;
}
