#!/bin/sh
# Usage: ./set-base.sh "https://example.com"
# Points canonical, og:url, JSON-LD, sitemap and robots at the new site address.
set -e
NEW="$1"
[ -z "$NEW" ] && { echo 'usage: ./set-base.sh "https://example.com"'; exit 1; }
OLD=$(cat .base 2>/dev/null || echo "")
[ -z "$OLD" ] && { echo "no .base file"; exit 1; }
for f in *.html sitemap.xml robots.txt; do
  python3 - "$f" "$OLD" "$NEW" <<'PY'
import sys
p,old,new=sys.argv[1],sys.argv[2],sys.argv[3]
s=open(p,encoding='utf-8').read()
open(p,'w',encoding='utf-8').write(s.replace(old,new))
PY
done
printf '%s' "$NEW" > .base
echo "base set to: $NEW"
