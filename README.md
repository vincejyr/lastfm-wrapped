# Last.fm Wrapped 2026

**Live: https://www.vcent.in/lastfm-wrapped/** · try it with `?u=<username>`

A Spotify-Wrapped-style recap of anyone's year on Last.fm. Type a username and you get:

1. **A story**: about 12 full-screen cards that auto-advance (tap left or right, hold to pause, or use the arrow keys). It covers scrobbles, streak, top artist, artists, albums, the track on repeat, genres, artist of the month, discoveries and a listening personality.
2. **A shareable card**: a 9:16 PNG with your personality, top album covers, the year as a calendar and six stats. Phones open the share sheet.

Sister project of [GitHub Wrapped](https://github.com/vincejyr/github-wrapped).

## How it works
One static `index.html` with no build step and no backend. It runs entirely in the browser.

| Data | Source |
|---|---|
| Profile | `user.getInfo` |
| Every scrobble of the year (calendar, streak, hour of day, top artists/albums/tracks, artist of the month, album runs) | `user.getRecentTracks`, 1,000 a page, oldest first, 5 pages at a time (up to 50,000 scrobbles) |
| Genres | `artist.getTopTags`, weighted by plays. The top 10 artists give the first version. Once the story opens, the top 100 artists' tags load in the background (about 4s) and the "Your sound" card becomes a 25-genre word cloud, with the share of plays it covers. |
| Album covers | Cover Art Archive `release/<mbid>/front-250` (or `-500`), by the MusicBrainz release ID from each scrobble. If that release has no art, MusicBrainz gives the album's release group and its cover is used instead (one lookup per second, only for misses). When a scrobble carries no release ID, the album is looked up by artist and title (edition suffixes like "(Deluxe)" are stripped) and must match exactly. A track never borrows another album's cover. |
| New discoveries | `user.getTopArtists` (all time): an artist is new if almost all of their all-time plays happened this year |

A wrap of 13,000 scrobbles takes about 30 requests and around 7 seconds. The all-time artist list loads alongside the year's scrobbles. Results are cached in localStorage for 6 hours. Times use the viewer's time zone.

URL params: `?u=<username>` starts a wrap automatically, `?y=2025` picks another year, `?debug` exposes `window.__lw`.

## API key
Last.fm refuses any request without an API key. The key identifies the app, not the visitor, and only reads public data. The key is not in this repo: `index.html` has a `__LASTFM_API_KEY__` placeholder.

1. Get a free key at https://www.last.fm/api/account/create
2. Save it in `.lastfm_api_key` (gitignored), or set `LASTFM_API_KEY` in your environment
3. Run `./build.sh`. It writes `dist/index.html` with the key filled in.

## Fork it
Fork, add your key as above, and host `dist/index.html` anywhere static (GitHub Pages, Netlify and so on). The share card footer picks up your URL automatically.

## Develop / deploy (vcent.in)
```
./build.sh && python3 -m http.server 8766 -d dist   # open http://localhost:8766/?u=<username>
./deploy.sh                                         # copies into ../Vcent/lastfm-wrapped/index.html with Jekyll front matter + analytics
```
`deploy.sh` is specific to my setup. It copies the page into my site repo, and then I commit and push **only** `lastfm-wrapped/` in the Vcent repo.

## Last.fm API terms
This app follows the [Last.fm API Terms of Service](https://www.last.fm/api/tos):
- **Non-commercial** (3.1): free, with no ads and no payments.
- **No Last.fm images or artwork** (5.1.8): no image is loaded from Last.fm, so avatars are generated tiles. Album covers come from the [Cover Art Archive](https://coverartarchive.org/) (MusicBrainz), looked up by the release ID that Last.fm includes with each scrobble. Albums with no ID or no cover there get a tile generated from the name.
- **Credit and links** (2.7, 4.2): "Powered by AudioScrobbler" and a link to the terms appear on the page and on the share card. Users link to their Last.fm profile, and artists, albums and tracks link to their Last.fm catalogue pages.
- **Rate limits and caching** (4.3, 4.4): 1,000-scrobble pages (5x fewer requests), at most 5 at a time, backoff on rate-limit errors, and results cached for 6 hours. Nothing is stored on a server.
- **Privacy** (2.8, 5.1.6): only public data is read, and usernames are never sent to analytics.

The MIT license covers this code only. The data stays under Last.fm's terms. If you host a copy, the terms apply to you with your own API key, including clause 2.7's requirement that Last.fm approve public pages.

Not affiliated with or endorsed by Last.fm.

## License
MIT
