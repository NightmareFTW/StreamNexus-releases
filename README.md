# StreamNexus

**English** · [Português](README.pt.md)

StreamNexus is a personal desktop media hub for Windows and Mac (Apple Silicon). Movies, series, live TV, music and books in one app, with stream links from Stremio addons, torrent search through Prowlarr and playback from your Real-Debrid library.

This repository only hosts the installers (Windows and Mac). The source code is private.

## Download

### Windows

1. Open the **[latest release](https://github.com/NightmareFTW/StreamNexus-releases/releases/latest)**.
2. Under **Assets**, click `StreamNexus-Setup-<version>.exe` to download it.
3. Run it and follow the installer.

The installer is not code-signed yet, so Windows SmartScreen may show a warning: click **More info → Run anyway**.

### Mac (Apple Silicon: M1 or newer)

1. Open the **[releases page](https://github.com/NightmareFTW/StreamNexus-releases/releases)** and pick the newest version that has `StreamNexus-<version>-arm64.dmg` under **Assets** (not every version has a Mac build). Download it.
2. Open the `.dmg` and drag **StreamNexus** onto **Applications**.
3. Open StreamNexus from Applications. The app is not signed by Apple, so the first time macOS blocks it: click **Done**, go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway** next to the StreamNexus message, then confirm. You only do this once.

If macOS says the app "is damaged and can't be opened", open **Terminal**, run `xattr -cr /Applications/StreamNexus.app` and open it again. Intel Macs are not supported.

New to StreamNexus? Follow the **[installation and first steps guide (Portuguese)](docs/user-guide-pt.md)**. Much of the app works right away, with no accounts. The old family guide is [archived](docs/archive/family-guide-pt.md).

## Updates

The app checks this repository for new versions when it starts. Go to **Settings → Updates → Update now**: it downloads the installer, checks it against the SHA-256 digest GitHub publishes for the file, installs it and reopens the app on its own. On a Mac the app downloads and checks the new `.dmg` and opens it: drag StreamNexus onto Applications again to replace the old copy.

---

## Screenshots

### Home
![Home](screenshots/01-home.png)
Personal greeting, release calendar grouped by day, suggestions and a music widget that follows what plays in the Music tab.

### Movies
![Movies](screenshots/02-films.png)
Full TMDB movie catalog with featured banners, genres and infinite scroll.

### Series
![Series](screenshots/03-series.png)
Series with season and episode navigation, resume and next-episode countdown.

### Live TV and TV guide
![Live TV](screenshots/04-tv.png)
Live channels by country, with a programme guide for about 70 countries: what is on now, a grid (from yesterday up to a week ahead in Portugal, two to three days elsewhere) and reminders. Past RTP shows can be watched again in RTP Play.

### Music
![Music](screenshots/05-music.png)
A Spotify-style music tab with search, albums, your playlists and liked songs, Spotify playlist import, previews, and full playback with Spotify Premium.

### Books
![Books](screenshots/06-books.png)
Open Library discovery and a reading shelf with stats, history, goals and achievements.

### Free book sources
![Book sources](screenshots/11-book-sources.png)
Free, legal sources for each book (Internet Archive, Open Library, Project Gutenberg, Standard Ebooks, Wikisource, HathiTrust, LibriVox, and your own OPDS catalogs), with one-click "Read now".

### Book reader
![Book reader](screenshots/12-book-reader.png)
In-app EPUB and PDF reader: two pages side by side, themes, font size, contents, and read aloud.

### Addons
![Addons](screenshots/07-addons.png)
Any Stremio-compatible addon. **Torrentio** and **PlavioHD** come pre-installed, so stream links work from the first start; add others (TvVoo and more) with a `manifest.json` URL. Catalogs go to the page you choose, one by one or all at once, and OPDS book catalogs live here too.

### Workshop
![Workshop](screenshots/13-workshop.png)
Each profile picks its own look: menu position, catalog style, how a title opens, colour schemes (dark, light, high contrast) and ready-made styles inspired by how popular services are organised. Hover an option to preview it.

![Workshop, light scheme](screenshots/14-workshop-light.png)

### Search
![Search](screenshots/08-search.png)
One search across movies and series.

### Details
![Details](screenshots/09-detail-modal.png)
Ratings, trailer, where to watch in Portugal, your list, and stream links from your addons.

### Settings
![Settings](screenshots/10-settings.png)
Updates, title language, invites, streaming services, connections, account and credits.

---

## Features

- **Movies and series** from TMDB, with genres, infinite scroll, a release calendar and notifications when a new episode comes out.
- **Profiles** with avatars and a kids profile; each person has their own history, list and preferences, optionally synced with **Trakt** both ways (watched, in progress, watchlist).
- **App language**: Portuguese (Portugal), English, Spanish, French or German, for the whole app. Plus **interface size**, **couch mode** (arrow keys or a remote) and a **saga** row on a film's page.
- **Built-in player**: plays the file directly when it can, converts it with FFmpeg when it can't, resumes where you stopped, audio track and quality choice (original / 1080p / 720p), next episode with countdown, and **Open in VLC**.
- **Workshop**: give each profile its own layout, colours and font, with ready-made styles and a live preview.
- **Subtitles** from OpenSubtitles, SubDL and LegendasDivx.pt, Portugal Portuguese first. **Automatic sync** listens to the audio and fixes out-of-sync subtitles; manual delay controls are still there. Optional **translation to Portugal Portuguese** with your own free Gemini key.
- **Stremio addons**: Torrentio and PlavioHD pre-installed; paste a `manifest.json` URL for more. Stream links show up in the details panel, episode by episode for series.
- **Less dependent on Real-Debrid**: if Real-Debrid fails, the player tries a direct addon link. You can also untick **Real-Debrid** in "Addon streams" to play torrents with the built-in P2P player (your IP is then visible to other peers).
- **Prowlarr + Real-Debrid**: search your indexers and play files that are ready in your Real-Debrid account.
- **Live TV** by country, with a **TV guide** for about 70 countries (on now, grid, reminders) and RTP Play catch-up for RTP channels.
- **Music** like Spotify: search, albums, your own playlists and liked songs, Spotify playlist import, previews and full playback with Premium.
- **Books and audiobooks**: free legal sources, your own OPDS catalogs (Calibre-Web, Kavita, Komga…), and an **in-app EPUB/PDF reader** with read aloud.
- **Optional account** to keep your household's profiles on any PC, and an **invite code** to share your setup (encrypted, with a PIN sent separately).
- **Contact the administrator**: with a StreamNexus account, send a message from Settings → Contact and read the replies there. Only you and the administrator can see them.
- **In-app updates**, verified with SHA-256.
- **Christmas**: from 1 December to 6 January, a hat on the logo and snow at the top of the window (turn it off in Settings → General).
- **Adult tab, off by default.** Only enable it if you are of legal age in your country.

## What you need

Nothing to start: TV, music previews, free books, subtitles and the pre-installed addons work without accounts. Add only the services you plan to use, in **Settings**:

| Service | What it is for |
|---|---|
| **Real-Debrid** (paid, personal) | Play movies and series from torrents |
| **TMDB** (optional) | Catalog data and artwork. A key is already included; add your own only if you want |
| **Prowlarr** | Search your indexers |
| **OpenSubtitles** (optional) | More subtitle results |
| **SubDL**, **LegendasDivx.pt** (optional) | More Portuguese subtitles |
| **Gemini** (optional, free key) | Translate subtitles to Portugal Portuguese |
| **Spotify Premium** (optional) | Full music playback inside the app |

## Troubleshooting

**Books stays on "Loading…" or says it couldn't connect to Open Library.** Some internet providers block `openlibrary.org`, where the books come from. Switch your computer's DNS to Cloudflare. Windows: **Settings → Network & internet →** your connection (Wi-Fi or Ethernet) **→ DNS server assignment → Edit → Manual**. Turn on **IPv4** (`1.1.1.1` and `1.0.0.1`) and **IPv6** (`2606:4700:4700::1111` and `2606:4700:4700::1001`); under "DNS over HTTPS" choose **On (automatic template)** and leave "Fallback to plaintext" off. Save and restart the app. If you use both Wi-Fi and cable, repeat for each. You can also change the DNS on your router, for the whole house.

## Privacy and disclaimer

See the [privacy policy](PRIVACY.md).

StreamNexus uses Trakt but is not endorsed or certified by Trakt.

API keys and passwords are stored encrypted on your computer.

StreamNexus does not host or distribute media. It shows metadata from public APIs, embeds third-party players and connects to the services you configure. You are responsible for what you access and for following the law and each service's terms.

StreamNexus is an independent project, not affiliated with TMDB, Real-Debrid, Prowlarr, OpenSubtitles, SubDL, LegendasDivx.pt, Google, Netflix, Disney+, HBO Max, Prime Video, SkyShowtime, Spotify, Apple, the Internet Archive, Open Library, Project Gutenberg, Standard Ebooks, Wikisource, HathiTrust, LibriVox, Audius, iptv-org, M3UPT, RTP, castlabs or any site mentioned above.
