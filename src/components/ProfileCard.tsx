import React, { useState, useRef } from 'react';
import {
  TouchableOpacity,
  View,
  Text,
  Image,
  StyleSheet,
  Dimensions,
  FlatList,
  NativeSyntheticEvent,
  NativeScrollEvent,
  Animated,
} from 'react-native';
import { LinearGradient } from 'expo-linear-gradient';
import { MapPin, Heart } from 'lucide-react-native';
import { useTranslation } from 'react-i18next';
import { Colors, FontSize, FontWeight, BorderRadius, Spacing, Shadow } from '../constants/theme';
import { Profile } from '../types/database';
import { calculateAge } from '../utils/age';
import { getTranslatedBio } from '../utils/profile';

const SCREEN_WIDTH = Dimensions.get('window').width;
const CARD_PADDING = Spacing.lg * 2;
const CARD_WIDTH = SCREEN_WIDTH - CARD_PADDING;
const CARD_HEIGHT = CARD_WIDTH * 1.3;

interface ProfileCardProps {
  profile: Profile;
  onPress: () => void;
  onLike?: () => void;
  isLiked?: boolean;
}

export function ProfileCard({ profile, onPress, onLike, isLiked }: ProfileCardProps) {
  const { i18n } = useTranslation();
  const age = calculateAge(profile.date_of_birth);
  const bio = getTranslatedBio(profile, i18n.language);
  const photos = profile.photo_urls.length > 0 ? profile.photo_urls : [];
  const [activeIndex, setActiveIndex] = useState(0);
  const heartScale = useRef(new Animated.Value(1)).current;

  const handleScroll = (e: NativeSyntheticEvent<NativeScrollEvent>) => {
    const offset = e.nativeEvent.contentOffset.x;
    const index = Math.round(offset / CARD_WIDTH);
    setActiveIndex(index);
  };

  const handleLike = () => {
    if (isLiked) return;
    Animated.sequence([
      Animated.spring(heartScale, {
        toValue: 1.4,
        useNativeDriver: true,
        damping: 8,
        stiffness: 200,
      }),
      Animated.spring(heartScale, {
        toValue: 1,
        useNativeDriver: true,
        damping: 10,
        stiffness: 150,
      }),
    ]).start();
    onLike?.();
  };

  return (
    <TouchableOpacity
      onPress={onPress}
      activeOpacity={0.95}
      style={styles.container}
    >
      {photos.length > 0 ? (
        <FlatList
          data={photos}
          horizontal
          pagingEnabled
          showsHorizontalScrollIndicator={false}
          onScroll={handleScroll}
          scrollEventThrottle={16}
          keyExtractor={(_, i) => i.toString()}
          renderItem={({ item }) => (
            <Image
              source={{ uri: item }}
              style={styles.image}
              resizeMode="cover"
            />
          )}
        />
      ) : (
        <View style={[styles.image, styles.placeholder]} />
      )}

      {/* Photo indicators */}
      {photos.length > 1 && (
        <View style={styles.indicators}>
          {photos.map((_, i) => (
            <View
              key={i}
              style={[
                styles.indicator,
                i === activeIndex && styles.indicatorActive,
              ]}
            />
          ))}
        </View>
      )}

      {/* Gradient overlay at bottom */}
      <LinearGradient
        colors={['transparent', 'rgba(0,0,0,0.7)']}
        style={styles.gradient}
        pointerEvents="none"
      />

      {/* Info overlay */}
      <View style={styles.infoOverlay} pointerEvents="none">
        <Text style={styles.name}>
          {profile.full_name}, {age}
        </Text>
        <View style={styles.locationRow}>
          <MapPin size={14} color="rgba(255,255,255,0.85)" strokeWidth={1.5} />
          <Text style={styles.location}>{profile.current_city_name}</Text>
        </View>
        {bio ? (
          <Text style={styles.bio} numberOfLines={2}>
            {bio}
          </Text>
        ) : null}
      </View>

      {/* Heart / Like button */}
      {onLike && (
        <Animated.View style={[styles.heartButton, { transform: [{ scale: heartScale }] }]}>
          <TouchableOpacity
            onPress={handleLike}
            activeOpacity={0.7}
            hitSlop={{ top: 8, bottom: 8, left: 8, right: 8 }}
          >
            <Heart
              size={24}
              color={isLiked ? '#fff' : '#fff'}
              fill={isLiked ? Colors.accent : 'transparent'}
              strokeWidth={isLiked ? 0 : 2}
            />
          </TouchableOpacity>
        </Animated.View>
      )}
    </TouchableOpacity>
  );
}

const styles = StyleSheet.create({
  container: {
    width: CARD_WIDTH,
    height: CARD_HEIGHT,
    borderRadius: BorderRadius.xl,
    overflow: 'hidden',
    marginBottom: Spacing.lg,
    backgroundColor: Colors.surface,
    ...Shadow.md,
  },
  image: {
    width: CARD_WIDTH,
    height: CARD_HEIGHT,
    backgroundColor: Colors.surface,
  },
  placeholder: {
    backgroundColor: Colors.surface,
  },
  indicators: {
    position: 'absolute',
    top: Spacing.md,
    left: 0,
    right: 0,
    flexDirection: 'row',
    justifyContent: 'center',
    gap: 6,
  },
  indicator: {
    width: 8,
    height: 8,
    borderRadius: 4,
    backgroundColor: 'rgba(255,255,255,0.4)',
  },
  indicatorActive: {
    backgroundColor: '#FFFFFF',
    width: 10,
    height: 10,
    borderRadius: 5,
  },
  gradient: {
    position: 'absolute',
    left: 0,
    right: 0,
    bottom: 0,
    height: CARD_HEIGHT * 0.4,
  },
  infoOverlay: {
    position: 'absolute',
    left: 0,
    right: 0,
    bottom: 0,
    padding: Spacing.xl,
  },
  name: {
    fontSize: FontSize.xxl,
    fontWeight: FontWeight.bold,
    color: '#FFFFFF',
    marginBottom: Spacing.xs,
    textShadowColor: 'rgba(0,0,0,0.3)',
    textShadowOffset: { width: 0, height: 1 },
    textShadowRadius: 3,
  },
  locationRow: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: Spacing.xs,
    marginBottom: Spacing.sm,
  },
  location: {
    fontSize: FontSize.md,
    color: 'rgba(255,255,255,0.85)',
  },
  bio: {
    fontSize: FontSize.sm,
    color: 'rgba(255,255,255,0.75)',
    lineHeight: 18,
  },
  heartButton: {
    position: 'absolute',
    bottom: Spacing.xl,
    right: Spacing.xl,
    width: 48,
    height: 48,
    borderRadius: 24,
    backgroundColor: 'rgba(255,255,255,0.2)',
    alignItems: 'center',
    justifyContent: 'center',
    borderWidth: 1,
    borderColor: 'rgba(255,255,255,0.3)',
  },
});
