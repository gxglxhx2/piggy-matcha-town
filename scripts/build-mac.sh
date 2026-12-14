#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
APP="$STAGE/抹茶小镇.app"
mkdir -p "$ROOT/dist"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
xcrun clang -fobjc-arc -O2 -arch arm64 -arch x86_64 -mmacosx-version-min=12.0 -framework Security -framework Cocoa -framework WebKit "$ROOT/Mac/App.m" -o "$APP/Contents/MacOS/Matcha"
cp "$ROOT/Mac/Info.plist" "$APP/Contents/Info.plist"
cp "$ROOT/Mac/Town.icns" "$ROOT/Game/index.html" "$ROOT/Game/Three-License.txt" "$APP/Contents/Resources/"
xattr -cr "$APP"
codesign --force --deep --sign - "$APP"
codesign --verify --deep --strict "$APP"
COPYFILE_DISABLE=1 /usr/bin/ditto --norsrc -c -k --keepParent "$APP" "$ROOT/dist/PiggyMatchaTown-3.2.0-mac-universal.zip"
/usr/bin/ditto --norsrc "$APP" "$ROOT/dist/抹茶小镇.app"
printf 'Built %s\n' "$APP"
