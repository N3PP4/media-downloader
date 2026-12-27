#!/bin/zsh
set -euo pipefail

repo_dir=${0:A:h:h}
iconset_dir="$repo_dir/.build/AppIcon.iconset"
output_icns=${1:-"$repo_dir/.build/AppIcon.icns"}

mkdir -p "$iconset_dir" "${output_icns:h}"

design=${ICON_DESIGN:-B}
case "$design" in A|B|C|D) ;; *) echo "Choose ICON_DESIGN=A, B, C or D" >&2; exit 2 ;; esac
swift "$repo_dir/scripts/generate-icon.swift" "$iconset_dir" "$repo_dir/Resources/Icons/$design.png" "$output_icns"

echo "Generated $output_icns"
