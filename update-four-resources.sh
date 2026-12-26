#!/bin/bash
set -e
cd ~/ochuna-suite

echo "🔄 Updating site to four resources..."

# 1. index.html
sed -i 's/Three Resources\. One Suite\./Four Resources. One Suite./g' index.html
sed -i 's/one live app and two published novels/one live app and three published novels/g' index.html
sed -i 's/a live digital services marketplace and two new Kenyan novels/a live digital services marketplace and three new Kenyan novels/g' index.html
sed -i 's/now offers three resources/now offers four resources/g' index.html
sed -i 's/and the independently published novels <em>The Forest Never Forgets<\/em> and <em>The Man Who Wanted to Be Second<\/em>/and the independently published novels <em>The Forest Never Forgets<\/em>, <em>The Man Who Wanted to Be Second<\/em>, and <em>The Ochuna Protocol<\/em>/g' index.html

# Insert Latest Update for Ochuna Protocol if not present
if ! grep -q "The Ochuna Protocol" index.html; then
  python3 - << 'PY'
from pathlib import Path
p = Path("index.html")
html = p.read_text()
update = '''<div class="news-item">
  <div class="date">Now Live</div>
  <h3>New novel added — The Ochuna Protocol</h3>
  <p><strong>THE OCHUNA PROTOCOL</strong> by James Boyid Ochuna is now available on <a href="https://a.co/d/0cYVxUYT" target="_blank" style="color:#64ffda;">Amazon KDP</a>.</p>
</div>
'''
html = html.replace('<h2 style="margin-bottom:20px;">Latest Updates</h2>', '<h2 style="margin-bottom:20px;">Latest Updates</h2>\n' + update)
p.write_text(html)
PY
fi

# 2. apps.html
sed -i 's/Three resources — one live app and two published novels\./Four resources — one live app and three published novels./g' apps.html
sed -i 's/Kenyan Authors 2026 (two published novels)/Kenyan Authors 2026 (three published novels)/g' apps.html
sed -i 's/Two resources/Three resources/g' apps.html

# Add Book Details card for The Ochuna Protocol if not present
if ! grep -q "THE OCHUNA PROTOCOL" apps.html; then
  python3 - << 'PY'
from pathlib import Path
p = Path("apps.html")
html = p.read_text()
detail = '''
<div class="card" style="margin-top:20px;">
  <p><strong>Title:</strong> THE OCHUNA PROTOCOL</p>
  <p><strong>Subtitle:</strong> A Novel</p>
  <p><strong>Author:</strong> James Boyid Ochuna</p>
  <p><strong>Publisher:</strong> Independently Published via Amazon KDP</p>
  <p><strong>Language:</strong> English</p>
  <p><strong>Amazon Link:</strong> <a href="https://a.co/d/0cYVxUYT" style="color:#64ffda;" target="_blank">https://a.co/d/0cYVxUYT</a></p>
  <p><strong>KDP Select:</strong> Enrolled (Exclusive to Amazon, available in Kindle Unlimited)</p>
</div>
'''
if '</div>\n\n<h2 style="margin-top:40px; margin-bottom:20px;">Company facts</h2>' in html:
    html = html.replace('</div>\n\n<h2 style="margin-top:40px; margin-bottom:20px;">Company facts</h2>', detail + '\n</div>\n\n<h2 style="margin-top:40px; margin-bottom:20px;">Company facts</h2>')
p.write_text(html)
PY
fi

# 3. news.html
sed -i 's/three resources:/four resources:/g' news.html
sed -i 's/features three resources/features four resources/g' news.html
sed -i 's/JADASI DIGITAL, <em>The Forest Never Forgets<\/em>, and <em>The Man Who Wanted to Be Second<\/em>/JADASI DIGITAL, <em>The Forest Never Forgets<\/em>, <em>The Man Who Wanted to Be Second<\/em>, and <em>The Ochuna Protocol<\/em>/g' news.html

# 4. docs.html
sed -i 's/(2 novels)/(3 novels)/g' docs.html
sed -i 's/two published novels/three published novels/g' docs.html
sed -i 's/Three resources/Four resources/g' docs.html

if ! grep -q "The Ochuna Protocol" docs.html; then
  python3 - << 'PY'
from pathlib import Path
p = Path("docs.html")
html = p.read_text()
card = '''
  <div class="card">
    <h3>📖 Kenyan Authors 2026 — The Ochuna Protocol</h3>
    <p><strong>Documents:</strong> Publication metadata, author's note</p>
    <p><strong>Book overview:</strong> A Novel by James Boyid Ochuna. Published via Amazon KDP. Enrolled in KDP Select (Kindle Unlimited).</p>
  </div>
'''
if '<div class="grid">' in html:
    html = html.replace('</div>\n\n<h2 style="margin-top:40px; margin-bottom:20px;">Company facts</h2>', card + '\n</div>\n\n<h2 style="margin-top:40px; margin-bottom:20px;">Company facts</h2>')
p.write_text(html)
PY
fi

# 5. about.html
sed -i 's/two published novels/three published novels/g' about.html
if ! grep -q "The Ochuna Protocol" about.html; then
  python3 - << 'PY'
from pathlib import Path
p = Path("about.html")
html = p.read_text()
item = '  <li><strong>Kenyan Authors 2026 — The Ochuna Protocol</strong> — a novel inspired by contemporary Kenyan realities, published via Amazon KDP.</li>\n'
html = html.replace('</ul>', item + '</ul>', 1)
p.write_text(html)
PY
fi

# 6. manifest.json
sed -i 's/Two resources for Kenya/Four resources for Kenya/g' manifest.json
sed -i 's/and Kenyan Authors 2026 (The Forest Never Forgets)/and Kenyan Authors 2026 (The Forest Never Forgets, The Man Who Wanted to Be Second, and The Ochuna Protocol)/g' manifest.json

# 7. sw.js — bump cache version
sed -i 's/ochuna-suite-v12/ochuna-suite-v13/g' sw.js

# 8. homepage.sh — keep in sync
sed -i 's/three-resource edition/four-resource edition/g' homepage.sh
sed -i 's/Three Resources\. One Suite\./Four Resources. One Suite./g' homepage.sh
sed -i 's/now offers three resources/now offers four resources/g' homepage.sh
sed -i 's/and two new Kenyan novels/and three new Kenyan novels/g' homepage.sh
sed -i 's/one live app and two published novels/one live app and three published novels/g' homepage.sh
sed -i 's/(2 novels)/(3 novels)/g' homepage.sh
sed -i 's/two published novels/three published novels/g' homepage.sh

# Add Ochuna Protocol to homepage.sh if not present
if ! grep -q "THE OCHUNA PROTOCOL" homepage.sh; then
  python3 - << 'PY'
from pathlib import Path
p = Path("homepage.sh")
sh = p.read_text()
card = '''
  <a href="https://a.co/d/0cYVxUYT" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="assets/third-cover.jpg" alt="THE OCHUNA PROTOCOL — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <h3>📖 THE OCHUNA PROTOCOL</h3>
    <p><strong>THE OCHUNA PROTOCOL</strong> — A Novel by James Boyid Ochuna. Available on Amazon KDP &amp; Kindle Unlimited.</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>
'''
# Insert after the second-cover.jpg anchor block
idx = sh.find('second-cover.jpg')
if idx != -1:
    end = sh.find('</a>', idx)
    if end != -1:
        end += 4
        sh = sh[:end] + card + sh[end:]
p.write_text(sh)
PY
fi

echo "✅ All files updated to four resources."
echo "🎉 Run ./serve.sh to preview, or commit and push."
