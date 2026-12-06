import { serve } from "https://deno.land/std@0.177.0/http/server.ts";

const BASE = "/functions/v1";

serve(() => {
  const year = new Date().getFullYear();
  const html = `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="Flinty - Meet genuine people near you. A dating app built on authenticity, respect, and safety.">
  <title>Flinty — Meet Genuine People</title>
  <style>
    *{margin:0;padding:0;box-sizing:border-box}
    body{font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;color:#1d1d1f;line-height:1.7;background:#fff;-webkit-font-smoothing:antialiased}
    .hero{background:linear-gradient(135deg,#6C63FF 0%,#8B5CF6 50%,#A78BFA 100%);padding:80px 24px;text-align:center;color:#fff}
    .hero h1{font-size:48px;font-weight:800;letter-spacing:-1px;margin-bottom:16px}
    .hero p{font-size:20px;opacity:0.9;max-width:560px;margin:0 auto 32px}
    .badges{display:flex;justify-content:center;gap:16px;flex-wrap:wrap}
    .badge{display:inline-flex;align-items:center;gap:8px;background:rgba(255,255,255,0.15);backdrop-filter:blur(10px);border:1px solid rgba(255,255,255,0.25);border-radius:12px;padding:12px 24px;font-size:16px;font-weight:600;color:#fff;text-decoration:none;transition:background 0.2s}
    .badge:hover{background:rgba(255,255,255,0.25)}
    .features{max-width:900px;margin:0 auto;padding:64px 24px}
    .features h2{text-align:center;font-size:32px;font-weight:700;margin-bottom:48px;letter-spacing:-0.5px}
    .grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(250px,1fr));gap:32px}
    .card{padding:28px;border-radius:16px;background:#f9f9fb;border:1px solid #e5e5ea}
    .card-icon{font-size:32px;margin-bottom:12px}
    .card h3{font-size:18px;font-weight:600;margin-bottom:8px}
    .card p{color:#555;font-size:15px;margin:0}
    .legal{max-width:900px;margin:0 auto;padding:48px 24px;text-align:center}
    .legal h2{font-size:24px;font-weight:700;margin-bottom:24px}
    .legal-links{display:flex;justify-content:center;flex-wrap:wrap;gap:16px}
    .legal-link{display:inline-block;padding:12px 24px;border-radius:10px;background:#f0efff;color:#6C63FF;text-decoration:none;font-weight:600;font-size:15px;transition:background 0.2s}
    .legal-link:hover{background:#e0deff}
    .footer{border-top:1px solid #e5e5ea;padding:32px 24px;text-align:center;color:#86868b;font-size:13px}
    .footer a{color:#6C63FF;text-decoration:none;margin:0 12px}
    @media(max-width:600px){.hero{padding:48px 20px}.hero h1{font-size:32px}.hero p{font-size:17px}.features{padding:40px 16px}.features h2{font-size:24px}.grid{gap:20px}}
  </style>
</head>
<body>
  <section class="hero">
    <h1>Flinty</h1>
    <p>Meet genuine people near you. Built on authenticity, respect, and safety.</p>
    <div class="badges">
      <a href="https://apps.apple.com" class="badge">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><path d="M18.71 19.5c-.83 1.24-1.71 2.45-3.05 2.47-1.34.03-1.77-.79-3.29-.79-1.53 0-2 .77-3.27.82-1.31.05-2.3-1.32-3.14-2.53C4.25 17 2.94 12.45 4.7 9.39c.87-1.52 2.43-2.48 4.12-2.51 1.28-.02 2.5.87 3.29.87.78 0 2.26-1.07 3.8-.91.65.03 2.47.26 3.64 1.98-.09.06-2.17 1.28-2.15 3.81.03 3.02 2.65 4.03 2.68 4.04-.03.07-.42 1.44-1.38 2.83M13 3.5c.73-.83 1.94-1.46 2.94-1.5.13 1.17-.34 2.35-1.04 3.19-.69.85-1.83 1.51-2.95 1.42-.15-1.15.41-2.35 1.05-3.11z"/></svg>
        App Store
      </a>
      <a href="https://play.google.com" class="badge">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><path d="M3 20.5v-17c0-.59.34-1.11.84-1.35L13.69 12l-9.85 9.85c-.5-.24-.84-.76-.84-1.35zm13.81-5.38L6.05 21.34l8.49-8.49 2.27 2.27zm.91-.91L19.59 12l-1.87-2.21-2.27 2.27 2.27 2.15zM6.05 2.66l10.76 6.22-2.27 2.27-8.49-8.49z"/></svg>
        Google Play
      </a>
    </div>
  </section>

  <section class="features">
    <h2>Why Flinty?</h2>
    <div class="grid">
      <div class="card">
        <div class="card-icon">&#x1F91D;</div>
        <h3>Real Connections</h3>
        <p>No fake profiles. We verify authenticity so you can focus on meeting real people who share your interests.</p>
      </div>
      <div class="card">
        <div class="card-icon">&#x1F30D;</div>
        <h3>Discover Nearby</h3>
        <p>Find people in your city or explore profiles from around the world. Filter by location, age, and preferences.</p>
      </div>
      <div class="card">
        <div class="card-icon">&#x1F512;</div>
        <h3>Privacy First</h3>
        <p>Your data is encrypted and protected. We comply with GDPR, KVKK, and CCPA. You control your information.</p>
      </div>
      <div class="card">
        <div class="card-icon">&#x1F6E1;&#xFE0F;</div>
        <h3>Safe Community</h3>
        <p>Active moderation, easy reporting, and strict community guidelines keep Flinty a respectful space for everyone.</p>
      </div>
      <div class="card">
        <div class="card-icon">&#x1F4AC;</div>
        <h3>Built-in Translation</h3>
        <p>Chat with people who speak different languages. Our real-time message translation breaks down barriers.</p>
      </div>
      <div class="card">
        <div class="card-icon">&#x2B50;</div>
        <h3>Premium Features</h3>
        <p>Unlimited likes, see who viewed your profile, priority placement, and more with Flinty Premium.</p>
      </div>
    </div>
  </section>

  <section class="legal">
    <h2>Legal &amp; Support</h2>
    <div class="legal-links">
      <a href="${BASE}/privacy-policy" class="legal-link">Privacy Policy</a>
      <a href="${BASE}/terms-of-service" class="legal-link">Terms of Service</a>
      <a href="${BASE}/support" class="legal-link">Support</a>
    </div>
  </section>

  <footer class="footer">
    <p>
      <a href="${BASE}/privacy-policy">Privacy</a>
      <a href="${BASE}/terms-of-service">Terms</a>
      <a href="${BASE}/support">Support</a>
    </p>
    <p style="margin-top:12px">&copy; ${year} Flinty. All rights reserved.</p>
  </footer>
</body>
</html>`;

  return new Response(html, {
    headers: {
      "Content-Type": "text/html; charset=utf-8",
      "Cache-Control": "public, max-age=86400",
    },
  });
});
