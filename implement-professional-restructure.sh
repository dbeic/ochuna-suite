#!/bin/bash
set -e
cd ~/ochuna-suite

echo "🚀 Building professional Ochuna Suite structure..."

# ------------------------------------------------------------
# 1. Update homepage.sh — full generator for 9 pages
# ------------------------------------------------------------
cat > homepage.sh << 'GEN'
#!/bin/bash
# Generates all static pages for Ochuna Suite — professional edition
# Identity: James Boyid Ochuna — Software Engineer, Author, Founder
# Studio umbrella: Ochuna Studio (personal brand umbrella)
# Registered app business: JADASI DIGITAL

mkdir -p assets assets/icons

SITE_URL="https://dbeic.github.io/ochuna-suite"
STUDIO_NAME="Ochuna Studio"
AUTHOR_NAME="James Boyid Ochuna"

gen_head() {
  local title="$1"
  local desc="$2"
  cat << HTML
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
<meta name="theme-color" content="#64ffda">
<meta name="description" content="${desc}">
<title>${title} — Ochuna Suite</title>
<link rel="canonical" href="${SITE_URL}/${title,,}.html">
<meta property="og:type" content="website">
<meta property="og:title" content="${title} — Ochuna Suite">
<meta property="og:description" content="${desc}">
<meta property="og:url" content="${SITE_URL}/${title,,}.html">
<meta property="og:site_name" content="Ochuna Suite">
<meta name="twitter:card" content="summary_large_image">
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
    <li><a href="apps.html">Products</a></li>
    <li><a href="books.html">Books</a></li>
    <li><a href="services.html">Services</a></li>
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
  Founder, Software Engineer &amp; Author: James Boyid Ochuna &nbsp;|&nbsp;
  <a href="mailto:jamesochuna37@gmail.com">jamesochuna37@gmail.com</a> &nbsp;|&nbsp;
  <a href="tel:+254701207062">+254 701 207 062</a>
  <br>
  <a href="privacy.html">Privacy</a>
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
  gen_head "Home" "James Boyid Ochuna — software engineer, author, and founder. Ochuna Suite presents JADASI DIGITAL, published Kenyan novels, and software services from Nairobi."
  cat << 'HTML'
<div class="hero">
  <h1>Four Resources. One Suite. 🇰🇪</h1>
  <p>Software engineering, a live digital marketplace, and Kenyan fiction — built and published independently from Nairobi by James Boyid Ochuna.</p>
  <a href="apps.html" class="btn">Explore Products</a>
  <a href="contact.html" class="btn btn-outline" style="margin-left:10px;">Work With Me</a>
</div>

<h2 style="margin-bottom:20px;">Our Resources</h2>
<div class="grid">
  <a href="https://mashamba-wzka.onrender.com" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/jadasi-cover.jpg" alt="JADASI DIGITAL logo" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Studio Product · Registered Business</span>
    <h3>📣 JADASI DIGITAL</h3>
    <p>A proximity-based digital services marketplace connecting clients with nearby verified service providers. Each contact view or listing costs one token unit (KES 2).</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Open JADASI DIGITAL →</p>
  </a>

  <a href="https://www.amazon.com/dp/B0H1YVH8WW" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/forest-cover.jpg" alt="The Forest Never Forgets — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Novel · Author</span>
    <h3>📚 The Forest Never Forgets</h3>
    <p>A literary thriller of ivory and blood, innocence and complicity, set in a fictional African republic. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>

  <a href="https://www.amazon.com/dp/B0HVZTCN1C" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/second-cover.jpg" alt="The Man Who Wanted to Be Second — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Novel · Author</span>
    <h3>📘 The Man Who Wanted to Be Second</h3>
    <p>The Extraordinary Transformation of Karis Ward — a work of fiction inspired by contemporary African social, political and economic realities. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>

  <a href="https://a.co/d/0cYVxUYT" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/third-cover.jpg" alt="The Ochuna Protocol — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Novel · Author</span>
    <h3>📖 The Ochuna Protocol</h3>
    <p>A Novel by James Boyid Ochuna. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>
</div>

<div class="split">
  <div class="card">
    <h3>👨‍💻 Software Engineering</h3>
    <p>Founder &amp; software engineer behind JADASI DIGITAL and Ochuna Suite. Practical web applications built for the Kenyan market with Python, Flask, PostgreSQL and offline-first front ends.</p>
    <a href="services.html" class="btn" style="margin-top:14px;">View Services →</a>
  </div>
  <div class="card">
    <h3>✍️ Author</h3>
    <p>Professional author of contemporary Kenyan fiction — literary thrillers and political novels published independently through Amazon KDP and Kindle Unlimited.</p>
    <a href="books.html" class="btn" style="margin-top:14px;">Read the Books →</a>
  </div>
</div>

<h2 style="margin-bottom:20px;">About the suite</h2>
<p style="color:#c4cbe0; margin-bottom:30px;">
  Ochuna Software Suite brings together four independent resources: the live <strong>JADASI DIGITAL</strong> marketplace, and the published novels <em>The Forest Never Forgets</em>, <em>The Man Who Wanted to Be Second</em> and <em>The Ochuna Protocol</em>. Built, written and maintained in Nairobi, Kenya by James Boyid Ochuna.
</p>

<h2 style="margin-bottom:20px;">Latest Updates</h2>
<div class="news-item">
  <div class="date">Now Live</div>
  <h3>New novel added — The Ochuna Protocol</h3>
  <p><strong>THE OCHUNA PROTOCOL</strong> by James Boyid Ochuna is now available on <a href="https://a.co/d/0cYVxUYT" target="_blank" style="color:#64ffda;">Amazon KDP</a>.</p>
</div>
<div class="news-item">
  <div class="date">Now Live</div>
  <h3>New novel added — The Man Who Wanted to Be Second</h3>
  <p><strong>THE MAN WHO WANTED TO BE SECOND: The Extraordinary Transformation of Karis Ward</strong> by James Boyid Ochuna is now available on <a href="https://www.amazon.com/dp/B0HVZTCN1C" target="_blank" style="color:#64ffda;">Amazon KDP</a>.</p>
</div>
<div class="news-item">
  <div class="date">Now Live</div>
  <h3>Four resources available</h3>
  <p>JADASI DIGITAL is live, and all three novels are available on Amazon KDP. Visit the <a href="apps.html" style="color:#64ffda;">Products</a> page.</p>
</div>
HTML
  gen_footer
} > index.html

