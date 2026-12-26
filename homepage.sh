#!/bin/bash
# Generates all static pages for Ochuna Suite (PWA) — four-resource edition
# Resources:
#   1) JADASI DIGITAL (live marketplace)
#   2) The Forest Never Forgets (Amazon KDP novel)
#   3) The Man Who Wanted to Be Second (Amazon KDP novel)

mkdir -p assets assets/icons

gen_head() {
  local title="$1"
  cat << HTML
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
<meta name="theme-color" content="#64ffda">
<meta name="description" content="Ochuna Software Suite — JADASI DIGITAL marketplace and Kenyan Authors 2026 (The Forest Never Forgets and The Man Who Wanted to Be Second by James Boyid Ochuna).">
<title>${title} — Ochuna Suite</title>
<link rel="stylesheet" href="assets/style.css">
<link rel="icon" type="image/png" href="favicon.ico">
<link rel="apple-touch-icon" href="assets/icons/apple-touch-icon.png">
<link rel="manifest" href="manifest.json">
</head>
<body>
<nav>
  <div class="brand">🚀 Ochuna Suite</div>
  <ul>
    <li><a href="index.html">Home</a></li>
    <li><a href="apps.html">Apps</a></li>
    <li><a href="news.html">News</a></li>
    <li><a href="docs.html">Docs</a></li>
    <li><a href="about.html">About</a></li>
    <li><a href="contact.html">Contact</a></li>
  </ul>
</nav>
<div class="container">
HTML
}

gen_footer() {
  cat << 'HTML'
</div>
<footer>
  <strong>Ochuna Software Suite</strong> — Nairobi, Kenya<br>
  Developer: James Boyid Ochuna &nbsp;|&nbsp;
  <a href="mailto:jamesochuna37@gmail.com">jamesochuna37@gmail.com</a> &nbsp;|&nbsp;
  <a href="tel:+254701207062">+254 701 207 062</a>
  <br><br>
  © 2025 Ochuna Suite. All rights reserved.
</footer>
<script src="assets/main.js"></script>
</body>
</html>
HTML
}

# ---------- index.html ----------
{
  gen_head "Home"
  cat << 'HTML'
<div class="hero">
  <h1>Four Resources. One Suite. 🇰🇪</h1>
  <p>A live digital services marketplace and three new Kenyan novels — all built and published independently from Nairobi.</p>
  <a href="apps.html" class="btn">Explore Resources</a>
  <a href="contact.html" class="btn btn-outline" style="margin-left:10px;">Get in Touch</a>
</div>

<h2 style="margin-bottom:20px;">Our Resources</h2>
<div class="grid">
  <a href="https://mashamba-wzka.onrender.com" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/jadasi-cover.jpg" alt="JADASI DIGITAL logo" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <h3>📣 JADASI DIGITAL</h3>
    <p>A proximity-based digital services marketplace connecting clients with nearby verified service providers. Each contact view or listing costs one token unit (KES 2).</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Open JADASI DIGITAL →</p>
  </a>

  <a href="https://www.amazon.com/dp/B0H1YVH8WW" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/forest-cover.jpg" alt="The Forest Never Forgets — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <h3>📚 Kenyan Authors 2026</h3>
    <p><strong>THE FOREST NEVER FORGETS</strong> — A Novel by James Boyid Ochuna. A literary thriller of ivory and blood, innocence and complicity, set in a fictional African republic. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>

  <a href="https://www.amazon.com/dp/B0HVZTCN1C" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/second-cover.jpg" alt="The Man Who Wanted to Be Second — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <h3>📘 THE MAN WHO WANTED TO BE SECOND</h3>
    <p><strong>THE MAN WHO WANTED TO BE SECOND: The Extraordinary Transformation of Karis Ward</strong> — A Novel by James Boyid Ochuna. A work of fiction inspired by the social realities, political dynamics, and economic challenges of contemporary African communities. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>
  <a href="https://a.co/d/0cYVxUYT" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/third-cover.jpg" alt="THE OCHUNA PROTOCOL — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <h3>📖 THE OCHUNA PROTOCOL</h3>
    <p><strong>THE OCHUNA PROTOCOL</strong> — A Novel by James Boyid Ochuna. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>

</div>

<h2 style="margin-bottom:20px;">About the suite</h2>
<p style="color:#c4cbe0; margin-bottom:30px;">
  Ochuna Software Suite now offers four resources: the live JADASI DIGITAL marketplace and the independently published novels <em>The Forest Never Forgets</em> and <em>The Man Who Wanted to Be Second</em> (Kenyan Authors 2026). Built and maintained in Nairobi, Kenya.
</p>

<h2 style="margin-bottom:20px;">Latest Updates</h2>
<div class="news-item">
  <div class="date">Now Live</div>
  <h3>New novel added — The Man Who Wanted to Be Second</h3>
  <p><strong>THE MAN WHO WANTED TO BE SECOND: The Extraordinary Transformation of Karis Ward</strong> by James Boyid Ochuna is now available on <a href="https://www.amazon.com/dp/B0HVZTCN1C" target="_blank" style="color:#64ffda;">Amazon KDP</a>.</p>
</div>
<div class="news-item">
  <div class="date">Now Live</div>
  <h3>Four resources available</h3>
  <p>JADASI DIGITAL is live, and both <strong>The Forest Never Forgets</strong> and <strong>The Man Who Wanted to Be Second</strong> are available on Amazon KDP. Visit the <a href="apps.html" style="color:#64ffda;">Apps</a> page.</p>
</div>
HTML
  gen_footer
} > index.html

