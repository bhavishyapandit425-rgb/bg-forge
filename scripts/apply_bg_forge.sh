#!/usr/bin/env bash
set -euo pipefail

ZALITH_DIR="${1:?Usage: $0 <path-to-zalith2-repo>}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

python3 - "$ZALITH_DIR" <<'PY'
import os
import re
import sys
from pathlib import Path

root = Path(sys.argv[1]) / "ZalithLauncher"
app_name = os.environ.get("BG_APP_NAME", "BG Forge")
ram_mb = int(os.environ.get("BG_RAM_MB", "1536"))
render_scale = int(os.environ.get("BG_RENDER_SCALE", "75"))

if not app_name.strip() or "\n" in app_name or "\r" in app_name:
    raise SystemExit("BG_APP_NAME must be a non-empty single line")
if ram_mb < 256:
    raise SystemExit("BG_RAM_MB must be at least 256")
if not 25 <= render_scale <= 300:
    raise SystemExit("BG_RENDER_SCALE must be between 25 and 300")


def update(path, pattern, replacement, description):
    source = path.read_text()
    result, count = re.subn(pattern, replacement, source, count=1, flags=re.MULTILINE)
    if count != 1:
        raise SystemExit(f"Could not find {description} in {path}")
    path.write_text(result)


update(
    root / "build.gradle.kts",
    r'^([ \t]*)applicationId = [^\n]+(?:\n[ \t]*applicationIdSuffix = "[^"]+")?',
    r'\1applicationId = "dev.bhavishya.bgforge"',
    "default application ID",
)

properties = root / "gradle.properties"
update(
    properties,
    r"^launcher_name=.*$",
    "launcher_name=BGForge",
    "launcher_name property",
)
update(
    properties,
    r"^launcher_app_name=.*$",
    lambda _: "launcher_app_name=" + app_name,
    "launcher_app_name property",
)
update(
    properties,
    r"^launcher_short_name=.*$",
    "launcher_short_name=BGF",
    "launcher_short_name property",
)

update(
    root / "src/main/java/com/movtery/zalithlauncher/setting/GameSettings.kt",
    r'^(    val ramAllocation = intSetting\("ramAllocation", )[^,\n]+(, min = 256\))$',
    lambda match: match.group(1) + str(ram_mb) + match.group(2),
    "RAM allocation setting",
)
update(
    root / "src/main/java/com/movtery/zalithlauncher/setting/GameSettings.kt",
    r'^(    val jvmArgs = stringSetting\("jvmArgs", ).*(\))$',
    r'\1"-XX:+UseG1GC -XX:+UnlockExperimentalVMOptions -XX:G1NewSizePercent=20 -XX:G1ReservePercent=20 -XX:MaxGCPauseMillis=35 -XX:G1HeapRegionSize=16M -XX:+UseStringDeduplication -XX:SoftRefLRUPolicyMSPerMB=0"\2',
    "JVM arguments setting",
)
update(
    root / "src/main/java/com/movtery/zalithlauncher/setting/RendererSettings.kt",
    r'^(    val resolutionRatio = intSetting\("resolutionRatio", )\d+',
    lambda match: match.group(1) + str(render_scale),
    "render scale setting",
)
update(
    root / "src/main/java/com/movtery/zalithlauncher/setting/RendererSettings.kt",
    r'^(    val sustainedPerformance = boolSetting\("sustainedPerformance", )(?:true|false)',
    r'\1true',
    "sustained performance setting",
)
PY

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

echo "Applied BG Forge fast/low-RAM settings and custom icon successfully."
