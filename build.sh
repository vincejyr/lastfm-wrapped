#!/bin/zsh
# Writes dist/index.html with your Last.fm API key filled in (the repo copy has a placeholder).
# Key: put it in .lastfm_api_key (gitignored) or pass LASTFM_API_KEY=... in the environment.
set -e
here=${0:a:h}
key=${LASTFM_API_KEY:-$(cat "$here/.lastfm_api_key" 2>/dev/null)}
[[ -n $key ]] || { echo "No API key: create $here/.lastfm_api_key (https://www.last.fm/api/account/create)" >&2; exit 1; }
mkdir -p "$here/dist"
sed "s/__LASTFM_API_KEY__/$key/" "$here/index.html" > "$here/dist/index.html"
echo "Built $here/dist/index.html"