# ---------- apps.html ----------
{
  gen_head "Apps"
  cat << 'HTML'
<h1 style="margin-bottom:10px;">Our Resources</h1>
<p style="color:#a8b2d1; margin-bottom:30px;">Four resources — one live app and three published novels. Click any card to open it in a new tab.</p>

<div class="grid">
  <a href="https://mashamba-wzka.onrender.com" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/jadasi-cover.jpg" alt="JADASI DIGITAL logo" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <h3>📣 JADASI DIGITAL</h3>
    <p>A proximity-based digital services marketplace connecting clients with nearby verified service providers. Each contact view or listing costs one token unit (KES 2).</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Open JADASI DIGITAL →</p>
  </a>

  <a href="https://www.amazon.com/dp/B0H1YVH8WW" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/forest-cover.jpg" alt="The Forest Never Forgets — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <h3>📚 Kenyan Authors 2026</h3>
    <p><strong>THE FOREST NEVER FORGETS</strong> — A Novel by James Boyid Ochuna. Literary thriller of ivory and blood, innocence and complicity. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>

  <a href="https://www.amazon.com/dp/B0HVZTCN1C" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/second-cover.jpg" alt="The Man Who Wanted to Be Second — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <h3>📘 THE MAN WHO WANTED TO BE SECOND</h3>
    <p><strong>THE MAN WHO WANTED TO BE SECOND: The Extraordinary Transformation of Karis Ward</strong> — A Novel by James Boyid Ochuna. A work of fiction inspired by the social realities, political dynamics, and economic challenges of contemporary African communities. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>
</div>

<h2 style="margin-top:40px; margin-bottom:20px;">Book Details</h2>
<div class="card">
  <p><strong>Title:</strong> THE FOREST NEVER FORGETS</p>
  <p><strong>Subtitle:</strong> A Novel</p>
  <p><strong>Author:</strong> James Boyid Ochuna</p>
  <p><strong>Publisher:</strong> Independently Published via Amazon KDP</p>
  <p><strong>Publication Date:</strong> November 26, 2026</p>
  <p><strong>Language:</strong> English</p>
  <p><strong>Print Length:</strong> 372 pages</p>
  <p><strong>ISBN-13 (Paperback):</strong> 979-8146067544</p>
  <p><strong>ASIN (Kindle eBook):</strong> B0H1YVH8WW</p>
  <p><strong>ASIN (Paperback):</strong> B0HT59SFY7</p>
  <p><strong>Pricing:</strong> $4.99 USD (Kindle eBook) / $12.99 USD (Paperback)</p>
  <p><strong>Amazon Link:</strong> <a href="https://www.amazon.com/dp/B0H1YVH8WW" style="color:#64ffda;" target="_blank">https://www.amazon.com/dp/B0H1YVH8WW</a></p>
  <p><strong>KDP Select:</strong> Enrolled (Exclusive to Amazon, available in Kindle Unlimited)</p>
</div>

<div class="card" style="margin-top:20px;">
  <p><strong>Title:</strong> THE MAN WHO WANTED TO BE SECOND</p>
  <p><strong>Subtitle:</strong> The Extraordinary Transformation of Karis Ward</p>
  <p><strong>Author:</strong> James Boyid Ochuna</p>
  <p><strong>Publisher:</strong> Independently Published via Amazon KDP</p>
  <p><strong>Language:</strong> English</p>
  <p><strong>ASIN (Kindle eBook):</strong> B0HVZTCN1C</p>
  <p><strong>Amazon Link:</strong> <a href="https://www.amazon.com/dp/B0HVZTCN1C" style="color:#64ffda;" target="_blank">https://www.amazon.com/dp/B0HVZTCN1C</a></p>
  <p><strong>Free Sample:</strong> <a href="https://read.amazon.com/sample/B0HVZTCN1C?clientId=share" style="color:#64ffda;" target="_blank">Read a sample on Amazon Kindle</a></p>
  <p><strong>KDP Select:</strong> Enrolled (Exclusive to Amazon, available in Kindle Unlimited)</p>
</div>

<h2 style="margin-top:40px; margin-bottom:20px;">Company facts</h2>
<div class="card">
  <p><strong>Developer:</strong> James Boyid Ochuna — Founder &amp; Lead Developer</p>
  <p><strong>Phone / WhatsApp:</strong> <a href="tel:+254701207062" style="color:#64ffda;">+254 701 207 062</a></p>
  <p><strong>Email:</strong> <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a></p>
  <p><strong>Location:</strong> Nairobi, Kenya</p>
  <p><strong>Resources:</strong> JADASI DIGITAL (live app) · Kenyan Authors 2026 (three published novels)</p>
</div>
HTML
  gen_footer
} > apps.html

