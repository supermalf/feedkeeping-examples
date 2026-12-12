# Installing the Feedkeeping MCP server

Feedkeeping is a hosted remote MCP server. There is nothing to clone, build or run locally.

1. Ask the user for a Feedkeeping API key. They create one at https://feedkeeping.com under **Agents and API** (free plan available). Keys look like `fk_live_…`.
2. Add this server to the MCP settings:

```json
{
  "mcpServers": {
    "feedkeeping": {
      "url": "https://feedkeeping.com/mcp",
      "headers": { "Authorization": "Bearer fk_live_..." }
    }
  }
}
```

3. Check it works by calling `list_brands`. It returns the user's brands and their connected social accounts.

Clients that support OAuth for remote servers (Claude, ChatGPT) can use `https://feedkeeping.com/mcp` with no key: the user signs in instead.

Tools: `list_brands`, `get_posts`, `get_comments`, `get_insights`, `best_time`, `list_waiting`, `draft_post`, `publish_post`, `reply_to_comment`, `cancel_post`. What the key may do (read, draft, publish, approval first) is set by the user in the dashboard; a blocked call returns `403 blocked_by_limits`.
