# About BG Forge (Unofficial Modified Build)

**BG Forge** (`dev.bhavishya.bgforge`) is an unofficial, fast, low-RAM modified Android launcher for **Minecraft: Java Edition & NeoForge**, customized by **Bhavishya** for ARM64 phones (including Vivo T2 5G / Snapdragon 695).

## Built for Real NeoForge Mods + Low RAM
- **Real NeoForge & Kotlin for Forge Support:** Includes ARM64 OpenJDK 21/25, LWJGL 3.3.6, and MobileGlues/Turnip Vulkan renderers so real NeoForge `.jar` mods and modded NeoForge servers work out of the box.
- **Low-RAM JVM Tuning:** Defaults to `1536 MB` heap with G1GC + `-XX:+UseStringDeduplication` + `-XX:MaxGCPauseMillis=35` + `-XX:SoftRefLRUPolicyMSPerMB=0` to cut modded RAM usage and stop lag spikes.
- **High-FPS Mobile Defaults:** Defaults to `75%` render scale (44% less GPU load on Adreno 619) and Android Sustained Performance Mode to avoid thermal throttling.

## Credits
- **Customization & Low-RAM Tuning:** Bhavishya
- **Upstream Base:** ZalithLauncher2 (`https://github.com/ZalithLauncher/ZalithLauncher2`) by MovTery & contributors, powered by PojavLauncher core.

## Disclaimer
Unofficial community modification. **NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG AB OR MICROSOFT.**
