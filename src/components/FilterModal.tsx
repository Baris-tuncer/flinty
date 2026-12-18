import React, { useState, useEffect } from 'react';
import {
  Modal,
  View,
  Text,
  TouchableOpacity,
  ScrollView,
  StyleSheet,
  Platform,
} from 'react-native';
import { X, Check, MapPin, ChevronRight, ChevronDown } from 'lucide-react-native';
import Slider from '@react-native-community/slider';
import { useTranslation } from 'react-i18next';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
} from '../constants/theme';
import { GENDER_OPTIONS, ORIENTATION_OPTIONS } from '../constants/profileOptions';
import { TARGET_COUNTRIES } from '../constants/locations';

export interface DiscoverFilters {
  genders: string[];
  minAge: number;
  maxAge: number;
  orientations: string[];
  searchCountry: string;
  searchCity: string;
  searchCityName: string;
}

interface FilterModalProps {
  visible: boolean;
  onClose: () => void;
  onApply: (filters: DiscoverFilters) => void;
  initialFilters: DiscoverFilters;
}

const DEFAULT_FILTERS: Partial<DiscoverFilters> = {
  genders: [],
  minAge: 18,
  maxAge: 99,
  orientations: [],
};

export function FilterModal({
  visible,
  onClose,
  onApply,
  initialFilters,
}: FilterModalProps) {
  const { t } = useTranslation();
  const [genders, setGenders] = useState<string[]>(initialFilters.genders);
  const [minAge, setMinAge] = useState(initialFilters.minAge);
  const [maxAge, setMaxAge] = useState(initialFilters.maxAge);
  const [orientations, setOrientations] = useState<string[]>(initialFilters.orientations);
  const [searchCountry, setSearchCountry] = useState(initialFilters.searchCountry);
  const [searchCity, setSearchCity] = useState(initialFilters.searchCity);
  const [searchCityName, setSearchCityName] = useState(initialFilters.searchCityName);
  const [showLocationPicker, setShowLocationPicker] = useState(false);
  const [expandedCountry, setExpandedCountry] = useState<string | null>(null);
  const [showGenderPicker, setShowGenderPicker] = useState(true);
  const [showOrientationPicker, setShowOrientationPicker] = useState(true);

  useEffect(() => {
    if (visible) {
      setGenders(initialFilters.genders);
      setMinAge(initialFilters.minAge);
      setMaxAge(initialFilters.maxAge);
      setOrientations(initialFilters.orientations);
      setSearchCountry(initialFilters.searchCountry);
      setSearchCity(initialFilters.searchCity);
      setSearchCityName(initialFilters.searchCityName);
      setShowLocationPicker(false);
      setExpandedCountry(null);
      setShowGenderPicker(true);
      setShowOrientationPicker(true);
    }
  }, [visible]);

  const toggleGender = (value: string) => {
    setGenders((prev) =>
      prev.includes(value) ? prev.filter((g) => g !== value) : [...prev, value]
    );
  };

  const toggleOrientation = (value: string) => {
    setOrientations((prev) =>
      prev.includes(value) ? prev.filter((o) => o !== value) : [...prev, value]
    );
  };

  const handleApply = () => {
    const finalMin = Math.min(minAge, maxAge);
    const finalMax = Math.max(minAge, maxAge);
    onApply({
      genders,
      minAge: finalMin,
      maxAge: finalMax,
      orientations,
      searchCountry,
      searchCity,
      searchCityName,
    });
    onClose();
  };

  const handleReset = () => {
    onApply({
      genders: [],
      minAge: 18,
      maxAge: 99,
      orientations: [],
      searchCountry: initialFilters.searchCountry,
      searchCity: initialFilters.searchCity,
      searchCityName: initialFilters.searchCityName,
    });
    onClose();
  };

  const activeFilterCount = () => {
    let count = 0;
    if (genders.length > 0) count++;
    if (minAge !== 18 || maxAge !== 99) count++;
    if (orientations.length > 0) count++;
    return count;
  };

  const getLocationDisplay = () => {
    if (!searchCountry) return t('discover.allCountries');
    if (searchCityName) return searchCityName;
    const country = TARGET_COUNTRIES.find((c) => c.code === searchCountry);
    return t(`countries.${searchCountry}`, { defaultValue: country?.name || searchCountry });
  };

  const getDropdownSummary = (
    options: { value: string; label: string }[],
    selected: string[]
  ) => {
    if (selected.length === 0) return t('discover.filterAll');
    if (selected.length <= 2) {
      return selected
        .map((v) => options.find((o) => o.value === v)?.label || v)
        .join(', ');
    }
    const first = options.find((o) => o.value === selected[0])?.label || selected[0];
    return `${first} +${selected.length - 1}`;
  };

  const renderDropdownList = (
    options: { value: string; label: string }[],
    selected: string[],
    toggle: (value: string) => void,
    clearAll: () => void
  ) => (
    <View style={styles.dropdownList}>
      <TouchableOpacity
        style={[
          styles.dropdownItem,
          selected.length === 0 && styles.dropdownItemSelected,
        ]}
        onPress={clearAll}
      >
        <Text
          style={[
            styles.dropdownItemText,
            selected.length === 0 && styles.dropdownItemTextSelected,
          ]}
        >
          {t('discover.filterAll')}
        </Text>
        {selected.length === 0 && (
          <Check size={16} color={Colors.accent} strokeWidth={2} />
        )}
      </TouchableOpacity>
      {options.map((opt) => (
        <TouchableOpacity
          key={opt.value}
          style={[
            styles.dropdownItem,
            selected.includes(opt.value) && styles.dropdownItemSelected,
          ]}
          onPress={() => toggle(opt.value)}
        >
          <Text
            style={[
              styles.dropdownItemText,
              selected.includes(opt.value) && styles.dropdownItemTextSelected,
            ]}
          >
            {opt.label}
          </Text>
          {selected.includes(opt.value) && (
            <Check size={16} color={Colors.accent} strokeWidth={2} />
          )}
        </TouchableOpacity>
      ))}
    </View>
  );

  const renderLocationPicker = () => {
    if (!showLocationPicker) return null;

    const isExpanded = (code: string) => expandedCountry === code;

    return (
      <View style={styles.locationPickerContainer}>
        <TouchableOpacity
          style={[
            styles.locationItem,
            !searchCountry && styles.locationItemSelected,
          ]}
          onPress={() => {
            setSearchCountry('');
            setSearchCity('');
            setSearchCityName('');
          }}
        >
          <Text style={[
            styles.locationItemText,
            !searchCountry && styles.locationItemTextSelected,
          ]}>
            {t('discover.allCountries')}
          </Text>
          {!searchCountry && (
            <Check size={16} color={Colors.accent} strokeWidth={2} />
          )}
        </TouchableOpacity>
        {TARGET_COUNTRIES.map((country) => (
          <View key={country.code}>
            <TouchableOpacity
              style={[
                styles.locationItem,
                searchCountry === country.code && styles.locationItemSelected,
              ]}
              onPress={() => {
                setExpandedCountry(isExpanded(country.code) ? null : country.code);
              }}
            >
              <View style={styles.locationItemLeft}>
                {isExpanded(country.code) ? (
                  <ChevronDown size={14} color={Colors.textTertiary} strokeWidth={1.5} />
                ) : (
                  <ChevronRight size={14} color={Colors.textTertiary} strokeWidth={1.5} />
                )}
                <Text style={[
                  styles.locationItemText,
                  searchCountry === country.code && styles.locationItemTextSelected,
                ]}>
                  {t(`countries.${country.code}`, { defaultValue: country.name })}
                </Text>
              </View>
              {searchCountry === country.code && (
                <Check size={16} color={Colors.accent} strokeWidth={2} />
              )}
            </TouchableOpacity>
            {isExpanded(country.code) && (
              <>
                <TouchableOpacity
                  style={[
                    styles.locationItem,
                    styles.locationCityItem,
                    searchCountry === country.code && !searchCity && styles.locationItemSelected,
                  ]}
                  onPress={() => {
                    setSearchCountry(country.code);
                    setSearchCity('');
                    setSearchCityName('');
                  }}
                >
                  <Text style={[
                    styles.locationItemText,
                    searchCountry === country.code && !searchCity && styles.locationItemTextSelected,
                  ]}>
                    {t('discover.allCities')}
                  </Text>
                  {searchCountry === country.code && !searchCity && (
                    <Check size={16} color={Colors.accent} strokeWidth={2} />
                  )}
                </TouchableOpacity>
                {country.cities.map((city) => (
                  <TouchableOpacity
                    key={city.id}
                    style={[
                      styles.locationItem,
                      styles.locationCityItem,
                      searchCity === city.id && styles.locationItemSelected,
                    ]}
                    onPress={() => {
                      setSearchCountry(country.code);
                      setSearchCity(city.id);
                      setSearchCityName(city.name);
                    }}
                  >
                    <Text style={[
                      styles.locationItemText,
                      searchCity === city.id && styles.locationItemTextSelected,
                    ]}>
                      {city.name}
                    </Text>
                    {searchCity === city.id && (
                      <Check size={16} color={Colors.accent} strokeWidth={2} />
                    )}
                  </TouchableOpacity>
                ))}
              </>
            )}
          </View>
        ))}
      </View>
    );
  };

  return (
    <Modal visible={visible} animationType="slide" presentationStyle="fullScreen">
      <View style={styles.container}>
        <View style={styles.header}>
          <TouchableOpacity onPress={onClose} style={styles.headerButton}>
            <X size={24} color={Colors.textPrimary} strokeWidth={1.5} />
          </TouchableOpacity>
          <Text style={styles.title}>{t('discover.filters')}</Text>
          <TouchableOpacity onPress={handleReset} style={styles.headerButton}>
            <Text style={styles.resetText}>{t('discover.resetFilters')}</Text>
          </TouchableOpacity>
        </View>

        <ScrollView
          style={styles.content}
          contentContainerStyle={styles.contentContainer}
          showsVerticalScrollIndicator={false}
        >
          {/* Location */}
          <View style={styles.section}>
            <View style={styles.sectionHeader}>
              <Text style={styles.sectionLabel}>{t('discover.filterLocation')}</Text>
            </View>
            <TouchableOpacity
              style={styles.locationSelector}
              onPress={() => setShowLocationPicker(!showLocationPicker)}
              activeOpacity={0.7}
            >
              <View style={styles.locationSelectorLeft}>
                <MapPin size={18} color={Colors.accent} strokeWidth={1.5} />
                <Text style={styles.locationSelectorText}>{getLocationDisplay()}</Text>
              </View>
              <ChevronRight
                size={18}
                color={Colors.textTertiary}
                strokeWidth={1.5}
                style={showLocationPicker ? { transform: [{ rotate: '90deg' }] } : undefined}
              />
            </TouchableOpacity>
            {renderLocationPicker()}
          </View>

          <View style={styles.divider} />

          {/* Gender */}
          <View style={styles.section}>
            <View style={styles.sectionHeader}>
              <Text style={styles.sectionLabel}>{t('discover.filterGender')}</Text>
              {genders.length > 0 && (
                <Text style={styles.sectionCount}>{genders.length}</Text>
              )}
            </View>
            <TouchableOpacity
              style={styles.dropdownSelector}
              onPress={() => setShowGenderPicker(!showGenderPicker)}
              activeOpacity={0.7}
            >
              <Text style={[
                styles.dropdownSelectorText,
                genders.length > 0 && styles.dropdownSelectorTextActive,
              ]}>
                {getDropdownSummary(GENDER_OPTIONS, genders)}
              </Text>
              <ChevronDown
                size={18}
                color={Colors.textTertiary}
                strokeWidth={1.5}
                style={showGenderPicker ? { transform: [{ rotate: '180deg' }] } : undefined}
              />
            </TouchableOpacity>
            {showGenderPicker && renderDropdownList(
              GENDER_OPTIONS,
              genders,
              toggleGender,
              () => setGenders([])
            )}
          </View>

          <View style={styles.divider} />

          {/* Age Range */}
          <View style={styles.section}>
            <View style={styles.sectionHeader}>
              <Text style={styles.sectionLabel}>{t('discover.filterAge')}</Text>
              <Text style={styles.ageDisplay}>{minAge} - {maxAge}</Text>
            </View>
            <View style={styles.sliderContainer}>
              <Text style={styles.sliderLabel}>{t('discover.filterMinAge')}</Text>
              <Slider
                style={styles.slider}
                minimumValue={18}
                maximumValue={99}
                step={1}
                value={minAge}
                onValueChange={(val) => setMinAge(Math.round(val))}
                minimumTrackTintColor={Colors.accent}
                maximumTrackTintColor={Colors.border}
                thumbTintColor={Colors.accent}
              />
              <View style={styles.sliderLabels}>
                <Text style={styles.sliderLabelText}>18</Text>
                <Text style={styles.sliderLabelValue}>{minAge}</Text>
                <Text style={styles.sliderLabelText}>99</Text>
              </View>
            </View>
            <View style={[styles.sliderContainer, { marginTop: Spacing.lg }]}>
              <Text style={styles.sliderLabel}>{t('discover.filterMaxAge')}</Text>
              <Slider
                style={styles.slider}
                minimumValue={18}
                maximumValue={99}
                step={1}
                value={maxAge}
                onValueChange={(val) => setMaxAge(Math.round(val))}
                minimumTrackTintColor={Colors.accent}
                maximumTrackTintColor={Colors.border}
                thumbTintColor={Colors.accent}
              />
              <View style={styles.sliderLabels}>
                <Text style={styles.sliderLabelText}>18</Text>
                <Text style={styles.sliderLabelValue}>{maxAge}</Text>
                <Text style={styles.sliderLabelText}>99</Text>
              </View>
            </View>
          </View>

          <View style={styles.divider} />

          {/* Orientation */}
          <View style={styles.section}>
            <View style={styles.sectionHeader}>
              <Text style={styles.sectionLabel}>{t('discover.filterOrientation')}</Text>
              {orientations.length > 0 && (
                <Text style={styles.sectionCount}>{orientations.length}</Text>
              )}
            </View>
            <TouchableOpacity
              style={styles.dropdownSelector}
              onPress={() => setShowOrientationPicker(!showOrientationPicker)}
              activeOpacity={0.7}
            >
              <Text style={[
                styles.dropdownSelectorText,
                orientations.length > 0 && styles.dropdownSelectorTextActive,
              ]}>
                {getDropdownSummary(ORIENTATION_OPTIONS, orientations)}
              </Text>
              <ChevronDown
                size={18}
                color={Colors.textTertiary}
                strokeWidth={1.5}
                style={showOrientationPicker ? { transform: [{ rotate: '180deg' }] } : undefined}
              />
            </TouchableOpacity>
            {showOrientationPicker && renderDropdownList(
              ORIENTATION_OPTIONS,
              orientations,
              toggleOrientation,
              () => setOrientations([])
            )}
          </View>
        </ScrollView>

        <View style={styles.footer}>
          <TouchableOpacity style={styles.applyButton} onPress={handleApply} activeOpacity={0.8}>
            <Text style={styles.applyButtonText}>
              {t('discover.applyFilters')}
              {activeFilterCount() > 0 ? ` (${activeFilterCount()})` : ''}
            </Text>
          </TouchableOpacity>
        </View>
      </View>
    </Modal>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: Colors.background,
    paddingTop: Platform.OS === 'ios' ? 50 : 0,
  },
  header: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: Spacing.lg,
    paddingVertical: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  headerButton: {
    minWidth: 60,
  },
  title: {
    fontSize: FontSize.xl,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
  },
  resetText: {
    fontSize: FontSize.sm,
    color: Colors.accent,
    fontWeight: FontWeight.medium,
    textAlign: 'right',
  },
  content: {
    flex: 1,
  },
  contentContainer: {
    paddingBottom: Spacing.section,
  },
  section: {
    paddingHorizontal: Spacing.lg,
    paddingVertical: Spacing.lg,
  },
  sectionHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    marginBottom: Spacing.md,
  },
  sectionLabel: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  sectionCount: {
    fontSize: FontSize.sm,
    color: Colors.accent,
    fontWeight: FontWeight.semibold,
    backgroundColor: Colors.accentLight,
    paddingHorizontal: Spacing.sm,
    paddingVertical: 2,
    borderRadius: BorderRadius.full,
    overflow: 'hidden',
  },
  divider: {
    height: 1,
    backgroundColor: Colors.border,
    marginHorizontal: Spacing.lg,
  },
  dropdownSelector: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.md,
  },
  dropdownSelectorText: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    flex: 1,
  },
  dropdownSelectorTextActive: {
    color: Colors.textPrimary,
    fontWeight: FontWeight.medium,
  },
  dropdownList: {
    marginTop: Spacing.sm,
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    overflow: 'hidden',
  },
  dropdownItem: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  dropdownItemSelected: {
    backgroundColor: Colors.accentLight,
  },
  dropdownItemText: {
    fontSize: FontSize.sm,
    color: Colors.textPrimary,
  },
  dropdownItemTextSelected: {
    color: Colors.accent,
    fontWeight: FontWeight.medium,
  },
  ageDisplay: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.accent,
  },
  sliderContainer: {
    marginTop: Spacing.xs,
  },
  sliderLabel: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
    marginBottom: Spacing.xs,
  },
  slider: {
    width: '100%',
    height: 40,
  },
  sliderLabels: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  sliderLabelText: {
    fontSize: FontSize.xs,
    color: Colors.textTertiary,
  },
  sliderLabelValue: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.semibold,
    color: Colors.accent,
  },
  locationSelector: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.md,
  },
  locationSelectorLeft: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  locationSelectorText: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.medium,
    color: Colors.textPrimary,
  },
  locationPickerContainer: {
    marginTop: Spacing.sm,
    backgroundColor: Colors.surface,
    borderRadius: BorderRadius.lg,
    borderWidth: 1,
    borderColor: Colors.border,
    overflow: 'hidden',
  },
  locationItem: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    paddingHorizontal: Spacing.md,
    paddingVertical: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  locationItemLeft: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.sm,
  },
  locationCityItem: {
    paddingLeft: Spacing.xl,
  },
  locationItemSelected: {
    backgroundColor: Colors.accentLight,
  },
  locationItemText: {
    fontSize: FontSize.sm,
    color: Colors.textPrimary,
  },
  locationItemTextSelected: {
    color: Colors.accent,
    fontWeight: FontWeight.medium,
  },
  footer: {
    paddingHorizontal: Spacing.lg,
    paddingVertical: Spacing.lg,
    borderTopWidth: 1,
    borderTopColor: Colors.border,
    paddingBottom: Platform.OS === 'ios' ? 34 : Spacing.lg,
  },
  applyButton: {
    backgroundColor: Colors.accent,
    borderRadius: BorderRadius.lg,
    paddingVertical: Spacing.md + 2,
    alignItems: 'center',
  },
  applyButtonText: {
    fontSize: FontSize.md,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  },
});
