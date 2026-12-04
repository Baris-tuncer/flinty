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

export default function PrivacyPolicyScreen() {
  const { t } = useTranslation();
  const router = useRouter();

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.header}>
        <TouchableOpacity onPress={() => router.back()} style={styles.backBtn}>
          <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
        </TouchableOpacity>
        <Text style={styles.headerTitle}>{t('legal.privacyPolicy')}</Text>
        <View style={{ width: 32 }} />
      </View>

      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        <Text style={styles.lastUpdated}>{t('legal.lastUpdated')}: 2026-11-27</Text>

        {/* SECTION 1 - INTRODUCTION */}
        <Text style={styles.heading}>1. {t('legal.pp.introTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.introBody')}</Text>

        {/* SECTION 2 - DATA CONTROLLER */}
        <Text style={styles.heading}>2. {t('legal.pp.controllerTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.controllerBody')}</Text>

        {/* SECTION 3 - DATA WE COLLECT */}
        <Text style={styles.heading}>3. {t('legal.pp.dataCollectedTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.dataCollectedBody')}</Text>

        {/* SECTION 4 - PURPOSE & LEGAL BASIS */}
        <Text style={styles.heading}>4. {t('legal.pp.purposeTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.purposeBody')}</Text>

        {/* SECTION 5 - GDPR */}
        <Text style={styles.heading}>5. {t('legal.pp.gdprTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.gdprBody')}</Text>

        {/* SECTION 6 - KVKK */}
        <Text style={styles.heading}>6. {t('legal.pp.kvkkTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.kvkkBody')}</Text>

        {/* SECTION 7 - CCPA */}
        <Text style={styles.heading}>7. {t('legal.pp.ccpaTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.ccpaBody')}</Text>

        {/* SECTION 8 - DATA SHARING & TRANSFERS */}
        <Text style={styles.heading}>8. {t('legal.pp.sharingTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.sharingBody')}</Text>

        {/* SECTION 9 - DATA RETENTION */}
        <Text style={styles.heading}>9. {t('legal.pp.retentionTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.retentionBody')}</Text>

        {/* SECTION 10 - SECURITY */}
        <Text style={styles.heading}>10. {t('legal.pp.securityTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.securityBody')}</Text>

        {/* SECTION 11 - YOUR RIGHTS */}
        <Text style={styles.heading}>11. {t('legal.pp.rightsTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.rightsBody')}</Text>

        {/* SECTION 12 - CHILDREN */}
        <Text style={styles.heading}>12. {t('legal.pp.childrenTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.childrenBody')}</Text>

        {/* SECTION 13 - CONTACT */}
        <Text style={styles.heading}>13. {t('legal.pp.contactTitle')}</Text>
        <Text style={styles.body}>{t('legal.pp.contactBody')}</Text>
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
