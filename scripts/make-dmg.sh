#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [ ! -d "$ROOT/dist/抹茶小镇.app" ]; then bash "$ROOT/scripts/build-mac.sh"; fi
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
/usr/bin/ditto --norsrc "$ROOT/dist/抹茶小镇.app" "$STAGE/抹茶小镇.app"
ln -s /Applications "$STAGE/Applications"
cp "$ROOT/安装说明.txt" "$STAGE/安装说明.txt"
hdiutil create -volname '抹茶小镇 莓果新装' -srcfolder "$STAGE" -ov -format UDZO "$ROOT/dist/PiggyMatchaTown-3.2.0-mac-universal.dmg"