# ---------- apps.html ----------
{
  gen_head "Products" "JADASI DIGITAL and other software products built by James Boyid Ochuna."
  cat << 'HTML'
<h1 style="margin-bottom:10px;">Products &amp; Resources</h1>
<p style="color:#a8b2d1; margin-bottom:30px;">One live software product and three published novels. Click any card to open it in a new tab.</p>

<div class="grid">
  <a href="https://mashamba-wzka.onrender.com" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/jadasi-cover.jpg" alt="JADASI DIGITAL logo" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Studio Product · Registered Business</span>
    <h3>📣 JADASI DIGITAL</h3>
    <p>A proximity-based digital services marketplace connecting clients with nearby verified service providers. Each contact view or listing costs one token unit (KES 2).</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Open JADASI DIGITAL →</p>
  </a>

  <a href="https://www.amazon.com/dp/B0H1YVH8WW" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/forest-cover.jpg" alt="The Forest Never Forgets — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Novel · Author</span>
    <h3>📚 The Forest Never Forgets</h3>
    <p>Literary thriller of ivory and blood, innocence and complicity. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>

  <a href="https://www.amazon.com/dp/B0HVZTCN1C" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/second-cover.jpg" alt="The Man Who Wanted to Be Second — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Novel · Author</span>
    <h3>📘 The Man Who Wanted to Be Second</h3>
    <p>The Extraordinary Transformation of Karis Ward — contemporary African fiction. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>

  <a href="https://a.co/d/0cYVxUYT" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/third-cover.jpg" alt="The Ochuna Protocol — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Novel · Author</span>
    <h3>📖 The Ochuna Protocol</h3>
    <p>A Novel by James Boyid Ochuna. Available on Amazon KDP &amp; Kindle Unlimited.</p>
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

<div class="card" style="margin-top:20px;">
  <p><strong>Title:</strong> THE OCHUNA PROTOCOL</p>
  <p><strong>Subtitle:</strong> A Novel</p>
  <p><strong>Author:</strong> James Boyid Ochuna</p>
  <p><strong>Publisher:</strong> Independently Published via Amazon KDP</p>
  <p><strong>Language:</strong> English</p>
  <p><strong>Amazon Link:</strong> <a href="https://a.co/d/0cYVxUYT" style="color:#64ffda;" target="_blank">https://a.co/d/0cYVxUYT</a></p>
  <p><strong>KDP Select:</strong> Enrolled (Exclusive to Amazon, available in Kindle Unlimited)</p>
</div>

<h2 style="margin-top:40px; margin-bottom:20px;">Company facts</h2>
<div class="card">
  <p><strong>Founder:</strong> James Boyid Ochuna — Software Engineer &amp; Author</p>
  <p><strong>Phone / WhatsApp:</strong> <a href="tel:+254701207062" style="color:#64ffda;">+254 701 207 062</a></p>
  <p><strong>Email:</strong> <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a></p>
  <p><strong>Location:</strong> Nairobi, Kenya</p>
  <p><strong>Resources:</strong> JADASI DIGITAL (registered business) · three published novels</p>
</div>
HTML
  gen_footer
} > apps.html

