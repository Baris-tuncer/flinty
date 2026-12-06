export interface Profile {
  id: string;
  email: string | null;
  full_name: string;
  date_of_birth: string;
  gender: string;
  orientation: string | null;
  bio: string;
  bio_translations: Record<string, string> | null;
  photo_urls: string[];
  country_code: string;
  city_id: string;
  city_name: string;
  current_country_code: string;
  current_city_id: string;
  current_city_name: string;
  search_country_code: string | null;
  search_city_id: string | null;
  search_city_name: string | null;
  interface_language: string;
  is_premium: boolean;
  premium_expires_at: string | null;
  expo_push_token: string | null;
  is_active: boolean;
  is_onboarded: boolean;
  eula_accepted_at: string | null;
  privacy_consent_at: string | null;
  age_verified: boolean;
  is_admin: boolean;
  referral_code: string | null;
  filter_genders: string[];
  filter_min_age: number;
  filter_max_age: number;
  filter_orientations: string[];
  daily_requests_sent: number;
  daily_requests_reset_at: string;
  daily_likes_sent: number;
  daily_likes_reset_at: string;
  last_active: string;
  created_at: string;
  updated_at: string;
}

export interface MatchRequest {
  id: string;
  sender_id: string;
  receiver_id: string;
  status: 'pending' | 'accepted' | 'declined' | 'expired';
  is_premium_request: boolean;
  created_at: string;
  updated_at: string;
  sender?: Profile;
  receiver?: Profile;
}

export interface Like {
  id: string;
  liker_id: string;
  liked_id: string;
  created_at: string;
  liker?: Profile;
}

export interface Conversation {
  id: string;
  participant_1: string;
  participant_2: string;
  match_request_id: string;
  last_message_at: string | null;
  created_at: string;
  other_participant?: Profile;
  last_message?: Message;
}

export interface Message {
  id: string;
  conversation_id: string;
  sender_id: string;
  content: string;
  translations: Record<string, string>;
  is_read: boolean;
  created_at: string;
}

export interface UserBlockReport {
  id: string;
  reporter_id: string;
  reported_id: string;
  action_type: 'block' | 'report';
  reason: string | null;
  details: string | null;
  created_at: string;
}

export interface Referral {
  id: string;
  referrer_id: string;
  referee_id: string;
  status: 'pending' | 'completed' | 'expired';
  referrer_rewarded: boolean;
  referee_rewarded: boolean;
  created_at: string;
  completed_at: string | null;
}

export interface ProfileView {
  id: string;
  viewer_id: string;
  viewed_id: string;
  viewed_date: string;
  view_count: number;
  created_at: string;
  updated_at: string;
  viewer?: Profile;
}

export type ProblemCategory = 'bug' | 'account_issue' | 'feature_request' | 'other';
export type ProblemStatus = 'open' | 'in_progress' | 'resolved' | 'closed';

export interface ProblemReport {
  id: string;
  reporter_id: string;
  category: ProblemCategory;
  title: string;
  description: string;
  status: ProblemStatus;
  admin_notes: string | null;
  created_at: string;
  updated_at: string;
}

export type ReportReason =
  | 'inappropriate_content'
  | 'fake_profile'
  | 'harassment'
  | 'spam'
  | 'commercial_solicitation'
  | 'underage'
  | 'other';
