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

export default function SafetyTipsScreen() {
  const { t } = useTranslation();
  const router = useRouter();

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.header}>
        <TouchableOpacity onPress={() => router.back()} style={styles.backBtn}>
          <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
        </TouchableOpacity>
        <Text style={styles.headerTitle}>{t('legal.safetyTips')}</Text>
        <View style={{ width: 32 }} />
      </View>

      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        <Text style={styles.lastUpdated}>{t('legal.lastUpdated')}: 2026-12-06</Text>

        <Text style={styles.heading}>1. {t('legal.safety.introTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.introBody')}</Text>

        <Text style={styles.heading}>2. {t('legal.safety.personalInfoTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.personalInfoBody')}</Text>

        <Text style={styles.heading}>3. {t('legal.safety.neverSendMoneyTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.neverSendMoneyBody')}</Text>

        <Text style={styles.heading}>4. {t('legal.safety.videoChatTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.videoChatBody')}</Text>

        <Text style={styles.heading}>5. {t('legal.safety.meetPublicTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.meetPublicBody')}</Text>

        <Text style={styles.heading}>6. {t('legal.safety.tellSomeoneTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.tellSomeoneBody')}</Text>

        <Text style={styles.heading}>7. {t('legal.safety.trustInstinctsTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.trustInstinctsBody')}</Text>

        <Text style={styles.heading}>8. {t('legal.safety.redFlagsTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.redFlagsBody')}</Text>

        <Text style={styles.heading}>9. {t('legal.safety.consentTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.consentBody')}</Text>

        <Text style={styles.heading}>10. {t('legal.safety.alcoholTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.alcoholBody')}</Text>

        <Text style={styles.heading}>11. {t('legal.safety.reportSuspiciousTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.reportSuspiciousBody')}</Text>

        <Text style={styles.heading}>12. {t('legal.safety.resourcesTitle')}</Text>
        <Text style={styles.body}>{t('legal.safety.resourcesBody')}</Text>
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
