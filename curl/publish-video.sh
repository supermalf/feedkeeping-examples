#!/usr/bin/env bash
# Publish one video to TikTok, YouTube and Instagram. Needs FEEDKEEPING_KEY.
set -euo pipefail
curl -sS -X POST https://feedkeeping.com/api/v1/posts \
  -H "Authorization: Bearer $FEEDKEEPING_KEY" \
  -F "profile=default" \
  -F "caption=New episode is live" \
  -F "media=@${1:-episode-clip.mp4}" \
  -F "platforms[]=tiktok" -F "platforms[]=youtube" -F "platforms[]=instagram"
