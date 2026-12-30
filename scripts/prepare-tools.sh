#!/bin/zsh
set -euo pipefail

repo_dir=${0:A:h:h}
architecture=${1:-$(uname -m)}
output_dir=${2:-"$repo_dir/.build/vendor-tools/$architecture"}
download_dir="$repo_dir/.build/tool-downloads/$architecture"


yt_dlp_version="2026.12.12"
imageio_version="0.8.2"
yt_dlp_sha256="1f5896e8d8f6a29c97ce1b9831923284cbe852d086a52b9d7286065e5bbed619"
yt_dlp_license_sha256="7e12e5df4bae12cb21581ba157ced20e1986a0508dd10d0e8a4ab9a4cf94e85c"
yt_dlp_third_party_sha256="510233b06ab5222b087d3384ac82ee3f369fde9991fb71e08175d88b72383584"
extract_dir="$repo_dir/.build/tool-extract/$architecture/$imageio_version"

case "$architecture" in
    arm64)
        wheel_url="https://files.pythonhosted.org/packages/dc/4d/6dd3d55215c69761ffcdd5042ac761cc8b70f2777f363e0e7850336523d0/imageio_ffmpeg-0.8.2-py3-none-macosx_12_0_arm64.whl"
        wheel_sha256="113f7c0b6ea4bbc67005ddb0d8b63ed27a35b01c13c79ea9c459442f627aa4f3"
        ffmpeg_sha256="591260c945d0eef150e3bf82b0ef988bd36a9cecc18ff05d6679617159f0a95e"
        ffmpeg_pattern="ffmpeg-macos-aarch64-v9.0"
        ffmpeg_version="9.0"
        gpl_version=2
        ;;
    x86_64)
        wheel_url="https://files.pythonhosted.org/packages/9a/ba/3fec33193ac1ac28eb1a096d753955fa1db6cb09affc9eb935f3f6abbb2f/imageio_ffmpeg-0.8.2-py3-none-macosx_10_13_x86_64.whl"
        wheel_sha256="f9cbd6416cf0238f0e94167d91b3326b22d4588eeae1fd788c2e7cac9fc0c7c5"
        ffmpeg_sha256="a45b462cf91ed89148ae218c4577e30896485d7a6792c3673bcf5f823fa01b63"
        ffmpeg_pattern="ffmpeg-macos-x86_64-v9.0.2"
        ffmpeg_version="9.0.2"
        gpl_version=3
        ;;
    *)
        echo "Unsupported architecture: $architecture" >&2
        echo "Use arm64 for Apple Silicon or x86_64 for Intel." >&2
        exit 1
        ;;
esac

mkdir -p "$output_dir" "$download_dir" "$extract_dir"

yt_dlp_download="$download_dir/yt-dlp-$yt_dlp_version"
if [[ ! -f "$yt_dlp_download" ]]; then
    echo "Downloading yt-dlp $yt_dlp_version…"
    curl --fail --location --show-error \
        "https://github.com/yt-dlp/yt-dlp/releases/download/$yt_dlp_version/yt-dlp_macos" \
        --output "$yt_dlp_download"
fi

actual_yt_dlp_sha=$(shasum -a 256 "$yt_dlp_download" | awk '{print $1}')
if [[ "$actual_yt_dlp_sha" != "$yt_dlp_sha256" ]]; then
    echo "yt-dlp checksum verification failed." >&2
    exit 1
fi

wheel_download="$download_dir/imageio_ffmpeg-$imageio_version.whl"
if [[ ! -f "$wheel_download" ]]; then
    echo "Downloading the FFmpeg $architecture package…"
    curl --fail --location --show-error "$wheel_url" --output "$wheel_download"
fi

actual_wheel_sha=$(shasum -a 256 "$wheel_download" | awk '{print $1}')
if [[ "$actual_wheel_sha" != "$wheel_sha256" ]]; then
    echo "imageio-ffmpeg checksum verification failed." >&2
    exit 1
fi

ditto -x -k "$wheel_download" "$extract_dir"

ffmpeg_source=$(find "$extract_dir/imageio_ffmpeg/binaries" -type f -name "$ffmpeg_pattern" -print -quit)
if [[ -z "$ffmpeg_source" ]]; then
    echo "FFmpeg executable was not found in the downloaded package." >&2
    exit 1
fi

actual_ffmpeg_sha=$(shasum -a 256 "$ffmpeg_source" | awk '{print $1}')
if [[ "$actual_ffmpeg_sha" != "$ffmpeg_sha256" ]]; then
    echo "FFmpeg checksum verification failed." >&2
    exit 1
fi

cp "$yt_dlp_download" "$output_dir/yt-dlp"
cp "$ffmpeg_source" "$output_dir/ffmpeg"
chmod 755 "$output_dir/yt-dlp" "$output_dir/ffmpeg"
lipo "$output_dir/yt-dlp" -verify_arch "$architecture"
actual_ffmpeg_architecture=$(lipo -archs "$output_dir/ffmpeg")
if [[ "$actual_ffmpeg_architecture" != "$architecture" ]]; then
    echo "Unexpected architectures in $output_dir/ffmpeg: $actual_ffmpeg_architecture" >&2
    exit 1
fi

license_source=$(find "$extract_dir" -path '*imageio_ffmpeg-*.dist-info/licenses/LICENSE' -print -quit)
cp "$license_source" "$output_dir/imageio-ffmpeg-LICENSE.txt"

yt_dlp_license="$download_dir/yt-dlp-$yt_dlp_version-LICENSE.txt"
yt_dlp_third_party="$download_dir/yt-dlp-$yt_dlp_version-THIRD_PARTY_LICENSES.txt"
ffmpeg_gpl="$repo_dir/Resources/Licenses/FFmpeg-COPYING.GPLv$gpl_version.txt"

if [[ ! -f "$yt_dlp_license" ]]; then
    curl --fail --location --silent --show-error \
        "https://raw.githubusercontent.com/yt-dlp/yt-dlp/$yt_dlp_version/LICENSE" \
        --output "$yt_dlp_license"
fi
if [[ ! -f "$yt_dlp_third_party" ]]; then
    curl --fail --location --silent --show-error \
        "https://raw.githubusercontent.com/yt-dlp/yt-dlp/$yt_dlp_version/THIRD_PARTY_LICENSES.txt" \
        --output "$yt_dlp_third_party"
fi
[[ $(shasum -a 256 "$yt_dlp_license" | awk '{print $1}') == "$yt_dlp_license_sha256" ]] \
    || { echo "yt-dlp license checksum verification failed." >&2; exit 1; }
[[ $(shasum -a 256 "$yt_dlp_third_party" | awk '{print $1}') == "$yt_dlp_third_party_sha256" ]] \
    || { echo "yt-dlp third-party license checksum verification failed." >&2; exit 1; }
cp "$yt_dlp_license" "$output_dir/yt-dlp-LICENSE.txt"
cp "$yt_dlp_third_party" "$output_dir/yt-dlp-THIRD_PARTY_LICENSES.txt"
cp "$ffmpeg_gpl" "$output_dir/FFmpeg-COPYING.GPL.txt"

{
    echo "yt-dlp $yt_dlp_version"
    echo "FFmpeg $ffmpeg_version (GPLv$gpl_version+)"
    echo "imageio-ffmpeg $imageio_version"
    echo "architecture $architecture"
} > "$output_dir/VERSIONS.txt"

echo "Prepared tools in $output_dir"
