# Feedkeeping

The `feedkeeping` MCP server publishes and schedules social media posts for the signed-in Feedkeeping account. On first use the CLI opens a browser to sign in with OAuth.

Tools:
- `list_brands`: brands and their connected networks. Call this first to get brand and network ids.
- `get_posts`, `get_comments`, `get_insights`, `best_time`, `list_waiting`: read posts, comments, results and the approval queue.
- `draft_post`: save a draft for the user to check. Nothing is published.
- `publish_post`: publish now or at a scheduled time. The account owner's limits apply (allowed brands and networks, daily caps, approval).
- `reply_to_comment`: answer a comment on a network.
- `cancel_post`: cancel a scheduled post.

Prefer `draft_post` when the user hasn't clearly asked to publish. Confirm the brand, networks, text and time before calling `publish_post`.

Docs: https://feedkeeping.com/ai-agents