# ---------- books.html ----------
{
  gen_head "Books" "Published novels by James Boyid Ochuna."
  cat << 'HTML'
<h1 style="margin-bottom:10px;">Books by James Boyid Ochuna</h1>
<p style="color:#a8b2d1; margin-bottom:30px;">Contemporary Kenyan fiction — literary thrillers and political novels published independently via Amazon KDP and Kindle Unlimited.</p>

<div class="grid">
  <a href="https://www.amazon.com/dp/B0H1YVH8WW" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/forest-cover.jpg" alt="The Forest Never Forgets — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Novel</span>
    <h3>📚 The Forest Never Forgets</h3>
    <p>A literary thriller of ivory and blood, innocence and complicity, set in a fictional African republic.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Buy on Amazon KDP →</p>
  </a>

  <a href="https://www.amazon.com/dp/B0HVZTCN1C" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/second-cover.jpg" alt="The Man Who Wanted to Be Second — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Novel</span>
    <h3>📘 The Man Who Wanted to Be Second</h3>
    <p>The Extraordinary Transformation of Karis Ward — inspired by contemporary African social, political and economic realities.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Buy on Amazon KDP →</p>
  </a>

  <a href="https://a.co/d/0cYVxUYT" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/third-cover.jpg" alt="The Ochuna Protocol — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <span class="badge">Novel</span>
    <h3>📖 The Ochuna Protocol</h3>
    <p>A Novel by James Boyid Ochuna.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Buy on Amazon KDP →</p>
  </a>
</div>

<h2 style="margin-top:40px; margin-bottom:20px;">About the Author</h2>
<p style="color:#c4cbe0;">
  James Boyid Ochuna is a Kenyan software engineer, founder and professional author. His fiction explores power, ambition, and social transformation in contemporary Africa. He writes from Nairobi.
</p>
HTML
  gen_footer
} > books.html

# ---------- services.html ----------
{
  gen_head "Services" "Software engineering and product development services by James Boyid Ochuna."
  cat << 'HTML'
<h1 style="margin-bottom:10px;">Software Services</h1>
<p style="color:#a8b2d1; margin-bottom:30px;">Practical software built for the Kenyan market and beyond. Delivered by James Boyid Ochuna, founder and software engineer.</p>

<div class="grid">
  <div class="card">
    <h3>🌐 Web Application Development</h3>
    <p>Custom web applications built with Python, Flask and PostgreSQL. From discovery to deployment.</p>
  </div>
  <div class="card">
    <h3>📱 Mobile-Friendly &amp; PWA Sites</h3>
    <p>Fast, offline-capable progressive web apps that work reliably on mobile networks.</p>
  </div>
  <div class="card">
    <h3>🛠️ Software Maintenance</h3>
    <p>Bug fixes, upgrades and performance improvements for existing applications.</p>
  </div>
  <div class="card">
    <h3>💡 Technical Consultancy</h3>
    <p>Architecture review, product scoping and practical guidance for small teams and founders.</p>
  </div>
</div>

<div class="card" style="margin-top:30px;">
  <h3>How we work</h3>
  <p>Discovery → fixed-scope quote → milestone delivery → 30-day support.</p>
  <p style="margin-top:12px;">For enquiries: <a href="contact.html" style="color:#64ffda;">Contact page</a> or <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a>.</p>
</div>
HTML
  gen_footer
} > services.html

