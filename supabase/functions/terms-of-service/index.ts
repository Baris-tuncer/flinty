import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { renderPage, renderSections } from "../_shared/html.ts";

const sections = [
  {
    title: "Acceptance of Terms",
    body: "By creating an account or using the Flinty application, you agree to be bound by these Terms of Service. If you do not agree to these terms, do not use the application. We reserve the right to modify these terms at any time. Continued use after changes constitutes acceptance.",
  },
  {
    title: "Eligibility",
    body: "You must be at least 18 years old to use Flinty. By creating an account, you represent and warrant that you are at least 18 years of age and have the legal capacity to enter into these terms. We reserve the right to request proof of age and to terminate accounts that violate this requirement.",
  },
  {
    title: "Your Account",
    body: "You are responsible for maintaining the confidentiality of your account credentials. You agree to provide accurate, current, and complete information during registration and to update such information to keep it accurate. You may not create more than one account. You may not use another person's account without permission. You are responsible for all activity that occurs under your account.",
  },
  {
    title: "User Conduct",
    body: "You agree not to:\n\n- Use the service for any commercial, escort, or solicitation purposes.\n- Post content that is illegal, harmful, threatening, abusive, harassing, defamatory, vulgar, obscene, or otherwise objectionable.\n- Share phone numbers, social media handles, or external URLs in your public profile bio.\n- Impersonate any person or entity.\n- Upload photos that contain nudity, sexually explicit content, violence, or images of minors.\n- Harass, stalk, or intimidate other users.\n- Use automated systems, bots, or scripts to access the service.\n- Attempt to circumvent any security measures.\n- Violate any applicable local, national, or international law.\n\nViolation of these rules may result in immediate account termination without notice.",
  },
  {
    title: "User Content",
    body: "You retain ownership of content you submit to Flinty (photos, bio, messages). By submitting content, you grant Flinty a non-exclusive, worldwide, royalty-free license to use, display, and distribute your content solely for the purpose of operating the service. This license terminates when you delete your content or account. We reserve the right to remove any content that violates these terms without notice. We are not responsible for content posted by other users.",
  },
  {
    title: "Subscriptions and Payments",
    body: "Flinty offers optional premium subscriptions. Subscriptions are billed through the Apple App Store or Google Play Store. Prices may vary by region. Subscriptions automatically renew unless cancelled at least 24 hours before the end of the current period. Refunds are handled according to Apple's and Google's refund policies. We reserve the right to change subscription prices with reasonable notice.",
  },
  {
    title: "Termination",
    body: "You may terminate your account at any time through Profile > Settings > Delete Account. This will permanently delete all your data. We may suspend or terminate your account at any time, without prior notice, for conduct that we determine violates these terms or is harmful to other users, us, or third parties, or for any other reason at our sole discretion. Upon termination, your right to use the service ceases immediately.",
  },
  {
    title: "Disclaimer of Warranties",
    body: 'Flinty is provided "as is" and "as available" without warranties of any kind, express or implied. We do not warrant that the service will be uninterrupted, secure, or error-free. We do not conduct background checks on users and make no representations about the character, integrity, or behavior of any user. You are solely responsible for your interactions with other users. Exercise caution and common sense when meeting people through the application.',
  },
  {
    title: "Limitation of Liability",
    body: "To the maximum extent permitted by law, Flinty shall not be liable for any indirect, incidental, special, consequential, or punitive damages arising from your use of the service, including but not limited to damages for loss of profits, data, or other intangible losses. Our total liability shall not exceed the amount you paid to us in the 12 months preceding the claim. This limitation applies regardless of the legal theory on which the claim is based.",
  },
  {
    title: "Governing Law",
    body: "For users in Turkey: These terms are governed by the laws of the Republic of Turkey. Disputes shall be resolved by the courts and consumer arbitration boards of Istanbul.\n\nFor users in the EU/EEA: These terms are governed by the laws of your country of residence. You may bring claims in the courts of your country of residence.\n\nFor users in the United States: These terms are governed by the laws of the State of Delaware, without regard to conflict of law principles.\n\nNothing in these terms affects your statutory consumer rights under applicable law.",
  },
  {
    title: "Contact",
    body: "For questions about these Terms of Service, contact us at: legal@flinty.app",
  },
];

serve(() =>
  renderPage({
    title: "Terms of Service",
    content: renderSections(sections),
    lastUpdated: "November 27, 2026",
    description:
      "Flinty Terms of Service - Rules and conditions for using the Flinty dating application.",
  }),
);
