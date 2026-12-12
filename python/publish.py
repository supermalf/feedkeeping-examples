"""Publish a photo to Bluesky and Mastodon. Run: FEEDKEEPING_KEY=fk_live_... python publish.py photo.jpg"""
import os
import sys

import requests

path = sys.argv[1] if len(sys.argv) > 1 else "photo.jpg"
with open(path, "rb") as f:
    r = requests.post(
        "https://feedkeeping.com/api/v1/posts",
        headers={"Authorization": f"Bearer {os.environ['FEEDKEEPING_KEY']}"},
        data={"profile": "default", "caption": "Hello from Python", "platforms[]": ["bluesky", "mastodon"]},
        files={"media": f},
    )
for network, result in r.json().get("results", {}).items():
    print(network, result["url"] if result["ok"] else result["error"])
