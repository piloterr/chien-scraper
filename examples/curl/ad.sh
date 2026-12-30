#!/usr/bin/env bash
# Chien.com Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/chien/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.chien.com/annonces/france-73/chiots-eurasier-lof-a-vendre-489926.php
