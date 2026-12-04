import React, { useEffect, useRef, useState } from 'react';
import { View, Text, StyleSheet, Animated, Platform } from 'react-native';
import { useRouter } from 'expo-router';
import { useFonts, Pacifico_400Regular } from '@expo-google-fonts/pacifico';
import { useAuth } from '../src/contexts/AuthContext';
import { Colors } from '../src/constants/theme';

const LETTERS: { char: string; color: string }[] = [
  { char: 'F', color: '#E91E8C' },
  { char: 'l', color: '#D6248C' },
  { char: 'i', color: '#C42A8D' },
  { char: 'n', color: '#B12D8E' },
  { char: 't', color: '#9B2D8E' },
  { char: 'y', color: '#7B2D8E' },
];

const LETTER_DELAY = 160;
const LETTER_DURATION = 450;
const HOLD_DURATION = 800;
const FONT_TIMEOUT = 3000;

export default function WelcomeScreen() {
  const router = useRouter();
  const { session, profile, loading } = useAuth();
  const [fontsLoaded] = useFonts({ Pacifico_400Regular });
  const [ready, setReady] = useState(false);
  const [animationDone, setAnimationDone] = useState(false);
  const hasNavigated = useRef(false);
  const containerOpacity = useRef(new Animated.Value(1)).current;

  const letterOpacities = useRef(
    LETTERS.map(() => new Animated.Value(0))
  ).current;

  // Font timeout - proceed even if font fails to load
  useEffect(() => {
    if (fontsLoaded) {
      setReady(true);
      return;
    }
    const timer = setTimeout(() => setReady(true), FONT_TIMEOUT);
    return () => clearTimeout(timer);
  }, [fontsLoaded]);

  // Start animation when ready (font loaded OR timeout)
  useEffect(() => {
    if (!ready) return;

    const animations = LETTERS.map((_, index) =>
      Animated.timing(letterOpacities[index], {
        toValue: 1,
        duration: LETTER_DURATION,
        delay: index * LETTER_DELAY,
        useNativeDriver: true,
      })
    );

    Animated.parallel(animations).start(() => {
      setTimeout(() => {
        Animated.timing(containerOpacity, {
          toValue: 0,
          duration: 300,
          useNativeDriver: true,
        }).start(() => {
          setAnimationDone(true);
        });
      }, HOLD_DURATION);
    });
  }, [ready]);

  // Navigate only when BOTH animation is done AND auth is loaded
  useEffect(() => {
    if (!animationDone || loading || hasNavigated.current) return;

    hasNavigated.current = true;

    if (session && profile?.is_onboarded) {
      router.replace('/(tabs)');
    } else if (session && !profile?.is_onboarded) {
      router.replace('/onboarding');
    } else {
      router.replace('/auth/login');
    }
  }, [animationDone, loading, session, profile]);

  return (
    <View style={styles.container}>
      <Animated.View style={{ opacity: containerOpacity }}>
        <View style={styles.logoContainer}>
          <Text
            style={[
              styles.word,
              fontsLoaded && { fontFamily: 'Pacifico_400Regular' },
            ]}
            allowFontScaling={false}
          >
            {LETTERS.map((letter, index) => (
              <Animated.Text
                key={index}
                style={{ color: letter.color, opacity: letterOpacities[index] }}
              >
                {letter.char}
              </Animated.Text>
            ))}
            {'\u00A0'}
          </Text>
        </View>
      </Animated.View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: Colors.background,
    alignItems: 'center',
    justifyContent: 'center',
  },
  logoContainer: {
    paddingHorizontal: 30,
    paddingBottom: 30,
  },
  word: {
    fontSize: 48,
    lineHeight: Platform.OS === 'ios' ? 90 : 80,
    textAlign: 'center',
    fontWeight: '700',
    ...(Platform.OS === 'android' ? { includeFontPadding: true } : {}),
  },
});
