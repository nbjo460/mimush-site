#!/bin/sh
# Direct deploy to Cloudflare Pages, bypassing GitHub Actions.
# Needs: CLOUDFLARE_API_TOKEN and CLOUDFLARE_ACCOUNT_ID in the environment,
# and wrangler available (npx wrangler or a local install).
# Usage: CLOUDFLARE_API_TOKEN=... CLOUDFLARE_ACCOUNT_ID=... ./deploy.sh [project-name]
set -e
PROJECT="${1:-$(cat .project 2>/dev/null || echo mimushnik)}"
: "${CLOUDFLARE_API_TOKEN:?set CLOUDFLARE_API_TOKEN}"
: "${CLOUDFLARE_ACCOUNT_ID:?set CLOUDFLARE_ACCOUNT_ID}"
WRANGLER="${WRANGLER:-npx --yes wrangler@latest}"
$WRANGLER pages project create "$PROJECT" --production-branch=main 2>/dev/null || true
$WRANGLER pages deploy . --project-name="$PROJECT" --branch=main --commit-dirty=true
