import { Profile } from '../types/database';

export function getTranslatedBio(profile: Profile, lang: string): string {
  if (profile.bio_translations && profile.bio_translations[lang]) {
    return profile.bio_translations[lang];
  }
  return profile.bio || '';
}
