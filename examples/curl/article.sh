#!/usr/bin/env bash
# Al Jazeera Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/aljazeera/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.aljazeera.com/news/2026/12/6/israel-kills-fifth-hamas-chief-highlighting-gazas-ceasefire-trap-zone