# ---------- news.html ----------
{
  gen_head "News" "Latest updates from Ochuna Suite."
  cat << 'HTML'
<h1 style="margin-bottom:20px;">📰 News &amp; Announcements</h1>

<div class="news-item">
  <div class="date">Now Live</div>
  <h3>The Ochuna Protocol — now on Amazon KDP</h3>
  <p><strong>THE OCHUNA PROTOCOL</strong> by James Boyid Ochuna is now available on <a href="https://a.co/d/0cYVxUYT" target="_blank" style="color:#64ffda;">Amazon KDP</a>.</p>
</div>

<div class="news-item">
  <div class="date">Now Live</div>
  <h3>The Man Who Wanted to Be Second — now on Amazon KDP</h3>
  <p><strong>THE MAN WHO WANTED TO BE SECOND: The Extraordinary Transformation of Karis Ward</strong> by James Boyid Ochuna is now available on <a href="https://www.amazon.com/dp/B0HVZTCN1C" target="_blank" style="color:#64ffda;">Amazon KDP</a>. <a href="https://read.amazon.com/sample/B0HVZTCN1C?clientId=share" target="_blank" style="color:#64ffda;">Read a free sample →</a></p>
</div>

<div class="news-item">
  <div class="date">Now Live</div>
  <h3>Kenyan Authors 2026 — The Forest Never Forgets</h3>
  <p>James Boyid Ochuna's novel <strong>The Forest Never Forgets</strong> is now available on Amazon KDP and Kindle Unlimited.</p>
</div>

<div class="news-item">
  <div class="date">Live</div>
  <h3>JADASI DIGITAL remains live</h3>
  <p>The registered marketplace business is live and reachable from the <a href="apps.html" style="color:#64ffda;">Products</a> page.</p>
</div>

<div class="news-item">
  <div class="date">Update</div>
  <h3>Suite updated to four resources</h3>
  <p>The Ochuna Suite now features four resources: JADASI DIGITAL, <em>The Forest Never Forgets</em>, <em>The Man Who Wanted to Be Second</em>, and <em>The Ochuna Protocol</em>.</p>
</div>
HTML
  gen_footer
} > news.html

# ---------- docs.html ----------
{
  gen_head "Docs" "Documentation index for JADASI DIGITAL and published books."
  cat << 'HTML'
<h1 style="margin-bottom:10px;">📚 Documentation</h1>
<p style="color:#a8b2d1; margin-bottom:30px;">Index of documentation for all resources.</p>

<div class="grid">
  <div class="card">
    <h3>📣 JADASI DIGITAL</h3>
    <p><strong>Documents:</strong> Terms and Conditions · Privacy Policy · Documentation</p>
    <p>User roles, token system (KES 2 per view/listing), distance/category search, admin panel, security features.</p>
  </div>
  <div class="card">
    <h3>📚 The Forest Never Forgets</h3>
    <p><strong>Documents:</strong> Publication metadata, author's note</p>
    <p>Literary thriller set in a fictional African republic. 372 pages. Published via Amazon KDP.</p>
  </div>
  <div class="card">
    <h3>📘 The Man Who Wanted to Be Second</h3>
    <p><strong>Documents:</strong> Publication metadata, author's note</p>
    <p>The Extraordinary Transformation of Karis Ward. ASIN: B0HVZTCN1C.</p>
  </div>
  <div class="card">
    <h3>📖 The Ochuna Protocol</h3>
    <p><strong>Documents:</strong> Publication metadata, author's note</p>
    <p>A Novel by James Boyid Ochuna. Published via Amazon KDP.</p>
  </div>
</div>

<h2 style="margin-top:40px; margin-bottom:20px;">Company facts</h2>
<div class="card">
  <p><strong>Suite:</strong> Ochuna Software Suite</p>
  <p><strong>Founder, Software Engineer &amp; Author:</strong> James Boyid Ochuna</p>
  <p><strong>Based in:</strong> Nairobi, Kenya</p>
  <p><strong>Hosting:</strong> GitHub Pages for this site; Render for JADASI DIGITAL; Amazon KDP for the novels</p>
  <p><strong>Contact:</strong> <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a> · <a href="tel:+254701207062" style="color:#64ffda;">+254 701 207 062</a></p>
</div>
HTML
  gen_footer
} > docs.html

