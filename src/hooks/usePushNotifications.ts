import { useEffect, useRef, useState } from 'react';
import { Platform } from 'react-native';
import * as Notifications from 'expo-notifications';
import * as Device from 'expo-device';
import Constants from 'expo-constants';
import { useRouter } from 'expo-router';
import { supabase } from '../lib/supabase';
import { useAuth } from '../contexts/AuthContext';

Notifications.setNotificationHandler({
  handleNotification: async () => ({
    shouldShowAlert: true,
    shouldPlaySound: true,
    shouldSetBadge: true,
    shouldShowBanner: true,
    shouldShowList: true,
  }),
});

export function usePushNotifications() {
  const { user } = useAuth();
  const router = useRouter();
  const [expoPushToken, setExpoPushToken] = useState<string | null>(null);
  const notificationListener = useRef<Notifications.EventSubscription | null>(null);
  const responseListener = useRef<Notifications.EventSubscription | null>(null);

  useEffect(() => {
    registerForPushNotifications().then((token) => {
      if (token) {
        setExpoPushToken(token);
        saveTokenToProfile(token);
      }
    });

    notificationListener.current = Notifications.addNotificationReceivedListener(
      (_notification) => {
        // Handle foreground notification - shown automatically via handler
      }
    );

    responseListener.current = Notifications.addNotificationResponseReceivedListener(
      (response) => {
        const data = response.notification.request.content.data;
        if (data?.screen === 'discover') {
          router.push('/(tabs)' as any);
        } else if (data?.screen === 'requests') {
          router.push('/(tabs)/requests' as any);
        } else if (data?.screen === 'chats') {
          router.push('/(tabs)/chats' as any);
        } else if (data?.screen === 'chat' && data?.conversationId) {
          router.push({
            pathname: '/chat/[id]',
            params: { id: data.conversationId as string },
          });
        }
      }
    );

    return () => {
      if (notificationListener.current) {
        notificationListener.current.remove();
      }
      if (responseListener.current) {
        responseListener.current.remove();
      }
    };
  }, [user?.id]);

  const saveTokenToProfile = async (token: string) => {
    if (!user?.id) return;
    await supabase
      .from('profiles')
      .update({ expo_push_token: token })
      .eq('id', user.id);
  };

  return { expoPushToken };
}

// Helper to send push notification via edge function
export async function sendPushNotification(
  type: 'match_request' | 'match_accepted' | 'new_message' | 'new_like',
  record: Record<string, unknown>
) {
  try {
    await supabase.functions.invoke('send-push-notification', {
      body: { type, record },
    });
  } catch {
    // Push notification failure should not block the main action
  }
}

async function registerForPushNotifications(): Promise<string | null> {
  if (!Device.isDevice) {
    return null;
  }

  const { status: existingStatus } = await Notifications.getPermissionsAsync();
  let finalStatus = existingStatus;

  if (existingStatus !== 'granted') {
    const { status } = await Notifications.requestPermissionsAsync();
    finalStatus = status;
  }

  if (finalStatus !== 'granted') {
    return null;
  }

  if (Platform.OS === 'android') {
    await Notifications.setNotificationChannelAsync('default', {
      name: 'default',
      importance: Notifications.AndroidImportance.MAX,
      vibrationPattern: [0, 250, 250, 250],
    });
  }

  try {
    const projectId =
      Constants.expoConfig?.extra?.eas?.projectId ??
      process.env.EXPO_PUBLIC_PROJECT_ID;

    if (!projectId || projectId === 'your-eas-project-id') {
      // No valid EAS project ID configured yet - skip token registration
      return null;
    }

    const tokenData = await Notifications.getExpoPushTokenAsync({ projectId });
    return tokenData.data;
  } catch {
    // Push token registration fails in Expo Go - expected behavior
    return null;
  }
}
