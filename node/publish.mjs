// Node 18+: publish a photo to Bluesky and Mastodon. Run: FEEDKEEPING_KEY=fk_live_... node publish.mjs photo.jpg
import { readFile } from "node:fs/promises";
import { basename } from "node:path";

const file = process.argv[2] ?? "photo.jpg";
const form = new FormData();
form.append("profile", "default");
form.append("caption", "Hello from Node");
form.append("platforms[]", "bluesky");
form.append("platforms[]", "mastodon");
form.append("media", new Blob([await readFile(file)]), basename(file));

const res = await fetch("https://feedkeeping.com/api/v1/posts", {
  method: "POST",
  headers: { Authorization: `Bearer ${process.env.FEEDKEEPING_KEY}` },
  body: form,
});
const post = await res.json();
for (const [network, r] of Object.entries(post.results ?? {})) {
  console.log(network, r.ok ? r.url : r.error);
}
