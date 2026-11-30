# 🎨 PixelCraft Studio (`com.sremonak.pixelcraft`)

[![Latest Release](https://img.shields.io/github/v/release/sremonak/Pixellab?label=Download%20APK&color=0ea5e9&logo=android)](https://github.com/sremonak/Pixellab/releases/latest)
[![Android CI](https://img.shields.io/github/actions/workflow/status/sremonak/Pixellab/build-apk.yml?label=APK%20Build%20CI&logo=githubactions)](https://github.com/sremonak/Pixellab/actions/workflows/build-apk.yml)
[![Platform](https://img.shields.io/badge/Android-7.0%2B%20(API%2024--34)-22c55e?logo=android)](android-app/)
[![License](https://img.shields.io/badge/License-MIT%20%2B%20SIL%20OFL-f59e0b)](LICENSE)

**১০০% মৌলিক ক্লিন-রুম কোড এবং ওপেন-সোর্স ফন্ট দিয়ে তৈরি বিজ্ঞাপনমুক্ত স্ট্যান্ডঅ্যালোন অ্যান্ড্রয়েড ৩ডি টেক্সট, পোস্টার ও গ্রাফিক ডিজাইন অ্যাপ**  
*(A 100% clean-room, open-source Android 3D Text, Poster, Thumbnail & Graphic Design Studio — zero ads, zero trackers, offline-first)*

---

## 📥 Download & Install APK / অ্যাপ ডাউনলোড করুন

👉 **[Download Latest Signed APK (`PixelCraft-Studio-v1.0.0.apk`) from GitHub Releases](https://github.com/sremonak/Pixellab/releases/latest)**

| Property | Details |
| :--- | :--- |
| **App Name** | `PixelCraft Studio` |
| **Package ID** | `com.sremonak.pixelcraft` |
| **Current Version** | `v1.0.0` (`versionCode 100`) |
| **Supported Android** | Android 7.0 Nougat (`API 24`) → Android 14 / 15 / 16+ (`targetSdk 34`) |
| **APK Signature** | APK Signature Scheme **v2 + v3** (4-byte aligned) |
| **Ads / Trackers** | **None (0%)** — Pure Android SDK |

---

## ✨ Core Features / প্রধান ফিচারসমূহ

| Category | Included Capabilities |
| :--- | :--- |
| **🗂 Multi-Layer Studio** | Unlimited layers (Text, Shapes, Images, Stickers, Brush, Bezier), **40-step Undo/Redo**, Lock/Hide/Reorder, Merge Visible Layers, Magnetic Center Snap Guides, Grid Overlay (`#`), Pinch-to-Zoom (`50%–500%`) |
| **🧊 3D & Perspective Engine** | True `Camera` 3D X/Y Tilt, **Perspective 3D** & **Oblique 3D** Depth Extrusion, Auto/Custom Side Shading, 3D Floor Shadow, Interactive **4-Pin Perspective Warp** (`Matrix.setPolyToPoly`) |
| **🔤 Typography & Fonts** | **12 Scene Presets** (including **বাংলা ৩ডি পোস্টার**), **8 One-Tap Styles**, **7 Bundled OFL Fonts** (*Hind Siliguri Bold বাংলা*, *Bebas Neue*, *Anton*, *Bangers*, *Righteous*, *Lobster*, *Pacifico*) + **Custom `.ttf`/`.otf` Font Import** |
| **🌈 Shaders & Text FX** | Solid Color, **Gradient Builder** (Linear/Radial/Sweep + Eyedropper), **Image Texture Shader**, **Curved Arc Text** (`-350°..+350°`), Stroke, Neon Glow/Shadow, **Emboss/Bevel**, Pill Box, **Mirror Reflection**, Quotes Library (`বাংলা + English`) |
| **✂ Cutout, Shapes & Draw** | **14 Vector Shapes**, **12 Studio Stickers**, Gallery Import, Circular Crop, **Chroma-Key Erase Color** (Tolerance + Feather + Eyedropper), **Interactive Touch Eraser**, **Freehand Neon Brush**, **Bezier Curve Node Editor** |
| **🎬 Canvas, FX & 4K Export** | Transparent PNG, **10 Procedural Studio Backdrops**, YouTube Thumbnail (`16:9`) / Story (`9:16`) / Square (`1:1`) Presets, Vignette, Scanlines, Film Grain, Global Color Grading, `.pcs` Editable Projects, **PNG / JPG / WebP Export up to 3840px** |

---

## 🗂 Project Structure / রিপোজিটরি স্ট্রাকচার

```text
Pixellab/
├── .github/
│   └── workflows/
│       └── build-apk.yml                 # ⚡ Automated GitHub Actions APK Build & Release CI/CD
├── android-app/                          # 📱 PixelCraft Studio — Clean-Room Android Studio Project
│   ├── app/
│   │   ├── build.gradle                  # AGP 8.5.2 config + automated release signing
│   │   ├── proguard-rules.pro            # R8 / ProGuard keep rules
│   │   └── src/main/
│   │       ├── AndroidManifest.xml       # App manifest & secure ExportFileProvider
│   │       ├── assets/fonts/             # 7 SIL OFL fonts (Bangla + Display) + OFL-LICENSE.txt
│   │       ├── java/com/sremonak/pixelcraft/
│   │       │   ├── MainActivity.java     # Studio workspace controller & property inspectors
│   │       │   ├── engine/               # RenderEngine (2D/3D/FX) & UndoHistoryManager
│   │       │   ├── model/                # Document, Text, Shape, ImageSticker, Drawing models
│   │       │   ├── ui/                   # Multi-touch CanvasWorkspaceView, Color/Gradient & Eraser UI
│   │       │   └── util/                 # FontRepository, StorageHelper, QuotesCatalog, FileProvider
│   │       └── res/                      # Adaptive vector launcher icon, dark studio theme & colors
│   ├── build.gradle                      # Root Gradle plugin configuration
│   ├── gradle.properties                 # JVM & build performance settings
│   ├── settings.gradle                   # Maven / Google plugin repositories
│   ├── build_apk.py                      # Standalone CLI fallback APK builder
│   └── README.md                         # Detailed Android module guide
├── docs/                                 # 📚 Technical format & architecture research documentation
│   ├── REVERSE_ENGINEERING_REPORT.md     # Static architecture study
│   ├── PLP_FORMAT_SPEC.md                # .plp / .plab state key specification
│   ├── THIRD_PARTY_SDKS.md               # SDK & DEX breakdown
│   └── SECURITY_AUDIT.md                 # Defensive security audit (Zip Slip CWE-22 remediation)
├── analysis/                             # 📊 Structured JSON metadata & schema inventories
├── tools/                                # 🛠 Python CLI utilities (safe .plp/.plab inspector)
├── decompiled/                           # 🔍 Archived reference decompilation (excluded from android-app)
├── CHANGELOG.md                          # Version release history
└── LICENSE                               # MIT License + Third-Party Font Notices
```

---

## ⚙️ Automated APK Build via GitHub Actions (CI/CD)

এখন থেকে পরবর্তী যেকোনো পরিবর্তনে **GitHub Actions** স্বয়ংক্রিয়ভাবে সাইনড `.apk` বিল্ড করবে (`.github/workflows/build-apk.yml`):

1. **Automatic Build on Push / PR:** `android-app/` ফোল্ডারে যেকোনো কোড পুশ বা Pull Request করলে GitHub Actions স্বয়ংক্রিয়ভাবে **Gradle 8.9 + JDK 17 + Android SDK 34** দিয়ে সাইনড APK বিল্ড করে **Actions Artifacts**-এ আপলোড করবে।
2. **One-Click Release from GitHub UI (`workflow_dispatch`):**
   - রিপোজিটরির **Actions → Android APK Build & Release → Run workflow** বাটনে ক্লিক করুন।
   - পছন্দমতো `version_name` (যেমন `1.1.0`) দিন এবং `publish_release` টিক দিয়ে **Run workflow** চাপুন — নতুন সাইনড APK বিল্ড হয়ে সরাসরি **GitHub Releases**-এ পাবলিশ হয়ে যাবে!
3. **Tag-Based Auto Release:** নতুন ট্যাগ পুশ করলেই (`git tag v1.1.0 && git push origin v1.1.0`) স্বয়ংক্রিয়ভাবে নতুন GitHub Release তৈরি হবে।
4. **Optional Custom Keystore Secrets:** ভবিষ্যতে নিজস্ব প্রাইভেট কি-স্টোর ব্যবহার করতে চাইলে GitHub Settings → Secrets-এ `SIGNING_KEY_BASE64`, `SIGNING_STORE_PASSWORD`, `SIGNING_KEY_ALIAS`, এবং `SIGNING_KEY_PASSWORD` যোগ করলেই ওয়ার্কফ্লো সেটি ব্যবহার করবে (না থাকলেও স্বয়ংক্রিয়ভাবে কী জেনারেট করে সাইন করবে)।

---

## 🛠 Research & `.plp` Inspector Utilities

```bash
# List built-in reference presets
python3 tools/plp_inspector.py presets

# Safely inspect or extract a .plp / .plab archive (with Zip Slip CWE-22 protection)
python3 tools/plp_inspector.py inspect path/to/data.plab --all-keys
python3 tools/plp_inspector.py extract path/to/project.plp -o output_folder/
```

---

## 📜 License

Original code in `android-app/` and `tools/` is released under the **[MIT License](LICENSE)**. Bundled fonts in `android-app/app/src/main/assets/fonts/` are licensed under the **SIL Open Font License 1.1**.
