import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { renderPage, renderSections } from "../_shared/html.ts";

const sections = [
  {
    title: "Introduction",
    body: 'Flinty ("we", "our", "us") operates the Flinty mobile application. This Privacy Policy explains how we collect, use, disclose, and safeguard your personal data when you use our Service. We are committed to protecting your privacy in compliance with the EU General Data Protection Regulation (GDPR), the Turkish Personal Data Protection Law No. 6698 (KVKK), the California Consumer Privacy Act (CCPA), and all other applicable data protection laws.',
  },
  {
    title: "Data Controller",
    body: "Flinty is the data controller responsible for your personal data. For KVKK purposes, Flinty is registered with the Turkish Data Controllers Registry (VERBIS). For GDPR purposes, our representative in the EU can be contacted at privacy@flinty.app. For any data protection inquiries, contact us at: privacy@flinty.app.",
  },
  {
    title: "Data We Collect",
    body: "We collect the following categories of personal data:\n\n- Identity Data: Full name, date of birth, gender.\n- Contact Data: Email address.\n- Profile Data: Photos, biography text, location (country and city).\n- Technical Data: Device type, operating system, push notification tokens, IP address, app usage analytics.\n- Communication Data: Messages sent through the in-app chat (stored encrypted).\n- Transaction Data: Subscription purchase history (processed by Apple App Store / Google Play Store via RevenueCat; we do not store payment card details).\n- Location Data: Approximate location (country and city level only, via device GPS during onboarding). We do not track precise real-time GPS coordinates.",
  },
  {
    title: "Purpose and Legal Basis for Processing",
    body: "We process your personal data for the following purposes:\n\n- To create and manage your account (Legal basis: Contract performance).\n- To display your profile to other users for matchmaking (Legal basis: Consent).\n- To enable communication between matched users (Legal basis: Contract performance).\n- To send push notifications about match requests and messages (Legal basis: Consent).\n- To moderate content and enforce community guidelines (Legal basis: Legitimate interest / Legal obligation).\n- To process subscription payments (Legal basis: Contract performance).\n- To comply with legal obligations, including law enforcement requests (Legal basis: Legal obligation).\n- To improve our services through anonymized analytics (Legal basis: Legitimate interest).",
  },
  {
    title: "Your Rights Under GDPR (EU/EEA Users)",
    body: "If you are located in the European Economic Area, you have the following rights under GDPR:\n\n- Right of Access (Art. 15): Request a copy of your personal data.\n- Right to Rectification (Art. 16): Correct inaccurate or incomplete data.\n- Right to Erasure (Art. 17): Request deletion of your data (\"right to be forgotten\"). You can delete your account instantly from Profile > Settings > Delete Account.\n- Right to Restrict Processing (Art. 18): Request limitation of processing in certain circumstances.\n- Right to Data Portability (Art. 20): Receive your data in a structured, machine-readable format.\n- Right to Object (Art. 21): Object to processing based on legitimate interests.\n- Right to Withdraw Consent (Art. 7): Withdraw consent at any time without affecting prior processing.\n- Right to Lodge a Complaint: File a complaint with your local Data Protection Authority.\n\nTo exercise these rights, contact privacy@flinty.app. We will respond within 30 days.",
  },
  {
    title: "Your Rights Under KVKK (Turkish Users)",
    body: "If you are located in Turkey, you have the following rights under KVKK (Law No. 6698):\n\n- Learn whether your personal data is being processed (Art. 11/a).\n- Request information about processing activities (Art. 11/b).\n- Learn the purpose of processing and whether data is used in accordance with its purpose (Art. 11/c).\n- Know the third parties to whom your data is transferred domestically or abroad (Art. 11/d).\n- Request rectification of incomplete or inaccurate data (Art. 11/e).\n- Request erasure or destruction of your data under conditions set out in Art. 7 (Art. 11/f).\n- Request notification of rectification/erasure to third parties to whom data has been transferred (Art. 11/g).\n- Object to any adverse result arising from automated analysis of your data (Art. 11/h).\n- Claim compensation for damages arising from unlawful processing (Art. 11/i).\n\nYour data may be transferred abroad in accordance with Art. 9 of KVKK, with adequate protection measures in place. Cross-border transfers are made to EU/EEA countries deemed adequate by the Turkish Personal Data Protection Board, or with explicit consent.\n\nTo exercise your rights, contact privacy@flinty.app or apply via the VERBIS application system. We will respond within 30 days.",
  },
  {
    title: "Your Rights Under CCPA (California Residents)",
    body: "If you are a California resident, you have the following rights under the CCPA:\n\n- Right to Know: Request disclosure of the categories and specific pieces of personal information we have collected about you.\n- Right to Delete: Request deletion of personal information we have collected from you.\n- Right to Opt-Out: We do not sell your personal information. If this changes, we will provide a \"Do Not Sell My Personal Information\" link.\n- Right to Non-Discrimination: We will not discriminate against you for exercising your CCPA rights.\n\nTo exercise your rights, contact privacy@flinty.app. We will verify your identity before processing your request and respond within 45 days.",
  },
  {
    title: "Data Sharing and International Transfers",
    body: "We may share your data with:\n\n- Other Flinty users: Your profile information (name, age, photos, bio, city) is visible to other users. Chat messages are only visible to matched participants.\n- Service Providers: Supabase (database hosting, EU region), Expo (push notifications), RevenueCat (subscription management), Apple/Google (authentication).\n- Law Enforcement: When required by law or to protect safety.\n\nWe do NOT sell your personal data to third parties.\n\nInternational Transfers: Our primary database is hosted in the EU (Frankfurt, Germany). Data may be transferred to the United States for push notification delivery (Expo) and payment processing (RevenueCat). These transfers are protected by Standard Contractual Clauses (SCCs) as approved by the European Commission, and by adequate protection measures as required by KVKK Art. 9.",
  },
  {
    title: "Data Retention",
    body: "We retain your personal data for as long as your account is active. When you delete your account, all your personal data (profile, photos, messages, match history) is permanently deleted within 30 days. Anonymized analytics data may be retained indefinitely. We may retain certain data longer if required by law (e.g., transaction records for tax purposes).",
  },
  {
    title: "Data Security",
    body: "We implement appropriate technical and organizational measures to protect your data, including:\n\n- Encryption in transit (TLS 1.3) and at rest (AES-256).\n- Row Level Security (RLS) on all database tables.\n- Secure authentication via OAuth 2.0 and OTP.\n- Regular security audits.\n- Access controls limiting employee access to personal data.\n\nWhile we strive to protect your data, no method of transmission over the Internet is 100% secure.",
  },
  {
    title: "Children's Privacy",
    body: "Flinty is strictly for users aged 18 and older. We do not knowingly collect personal data from anyone under 18. If we discover that a user is under 18, we will immediately deactivate their account and delete all associated data. If you believe a minor is using our service, please report them through the in-app reporting system.",
  },
  {
    title: "Contact Us",
    body: "For any privacy-related questions or to exercise your data protection rights:\n\nEmail: privacy@flinty.app\n\nFor KVKK-specific inquiries, you may also apply through the VERBIS system or via registered mail to our registered address.\n\nFor GDPR-specific inquiries, you may also contact your local Data Protection Authority.",
  },
];

serve(() =>
  renderPage({
    title: "Privacy Policy",
    content: renderSections(sections),
    lastUpdated: "November 27, 2026",
    description:
      "Flinty Privacy Policy - How we collect, use, and protect your personal data in compliance with GDPR, KVKK, and CCPA.",
  }),
);