# ---------- news.html ----------
{
  gen_head "News"
  cat << 'HTML'
<h1 style="margin-bottom:20px;">📰 News &amp; Announcements</h1>

<div class="news-item">
  <div class="date">Now Live</div>
  <h3>The Man Who Wanted to Be Second — now on Amazon KDP</h3>
  <p><strong>THE MAN WHO WANTED TO BE SECOND: The Extraordinary Transformation of Karis Ward</strong> by James Boyid Ochuna is now available on <a href="https://www.amazon.com/dp/B0HVZTCN1C" target="_blank" style="color:#64ffda;">Amazon KDP</a>. A work of fiction inspired by the social realities, political dynamics, and economic challenges of contemporary African communities. <a href="https://read.amazon.com/sample/B0HVZTCN1C?clientId=share" target="_blank" style="color:#64ffda;">Read a free sample →</a></p>
</div>

<div class="news-item">
  <div class="date">Now Live</div>
  <h3>Kenyan Authors 2026 — The Forest Never Forgets</h3>
  <p>James Boyid Ochuna's novel <strong>The Forest Never Forgets</strong> is now available on Amazon KDP and Kindle Unlimited. A literary thriller of ivory and blood, innocence and complicity.</p>
</div>

<div class="news-item">
  <div class="date">Live</div>
  <h3>JADASI DIGITAL remains live</h3>
  <p>The proximity-based digital services marketplace is live and reachable from the <a href="apps.html" style="color:#64ffda;">Apps</a> page. Same token model (KES 2 per contact view or listing), same verified-provider focus.</p>
</div>

<div class="news-item">
  <div class="date">Update</div>
  <h3>Suite updated to four resources</h3>
  <p>The Ochuna Suite now features four resources: JADASI DIGITAL, <em>The Forest Never Forgets</em>, <em>The Man Who Wanted to Be Second</em>, and <em>The Ochuna Protocol</em>.</p>
</div>

<p style="color:#a8b2d1; margin-top:30px;">
  For press enquiries: <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a>
</p>
HTML
  gen_footer
} > news.html

# ---------- docs.html ----------
{
  gen_head "Docs"
  cat << 'HTML'
<h1 style="margin-bottom:10px;">📚 Documentation</h1>
<p style="color:#a8b2d1; margin-bottom:30px;">Index of documentation for all resources.</p>

<div class="grid">
  <div class="card">
    <h3>📣 JADASI DIGITAL</h3>
    <p><strong>Documents:</strong> Terms and Conditions · Privacy Policy · Documentation</p>
    <p><strong>In the app's docs:</strong> user roles (Service Provider / Client / Admin), token system (KES 2 per contact view or listing), distance/category search, admin panel, security features.</p>
  </div>
  <div class="card">
    <h3>📚 Kenyan Authors 2026 — The Forest Never Forgets</h3>
    <p><strong>Documents:</strong> Publication metadata, author's note</p>
    <p><strong>Book overview:</strong> A literary thriller set in a fictional African republic. 372 pages. Published via Amazon KDP on November 26, 2026. Enrolled in KDP Select (Kindle Unlimited).</p>
  </div>
  <div class="card">
    <h3>📘 Kenyan Authors 2026 — The Man Who Wanted to Be Second</h3>
    <p><strong>Documents:</strong> Publication metadata, author's note</p>
    <p><strong>Book overview:</strong> The Extraordinary Transformation of Karis Ward. A work of fiction inspired by the social realities, political dynamics, and economic challenges of contemporary African communities. ASIN: B0HVZTCN1C. Enrolled in KDP Select (Kindle Unlimited).</p>
  </div>
</div>

<h2 style="margin-top:40px; margin-bottom:20px;">Company facts</h2>
<div class="card">
  <p><strong>Company:</strong> Ochuna Software Suite</p>
  <p><strong>Developer:</strong> James Boyid Ochuna — Founder &amp; Lead Developer</p>
  <p><strong>Based in:</strong> Nairobi, Kenya</p>
  <p><strong>Resources:</strong> JADASI DIGITAL · Kenyan Authors 2026 (3 novels)</p>
  <p><strong>Hosting:</strong> Render for the live app; Amazon KDP for the novels</p>
  <p><strong>Contact:</strong> <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a> · <a href="tel:+254701207062" style="color:#64ffda;">+254 701 207 062</a></p>
</div>
HTML
  gen_footer
} > docs.html

