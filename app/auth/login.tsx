import React, { useState, useEffect, useRef } from 'react';
import {
  View,
  Text,
  StyleSheet,
  Alert,
  Platform,
  TouchableOpacity,
  Animated,
  KeyboardAvoidingView,
  ScrollView,
} from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { useRouter } from 'expo-router';
import { useTranslation } from 'react-i18next';
import { useFonts, Pacifico_400Regular } from '@expo-google-fonts/pacifico';
import * as AppleAuthentication from 'expo-apple-authentication';
import { Ionicons } from '@expo/vector-icons';
import { Mail } from 'lucide-react-native';
import {
  Colors,
  FontSize,
  FontWeight,
  BorderRadius,
  Spacing,
} from '../../src/constants/theme';
import { Button } from '../../src/components/Button';
import { Input } from '../../src/components/Input';
import { supabase } from '../../src/lib/supabase';

const FLINTY_LETTERS = [
  { char: 'F', color: '#E91E8C' },
  { char: 'l', color: '#D6248C' },
  { char: 'i', color: '#C42A8D' },
  { char: 'n', color: '#B12D8E' },
  { char: 't', color: '#9B2D8E' },
  { char: 'y', color: '#7B2D8E' },
];

const GRADIENT_COLORS = ['#E91E8C', '#D6248C', '#C42A8D', '#B12D8E', '#9B2D8E', '#7B2D8E'];

function GradientText({ text, style }: { text: string; style: any }) {
  return (
    <View style={{ flexDirection: 'row', flexWrap: 'wrap' }}>
      {text.split('').map((char, i) => {
        const colorIndex = Math.floor(
          (i / Math.max(text.length - 1, 1)) * (GRADIENT_COLORS.length - 1)
        );
        return (
          <Text key={i} style={[style, { color: GRADIENT_COLORS[colorIndex] }]}>
            {char}
          </Text>
        );
      })}
    </View>
  );
}

function AnimatedFlintyLogo() {
  const letterOpacities = useRef(
    FLINTY_LETTERS.map(() => new Animated.Value(0))
  ).current;
  const letterTranslateY = useRef(
    FLINTY_LETTERS.map(() => new Animated.Value(20))
  ).current;
  const letterScales = useRef(
    FLINTY_LETTERS.map(() => new Animated.Value(0.3))
  ).current;

  useEffect(() => {
    const animations = FLINTY_LETTERS.map((_, index) =>
      Animated.parallel([
        Animated.timing(letterOpacities[index], {
          toValue: 1,
          duration: 450,
          delay: index * 160,
          useNativeDriver: true,
        }),
        Animated.spring(letterTranslateY[index], {
          toValue: 0,
          delay: index * 160,
          useNativeDriver: true,
          damping: 12,
          stiffness: 100,
        }),
        Animated.spring(letterScales[index], {
          toValue: 1,
          delay: index * 160,
          useNativeDriver: true,
          damping: 12,
          stiffness: 100,
        }),
      ])
    );
    Animated.parallel(animations).start();
  }, []);

  return (
    <View style={styles.flintyRow}>
      {FLINTY_LETTERS.map((letter, index) => (
        <Animated.Text
          key={index}
          style={[
            styles.flintyLetter,
            {
              color: letter.color,
              opacity: letterOpacities[index],
              transform: [
                { translateY: letterTranslateY[index] },
                { scale: letterScales[index] },
              ],
            },
          ]}
        >
          {letter.char}
        </Animated.Text>
      ))}
    </View>
  );
}

