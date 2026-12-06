import React, { useState } from 'react';
import {
  Modal,
  View,
  Text,
  TouchableOpacity,
  ScrollView,
  StyleSheet,
} from 'react-native';
import { ChevronRight, Check, X } from 'lucide-react-native';
import { useTranslation } from 'react-i18next';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
} from '../constants/theme';
import { TARGET_COUNTRIES, Country, City } from '../constants/locations';

interface LocationPickerProps {
  visible: boolean;
  onClose: () => void;
  onSelect: (countryCode: string, cityId: string, cityName: string) => void;
  selectedCountryCode?: string;
  selectedCityId?: string;
}

export function LocationPicker({
  visible,
  onClose,
  onSelect,
  selectedCountryCode,
  selectedCityId,
}: LocationPickerProps) {
  const { t } = useTranslation();
  const [selectedCountry, setSelectedCountry] = useState<Country | null>(null);

  const handleAllCountries = () => {
    onSelect('', '', '');
    setSelectedCountry(null);
    onClose();
  };

  const handleCountrySelect = (country: Country) => {
    setSelectedCountry(country);
  };

  const handleAllCities = (country: Country) => {
    onSelect(country.code, '', country.name);
    setSelectedCountry(null);
    onClose();
  };

  const handleCitySelect = (city: City) => {
    onSelect(city.countryCode, city.id, city.name);
    setSelectedCountry(null);
    onClose();
  };

  const handleBack = () => {
    setSelectedCountry(null);
  };

  return (
    <Modal visible={visible} animationType="slide" presentationStyle="pageSheet">
      <View style={styles.container}>
        <View style={styles.header}>
          <TouchableOpacity onPress={selectedCountry ? handleBack : onClose}>
            <X size={24} color={Colors.textPrimary} strokeWidth={1.5} />
          </TouchableOpacity>
          <Text style={styles.title}>
            {selectedCountry
              ? selectedCountry.name
              : t('discover.switchLocation')}
          </Text>
          <View style={{ width: 24 }} />
        </View>

        <ScrollView
          style={styles.list}
          contentContainerStyle={styles.listContent}
          showsVerticalScrollIndicator={false}
        >
          {!selectedCountry ? (
            <>
              <TouchableOpacity
                style={styles.row}
                onPress={handleAllCountries}
              >
                <Text style={[styles.rowText, styles.allText]}>{t('discover.allCountries')}</Text>
                {!selectedCountryCode && (
                  <Check size={18} color={Colors.accent} strokeWidth={2} />
                )}
              </TouchableOpacity>
              {TARGET_COUNTRIES.map((country) => (
                <TouchableOpacity
                  key={country.code}
                  style={styles.row}
                  onPress={() => handleCountrySelect(country)}
                >
                  <Text style={styles.rowText}>{t(`countries.${country.code}`, { defaultValue: country.name })}</Text>
                  <View style={styles.rowRight}>
                    {selectedCountryCode === country.code && (
                      <Check size={18} color={Colors.accent} strokeWidth={2} />
                    )}
                    <ChevronRight
                      size={18}
                      color={Colors.textTertiary}
                      strokeWidth={1.5}
                    />
                  </View>
                </TouchableOpacity>
              ))}
            </>
          ) : (
            <>
              <TouchableOpacity
                style={styles.row}
                onPress={() => handleAllCities(selectedCountry)}
              >
                <Text style={[styles.rowText, styles.allText]}>{t('discover.allCities')}</Text>
                {selectedCountryCode === selectedCountry.code && !selectedCityId && (
                  <Check size={18} color={Colors.accent} strokeWidth={2} />
                )}
              </TouchableOpacity>
              {selectedCountry.cities.map((city) => (
                <TouchableOpacity
                  key={city.id}
                  style={styles.row}
                  onPress={() => handleCitySelect(city)}
                >
                  <Text style={styles.rowText}>{city.name}</Text>
                  {selectedCityId === city.id && (
                    <Check size={18} color={Colors.accent} strokeWidth={2} />
                  )}
                </TouchableOpacity>
              ))}
            </>
          )}
        </ScrollView>
      </View>
    </Modal>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: Colors.background,
  },
  header: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: Spacing.lg,
    paddingTop: Spacing.lg,
    paddingBottom: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  title: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  list: {
    flex: 1,
  },
  listContent: {
    padding: Spacing.lg,
  },
  row: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingVertical: Spacing.lg,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  rowText: {
    fontSize: FontSize.md,
    color: Colors.textPrimary,
  },
  rowRight: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  allText: {
    fontWeight: FontWeight.semibold,
    color: Colors.accent,
  },
});
