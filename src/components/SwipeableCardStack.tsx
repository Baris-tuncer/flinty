import React, { useCallback } from 'react';
import { View, Text, Image, StyleSheet, Dimensions } from 'react-native';
import { Gesture, GestureDetector } from 'react-native-gesture-handler';
import Animated, {
  useSharedValue,
  useAnimatedStyle,
  withSpring,
  withTiming,
  runOnJS,
  interpolate,
  Extrapolation,
} from 'react-native-reanimated';
import { LinearGradient } from 'expo-linear-gradient';
import { MapPin, Heart, X } from 'lucide-react-native';
import { useTranslation } from 'react-i18next';
import { Colors, FontSize, FontWeight, BorderRadius, Spacing, Shadow } from '../constants/theme';
import { Profile } from '../types/database';
import { calculateAge } from '../utils/age';
import { getTranslatedBio } from '../utils/profile';

const { width: SCREEN_WIDTH, height: SCREEN_HEIGHT } = Dimensions.get('window');
const CARD_WIDTH = SCREEN_WIDTH - Spacing.lg * 2;
const CARD_HEIGHT = SCREEN_HEIGHT * 0.62;
const SWIPE_THRESHOLD = SCREEN_WIDTH * 0.3;
const SWIPE_VELOCITY = 500;

interface SwipeableCardStackProps {
  profiles: Profile[];
  onSwipeRight: (profile: Profile) => void;
  onSwipeLeft: (profile: Profile) => void;
  onTap: (profile: Profile) => void;
}

function SwipeCard({
  profile,
  isTop,
  onSwipeRight,
  onSwipeLeft,
  onTap,
}: {
  profile: Profile;
  isTop: boolean;
  onSwipeRight: (profile: Profile) => void;
  onSwipeLeft: (profile: Profile) => void;
  onTap: (profile: Profile) => void;
}) {
  const { i18n } = useTranslation();
  const translateX = useSharedValue(0);
  const translateY = useSharedValue(0);
  const age = calculateAge(profile.date_of_birth);
  const photo = profile.photo_urls[0];
  const bio = getTranslatedBio(profile, i18n.language);

  const handleSwipeRight = useCallback(() => {
    onSwipeRight(profile);
  }, [profile, onSwipeRight]);

  const handleSwipeLeft = useCallback(() => {
    onSwipeLeft(profile);
  }, [profile, onSwipeLeft]);

  const handleTap = useCallback(() => {
    onTap(profile);
  }, [profile, onTap]);

  const panGesture = Gesture.Pan()
    .enabled(isTop)
    .onUpdate((event) => {
      translateX.value = event.translationX;
      translateY.value = event.translationY * 0.4;
    })
    .onEnd((event) => {
      const swipedRight =
        translateX.value > SWIPE_THRESHOLD || event.velocityX > SWIPE_VELOCITY;
      const swipedLeft =
        translateX.value < -SWIPE_THRESHOLD || event.velocityX < -SWIPE_VELOCITY;

      if (swipedRight) {
        translateX.value = withTiming(SCREEN_WIDTH * 1.5, { duration: 300 }, () => {
          runOnJS(handleSwipeRight)();
        });
        translateY.value = withTiming(translateY.value + 50, { duration: 300 });
      } else if (swipedLeft) {
        translateX.value = withTiming(-SCREEN_WIDTH * 1.5, { duration: 300 }, () => {
          runOnJS(handleSwipeLeft)();
        });
        translateY.value = withTiming(translateY.value + 50, { duration: 300 });
      } else {
        translateX.value = withSpring(0, { damping: 15 });
        translateY.value = withSpring(0, { damping: 15 });
      }
    });

  const tapGesture = Gesture.Tap()
    .enabled(isTop)
    .onEnd(() => {
      runOnJS(handleTap)();
    });

  const composedGesture = Gesture.Race(panGesture, tapGesture);

  const cardStyle = useAnimatedStyle(() => {
    const rotation = interpolate(
      translateX.value,
      [-SCREEN_WIDTH, 0, SCREEN_WIDTH],
      [-15, 0, 15],
      Extrapolation.CLAMP
    );

    return {
      transform: [
        { translateX: translateX.value },
        { translateY: translateY.value },
        { rotate: `${rotation}deg` },
      ],
    };
  });

  const likeOpacity = useAnimatedStyle(() => ({
    opacity: interpolate(
      translateX.value,
      [0, SWIPE_THRESHOLD],
      [0, 1],
      Extrapolation.CLAMP
    ),
  }));

  const nopeOpacity = useAnimatedStyle(() => ({
    opacity: interpolate(
      translateX.value,
      [-SWIPE_THRESHOLD, 0],
      [1, 0],
      Extrapolation.CLAMP
    ),
  }));

  return (
    <GestureDetector gesture={composedGesture}>
      <Animated.View style={[styles.card, isTop && cardStyle]}>
        {photo ? (
          <Image source={{ uri: photo }} style={styles.cardImage} resizeMode="cover" />
        ) : (
          <View style={[styles.cardImage, { backgroundColor: Colors.surface }]} />
        )}

        {/* Like stamp */}
        <Animated.View style={[styles.stamp, styles.stampLike, isTop && likeOpacity]}>
          <Heart size={28} color="#4CD964" strokeWidth={2.5} fill="#4CD964" />
          <Text style={[styles.stampText, { color: '#4CD964' }]}>LIKE</Text>
        </Animated.View>

        {/* Nope stamp */}
        <Animated.View style={[styles.stamp, styles.stampNope, isTop && nopeOpacity]}>
          <X size={28} color="#FF3B30" strokeWidth={2.5} />
          <Text style={[styles.stampText, { color: '#FF3B30' }]}>NOPE</Text>
        </Animated.View>

        {/* Gradient */}
        <LinearGradient
          colors={['transparent', 'rgba(0,0,0,0.75)']}
          style={styles.gradient}
          pointerEvents="none"
        />

        {/* Info */}
        <View style={styles.infoOverlay} pointerEvents="none">
          <Text style={styles.name}>
            {profile.full_name}, {age}
          </Text>
          <View style={styles.locationRow}>
            <MapPin size={14} color="rgba(255,255,255,0.85)" strokeWidth={1.5} />
            <Text style={styles.location}>{profile.city_name}</Text>
          </View>
          {bio ? (
            <Text style={styles.bio} numberOfLines={2}>{bio}</Text>
          ) : null}
        </View>
      </Animated.View>
    </GestureDetector>
  );
}

