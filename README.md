# Media Downloader

Media Downloader is a native macOS application for downloading video or
converting media to MP3 with yt-dlp and FFmpeg. It is the graphical successor
to the original `bin/ytd` terminal tool.

## Features

- Native SwiftUI interface; no Terminal or Homebrew required for users
- Clipboard URL detection
- Dynamic 4K/1440p/1080p/720p choices based on the pasted URL
- Resolution-labelled filenames so 4K and 1080p copies can coexist
- QuickTime-compatible H.264/AAC for fast downloads up to 1080p
- Automatic HEVC/AAC conversion when higher resolutions require it
- Clear conversion notice, confirmation, and separate conversion progress
- MP3 conversion with selectable quality
- Download progress, cancellation, completion, and readable errors
- Custom download directory
- Optional playlist support
- Sequential QuickTime conversion for full high-resolution playlists
- Per-playlist progress, partial-failure summaries, and preflight confirmation
- Optional reveal in Finder after completion
- Japanese and English interfaces
- Bundled yt-dlp and FFmpeg in release builds

## Version 1.2.4

This build uses yt-dlp 2026.12.12 and imageio-ffmpeg 0.8.2. The FFmpeg
executables are 9.0 for Apple Silicon and 9.0.2 for Intel. Settings shows
the bundled versions. For icon alternatives, run
`ICON_DESIGN=D ./scripts/build-app.sh arm64` with A, B (default), C or D.
The Dock, download screen and About panel use the same artwork.

## Install the trial release

Visit [GitHub Releases](https://github.com/N3PP4/media-downloader/releases)
and select the package for your Mac. Version 1.2.4 uses ZIP archives.

- **Apple silicon (M-series)** — `Media-Downloader-1.2.4-Apple-Silicon.zip`. Runs natively without Rosetta.
- **Intel** — `Media-Downloader-1.2.4-Intel.zip`.

Quit any previous version, unzip the package and drag Media Downloader into
Applications. The Japanese and English PDFs in `Manuals` cover first launch.
Skip the DMG step when using ZIP packages.

Version 1.2.4 supports macOS Monterey 12 or later. In Settings > About,
"Check for updates" compares the installed version with published GitHub
releases and opens the download page when an update is available.

This trial release is ad-hoc signed for testing, not notarized with an
Apple Developer ID. Gatekeeper can warn when this build is transferred to a
different Mac. The bundled manuals explain how to allow only Media Downloader
to open. Complete the Developer ID signing and notarization checklist in
[`docs/DISTRIBUTION.md`](docs/DISTRIBUTION.md) before publishing it broadly.

## Use

1. Copy a supported media URL, or paste it into the URL field.
2. Select Video or MP3 and choose the desired quality.
3. Choose a destination folder if needed.
4. Select Download.

Use only media you are authorized to download. Website terms and copyright
rules still apply.

Best quality is not capped at 4K. When detected, 4320p is shown as 8K and other
higher resolutions use their numeric label (for example, 5760p or 8640p).
Availability and successful conversion depend on the source and the Mac; this
does not guarantee that every Mac can convert every resolution. The included
v1.2.2 first-launch PDF guides remain applicable to this release.

### When YouTube asks you to sign in

`Sign in to confirm you're not a bot` is a verification response from YouTube,
not a resolution or conversion error. First check that the video plays in a
browser where you are signed in. If the app displays this error, you can choose
**Retry with a signed-in browser** and select Chrome, Safari, or Firefox. This
is a one-time, opt-in retry: normal downloads do not read browser cookies, and
the app does not save them. yt-dlp reads cookies from the selected browser;
using a YouTube account may carry account risk and does not guarantee success.
Do not send cookie files, browser profiles, or detailed authentication logs to
others. See the [yt-dlp cookie guidance](https://github.com/yt-dlp/yt-dlp/wiki/Extractors#exporting-youtube-cookies).

## Develop

Requirements:

- Apple Silicon or Intel Mac
- macOS Monterey 12 or later
- Swift 5.9 or later and the macOS Command Line Tools
- Python 3 and internet access the first time bundled tools are prepared

Run all automated checks, including offline MP4 and MP3 downloads:

```sh
./scripts/test.sh all
```

Build the application and DMG:

```sh
./scripts/build-app.sh arm64
./scripts/package-dmg.sh arm64
./scripts/build-app.sh x86_64
./scripts/package-dmg.sh x86_64
```

The build downloads pinned tool versions, verifies SHA-256 checksums, builds
the Swift application in release mode, embeds an architecture-specific FFmpeg
and yt-dlp's upstream dual-architecture macOS executable, and applies an ad-hoc
signature.

## Terminal version

The v0.5 command-line interface is retained:

```sh
./bin/ytd
```

It uses `yt-dlp` and FFmpeg installed on the local machine and downloads to
`~/Downloads`.

## Project structure

```text
Sources/MediaDownloaderCore/       URL validation, command building, parsing
Sources/MediaDownloaderApp/        SwiftUI interface and process management
Sources/MediaDownloaderEntry/      macOS application entry point
Sources/MediaDownloaderCoreTestsRunner/  dependency-free core checks
Sources/MediaDownloaderUISnapshot/ UI snapshot renderer
scripts/                            tests, tool preparation, app/DMG packaging
bin/ytd                             original v0.5 terminal tool
```

## License

Media Downloader is available under the MIT License. Release builds include
separate third-party executables with their own licenses. See
[`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
