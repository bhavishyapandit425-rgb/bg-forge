#!/usr/bin/env bash
set -euo pipefail

ZALITH_DIR="${1:?Usage: $0 <path-to-zalith2-repo>}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

git -C "$ZALITH_DIR" apply "$ROOT_DIR/patches/bg-forge-fast-lowram.patch"

if [ -n "${BG_APP_NAME:-}" ]; then
  sed -i "s|^launcher_app_name=.*|launcher_app_name=${BG_APP_NAME}|" "$ZALITH_DIR/ZalithLauncher/gradle.properties"
fi

if [ -n "${BG_RAM_MB:-}" ]; then
  sed -i "s|intSetting("ramAllocation", 1536|intSetting("ramAllocation", ${BG_RAM_MB}|"     "$ZALITH_DIR/ZalithLauncher/src/main/java/com/movtery/zalithlauncher/setting/GameSettings.kt"
fi

if [ -n "${BG_RENDER_SCALE:-}" ]; then
  sed -i "s|intSetting("resolutionRatio", 75|intSetting("resolutionRatio", ${BG_RENDER_SCALE}|"     "$ZALITH_DIR/ZalithLauncher/src/main/java/com/movtery/zalithlauncher/setting/RendererSettings.kt"
fi

# Replace launcher icons with custom molten-copper voxel anvil icon
rm -f "$ZALITH_DIR/ZalithLauncher/src/main/res/mipmap-anydpi-v26/ic_launcher.xml"       "$ZALITH_DIR/ZalithLauncher/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml"

python3 - "$ROOT_DIR/assets/bg-forge-icon-512.png" "$ZALITH_DIR/ZalithLauncher/src/main/res" << 'PY'
import sys
from pathlib import Path
from PIL import Image

src = Image.open(sys.argv[1]).convert("RGBA")
res = Path(sys.argv[2])
sizes = {
    "mipmap-mdpi": 48,
    "mipmap-hdpi": 72,
    "mipmap-xhdpi": 96,
    "mipmap-xxhdpi": 144,
    "mipmap-xxxhdpi": 192,
}
for folder, px in sizes.items():
    d = res / folder
    if d.is_dir():
        resized = src.resize((px, px), Image.Resampling.LANCZOS)
        resized.save(d / "ic_launcher.webp", "WEBP", quality=92)
        resized.save(d / "ic_launcher_round.webp", "WEBP", quality=92)
        print(f"Installed {px}x{px} icon -> {folder}")
PY

echo "Applied BG Forge fast/low-RAM patch and custom icon cleanly."