export default function LoginScreen() {
  const { t } = useTranslation();
  const router = useRouter();
  const [fontsLoaded] = useFonts({ Pacifico_400Regular });
  const [mode, setMode] = useState<'initial' | 'email' | 'otp'>('initial');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [otp, setOtp] = useState('');
  const [loading, setLoading] = useState(false);

  const handleAppleSignIn = async () => {
    try {
      const credential = await AppleAuthentication.signInAsync({
        requestedScopes: [
          AppleAuthentication.AppleAuthenticationScope.EMAIL,
          AppleAuthentication.AppleAuthenticationScope.FULL_NAME,
        ],
      });

      if (credential.identityToken) {
        const { error } = await supabase.auth.signInWithIdToken({
          provider: 'apple',
          token: credential.identityToken,
        });
        if (error) {
          Alert.alert(t('common.error'), error.message);
        }
      }
    } catch {
      // User cancelled
    }
  };

  const handleGoogleSignIn = async () => {
    Alert.alert('Google Sign-In', 'Configure Google OAuth in Supabase dashboard and add your OAuth client ID.');
  };

  const handleEmailSubmit = async () => {
    if (!email.trim()) return;
    setLoading(true);
    try {
      // DEV: Try password login first for test accounts
      if (__DEV__ && password) {
        const { error } = await supabase.auth.signInWithPassword({
          email: email.trim(),
          password: password.trim(),
        });
        if (error) {
          Alert.alert(t('common.error'), error.message);
        }
        setLoading(false);
        return;
      }

      const { error } = await supabase.auth.signInWithOtp({
        email: email.trim(),
      });
      if (error) {
        Alert.alert(t('common.error'), error.message);
      } else {
        setMode('otp');
      }
    } catch {
      Alert.alert(t('common.error'));
    } finally {
      setLoading(false);
    }
  };

  const handleOtpVerify = async () => {
    if (!otp.trim()) return;
    setLoading(true);
    try {
      const { error } = await supabase.auth.verifyOtp({
        email,
        token: otp.trim(),
        type: 'email',
      });
      if (error) {
        Alert.alert(t('common.error'), error.message);
      }
    } catch {
      Alert.alert(t('common.error'));
    } finally {
      setLoading(false);
    }
  };

  return (
    <SafeAreaView style={styles.container}>
      <KeyboardAvoidingView
        style={{ flex: 1 }}
        behavior={Platform.OS === 'ios' ? 'padding' : 'height'}
      >
      <ScrollView
        contentContainerStyle={styles.content}
        keyboardShouldPersistTaps="handled"
        bounces={false}
      >
        <View style={styles.hero}>
          <AnimatedFlintyLogo />
          <GradientText text={t('auth.welcome')} style={styles.title} />
          <Text style={styles.subtitle}>{t('auth.subtitle')}</Text>
        </View>

        {mode === 'initial' && (
          <View style={styles.buttons}>
            {Platform.OS === 'ios' && (
              <TouchableOpacity
                style={[styles.socialButton, styles.appleButton]}
                onPress={handleAppleSignIn}
                activeOpacity={0.7}
              >
                <Ionicons name="logo-apple" size={22} color="#FFFFFF" />
                <Text style={[styles.socialButtonText, styles.appleButtonText]}>
                  {t('auth.signInApple')}
                </Text>
              </TouchableOpacity>
            )}
            <TouchableOpacity
              style={[styles.socialButton, styles.googleButton]}
              onPress={handleGoogleSignIn}
              activeOpacity={0.7}
            >
              <Ionicons name="logo-google" size={20} color="#4285F4" />
              <Text style={[styles.socialButtonText, styles.googleButtonText]}>
                {t('auth.signInGoogle')}
              </Text>
            </TouchableOpacity>
            <TouchableOpacity
              style={[styles.socialButton, styles.emailButton]}
              onPress={() => setMode('email')}
              activeOpacity={0.7}
            >
              <Mail size={20} color={Colors.white} strokeWidth={1.5} />
              <Text style={[styles.socialButtonText, styles.emailButtonText]}>
                {t('auth.signInEmail')}
              </Text>
            </TouchableOpacity>
          </View>
        )}

        {mode === 'email' && (
          <View style={styles.form}>
            <Input
              label={t('auth.signInEmail')}
              placeholder={t('auth.emailPlaceholder')}
              value={email}
              onChangeText={setEmail}
              keyboardType="email-address"
              autoCapitalize="none"
              autoComplete="email"
            />
            {__DEV__ && (
              <Input
                label="Password (dev only)"
                placeholder="Enter password"
                value={password}
                onChangeText={setPassword}
                secureTextEntry
              />
            )}
            <Button
              title={t('common.next')}
              onPress={handleEmailSubmit}
              loading={loading}
              fullWidth
              size="lg"
            />
          </View>
        )}

        {mode === 'otp' && (
          <View style={styles.form}>
            <Text style={styles.otpInfo}>{t('auth.otpSent')}</Text>
            <Input
              label=""
              placeholder={t('auth.otpPlaceholder')}
              value={otp}
              onChangeText={setOtp}
              keyboardType="number-pad"
              maxLength={6}
            />
            <Button
              title={t('auth.verify')}
              onPress={handleOtpVerify}
              loading={loading}
              fullWidth
              size="lg"
            />
          </View>
        )}
      </ScrollView>
      </KeyboardAvoidingView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: Colors.background,
  },
  content: {
    flexGrow: 1,
    paddingHorizontal: Spacing.xxl,
    justifyContent: 'center',
  },
  hero: {
    marginBottom: Spacing.section,
  },
  flintyRow: {
    flexDirection: 'row',
    alignItems: 'baseline',
    marginBottom: Spacing.md,
  },
  flintyLetter: {
    fontSize: 48,
    fontFamily: 'Pacifico_400Regular',
  },
  title: {
    fontSize: FontSize.title,
    fontWeight: FontWeight.bold,
    color: Colors.textPrimary,
    marginBottom: Spacing.sm,
  },
  subtitle: {
    fontSize: FontSize.lg,
    color: Colors.textSecondary,
    lineHeight: 26,
  },
  buttons: {
    gap: Spacing.md,
  },
  socialButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    height: 56,
    borderRadius: BorderRadius.lg,
    gap: Spacing.md,
  },
  appleButton: {
    backgroundColor: '#000000',
  },
  appleButtonText: {
    color: '#FFFFFF',
  },
  googleButton: {
    backgroundColor: Colors.white,
    borderWidth: 1,
    borderColor: Colors.border,
  },
  googleButtonText: {
    color: Colors.textPrimary,
  },
  emailButton: {
    backgroundColor: Colors.accent,
  },
  emailButtonText: {
    color: Colors.white,
  },
  socialButtonText: {
    fontSize: FontSize.lg,
    fontWeight: FontWeight.semibold,
  },
  form: {
    gap: Spacing.md,
  },
  otpInfo: {
    fontSize: FontSize.md,
    color: Colors.textSecondary,
    marginBottom: Spacing.md,
    lineHeight: 22,
  },
});
