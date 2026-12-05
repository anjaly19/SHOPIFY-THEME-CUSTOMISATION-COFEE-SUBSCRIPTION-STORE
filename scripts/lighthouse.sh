#!/usr/bin/env bash
# Usage: ./scripts/lighthouse.sh https://YOUR-STORE.myshopify.com/pages/landing [label]
# Runs Lighthouse (mobile) and prints the scores to paste into docs/PERFORMANCE.md.
# Dev stores are password protected: disable the storefront password first
# (Online Store > Preferences) or Lighthouse will only measure the password page.
set -euo pipefail
URL="${1:?Pass the page URL as the first argument}"
LABEL="${2:-run}"
OUT="docs/lighthouse-${LABEL}.json"

npx --yes lighthouse "$URL" \
  --only-categories=performance,accessibility,best-practices,seo \
  --output=json --output-path="$OUT" \
  --chrome-flags="--headless=new --no-sandbox" --quiet

node -e '
const r = require(process.argv[1]);
const s = (k) => Math.round(r.categories[k].score * 100);
const a = (k) => r.audits[k].displayValue;
console.log("Performance:    ", s("performance"));
console.log("Accessibility:  ", s("accessibility"));
console.log("Best practices: ", s("best-practices"));
console.log("SEO:            ", s("seo"));
console.log("LCP:", a("largest-contentful-paint"), "| CLS:", a("cumulative-layout-shift"), "| TBT:", a("total-blocking-time"));
' "$PWD/$OUT"
