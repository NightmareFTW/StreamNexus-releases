# StreamNexus

StreamNexus is a personal desktop media hub for Windows. Movies, series, live TV, music and books in one app, with stream links from Stremio addons, torrent search through Prowlarr and playback from your Real-Debrid library.

This repository only hosts the Windows installers. The source code is private.

## Download

Get `StreamNexus-Setup-<version>.exe` from the **[latest release](https://github.com/NightmareFTW/StreamNexus-releases/releases/latest)** and run it.

The installer is not code-signed yet, so Windows SmartScreen may show a warning: click **More info → Run anyway**.

Setting it up for the family? Follow the **[quick guide (Portuguese)](docs/family-guide-pt.md)**: install, paste the invite code and PIN, and connect your own Real-Debrid account.

## Updates

The app checks this repository for new versions when it starts. Go to **Settings → Updates → Update now**: it downloads the installer, checks it against the SHA-256 digest GitHub publishes for the file, installs it and reopens the app on its own.

---

## Screenshots

### Home
![Home](screenshots/01-home.png)
Personal greeting, continue watching, release calendar and shelves that keep loading as you scroll.

### Movies
![Movies](screenshots/02-films.png)
Full TMDB movie catalog with featured banners, genres and infinite scroll.

### Series
![Series](screenshots/03-series.png)
Series with season and episode navigation, resume and next-episode countdown.

### Live TV
![Live TV](screenshots/04-tv.png)
Live channels by country from public IPTV lists; offline channels are hidden automatically.

### Music
![Music](screenshots/05-music.png)
Discovery via iTunes and optionally Spotify, with previews, free full-length tracks (Internet Archive, Audius) and one-click album opening in Spotify.

### Books
![Books](screenshots/06-books.png)
Open Library discovery, a reading shelf with stats, history, goals and achievements, and free legal sources (Project Gutenberg, Internet Archive, LibriVox).

### Addons
![Addons](screenshots/07-addons.png)
Any Stremio-compatible addon (Torrentio, TvVoo and others), with catalogs assigned per page.

### Search
![Search](screenshots/08-search.png)
Prowlarr release search by category, sent straight to Real-Debrid.

### Details and streams
![Details](screenshots/09-detail-modal.png)
Cast, trailer, ratings, where to watch in Portugal, your list, and stream links from all your addons.

---

## Features

- **Movies and series** from TMDB, with genres, infinite scroll, a release calendar and notifications when a new episode comes out.
- **Profiles** with avatars and a kids profile; each person has their own history, list and preferences.
- **Built-in player**: plays the file directly when it can, converts it with FFmpeg when it can't, resumes where you stopped, audio track and quality choice (original / 1080p / 720p), next episode with countdown, and **Open in VLC**.
- **Subtitles** from several sources, Portugal Portuguese first, with delay adjustment and "first line is now" alignment.
- **Stremio addons**: paste a `manifest.json` URL; stream links show up in the details panel.
- **Prowlarr + Real-Debrid**: search your indexers and play files that are ready in your Real-Debrid account.
- **Live TV** by country, **music** (iTunes, Spotify, free full tracks), **books and audiobooks**.
- **Family invite**: share the setup with an encrypted invite code plus a PIN sent separately.
- **In-app updates**, verified with SHA-256.
- **Adult tab, off by default.** Only enable it if you are of legal age in your country.

## What you need

Only the services you plan to use, added in **Settings**:

| Service | What it is for |
|---|---|
| **Real-Debrid** (paid, personal) | Play movies and series from torrents |
| **TMDB** | Catalog data and artwork (usually included in the family invite) |
| **Prowlarr** | Search your indexers |
| **OpenSubtitles** (optional) | More subtitle results |
| **Spotify Premium** (optional) | Full music playback inside the app |

## Privacy and disclaimer

API keys and passwords are stored encrypted on your computer.

StreamNexus does not host or distribute media. It shows metadata from public APIs, embeds third-party players and connects to the services you configure. You are responsible for what you access and for following the law and each service's terms.

StreamNexus is an independent project, not affiliated with TMDB, Real-Debrid, Prowlarr, OpenSubtitles, Spotify, Apple, the Internet Archive, Open Library, Project Gutenberg, LibriVox, Audius, iptv-org, castlabs or any site mentioned above.
