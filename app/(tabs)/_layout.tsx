import React from 'react';
import { Tabs } from 'expo-router';
import { useTranslation } from 'react-i18next';
import { Compass, Heart, MessageCircle, User, Settings } from 'lucide-react-native';
import { Colors } from '../../src/constants/theme';
import { usePushNotifications } from '../../src/hooks/usePushNotifications';
import { UnreadProvider, useUnread } from '../../src/contexts/UnreadContext';

function TabLayoutInner() {
  const { t } = useTranslation();
  const { unreadMessages, pendingRequests, pendingLikes } = useUnread();
  usePushNotifications();

  return (
    <Tabs
      screenOptions={{
        headerShown: false,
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
