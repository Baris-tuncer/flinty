# Flinty — Yapilacaklar

## Store Ayarlari (Manuel — Kod Degil)

### App Store Connect
- [ ] App Information > Content Descriptions > "Dating and Relationships" → Yes
- [ ] Age rating sorularini doldur (otomatik 17+ rating verilecek)
- [ ] Apple'in yeni "Dating and Relationships" beyannamesi (12 Ocak 2027 deadline)

### Google Play Console
- [ ] App content > Target audience and content > 18+ sec
- [ ] Content rating > IARC anketini doldur (Mature rating)
- [ ] Store settings > "Restrict Minor Access" toggle'ini ac

## Cloudflare Turnstile CAPTCHA (Manuel Ayarlar)

### Cloudflare Dashboard
- [ ] https://dash.cloudflare.com > Turnstile > Add Widget
- [ ] Widget type: Managed, Domains: flinty.app (veya kullanilan domain)
- [ ] Site Key'i `.env` dosyasindaki `EXPO_PUBLIC_TURNSTILE_SITE_KEY`'e koy (simdi test key var: `1x00000000000000000000AA`)

### Supabase Dashboard (KOD DEPLOY EDILDIKTEN SONRA)
- [ ] Authentication > Bot and Abuse Protection > Enable Captcha protection → ON
- [ ] Provider: Cloudflare Turnstile
- [ ] Secret Key: Cloudflare'den alinan secret key'i gir

## Notlar
- Bunlar web panellerinden yapilacak, kod degisikligi gerektirmiyor
- Store'a submit/guncelleme sirasinda bu ayarlar aktif olacak
- Ileride EU/UK icin ID verification (Yoti, Jumio, Onfido) entegrasyonu gerekebilir
