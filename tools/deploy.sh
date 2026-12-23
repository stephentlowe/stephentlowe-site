#!/usr/bin/env bash
# Publish the site to GitHub Pages and wait until https://stephentlowe.com serves it.
#
#   tools/deploy.sh "what changed"
#   tools/deploy.sh --build-only     (build .deploy without publishing)
#
# 1. Commits and pushes the source to the main branch.
# 2. Builds a clean copy in .deploy (public files only, clean URLs, cache-busting stamps).
# 3. Force-pushes .deploy to the gh-pages branch, which GitHub Pages serves.
# 4. Polls the live domain until it serves the new version.

set -euo pipefail

DOMAIN="stephentlowe.com"
REPO="stephentlowe/stephentlowe-site"
REMOTE="https://github.com/${REPO}.git"

MSG="${1:-}"
if [ -z "$MSG" ]; then
  echo 'Usage: tools/deploy.sh "what changed"' >&2
  exit 1
fi

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
OUT="$ROOT/.deploy"
STAMP="$(date -u +%Y%m%d%H%M%S)"

BUILD_ONLY=0
if [ "$MSG" = "--build-only" ]; then BUILD_ONLY=1; fi

# --- 1. Save the source ------------------------------------------------------
if [ "$BUILD_ONLY" = 0 ]; then
  git add -A
  if ! git diff --cached --quiet; then
    git commit -q -m "$MSG"
    echo "Saved source changes: $MSG"
  fi
  git push -q origin main
  echo "Pushed source to main."
fi

# --- 2. Build the public copy -------------------------------------------------
rm -rf "$OUT"
mkdir -p "$OUT"

shopt -s nullglob
for f in *.html *.css *.js favicon.* robots.txt sitemap.xml; do
  cp "$f" "$OUT/"
done
[ -d assets ] && rsync -a --exclude '.gitkeep' --exclude '.DS_Store' assets/ "$OUT/assets/"
shopt -u nullglob

# Visitors' browsers keep saved copies of pages. This small script checks version.txt
# when a page opens (and when a tab is switched back to). If a newer version is live,
# it loads that page fresh, once per page, then tidies the address bar.
VERSION_CHECK='<script>(function(){var v="'"$STAMP"'";if(/[?&]v=/.test(location.search)&&history.replaceState){history.replaceState(null,"",location.pathname+location.hash)}function check(){fetch("/version.txt?t="+Date.now(),{cache:"no-store"}).then(function(r){return r.ok?r.text():""}).then(function(t){t=t.trim();if(!t||t===v)return;var k="reloaded-"+t+location.pathname;try{if(sessionStorage.getItem(k))return;sessionStorage.setItem(k,"1")}catch(e){return}location.replace(location.pathname+"?v="+t+location.hash)}).catch(function(){})}check();document.addEventListener("visibilitychange",function(){if(!document.hidden)check()})})();</script>'

for page in "$OUT"/*.html; do
  STAMP="$STAMP" VERSION_CHECK="$VERSION_CHECK" perl -0pi -e '
    my $s = $ENV{STAMP};
    # Clean page links: index.html -> /, about.html -> /about
    s{href="(?:\./)?index\.html(#[^"]*)?"}{href="/$1"}g;
    s{href="(?:\./)?([A-Za-z0-9_\-/]+)\.html(#[^"]*)?"}{href="/$1$2"}g;
    # Version-stamp local stylesheets, scripts, icons and pictures
    s{(href|src)="(?:\./|/)?((?!https?:|//|#|mailto:|data:)[^"?#]+\.(?:css|js|svg|png|jpe?g|gif|webp|avif|ico))"}{$1="/$2?v=$s"}g;
    # Reload once if a newer version is live
    s{</body>}{$ENV{VERSION_CHECK}\n</body>};
  ' "$page"
done

printf '%s\n' "$STAMP" > "$OUT/version.txt"
printf '%s\n' "$DOMAIN" > "$OUT/CNAME"
: > "$OUT/.nojekyll"

if [ "$BUILD_ONLY" = 1 ]; then
  echo "Built version $STAMP in .deploy (not published)."
  exit 0
fi

# --- 3. Push to gh-pages ------------------------------------------------------
(
  cd "$OUT"
  git init -q -b gh-pages
  git add -A
  git commit -q -m "Publish $STAMP: $MSG"
  # Larger buffer: pushes over 1 MB otherwise fail with "RPC failed; HTTP 400"
  git -c http.postBuffer=157286400 push -q -f "$REMOTE" gh-pages
)
echo "Pushed version $STAMP to gh-pages."

# --- 4. Wait for the live site -------------------------------------------------
echo "Waiting for https://$DOMAIN to serve version $STAMP (up to 5 minutes)..."
for _ in $(seq 1 60); do
  LIVE="$(curl -fsS --max-time 10 "https://$DOMAIN/version.txt?nocache=$RANDOM" 2>/dev/null | tr -d '[:space:]' || true)"
  if [ "$LIVE" = "$STAMP" ]; then
    echo "LIVE: https://$DOMAIN is serving version $STAMP"
    exit 0
  fi
  sleep 5
done

echo "Not live yet after 5 minutes."
echo "Check the build at https://github.com/$REPO/actions"
exit 2
