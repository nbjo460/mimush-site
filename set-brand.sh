#!/bin/sh
# Usage: ./set-brand.sh "שם חדש"
# Replaces the brand name in every page and in the deploy config.
set -e
NEW="$1"
if [ -z "$NEW" ]; then echo "usage: ./set-brand.sh \"שם חדש\""; exit 1; fi
CUR=$(cat .brand 2>/dev/null || echo "")
if [ -z "$CUR" ]; then echo "no .brand file"; exit 1; fi
for f in *.html README.md; do
  python3 - "$f" "$CUR" "$NEW" <<'PY'
import sys
p,old,new=sys.argv[1],sys.argv[2],sys.argv[3]
s=open(p,encoding='utf-8').read()
open(p,'w',encoding='utf-8').write(s.replace(old,new))
PY
done
printf '%s' "$NEW" > .brand
echo "brand set to: $NEW"
echo "note: og-image.png still shows the old name — regenerate it from a screenshot of the live hero."