# ---------- about.html ----------
{
  gen_head "About" "About James Boyid Ochuna — software engineer, author and founder."
  cat << 'HTML'
<h1 style="margin-bottom:20px;">About Ochuna Suite</h1>
<p style="color:#c4cbe0; margin-bottom:20px;">
  Ochuna Suite is the independent digital home of <strong>James Boyid Ochuna</strong> — software engineer, professional author, and founder based in Nairobi, Kenya.
</p>

<div class="split">
  <div class="card">
    <h3>👨‍💻 Personal</h3>
    <p><strong>James Boyid Ochuna</strong><br>Founder · Software Engineer · Author</p>
    <p style="margin-top:10px;">📧 <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a><br>📞 <a href="tel:+254701207062" style="color:#64ffda;">+254 701 207 062</a></p>
  </div>
  <div class="card">
    <h3>🚀 Software Engineering</h3>
    <p>Builds practical software with Python, Flask, PostgreSQL and offline-first front ends. Founder of JADASI DIGITAL.</p>
  </div>
  <div class="card">
    <h3>✍️ Author</h3>
    <p>Writes contemporary Kenyan fiction. Published independently via Amazon KDP and Kindle Unlimited.</p>
  </div>
</div>

<h2 style="margin:30px 0 16px;">What we offer</h2>
<ul style="color:#c4cbe0; line-height:2;">
  <li><strong>JADASI DIGITAL</strong> — registered digital services marketplace.</li>
  <li><strong>The Forest Never Forgets</strong> — novel, published via Amazon KDP.</li>
  <li><strong>The Man Who Wanted to Be Second</strong> — novel, published via Amazon KDP.</li>
  <li><strong>The Ochuna Protocol</strong> — novel, published via Amazon KDP.</li>
</ul>

<h2 style="margin:30px 0 16px;">How we operate</h2>
<ul style="color:#c4cbe0; line-height:2;">
  <li>We build and write in Kenya, for Kenya.</li>
  <li>Software uses Python, Flask and PostgreSQL where backends are required.</li>
  <li>We do not run advertising or sell user data.</li>
</ul>

<h2 style="margin:30px 0 16px;">Mission</h2>
<p style="color:#c4cbe0;">To deliver affordable, reliable software — and honest Kenyan stories — that solve real problems and reflect real lives.</p>
HTML
  gen_footer
} > about.html

# ---------- contact.html ----------
{
  gen_head "Contact" "Contact James Boyid Ochuna for software engineering, consulting, and author enquiries."
  cat << 'HTML'
<h1 style="text-align:center; margin-bottom:10px;">📬 Get in Touch</h1>
<p style="text-align:center; color:#a8b2d1; margin-bottom:30px;">For software projects, consultancy, or author enquiries.</p>

<div style="text-align:center; color:#a8b2d1; margin-bottom:20px; font-size:0.9rem;">
  The form below opens your email app. If it does not open, write to <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a> directly.
</div>

<form action="mailto:jamesochuna37@gmail.com" method="post" enctype="text/plain">
  <input type="text" name="name" placeholder="Your Name" required>
  <input type="email" name="email" placeholder="Your Email" required>
  <textarea name="message" rows="5" placeholder="Your Message" required></textarea>
  <button type="submit" class="btn">Send Message</button>
</form>

<div style="text-align:center; margin-top:30px; color:#a8b2d1;">
  Or reach me directly:<br><br>
  📧 <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a><br>
  📞 <a href="tel:+254701207062" style="color:#64ffda;">+254 701 207 062</a><br><br>
  Ochuna Suite · Nairobi, Kenya
</div>
HTML
  gen_footer
} > contact.html

