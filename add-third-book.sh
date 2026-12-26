#!/bin/bash
set -e
cd ~/ochuna-suite

BOOK_TITLE="THE OCHUNA PROTOCOL"
BOOK_SUBTITLE="A Novel"
BOOK_DESC="A Novel by James Boyid Ochuna. Available on Amazon KDP & Kindle Unlimited."
BOOK_URL="https://a.co/d/0cYVxUYT"
COVER="assets/third-cover.jpg"

if [ ! -f "$COVER" ]; then
  echo "⚠️  $COVER not found. Copy the cover first."
  exit 1
fi

# 1. Build the new card HTML
CARD_FILE=$(mktemp)
cat > "$CARD_FILE" << EOF

  <a href="${BOOK_URL}" target="_blank" class="card" style="text-decoration:none; color:inherit;">
    <img src="${COVER}" alt="${BOOK_TITLE} — cover" style="width:100%; border-radius:12px; margin-bottom:12px;">
    <h3>📖 ${BOOK_TITLE}</h3>
    <p><strong>${BOOK_TITLE}</strong> — ${BOOK_DESC}</p>
    <p style="color:#64ffda; margin-top:10px; font-size:0.85rem;">Shop on Amazon KDP →</p>
  </a>
EOF

# 2. Insert the card after the second-cover.jpg card in index.html and apps.html
insert_card() {
  local file="$1"
  awk -v cardfile="$CARD_FILE" '
    BEGIN { while ((getline line < cardfile) > 0) card = card line "\n" }
    { print }
    /second-cover\.jpg/ { inblock = 1 }
    inblock && /<\/a>/ {
      printf "%s", card
      inblock = 0
    }
  ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
  echo "✅ Card inserted into $file"
}

for f in index.html apps.html; do
  [ -f "$f" ] && insert_card "$f"
done

# 3. Add Book Details card in apps.html
if [ -f apps.html ]; then
  DETAIL_FILE=$(mktemp)
  cat > "$DETAIL_FILE" << EOF

<div class="card" style="margin-top:20px;">
  <p><strong>Title:</strong> ${BOOK_TITLE}</p>
  <p><strong>Subtitle:</strong> ${BOOK_SUBTITLE}</p>
  <p><strong>Author:</strong> James Boyid Ochuna</p>
  <p><strong>Publisher:</strong> Independently Published via Amazon KDP</p>
  <p><strong>Language:</strong> English</p>
  <p><strong>Amazon Link:</strong> <a href="${BOOK_URL}" style="color:#64ffda;" target="_blank">${BOOK_URL}</a></p>
  <p><strong>KDP Select:</strong> Enrolled (Exclusive to Amazon, available in Kindle Unlimited)</p>
</div>
EOF

  awk -v detailfile="$DETAIL_FILE" '
    BEGIN { while ((getline line < detailfile) > 0) detail = detail line "\n" }
    { print }
    /B0HVZTCN1C/ && /Amazon Link:/ { inblock = 1 }
    inblock && /<\/div>/ {
      printf "%s", detail
      inblock = 0
    }
  ' apps.html > apps.html.tmp && mv apps.html.tmp apps.html
  echo "✅ Book details card added to apps.html"
fi

# 4. Update sw.js precache + bump cache version
if [ -f sw.js ]; then
  grep -q "third-cover.jpg" sw.js || sed -i "s|'./assets/second-cover.jpg',|'./assets/second-cover.jpg',\n  './assets/third-cover.jpg',|" sw.js
  sed -i "s|ochuna-suite-v11|ochuna-suite-v12|" sw.js
  echo "✅ sw.js updated"
fi

# 5. Update news.html
if [ -f news.html ]; then
  NEWS_FILE=$(mktemp)
  cat > "$NEWS_FILE" << EOF
<div class="news-item">
  <div class="date">Now Live</div>
  <h3>${BOOK_TITLE} — now on Amazon KDP</h3>
  <p><strong>${BOOK_TITLE}: ${BOOK_SUBTITLE}</strong> by James Boyid Ochuna is now available on <a href="${BOOK_URL}" target="_blank" style="color:#64ffda;">Amazon KDP</a>.</p>
</div>

EOF

  awk -v newsfile="$NEWS_FILE" '
    BEGIN { while ((getline line < newsfile) > 0) news = news line "\n" }
    /<h1 style="margin-bottom:20px;">📰 News/ { print; printf "%s", news; next }
    { print }
  ' news.html > news.html.tmp && mv news.html.tmp news.html
  echo "✅ news.html updated"
fi

rm -f "$CARD_FILE" "${DETAIL_FILE:-}"
echo ""
echo "🎉 Done. Run ./serve.sh to preview."