export function SwipeableCardStack({
  profiles,
  onSwipeRight,
  onSwipeLeft,
  onTap,
}: SwipeableCardStackProps) {
  // Show top 3 cards max
  const visibleCards = profiles.slice(0, 3);

  return (
    <View style={styles.stackContainer}>
      {visibleCards.map((profile, index) => {
        const isTop = index === 0;
        return (
          <View
            key={profile.id}
            style={[
              styles.cardWrapper,
              {
                zIndex: visibleCards.length - index,
                transform: [
                  { scale: 1 - index * 0.04 },
                  { translateY: index * 10 },
                ],
              },
            ]}
            pointerEvents={isTop ? 'auto' : 'none'}
          >
            <SwipeCard
              profile={profile}
              isTop={isTop}
              onSwipeRight={onSwipeRight}
              onSwipeLeft={onSwipeLeft}
              onTap={onTap}
            />
          </View>
        );
      })}
    </View>
  );
}

const styles = StyleSheet.create({
  stackContainer: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  cardWrapper: {
    position: 'absolute',
  },
  card: {
    width: CARD_WIDTH,
    height: CARD_HEIGHT,
    borderRadius: BorderRadius.xl,
    overflow: 'hidden',
    backgroundColor: Colors.surface,
    ...Shadow.md,
  },
  cardImage: {
    width: '100%',
    height: '100%',
  },
  stamp: {
    position: 'absolute',
    top: 40,
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
    paddingHorizontal: 16,
    paddingVertical: 10,
    borderWidth: 3,
    borderRadius: BorderRadius.md,
    backgroundColor: 'rgba(0,0,0,0.15)',
  },
  stampLike: {
    left: 20,
    borderColor: '#4CD964',
  },
  stampNope: {
    right: 20,
    borderColor: '#FF3B30',
  },
  stampText: {
    fontSize: 24,
    fontWeight: '800',
    letterSpacing: 2,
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
});
