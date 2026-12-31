# ירחי סופט — אתר שירותים

אתר סטטי (HTML/CSS/JS) לעסק פיתוח התוכנה של מנחם מענדל ירחי.

## פריסה
כל push ל-`main` מפרסם אוטומטית ל-Cloudflare Pages דרך GitHub Actions (`.github/workflows/deploy.yml`).
נדרשים שני סודות בריפו: `CLOUDFLARE_API_TOKEN` ו-`CLOUDFLARE_ACCOUNT_ID`.

## מבנה
- `index.html` — עמוד הבית
- עמודי שירות, אודות, צור קשר
- `robots.txt`, `sitemap.xml`, `404.html`

## פריסה ידנית (גיבוי ל-CI)
אם GitHub Actions לא זמין:
```
CLOUDFLARE_API_TOKEN=... CLOUDFLARE_ACCOUNT_ID=... ./deploy.sh <project-name>
```

## החלפת שם / כתובת
- `./set-brand.sh "שם חדש"` — מחליף את שם המותג בכל העמודים.
- `./set-base.sh "https://new-domain.com"` — מעדכן canonical, og:url, JSON-LD, sitemap ו-robots.
- אחרי החלפת שם: לייצר מחדש את og-image.png מצילום של ההירו.
