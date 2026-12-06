import { useEffect, useRef } from 'react';
import { StatusBar, Platform } from 'react-native';
import { Stack, useRouter, useSegments } from 'expo-router';
import * as SplashScreen from 'expo-splash-screen';
import { GestureHandlerRootView } from 'react-native-gesture-handler';
import { AuthProvider, useAuth } from '../src/contexts/AuthContext';
import { Colors } from '../src/constants/theme';
import '../src/i18n';

export { ErrorBoundary } from 'expo-router';

SplashScreen.preventAutoHideAsync();

function RootLayoutNav() {
  const { session, profile, loading } = useAuth();
  const segments = useSegments();
  const router = useRouter();
  const hasNavigated = useRef(false);

  useEffect(() => {
    if (loading) return;

    SplashScreen.hideAsync();

    // Let welcome screen play its animation before redirecting
    const inWelcome = segments[0] === 'welcome' || segments[0] === undefined;
    if (inWelcome) return;

    const inAuthGroup = segments[0] === 'auth';
    const inOnboarding = segments[0] === 'onboarding';

    if (!session) {
      if (!inAuthGroup) {
        router.replace('/auth/login');
      }
    } else if (!profile?.is_onboarded) {
      if (!inOnboarding) {
        router.replace('/onboarding');
      }
    } else {
      if (inAuthGroup || inOnboarding) {
        router.replace('/(tabs)');
      }
    }
  }, [session, profile, loading, segments]);

  return (
    <>
      <StatusBar barStyle="dark-content" {...(Platform.OS === 'android' ? { backgroundColor: Colors.background } : {})} />
      <Stack
        screenOptions={{
          headerShown: false,
          contentStyle: { backgroundColor: Colors.background },
          animation: 'fade',
        }}
      >
        <Stack.Screen name="index" />
        <Stack.Screen name="welcome" options={{ animation: 'none' }} />
        <Stack.Screen name="(tabs)" />
        <Stack.Screen name="auth/login" options={{ animation: 'none' }} />
        <Stack.Screen name="onboarding/index" options={{ animation: 'none' }} />
        <Stack.Screen
          name="chat/[id]"
          options={{
            animation: 'slide_from_right',
          }}
        />
        <Stack.Screen
          name="legal/privacy-policy"
          options={{
            animation: 'slide_from_right',
          }}
        />
        <Stack.Screen
          name="legal/terms"
          options={{
            animation: 'slide_from_right',
          }}
        />
        <Stack.Screen
          name="notifications"
          options={{
            animation: 'slide_from_right',
          }}
        />
        <Stack.Screen
          name="admin/index"
          options={{
            animation: 'slide_from_right',
          }}
        />
        <Stack.Screen
          name="admin/messages"
          options={{
            animation: 'slide_from_right',
          }}
        />
      </Stack>
    </>
  );
}

export default function RootLayout() {
  return (
    <GestureHandlerRootView style={{ flex: 1 }}>
      <AuthProvider>
        <RootLayoutNav />
      </AuthProvider>
    </GestureHandlerRootView>
  );
}
