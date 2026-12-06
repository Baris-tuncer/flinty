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

export default function CommunityGuidelinesScreen() {
  const { t } = useTranslation();
  const router = useRouter();

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.header}>
        <TouchableOpacity onPress={() => router.back()} style={styles.backBtn}>
          <ArrowLeft size={24} color={Colors.textPrimary} strokeWidth={1.5} />
        </TouchableOpacity>
        <Text style={styles.headerTitle}>{t('legal.communityGuidelines')}</Text>
        <View style={{ width: 32 }} />
      </View>

      <ScrollView
        style={styles.scroll}
        contentContainerStyle={styles.content}
        showsVerticalScrollIndicator={false}
      >
        <Text style={styles.lastUpdated}>{t('legal.lastUpdated')}: 2026-12-06</Text>

        <Text style={styles.heading}>1. {t('legal.cg.introTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.introBody')}</Text>

        <Text style={styles.heading}>2. {t('legal.cg.authenticityTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.authenticityBody')}</Text>

        <Text style={styles.heading}>3. {t('legal.cg.respectTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.respectBody')}</Text>

        <Text style={styles.heading}>4. {t('legal.cg.zeroToleranceTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.zeroToleranceBody')}</Text>

        <Text style={styles.heading}>5. {t('legal.cg.noNudityTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.noNudityBody')}</Text>

        <Text style={styles.heading}>6. {t('legal.cg.noSpamTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.noSpamBody')}</Text>

        <Text style={styles.heading}>7. {t('legal.cg.noMinorsTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.noMinorsBody')}</Text>

        <Text style={styles.heading}>8. {t('legal.cg.photoRulesTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.photoRulesBody')}</Text>

        <Text style={styles.heading}>9. {t('legal.cg.bioRulesTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.bioRulesBody')}</Text>

        <Text style={styles.heading}>10. {t('legal.cg.messagingTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.messagingBody')}</Text>

        <Text style={styles.heading}>11. {t('legal.cg.reportingTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.reportingBody')}</Text>

        <Text style={styles.heading}>12. {t('legal.cg.contactTitle')}</Text>
        <Text style={styles.body}>{t('legal.cg.contactBody')}</Text>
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
