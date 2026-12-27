# Changelog

All notable changes to Media Downloader are documented here.

## 1.2.4 - 2026-12-27

- Update yt-dlp to 2026.12.12 and imageio-ffmpeg to 0.8.2 (FFmpeg 9.0 on
  Apple Silicon and 9.0.2 on Intel). Include architecture-specific notices.
- Show the bundled tool versions in Settings.
- Use the new white and orange icon in the Dock, download header and About panel.

## 1.2.3 - 2026-09-27

### Added

- Explain YouTube sign-in verification failures in Japanese and English.
- Offer a one-time, opt-in retry with a selected signed-in browser when YouTube
  requires verification. Normal downloads never read browser cookies.

### Changed

- Correct the best-quality, resolution notice, and confirmation labels for 8K
  and higher sources. 4320p is labelled 8K; other nonstandard resolutions retain
  their actual numeric value rather than being rounded down to 4K.
- Keep maximum-quality downloads uncapped; actual availability and conversion
  support still depend on the source and the Mac.
- Distinguish YouTube verification failures from ordinary quality inspection
  failures, without implying that changing resolution will fix authentication.

## 1.2.2 - 2026-09-23

### Added

- Add a Japanese/English update check in Settings > About. It compares the
  installed app version with published GitHub releases and opens the latest
  release page for manual download.

### Changed

- Update the bundled yt-dlp executable and its third-party notices to
  2026.08.19.
- Refresh both first-launch manuals for the new app version.

## 1.2.1 - 2026-08-05

### Added

- Add separate Apple Silicon and Intel application and DMG builds.
- Add an Intel software HEVC fallback when VideoToolbox conversion is
  unavailable.
- Show the supported OS, current build architecture, and developer in About.
- Keep all quality choices available with a clear notice when URL inspection
  cannot determine the available formats.

### Changed

- Support macOS Monterey 12 or later.
- Label automatic maximum quality with the detected resolution, such as
  `最高画質（4K）` or `Best quality (4K)`.
- Remove the tagline below the application name.

## 1.2.0 - 2026-08-05

### Added

- Download and sequentially convert every item in high-resolution playlists.
- Show playlist item counts, combined progress, preflight confirmation, and
  success/failure summaries while continuing after individual failures.
- Add a default-on setting for playlist preflight confirmation.

### Changed

- Reorganize Settings into Display, Download Settings, Bundled Tools, and About.
- Clarify playlist behavior and that yt-dlp and FFmpeg are bundled with the app.
- Align every checkbox setting to the same leading edge.

## 1.1.1 - 2026-08-05

### Fixed

- Make `Maximum resolution (Auto)` download the source's true maximum
  resolution instead of silently limiting the QuickTime-compatible path to
  1080p.
- Show the source maximum and current selected resolution separately so the
  resulting resolution and conversion requirement are explicit.
- Include the resolution in video filenames so downloading a new quality does
  not get skipped because another quality already exists.

## 1.1.0 - 2026-08-05

### Added

- Inspect available formats after a URL is pasted and show the source's
  available 4K, 1440p, 1080p, and 720p choices.
- Automatically convert AV1/Opus high-resolution downloads to QuickTime-ready
  HEVC (`hvc1`) and AAC using VideoToolbox hardware encoding.
- Show an inline conversion-time notice and confirmation dialog for choices
  that require conversion.
- Show separate downloading and QuickTime conversion progress.

### Changed

- Keep 1080p and lower H.264/AAC downloads on the faster no-conversion path.

## 1.0.1 - 2026-08-05

### Fixed

- Prefer H.264 video and AAC audio so downloaded MP4 files play correctly in
  QuickTime Player.
- Remove misleading 4K and 1440p choices while QuickTime-compatible YouTube
  formats are generally limited to 1080p.
- Migrate previously saved 4K/1440p settings to the compatible best setting.

## 1.0.0 - 2026-08-05

### Added

- Native SwiftUI macOS application.
- Video downloads using the best available quality, with optional 4K, 1440p,
  1080p, and 720p limits.
- MP3 conversion with three quality levels.
- Clipboard URL detection and a dedicated paste action.
- Download progress, current title, cancellation, completion, and error states.
- Custom destination folders with persistent settings.
- Optional full-playlist downloads.
- Optional automatic Finder reveal after completion.
- Japanese and English interface languages.
- Bundled, checksum-verified yt-dlp and FFmpeg executables for Apple Silicon.
- Ad-hoc signed `.app` and compressed `.dmg` build pipeline.
- Offline video and MP3 integration tests plus UI snapshot rendering.

### Retained

- The v0.5 terminal script remains available at `bin/ytd`.

## 0.5.0 - 2026-07-31

- Added working best-quality video and MP3 download modes.
- Added clipboard URL detection.
- Set Downloads as the destination directory.
- Ignored user yt-dlp configuration for predictable behavior.