# ---------- about.html ----------
{
  gen_head "About"
  cat << 'HTML'
<h1 style="margin-bottom:20px;">About Ochuna Suite</h1>
<p style="color:#c4cbe0; margin-bottom:20px;">
  Ochuna Software Suite is an independent initiative based in Kenya, focused on practical digital tools and honest Kenyan storytelling.
</p>

<div class="card" style="margin-bottom:24px;">
  <h3>👨‍💻 Developer &amp; Author</h3>
  <p><strong>James Boyid Ochuna</strong></p>
  <p>Founder, Lead Developer, and Author</p>
  <p style="margin-top:10px;">
    📧 <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a><br>
    📞 <a href="tel:+254701207062" style="color:#64ffda;">+254 701 207 062</a>
  </p>
</div>

<h2 style="margin:30px 0 16px;">What we offer</h2>
<ul style="color:#c4cbe0; line-height:2;">
  <li><strong>JADASI DIGITAL</strong> — a proximity-based digital services marketplace with KES 2 token units.</li>
  <li><strong>Kenyan Authors 2026 — The Forest Never Forgets</strong> — a novel of ivory and blood, innocence and complicity, published via Amazon KDP.</li>
  <li><strong>Kenyan Authors 2026 — The Man Who Wanted to Be Second</strong> — The Extraordinary Transformation of Karis Ward, a novel inspired by contemporary African social, political, and economic realities, published via Amazon KDP.</li>
</ul>

<h2 style="margin:30px 0 16px;">How we operate</h2>
<ul style="color:#c4cbe0; line-height:2;">
  <li>We build and write in Kenya, for Kenya.</li>
  <li>The web app uses open technologies — Python and Flask, PostgreSQL for structured data.</li>
  <li>Every resource publishes its own documentation and contact details.</li>
  <li>We do not run advertising, we do not sell user data, and we do not share personal information with third parties except for the service providers a resource actually uses.</li>
</ul>

<h2 style="margin:30px 0 16px;">Our Mission</h2>
<p style="color:#c4cbe0;">
  To deliver affordable, reliable, and locally-relevant software — and honest Kenyan stories — that solve real problems and reflect real lives.
</p>
HTML
  gen_footer
} > about.html

# ---------- contact.html ----------
{
  gen_head "Contact"
  cat << 'HTML'
<h1 style="text-align:center; margin-bottom:10px;">📬 Get in Touch</h1>
<p style="text-align:center; color:#a8b2d1; margin-bottom:30px;">
  We'd love to hear from you.
</p>

<div style="text-align:center; color:#a8b2d1; margin-bottom:20px; font-size:0.9rem;">
  The form below opens your email app. If it does not open, please write to <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a> directly.
</div>

<form action="mailto:jamesochuna37@gmail.com" method="post" enctype="text/plain">
  <input type="text" name="name" placeholder="Your Name" required>
  <input type="email" name="email" placeholder="Your Email" required>
  <textarea name="message" rows="5" placeholder="Your Message" required></textarea>
  <button type="submit" class="btn">Send Message</button>
</form>

<div style="text-align:center; margin-top:30px; color:#a8b2d1;">
  Or reach us directly:<br><br>
  📧 <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a><br>
  📞 <a href="tel:+254701207062" style="color:#64ffda;">+254 701 207 062</a><br><br>
  Ochuna Software Suite · Nairobi, Kenya
</div>
HTML
  gen_footer
} > contact.html

echo "✅ Generated: index.html, apps.html, news.html, docs.html, about.html, contact.html"
