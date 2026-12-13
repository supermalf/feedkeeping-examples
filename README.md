# Feedkeeping examples

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-supermalf-feedkeeping-examples-b654b5b3/badge.svg)](https://www.tensorblock.co/mcp/servers/github-supermalf-feedkeeping-examples-b654b5b3)

[Feedkeeping](https://feedkeeping.com) publishes video, images and text to TikTok, Instagram, YouTube, LinkedIn, X, Threads, Facebook, Bluesky, Pinterest, Reddit, Discord, Telegram, Mastodon, Dev.to and more with one API call, a dashboard, or your AI agent over MCP.

This repo holds copy-paste examples for the REST API and the MCP server. The service itself is hosted at feedkeeping.com; there is nothing to install.

- Docs: https://feedkeeping.com/docs
- OpenAPI 3.1 spec: https://feedkeeping.com/openapi.json
- MCP server: `https://feedkeeping.com/mcp` (streamable HTTP, OAuth 2.1 or API key)
- Official MCP Registry: `com.feedkeeping/feedkeeping`
- llms.txt: https://feedkeeping.com/llms.txt

## Get a key

1. Sign up free at https://feedkeeping.com (the free plan covers 2 brands and 10 posts a month).
2. Connect the social accounts you want to post to.
3. Open **Agents and API** in the dashboard and create a key (`fk_live_…`). Each key has its own limits: read, draft, publish always / after approval / never.

```bash
export FEEDKEEPING_KEY=fk_live_...
```

## Use it from an AI agent (MCP)

**Claude and ChatGPT:** add a custom connector with the URL `https://feedkeeping.com/mcp`. You sign in with OAuth; no key needed.

**Claude Code:**

```bash
claude mcp add --transport http feedkeeping https://feedkeeping.com/mcp \
  --header "Authorization: Bearer $FEEDKEEPING_KEY"
```

**Cursor, Cline, VS Code and other MCP clients** (`mcp.json`):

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

**As a plugin:** this repo is also a ready-made plugin that points at the hosted server and signs in with OAuth, so no key is needed.

- Cursor: `.cursor-plugin/plugin.json` + `mcp.json`. To try it locally, clone the repo into `~/.cursor/plugins/local/feedkeeping`.
- Claude Code: `/plugin install feedkeeping --marketplace supermalf/feedkeeping-examples` (`.claude-plugin/`).
- Gemini CLI: `gemini extensions install https://github.com/supermalf/feedkeeping-examples` (uses `gemini-extension.json` and `GEMINI.md`).

Tools: `list_brands`, `get_posts`, `get_comments`, `get_insights`, `best_time`, `list_waiting`, `draft_post`, `publish_post`, `reply_to_comment`, `cancel_post`.

Then ask, for example: *"Post this week's episode clip to TikTok and YouTube Shorts on Thursday at 6pm."* If the key needs approval, the post waits in the dashboard until you approve it.

## Use the REST API

Publish a video to three networks ([curl/publish-video.sh](curl/publish-video.sh)):

```bash
curl -X POST https://feedkeeping.com/api/v1/posts \
  -H "Authorization: Bearer $FEEDKEEPING_KEY" \
  -F "profile=default" \
  -F "caption=New episode is live" \
  -F "media=@episode-clip.mp4" \
  -F "platforms[]=tiktok" -F "platforms[]=youtube" -F "platforms[]=instagram"
```

Every network answers in the same shape:

```json
{
  "id": "post_3f9c…",
  "status": "partial",
  "profile": "default",
  "platforms": ["tiktok", "youtube", "instagram"],
  "results": {
    "tiktok":    { "ok": true,  "status": "published", "url": "https://…", "error": null },
    "youtube":   { "ok": true,  "status": "published", "url": "https://…", "error": null },
    "instagram": { "ok": false, "status": "failed",    "url": null, "error": "…" }
  }
}
```

More examples:

| File | What it shows |
|---|---|
| [curl/publish-video.sh](curl/publish-video.sh) | One video to TikTok, YouTube and Instagram |
| [curl/per-network-options.sh](curl/per-network-options.sh) | JSON body with per-network settings (TikTok privacy, X text, LinkedIn first comment) |
| [curl/schedule-and-approve.sh](curl/schedule-and-approve.sh) | Schedule for later, or hold for approval |
| [node/publish.mjs](node/publish.mjs) | Node 18+ with built-in `fetch` and `FormData` |
| [python/publish.py](python/publish.py) | Python with `requests` |
| [mcp/mcp.json](mcp/mcp.json) | MCP client config |

Platform identifiers, every per-network field and error codes are in the [docs](https://feedkeeping.com/docs).

## Pricing

Free plan with 2 brands and 10 posts a month. Paid plans from $16/month billed yearly, with a 15-day free trial: https://feedkeeping.com/pricing

## Support

support@feedkeeping.com

## License

The examples in this repository are MIT licensed. Feedkeeping itself is a hosted service by Visian Systems Ltd.
