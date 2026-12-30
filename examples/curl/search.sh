#!/usr/bin/env bash
# Chien.com Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/chien/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.chien.com/annonces/1-0-0-0-0-0-0-vente-chien-1.php