# ---------- privacy.html ----------
{
  gen_head "Privacy" "Privacy notice for Ochuna Suite."
  cat << 'HTML'
<h1 style="margin-bottom:20px;">Privacy Notice</h1>
<p style="color:#c4cbe0;">This static website does not collect, store, or sell personal data. The contact form opens your email application and sends your message directly to James Boyid Ochuna. External links (Amazon KDP, JADASI DIGITAL) are governed by their own privacy policies.</p>
<p style="color:#c4cbe0; margin-top:16px;">For data enquiries: <a href="mailto:jamesochuna37@gmail.com" style="color:#64ffda;">jamesochuna37@gmail.com</a>.</p>
HTML
  gen_footer
} > privacy.html

echo "✅ Generated: index.html, apps.html, books.html, services.html, news.html, docs.html, about.html, contact.html, privacy.html"
GEN

chmod +x homepage.sh
bash homepage.sh

# ------------------------------------------------------------
# 2. Add CSS for badges and split cards
# ------------------------------------------------------------
grep -q "\.badge" assets/style.css || cat >> assets/style.css << 'CSS'

/* Professional additions */
.badge {
  display:inline-block; padding:3px 10px; border-radius:999px;
  background:rgba(100,255,218,0.12); color:#64ffda;
  border:1px solid rgba(100,255,218,0.3);
  font-size:0.72rem; font-weight:600; margin-bottom:10px;
}
.split {
  display:grid; grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
  gap:20px; margin:30px 0;
}
CSS

# ------------------------------------------------------------
# 3. Update sitemap.xml, robots.txt, manifest.json
# ------------------------------------------------------------
cat > sitemap.xml << 'XML'
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url><loc>https://dbeic.github.io/ochuna-suite/index.html</loc></url>
  <url><loc>https://dbeic.github.io/ochuna-suite/apps.html</loc></url>
  <url><loc>https://dbeic.github.io/ochuna-suite/books.html</loc></url>
  <url><loc>https://dbeic.github.io/ochuna-suite/services.html</loc></url>
  <url><loc>https://dbeic.github.io/ochuna-suite/news.html</loc></url>
  <url><loc>https://dbeic.github.io/ochuna-suite/docs.html</loc></url>
  <url><loc>https://dbeic.github.io/ochuna-suite/about.html</loc></url>
  <url><loc>https://dbeic.github.io/ochuna-suite/contact.html</loc></url>
  <url><loc>https://dbeic.github.io/ochuna-suite/privacy.html</loc></url>
</urlset>
XML

cat > robots.txt << 'TXT'
User-agent: *
Allow: /
Sitemap: https://dbeic.github.io/ochuna-suite/sitemap.xml
TXT

cat > manifest.json << 'JSON'
{
  "name": "Ochuna Suite",
  "short_name": "Ochuna Suite",
  "description": "James Boyid Ochuna — software engineer, author and founder. JADASI DIGITAL, three published novels, and software services from Nairobi.",
  "start_url": "./index.html",
  "scope": "./",
  "display": "standalone",
  "orientation": "portrait",
  "background_color": "#0f0c29",
  "theme_color": "#64ffda",
  "lang": "en",
  "icons": [
    { "src": "assets/icons/icon-192x192.png", "sizes": "192x192", "type": "image/png" },
    { "src": "assets/icons/icon-512x512.png", "sizes": "512x512", "type": "image/png" },
    { "src": "assets/icons/icon-192x192-maskable.png", "sizes": "192x192", "type": "image/png", "purpose": "maskable" },
    { "src": "assets/icons/icon-512x512-maskable.png", "sizes": "512x512", "type": "image/png", "purpose": "maskable" }
  ]
}
JSON

# ------------------------------------------------------------
# 4. Update sw.js — v14 precache for new pages
# ------------------------------------------------------------
python3 - << 'PY'
from pathlib import Path
p = Path("sw.js")
s = p.read_text()
s = s.replace("ochuna-suite-v13", "ochuna-suite-v14")
for f in ["books.html", "services.html", "privacy.html", "sitemap.xml", "robots.txt"]:
    if f"'./{f}'" not in s:
        s = s.replace("'./news.html',", "'./news.html',\n  './" + f + "',")
p.write_text(s)
PY

echo ""
echo "✅ Professional restructure complete."
echo "Next: run ./serve.sh, verify, then git add/commit/push."
