# iPhone Pro Max HDR → SDR Tonemap Toolkit (Windows & FFmpeg) 📱🎬

> **Convert iPhone 15 Pro / 16 Pro Max 4K60 HDR (Dolby Vision 8.4 / HLG) to Rich Rec.709 SDR ProRes for Windows, After Effects, and Premiere Pro.**

[![FFmpeg](https://img.shields.io/badge/FFmpeg-v8.1+-0078D7?logo=ffmpeg&logoColor=white)](https://ffmpeg.org)
[![iPhone](https://img.shields.io/badge/iPhone-15_Pro_/_16_Pro_Max-000000?logo=apple&logoColor=white)](https://apple.com)
[![After Effects](https://img.shields.io/badge/After_Effects-ProRes_422_LT-CC77FF?logo=adobeaftereffects&logoColor=white)](https://adobe.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## 📌 Problem & Solution / Проблема и решение

**The Problem:** iPhone 15 Pro / 16 Pro Max records video in 10-bit **Dolby Vision 8.4 / HLG / Rec.2020**. When imported into Windows video editors (After Effects, Premiere Pro, DaVinci) or players without color management, the footage appears **washed out, grey, overexposed, or blurry**.

**The Solution:** This toolkit utilizes **FFmpeg with `libplacebo` (BT.2390 Tone Mapping + Perceptual Gamut Mapping)** to accurately map iPhone HDR highlights into standard Rec.709 SDR — matching Apple's P3 QuickTime display pipeline perfectly without blown-out skin tones or clipped skies.

---

## 🚀 Quick Start / Быстрый старт (Drag & Drop)

### 1) FFmpeg Prerequisite
Ensure `ffmpeg` is installed (recommended: **Gyan Full Build** with `libplacebo` support). If not in system PATH, place `ffmpeg.exe` directly in this directory alongside `.bat` files.

> [!WARNING]
> **Quality Loss Trap (Transfers):**  
> If transferring video via USB cable with iOS setting set to "Automatic", iPhone forces an ugly lossy H.264 convert.  
> **On iPhone check:** `Settings` ➔ `Photos` ➔ `Transfer to Mac or PC` ➔ Select **`Keep Originals`**.  
> *When using Telegram, send strictly as a "File / Document" to avoid color compression.*

### 2) Drag & Drop Conversion
1. Select your raw `.MOV` iPhone footage files.
2. **Drag and drop them directly onto `tonemap_prores.bat`** (or `tonemap_hevc10.bat`).
3. The command prompt will batch process your files and output `*_SDR709.mov` next to your originals.
4. Import `*_SDR709.mov` into After Effects — footage will feature crisp colors, accurate skin tones, and **zero timeline lag at 60 FPS**.

---

## 🛠 Script Profiles / Выбор профиля

- **`tonemap_prores.bat` (Recommended for Editing):**
  Converts to **ProRes 422 LT (yuv422p10le)**. Smooth, CPU-native 60 FPS scrubbing in After Effects & Premiere Pro without GPU decoding bottlenecks.
  
- **`tonemap_hevc10.bat` (Storage Optimization):**
  Converts to **HEVC 10-bit MP4 (`-tag:v hvc1`)**. 10x smaller file sizes, ideal for archival or direct upload.

---

## 🎨 Technical Specifications

- **Tone Mapping Algorithm:** `BT.2390` via `libplacebo`
- **Gamut Mapping Mode:** Perceptual (`gamut_mode=perceptual`)
- **Color Primaries:** Rec.2020 / HLG ➔ Rec.709 SDR
- **Automatic Fallback:** Graceful fallback to `zscale + hable` if `libplacebo` is not built into your FFmpeg binary.

---

## 🏷 Keywords & Topics (SEO)
`iphone-hdr` `tonemapping` `hdr-to-sdr` `ffmpeg` `libplacebo` `bt2390` `prores` `after-effects` `premiere-pro` `dolby-vision` `hlg-to-rec709` `iphone15promax` `iphone16pro` `video-editing`
