#!/usr/bin/env bash
# JSON body with per-network settings. Unknown fields are rejected with 400 bad_options.
set -euo pipefail
curl -sS -X POST https://feedkeeping.com/api/v1/posts \
  -H "Authorization: Bearer $FEEDKEEPING_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "profile": "default",
    "caption": "Our launch, in 30 seconds",
    "platforms": ["tiktok", "x", "linkedin"],
    "options": {
      "tiktok":   { "privacy_level": "PUBLIC_TO_EVERYONE", "disable_duet": true },
      "x":        { "caption": "Launch day. 30 seconds, no fluff." },
      "linkedin": { "first_comment": "Full write-up: https://example.com/launch" }
    }
  }'
