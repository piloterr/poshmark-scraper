#!/usr/bin/env bash
# Poshmark Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/poshmark/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://poshmark.com/listing/Nike-Football-Tshirt-6b1e751ace5b0aa5cc208c71
