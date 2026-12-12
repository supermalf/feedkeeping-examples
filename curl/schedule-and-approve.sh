#!/usr/bin/env bash
# Schedule a post for later, or hold it until someone approves it in the dashboard.
set -euo pipefail

# Scheduled: sent within ~20 seconds of scheduled_at.
curl -sS -X POST https://feedkeeping.com/api/v1/posts \
  -H "Authorization: Bearer $FEEDKEEPING_KEY" \
  -F "profile=default" \
  -F "caption=Happy holidays from the team" \
  -F "media=@card.jpg" \
  -F "platforms[]=instagram" -F "platforms[]=linkedin" \
  -F "scheduled_at=2026-12-24T09:00:00Z"

# Held for approval: returns 202 with an approval_id; nothing goes out until you press Approve.
curl -sS -X POST https://feedkeeping.com/api/v1/posts \
  -H "Authorization: Bearer $FEEDKEEPING_KEY" \
  -F "profile=default" \
  -F "caption=Draft from our agent" \
  -F "platforms[]=x" \
  -F "require_approval=true"
