import React from 'react';
import {
  View,
  Text,
  ScrollView,
  StyleSheet,
  TouchableOpacity,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import { useTranslation } from 'react-i18next';
import { ArrowLeft } from 'lucide-react-native';
import { Colors, FontSize, FontWeight, Spacing } from '../../src/constants/theme';

export default function TermsScreen() {
  const { t } = useTranslation();
  const router = useRouter();

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.header}>
        <TouchableOpacity onPress={() => router.back()} style={styles.backBtn}>
          <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
        </TouchableOpacity>
        <Text style={styles.headerTitle}>{t('legal.terms')}</Text>
        <View style={{ width: 32 }} />
      </View>

      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        <Text style={styles.lastUpdated}>{t('legal.lastUpdated')}: 2026-11-27</Text>

        <Text style={styles.heading}>1. {t('legal.tos.acceptanceTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.acceptanceBody')}</Text>

        <Text style={styles.heading}>2. {t('legal.tos.eligibilityTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.eligibilityBody')}</Text>

        <Text style={styles.heading}>3. {t('legal.tos.accountTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.accountBody')}</Text>

        <Text style={styles.heading}>4. {t('legal.tos.conductTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.conductBody')}</Text>

        <Text style={styles.heading}>5. {t('legal.tos.contentTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.contentBody')}</Text>

        <Text style={styles.heading}>6. {t('legal.tos.subscriptionTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.subscriptionBody')}</Text>

        <Text style={styles.heading}>7. {t('legal.tos.terminationTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.terminationBody')}</Text>

        <Text style={styles.heading}>8. {t('legal.tos.disclaimerTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.disclaimerBody')}</Text>

        <Text style={styles.heading}>9. {t('legal.tos.liabilityTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.liabilityBody')}</Text>

        <Text style={styles.heading}>10. {t('legal.tos.governingLawTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.governingLawBody')}</Text>

        <Text style={styles.heading}>11. {t('legal.tos.contactTitle')}</Text>
        <Text style={styles.body}>{t('legal.tos.contactBody')}</Text>
      </ScrollView>
    </SafeAreaView>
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
    paddingVertical: Spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: Colors.border,
  },
  backBtn: {
    padding: Spacing.xs,
  },
  headerTitle: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.semibold,
    color: Colors.textPrimary,
  },
  scroll: {
    flex: 1,
  },
  content: {
    padding: Spacing.xl,
    paddingBottom: Spacing.section * 2,
  },
  lastUpdated: {
    fontSize: FontSize.sm,
    color: Colors.textTertiary,
    marginBottom: Spacing.xxl,
  },
  heading: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginTop: Spacing.xxl,
    marginBottom: Spacing.md,
  },
  body: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    lineHeight: 24,
  },
});
