const BASE = "/functions/v1";

export function textToHtml(text: string): string {
  const blocks = text.split("\n\n");
  let html = "";
  for (const block of blocks) {
    const lines = block.split("\n");
    let textPart = "";
    let listItems: string[] = [];
    for (const line of lines) {
      if (line.startsWith("- ")) {
        if (textPart) {
          html += `<p>${textPart}</p>`;
          textPart = "";
        }
        listItems.push(line.substring(2));
      } else {
        if (listItems.length > 0) {
          html += `<ul>${listItems.map((i) => `<li>${i}</li>`).join("")}</ul>`;
          listItems = [];
        }
        if (line.trim()) {
          textPart += (textPart ? "<br>" : "") + line;
        }
      }
    }
    if (textPart) html += `<p>${textPart}</p>`;
    if (listItems.length > 0) {
      html += `<ul>${listItems.map((i) => `<li>${i}</li>`).join("")}</ul>`;
    }
  }
  html = html.replace(
    /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g,
    '<a href="mailto:$1">$1</a>',
  );
  return html;
}

export function renderSections(
  sections: Array<{ title: string; body: string }>,
): string {
  return sections
    .map(
      (s, i) => `
    <section>
      <h2>${i + 1}. ${s.title}</h2>
      ${textToHtml(s.body)}
    </section>`,
    )
    .join("");
}

export function renderPage(options: {
  title: string;
  content: string;
  lastUpdated?: string;
  description?: string;
}): Response {
  const { title, content, lastUpdated, description } = options;
  const year = new Date().getFullYear();
  const html = `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="${description || title + " - Flinty"}">
  <title>${title} — Flinty</title>
  <style>
    *{margin:0;padding:0;box-sizing:border-box}
    body{font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;color:#1d1d1f;line-height:1.7;background:#fff;-webkit-font-smoothing:antialiased}
    .header{background:linear-gradient(135deg,#6C63FF 0%,#8B5CF6 100%);padding:20px 24px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:10;box-shadow:0 2px 8px rgba(108,99,255,0.15)}
    .header-brand{color:#fff;font-size:22px;font-weight:700;text-decoration:none;letter-spacing:-0.5px}
    .header-nav{display:flex;gap:16px}
    .header-nav a{color:rgba(255,255,255,0.85);text-decoration:none;font-size:14px;font-weight:500;transition:color 0.2s}
    .header-nav a:hover{color:#fff}
    .container{max-width:720px;margin:0 auto;padding:40px 24px 60px}
    .page-title{font-size:32px;font-weight:700;color:#1d1d1f;margin-bottom:8px;letter-spacing:-0.5px}
    .last-updated{color:#86868b;font-size:14px;margin-bottom:32px}
    section{margin-bottom:32px}
    h2{font-size:20px;font-weight:600;color:#1d1d1f;margin-bottom:12px;letter-spacing:-0.3px}
    p{margin:10px 0;color:#333;font-size:15px}
    ul{margin:10px 0 10px 24px}
    li{margin:6px 0;color:#333;font-size:15px}
    a{color:#6C63FF;text-decoration:none}
    a:hover{text-decoration:underline}
    .footer{border-top:1px solid #e5e5ea;margin-top:48px;padding:32px 0;text-align:center}
    .footer-links{display:flex;justify-content:center;flex-wrap:wrap;gap:20px;margin-bottom:16px}
    .footer-links a{color:#6C63FF;text-decoration:none;font-size:14px;font-weight:500}
    .footer-copy{color:#86868b;font-size:13px}
    @media(max-width:600px){.container{padding:24px 16px 40px}.page-title{font-size:26px}.header-nav{display:none}h2{font-size:18px}}
  </style>
</head>
<body>
  <header class="header">
    <a href="${BASE}/website" class="header-brand">Flinty</a>
    <nav class="header-nav">
      <a href="${BASE}/privacy-policy">Privacy</a>
      <a href="${BASE}/terms-of-service">Terms</a>
      <a href="${BASE}/support">Support</a>
    </nav>
  </header>
  <main class="container">
    <h1 class="page-title">${title}</h1>
    ${lastUpdated ? `<p class="last-updated">Last updated: ${lastUpdated}</p>` : ""}
    ${content}
  </main>
  <footer class="footer">
    <div class="footer-links">
      <a href="${BASE}/privacy-policy">Privacy Policy</a>
      <a href="${BASE}/terms-of-service">Terms of Service</a>
      <a href="${BASE}/support">Support</a>
    </div>
    <p class="footer-copy">&copy; ${year} Flinty. All rights reserved.</p>
  </footer>
</body>
</html>`;
  return new Response(html, {
    headers: {
      "Content-Type": "text/html; charset=utf-8",
      "Cache-Control": "public, max-age=86400",
    },
  });
}
