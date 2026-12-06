import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { renderPage } from "../_shared/html.ts";

const content = `
<section>
  <p style="font-size:17px;color:#555;margin-bottom:32px">
    Need help or have a question? We're here for you. Choose the best way to reach us below.
  </p>
</section>

<section>
  <h2>Contact Us</h2>
  <div style="background:#f9f9fb;border:1px solid #e5e5ea;border-radius:12px;padding:24px;margin:16px 0">
    <p><strong>General Support:</strong> <a href="mailto:support@flinty.app">support@flinty.app</a></p>
    <p><strong>Privacy &amp; Data Requests:</strong> <a href="mailto:privacy@flinty.app">privacy@flinty.app</a></p>
    <p><strong>Safety Concerns:</strong> <a href="mailto:safety@flinty.app">safety@flinty.app</a></p>
    <p><strong>Legal Inquiries:</strong> <a href="mailto:legal@flinty.app">legal@flinty.app</a></p>
  </div>
</section>

<section>
  <h2>Report a Problem</h2>
  <p>If you encounter a bug, technical issue, or any problem while using Flinty, you can report it directly from within the app:</p>
  <ol style="margin:12px 0 12px 24px">
    <li style="margin:8px 0">Open the Flinty app</li>
    <li style="margin:8px 0">Go to <strong>Profile &gt; Settings</strong></li>
    <li style="margin:8px 0">Tap <strong>"Report a Problem"</strong></li>
    <li style="margin:8px 0">Select a category, describe the issue, and submit</li>
  </ol>
  <p>Our team reviews all reports and will get back to you if needed.</p>
</section>

<section>
  <h2>Report a User</h2>
  <p>If someone is making you feel unsafe or violating our community guidelines, you can report them directly from their profile or from within a chat conversation. All reports are confidential — the reported user will not know who reported them.</p>
</section>

<section>
  <h2>Account &amp; Data</h2>
  <p>You have full control over your data:</p>
  <ul>
    <li><strong>Delete your account:</strong> Profile &gt; Settings &gt; Delete Account. This permanently removes all your data within 30 days.</li>
    <li><strong>Data access request:</strong> Email <a href="mailto:privacy@flinty.app">privacy@flinty.app</a> to request a copy of your personal data.</li>
    <li><strong>Data correction:</strong> Update your profile information directly in the app, or email us for assistance.</li>
  </ul>
</section>

<section>
  <h2>Emergency Resources</h2>
  <p>If you are in immediate danger, please contact your local emergency services:</p>
  <div style="background:#fff5f5;border:1px solid #fecaca;border-radius:12px;padding:24px;margin:16px 0">
    <p><strong>Turkey &amp; EU:</strong> 112</p>
    <p><strong>United States:</strong> 911</p>
    <p><strong>United Kingdom:</strong> 999</p>
  </div>
  <p style="margin-top:16px"><strong>Support hotlines:</strong></p>
  <ul>
    <li>National Domestic Violence Hotline (US): 1-800-799-7233</li>
    <li>RAINN Sexual Assault Hotline (US): 1-800-656-4673</li>
    <li>ALO 183 Social Support Line (Turkey)</li>
    <li>Women's Aid (UK): 0808 2000 247</li>
  </ul>
</section>

<section>
  <h2>Frequently Asked Questions</h2>
  <div style="margin:16px 0">
    <p><strong>How do I change my password?</strong></p>
    <p style="color:#555">Go to Profile &gt; Settings &gt; Change Password. You will receive a verification code via email to confirm the change.</p>
  </div>
  <div style="margin:16px 0">
    <p><strong>How do I cancel my subscription?</strong></p>
    <p style="color:#555">Subscriptions are managed through the Apple App Store or Google Play Store. Open your device's subscription settings to cancel or modify your plan.</p>
  </div>
  <div style="margin:16px 0">
    <p><strong>How do I delete my account?</strong></p>
    <p style="color:#555">Go to Profile &gt; Settings &gt; Delete Account. This action is permanent and cannot be undone. All your data, photos, matches, and messages will be deleted.</p>
  </div>
  <div style="margin:16px 0">
    <p><strong>Is my data safe?</strong></p>
    <p style="color:#555">Yes. We use encryption in transit and at rest, row-level security on all database tables, and comply with GDPR, KVKK, and CCPA regulations. Read our <a href="/functions/v1/privacy-policy">Privacy Policy</a> for full details.</p>
  </div>
</section>
`;

serve(() =>
  renderPage({
    title: "Support",
    content,
    description:
      "Flinty Support - Get help, report problems, and find answers to frequently asked questions.",
  }),
);
