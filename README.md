# iPhone Pro Max HDR to SDR Tonemap Toolkit (Windows & FFmpeg)

Convert iPhone 15 Pro / 16 Pro Max 4K60 HDR (Dolby Vision 8.4 / HLG) to Rich Rec.709 SDR ProRes for Windows, After Effects, and Premiere Pro.

[![FFmpeg](https://img.shields.io/badge/FFmpeg-v8.1+-0078D7?logo=ffmpeg&logoColor=white)](https://ffmpeg.org)
[![iPhone](https://img.shields.io/badge/iPhone-15_Pro_/_16_Pro_Max-000000?logo=apple&logoColor=white)](https://apple.com)
[![After Effects](https://img.shields.io/badge/After_Effects-ProRes_422_LT-CC77FF?logo=adobeaftereffects&logoColor=white)](https://adobe.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## Overview

### The Problem
iPhone 15 Pro and 16 Pro Max capture footage in 10-bit **Dolby Vision 8.4 / HLG / Rec.2020**. When imported into Windows NLEs (After Effects, Premiere Pro, DaVinci) or players without strict color management, the footage appears **washed out, grey, overexposed, or blurry**.

### The Solution
This toolkit uses **FFmpeg with `libplacebo` (Mobius Tone Mapping + Perceptual Gamut Mapping)** to accurately map iPhone HDR highlights into standard Rec.709 SDR — preserving rich color saturation, maintaining crisp UI text on bright modal elements, and preventing highlight clipping on PC monitors.

---

## Before / After Comparison

Real-world test shot on **iPhone 15 Pro Max 4K60 HDR** converted via `tonemap_prores.bat`:

![Before and After — HDR vs SDR709 tonemap](screenshots/result.jpg)

* **Left:** Raw HDR source (washed out, grey background, flat contrast on SDR display)
* **Right:** After `tonemap_prores.bat` — rich Rec.709 colors, vivid sunset, sharp text on UI modals

---

## MPV Player / Input vs Output Verification

Tested side-by-side in **MPV Player** (color-managed player with Rec.709 rendering):

![Input vs Output in MPV Player](screenshots/comparison_mpv.jpg)

* **Left:** `IMG_1383.MOV` — raw iPhone HDR
* **Right:** `IMG_1383_SDR709_v1.mov` — after tonemapping (vivid orange sunset, clean modal text, accurate color depth)

---

## Terminal & Batch Queue Mode

The batch scripts feature a matrix-green ASCII terminal banner, queue counter, and real-time FFmpeg encoding stats:

![Terminal — hdr-tools batch queue in action](screenshots/terminal.jpg)

---

## Quick Start (Drag & Drop)

### 1. Prerequisites
Ensure `ffmpeg` is installed (recommended: **Gyan Full Build** with `libplacebo` support). If `ffmpeg` is not in your system PATH, place `ffmpeg.exe` directly in this directory next to the `.bat` files.

> **USB Transfer Warning (iOS):**  
> If transferring video via USB cable with iOS setting set to "Automatic", iPhone forces an uncompressed/lossy conversion.  
> **On iPhone:** `Settings` -> `Photos` -> `Transfer to Mac or PC` -> Select **`Keep Originals`**.  
> *When sending via Telegram, send strictly as a "File / Document" to avoid quality compression.*

### 2. Usage
1. Select one or multiple raw `.MOV` iPhone clips.
2. **Drag and drop them directly onto `tonemap_prores.bat`** (or `tonemap_hevc10.bat`).
3. The script will process all queued files sequentially and export `*_SDR709_v1.mov` in the source folder.
4. Import `*_SDR709_v1.mov` into After Effects — footage scrubs smoothly at 60 FPS with accurate Rec.709 color response.

---

## Recommended Video Player — MPV

Verify converted footage using **[MPV Player](https://mpv.io/)**. It is the only widely available Windows player that correctly respects `bt709` color metadata from `.mov` files without introducing artificial gamma shifts.

Standard Windows media players (Movies & TV, Windows Media Player, FastViewer) often ignore embedded color profiles, making highlights appear 10–15% brighter than encoded.

* **Download MPV:** https://mpv.io/installation/

---

## Recommended Monitor Preset — Rec.709

For accurate color evaluation on calibrated studio monitors (e.g. ASUS ProArt, Dell UltraSharp, BenQ DesignVue), set your monitor's OSD preset to **Rec.709 Mode** (BT.709 / Gamma 2.4).

While **sRGB mode** uses Gamma 2.2 designed for bright office environments, **Rec.709 mode** applies Gamma 2.4 (BT.1886) broadcast standard curves. This deepens shadows, enhances midtone contrast, and delivers rich, cinematic color saturation in dimmed editing environments — matching what viewers experience on iOS and OLED mobile displays.

---

## Script Profiles

* **`tonemap_prores.bat` (Recommended for Editing):**  
  Converts to **ProRes 422 LT (`yuv422p10le`)**. CPU-native 60 FPS timeline scrubbing in After Effects & Premiere Pro without GPU decoding bottlenecks. Output: `*_SDR709_v1.mov`

* **`tonemap_hevc10.bat` (Storage Optimization):**  
  Converts to **HEVC 10-bit MP4 (`-tag:v hvc1`)**. 10x smaller file sizes, ideal for archival or direct upload. Output: `*_SDR709_v1.mp4`

---

## Technical Specifications

| Parameter | Value |
|---|---|
| Tone Mapping Algorithm | `mobius` via `libplacebo` |
| Gamut Mapping Mode | Perceptual (`gamut_mode=perceptual`) |
| Input Color Space | Rec.2020 / HLG / Dolby Vision 8.4 |
| Output Color Space | Rec.709 SDR |
| ProRes Profile | 422 LT (`yuv422p10le`) |
| HEVC CRF | 16 (near-lossless) |
| Fallback Pipeline | `zscale + mobius (npl=220)` if `libplacebo` is missing |

---

## License

MIT License. Free for personal and commercial use.
