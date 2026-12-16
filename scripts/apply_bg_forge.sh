#!/usr/bin/env bash
set -euo pipefail

ZALITH_DIR="${1:?Usage: $0 <path-to-zalith2-repo>}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

python3 - "$ZALITH_DIR" "${BG_APP_NAME:-BG Forge}" "${BG_RAM_MB:-1536}" "${BG_RENDER_SCALE:-75}" << 'PY'
import re
import sys
from pathlib import Path

z = Path(sys.argv[1])
app_name = sys.argv[2]
ram_mb = sys.argv[3]
render_scale = sys.argv[4]

# 1. ZalithLauncher/gradle.properties (branding)
gp = z / "ZalithLauncher/gradle.properties"
gt = gp.read_text(encoding="utf-8")
gt = re.sub(r"^launcher_name=.*$", "launcher_name=BGForge", gt, flags=re.M)
gt = re.sub(r"^launcher_app_name=.*$", f"launcher_app_name={app_name}", gt, flags=re.M)
gt = re.sub(r"^launcher_short_name=.*$", "launcher_short_name=BGF", gt, flags=re.M)
gp.write_text(gt, encoding="utf-8")

# 2. ZalithLauncher/build.gradle.kts (unique package ID)
bg = z / "ZalithLauncher/build.gradle.kts"
bt = bg.read_text(encoding="utf-8")
bt = re.sub(
    r'applicationId\s*=\s*zalithPackageName\s*\r?\n\s*applicationIdSuffix\s*=\s*"\.v2"',
    'applicationId = "dev.bhavishya.bgforge"',
    bt,
    count=1,
)
bg.write_text(bt, encoding="utf-8")

# 3. GameSettings.kt (Low-RAM 1536 MB default + low-pause G1GC + StringDeduplication)
gs = z / "ZalithLauncher/src/main/java/com/movtery/zalithlauncher/setting/GameSettings.kt"
gst = gs.read_text(encoding="utf-8")
gst = re.sub(
    r'intSetting\("ramAllocation",\s*null,\s*min\s*=\s*256\)',
    f'intSetting("ramAllocation", {ram_mb}, min = 256)',
    gst,
    count=1,
)
gst = re.sub(
    r'stringSetting\("jvmArgs",\s*""\)',
    'stringSetting("jvmArgs", "-XX:+UseG1GC -XX:+UnlockExperimentalVMOptions -XX:G1NewSizePercent=20 -XX:G1ReservePercent=20 -XX:MaxGCPauseMillis=35 -XX:G1HeapRegionSize=16M -XX:+UseStringDeduplication -XX:SoftRefLRUPolicyMSPerMB=0")',
    gst,
    count=1,
)
gs.write_text(gst, encoding="utf-8")

# 4. RendererSettings.kt (75% render scale + Sustained Performance Mode)
rs = z / "ZalithLauncher/src/main/java/com/movtery/zalithlauncher/setting/RendererSettings.kt"
rst = rs.read_text(encoding="utf-8")
rst = re.sub(
    r'intSetting\("resolutionRatio",\s*100,\s*25\.\.300\)',
    f'intSetting("resolutionRatio", {render_scale}, 25..300)',
    rst,
    count=1,
)
rst = re.sub(
    r'boolSetting\("sustainedPerformance",\s*false\)',
    'boolSetting("sustainedPerformance", true)',
    rst,
    count=1,
)
rs.write_text(rst, encoding="utf-8")

print("Patched gradle.properties, build.gradle.kts, GameSettings.kt, and RendererSettings.kt cleanly.")
PY

# Replace launcher icons with custom molten-copper voxel anvil icon
rm -f "$ZALITH_DIR/ZalithLauncher/src/main/res/mipmap-anydpi-v26/ic_launcher.xml" \
      "$ZALITH_DIR/ZalithLauncher/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml"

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

echo "Applied BG Forge fast/low-RAM settings and custom icon cleanly."
