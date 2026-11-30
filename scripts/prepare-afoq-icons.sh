#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ASSETS="$ROOT/SimpleLogin/SimpleLogin/Assets.xcassets"
SOURCE="$ASSETS/LogoWithoutName.imageset/AfoqMail.jpg"
ICONS="$ASSETS/AppIcon.appiconset"

test -f "$SOURCE"
# Use the uploaded, tightly cropped opaque source to replace every existing icon size.
for target in "$ICONS"/*.png; do
    size="$(basename "$target" .png)"
    [[ "$size" =~ ^[0-9]+$ ]] || continue
    /usr/bin/sips -s format png -z "$size" "$size" "$SOURCE" --out "$target" >/dev/null
done
test -s "$ICONS/1024.png"
test -s "$ICONS/180.png"
