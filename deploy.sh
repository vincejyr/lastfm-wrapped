#!/bin/zsh
# Copies the app into the vcent.in Jekyll repo as /lastfm-wrapped/, with the API key and the site's analytics.
# Review with `git -C ../Vcent diff`, then commit + push only lastfm-wrapped/.
set -e
here=${0:a:h}
"$here/build.sh" >/dev/null
dest="$here/../Vcent/lastfm-wrapped"
mkdir -p "$dest"
# vcent.in only: add the site's cookieless PostHog snippet (the public repo stays analytics-free).
{ printf -- '---\nlayout: null\ntitle: Last.fm Wrapped 2026\n---\n'; sed 's#</body>#{% include analytics.html %}\n</body>#' "$here/dist/index.html"; } > "$dest/index.html"
grep -q 'include analytics.html' "$dest/index.html" || { echo "analytics include missing" >&2; exit 1; }
grep -q '__LASTFM_API_KEY__' "$dest/index.html" && { echo "API key not filled in" >&2; exit 1; }
echo "Copied to $dest/index.html"
