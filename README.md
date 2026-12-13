# BG Forge — Fast, Low-RAM NeoForge Launcher for Android

> **Unofficial Modified Build** created by **Bhavishya** under **GPL-3.0**, based on [ZalithLauncher2](https://github.com/ZalithLauncher/ZalithLauncher2).

**BG Forge** lets you install and play **Minecraft: Java Edition**, **NeoForge**, **Kotlin for Forge**, and **modded NeoForge servers** on Android (`arm64-v8a`)—pre-tuned for **higher FPS, lower RAM usage, and cooler thermals** right out of the box.

## Download
Go to the **[Releases](../../releases)** page and tap **`BG-Forge-v1.0.0-arm64-v8a.apk`** to download and install directly on your Android phone (no unzipping, no GitHub login needed).

## Why Install BG Forge?
- **Runs Real NeoForge Mods & Servers:** Full ARM64 OpenJDK 21/25 + LWJGL 3.3.6 + Turnip/MobileGlues Vulkan support—works with **NeoForge `.jar` mods**, **Kotlin for Forge**, Fabric, Forge, and modded multiplayer servers.
- **Uses Less RAM Automatically:** Ships pre-tuned with a **1536 MB** default heap and low-pause G1GC flags (`-XX:+UseStringDeduplication`, `-XX:MaxGCPauseMillis=35`, `-XX:SoftRefLRUPolicyMSPerMB=0`) to cut modded RAM overhead by ~200-450 MB and reduce stutter spikes.
- **Built for Mid-Range Phones:** Defaults to **75% GPU render scale** (~44% less GPU load on Adreno/Snapdragon chips) and **Sustained Performance Mode** so your phone stays smooth without overheating.
- **Zero Ads & 100% Open Source (GPL-3.0):** Clean `dev.bhavishya.bgforge` package that installs cleanly alongside other launchers.

## Quick Setup (3 Steps)
1. Download **`BG-Forge-*-arm64-v8a.apk`** from **[Releases](../../releases)** and install it.
2. Open **BG Forge**, create an **Offline** or **Microsoft** account, and install your Minecraft + **NeoForge** version in one tap.
3. Drop your NeoForge `.jar` mods into the instance's `mods/` folder and hit **Play**.

**Recommended FPS/RAM mods:** Adding **FerriteCore**, **ModernFix**, and **Sodium** alongside **Kotlin for Forge** cuts RAM usage by another 30-50%.

## Credits & Licensing
- **Author & Tuning:** Bhavishya
- **Upstream Base:** [ZalithLauncher2](https://github.com/ZalithLauncher/ZalithLauncher2) (MovTery & contributors) and PojavLauncher core
- **License:** [GNU GPL v3.0](LICENSE.md) — anyone modifying or redistributing BG Forge must keep credit to **Bhavishya** and upstream contributors and share modified source code under GPL-3.0.

*NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG AB OR MICROSOFT.*
