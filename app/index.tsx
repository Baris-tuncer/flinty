import { useEffect } from 'react';
import { View } from 'react-native';
import { useRouter } from 'expo-router';
import { Colors } from '../src/constants/theme';

export default function Index() {
  const router = useRouter();

  useEffect(() => {
    router.replace('/welcome');
  }, []);

  return <View style={{ flex: 1, backgroundColor: Colors.background }} />;
}
