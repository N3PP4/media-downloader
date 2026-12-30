## Media Downloader v1.2.4 試用版

### 変更点

- 内蔵の yt-dlp を 2026.12.12 に、FFmpeg を Apple シリコン版では 9.0、Intel 版では 9.0.2 に更新しました。設定画面で各ツールのバージョンを確認できます。
- Dock、ダウンロード画面、「このアプリについて」のアイコンを白とオレンジのデザインに統一しました。

### インストール

macOS Monterey 12 以降に対応しています。お使いの Mac に合う ZIP をダウンロードしてください。

- **Apple シリコン（M1 以降）** — `Media-Downloader-1.2.4-Apple-Silicon.zip`。Rosetta は不要です。
- **Intel Mac** — `Media-Downloader-1.2.4-Intel.zip`

起動中の旧版を終了し、ZIP を展開して `Media Downloader.app` を「アプリケーション」にドラッグしてください。今回は ZIP 形式です。同梱の `Manuals` にある初回起動ガイドは旧版のため、DMG を開く手順は省略してください。

Apple Developer ID での署名・公証前の試用版です。Intel Mac 実機での検証は未完了です。動画ファイルの直接 URL では画質を事前に取得できず、保存名の解像度が `NA` になる場合があります。

---

## English

This release updates yt-dlp to 2026.12.12 and FFmpeg to 9.0 on Apple silicon or 9.0.2 on Intel. Settings now shows both bundled versions. The Dock, download screen and About panel share a new white and orange icon.

For macOS Monterey 12 or later, choose the Apple Silicon ZIP for M-series Macs or the Intel ZIP for Intel Macs. The Apple Silicon build runs natively without Rosetta. Quit the older app, unzip the package and drag `Media Downloader.app` into Applications. Skip the DMG step in the included first-launch guides.

This trial is ad-hoc signed and has not been notarized. Testing on physical Intel hardware is pending. Some direct media URLs do not expose the resolution in advance, so the filename may contain `NA`.
