# Third-party notices

The Media Downloader application is MIT-licensed. Release builds also contain
the following separately distributed command-line programs in
`Contents/Resources/bin`.

## yt-dlp

- Project: <https://github.com/yt-dlp/yt-dlp>
- Bundled version: 2026.12.12
- License: The Unlicense, with bundled components under their respective ISC,
  MIT, and other licenses.
- Source and complete notices: <https://github.com/yt-dlp/yt-dlp/tree/2026.12.12>

The corresponding Unlicense text and the official
`THIRD_PARTY_LICENSES.txt` from this release are included in the app at
`Contents/Resources/licenses`. The executable is distributed without
modification other than application code signing.

## FFmpeg

- Project: <https://ffmpeg.org/>
- imageio-ffmpeg 0.8.2 for macOS supplies one executable per package.
- Apple Silicon: [FFmpeg 9.0](https://github.com/FFmpeg/FFmpeg/tree/n9.0), GPL v2 or later.
- Intel: [FFmpeg 9.0.2](https://github.com/FFmpeg/FFmpeg/tree/n9.0.2), GPL v3 or later.
- See `licenses/TOOL_VERSIONS.txt` for this package and `ffmpeg -buildconf`
  for its configuration, including libx264, libx265, and libmp3lame.
- FFmpeg license information: <https://ffmpeg.org/legal.html>
- Binary distributor: <https://github.com/imageio/imageio-ffmpeg>

imageio-ffmpeg is distributed under the BSD 2-Clause License. Its license is
included in release builds at `Contents/Resources/licenses/imageio-ffmpeg.txt`.

These tools run as separate processes. They are not linked into the Media
Downloader executable.
