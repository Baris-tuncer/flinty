import React from 'react';
import { View, Text, TouchableOpacity, StyleSheet } from 'react-native';
import { Tabs, useRouter } from 'expo-router';
import { useTranslation } from 'react-i18next';
import { Compass, Heart, MessageCircle, User, Settings, Bell } from 'lucide-react-native';
import { Colors, FontSize, FontWeight, Spacing } from '../../src/constants/theme';
import { usePushNotifications } from '../../src/hooks/usePushNotifications';
import { UnreadProvider, useUnread } from '../../src/contexts/UnreadContext';
import { useNotifications } from '../../src/hooks/useNotifications';

function NotificationBell() {
  const router = useRouter();
  const { unreadCount } = useNotifications();

  return (
    <TouchableOpacity
      onPress={() => router.push('/notifications' as any)}
      hitSlop={8}
      style={styles.bellContainer}
    >
      <Bell size={22} color={Colors.textPrimary} strokeWidth={1.5} />
      {unreadCount > 0 && (
        <View style={styles.badge}>
          <Text style={styles.badgeText}>
            {unreadCount > 99 ? '99+' : unreadCount}
          </Text>
        </View>
      )}
    </TouchableOpacity>
  );
}

function TabLayoutInner() {
  const { t } = useTranslation();
  const { unreadMessages, pendingRequests, pendingLikes } = useUnread();
  usePushNotifications();

  const headerRight = () => <NotificationBell />;

  return (
    <Tabs
      screenOptions={{
        headerShown: true,
        headerStyle: { backgroundColor: Colors.background },
        headerShadowVisible: false,
        headerTitleStyle: {
          fontSize: FontSize.xl,
          fontWeight: FontWeight.bold as any,
          color: Colors.textPrimary,
        },
        headerRight,
        headerRightContainerStyle: { paddingRight: Spacing.lg },
        tabBarActiveTintColor: Colors.accent,
        tabBarInactiveTintColor: Colors.textTertiary,
        tabBarStyle: {
          backgroundColor: Colors.background,
          borderTopColor: Colors.border,
          borderTopWidth: 1,
          height: 85,
          paddingBottom: 28,
          paddingTop: 8,
        },
        tabBarLabelStyle: {
          fontSize: 11,
          fontWeight: '500',
        },
      }}
    >
      <Tabs.Screen
        name="index"
        options={{
          title: t('tabs.discover'),
          tabBarIcon: ({ color, size }) => (
            <Compass size={size} color={color} strokeWidth={1.5} />
          ),
        }}
      />
      <Tabs.Screen
        name="requests"
        options={{
          title: t('tabs.requests'),
          tabBarIcon: ({ color, size }) => (
            <Heart size={size} color={color} strokeWidth={1.5} />
          ),
          tabBarBadge: (pendingRequests + pendingLikes) > 0 ? (pendingRequests + pendingLikes) : undefined,
          tabBarBadgeStyle: { backgroundColor: Colors.accent, color: '#fff', fontSize: 11 },
        }}
      />
      <Tabs.Screen
        name="chats"
        options={{
          title: t('tabs.chats'),
          tabBarIcon: ({ color, size }) => (
            <MessageCircle size={size} color={color} strokeWidth={1.5} />
          ),
          tabBarBadge: unreadMessages > 0 ? unreadMessages : undefined,
          tabBarBadgeStyle: { backgroundColor: Colors.accent, color: '#fff', fontSize: 11 },
        }}
      />
      <Tabs.Screen
        name="profile"
        options={{
          title: t('tabs.profile'),
          tabBarIcon: ({ color, size }) => (
            <User size={size} color={color} strokeWidth={1.5} />
          ),
        }}
      />
      <Tabs.Screen
        name="settings"
        options={{
          title: t('profile.settings'),
          tabBarIcon: ({ color, size }) => (
            <Settings size={size} color={color} strokeWidth={1.5} />
          ),
        }}
      />
    </Tabs>
  );
}

export default function TabLayout() {
  return (
    <UnreadProvider>
      <TabLayoutInner />
    </UnreadProvider>
  );
}

const styles = StyleSheet.create({
  bellContainer: {
    position: 'relative',
  },
  badge: {
    position: 'absolute',
    top: -4,
    right: -6,
    backgroundColor: Colors.accent,
    borderRadius: 9,
    minWidth: 18,
    height: 18,
    alignItems: 'center',
    justifyContent: 'center',
    paddingHorizontal: 4,
  },
  badgeText: {
    color: '#fff',
    fontSize: 10,
    fontWeight: FontWeight.bold,
  },
});
