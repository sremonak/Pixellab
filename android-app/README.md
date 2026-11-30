# PixelCraft Studio (`com.sremonak.pixelcraft` v1.0.0)

**100% Original, Clean-Room Open-Source Android 3D Text, Poster & Graphic Design Studio**  
*(সম্পূর্ণ মৌলিক কোড এবং ওপেন-সোর্স ফন্ট দিয়ে স্ক্র্যাচ থেকে তৈরি অ্যান্ড্রয়েড ৩ডি টেক্সট ও গ্রাফিক ডিজাইন অ্যাপ — কোনো বিজ্ঞাপন বা ট্র্যাকার ছাড়া)*

---

## 📦 Installable Signed APK / ইনস্টলযোগ্য APK

- **APK Path:** `android-app/release/PixelCraft-Studio-v1.0.0.apk`
- **Package ID:** `com.sremonak.pixelcraft`
- **Android Compatibility:** Android 7.0 (`minSdk 24`) through Android 14/15/16+ (`targetSdk 34`)
- **APK Signatures:** Verified APK Signature Scheme **v2 + v3** + 4-byte aligned `resources.arsc` & `.ttf` assets
- **Ad / Tracker SDKs:** **Zero** (100% offline, privacy-respecting pure Android SDK implementation)

---

## ✨ Full Feature Set / সম্পূর্ণ ফিচার তালিকা

### 1. Multi-Layer Studio & History (লেয়ার ও আনডু/রিডু)
- **Unlimited Layers:** Mix 3D Text, Vector Shapes, Gallery Photos, Stickers, Freehand Brush Sketches, and Bezier Curves.
- **Layer Manager (`☰ Layers`):** Reorder Up/Down, Bring to Front, Send to Back, Duplicate, Lock/Unlock (`🔒`), Show/Hide (`👁`), Delete, and **Merge Visible Layers** into a single rasterized layer.
- **40-Step Undo / Redo (`↶` / `↷`):** Full JSON state ring buffer across every edit.
- **Interactive Canvas:** Drag to move with **magnetic center X/Y snap guides**, corner handle to scale, top stem handle to rotate, double-tap text to edit, pinch-to-zoom (`50%–500%`) & pan, and toggleable alignment grid (`#`).

### 2. Rich 2D & 3D Typography (`A Text`)
- **12 Starter Scene Presets + 8 One-Tap Text Styles:** Including **বাংলা ৩ডি পোস্টার (Bengali 3D Poster)**, 3D Studio Hero, Keep Calm, Meme, Cyber Neon, Gold Emboss, Curved Seal Badge, Mirror Reflection, YouTube Thumbnail, and Transparent Logo.
- **Fonts (`Ab Font`):**
  - 7 Bundled SIL Open Font License (OFL) Google Fonts: *Bebas Neue*, *Anton*, *Bangers*, *Righteous*, *Lobster*, *Pacifico*, and **Hind Siliguri Bold (বাংলা)**.
  - System fonts + **Custom `.ttf` / `.otf` Font Importer** from phone storage.
- **Fills & Shaders:** Solid ARGB Color, **Multi-Mode Gradient Builder** (Linear, Radial, Sweep + angle + 12 presets + Canvas Eyedropper), and **Image Texture Shader** (`BitmapShader` from gallery image with scale control).
- **Formatting & Layout:** Bold, Italic, Underline, UPPERCASE toggle, Left/Center/Right paragraph alignment, Letter Spacing, Line Spacing, Clipping Padding, and **Background Pill / Box** (color/gradient, padding, rounded corners).
- **Curved / Circular Arc Text (`⌒ Curve`):** Smoothly bend text from `-350°` to `+350°`.
- **3D Engine (`🌐 3D Rotate` & `🧊 3D Text`):**
  - True 3D `Camera` X/Y tilt (`-75°` to `+75°`).
  - **Perspective 3D** & **Oblique 3D** depth extrusion (`1–60` depth, depth darkening, auto or custom side color, 3D floor shadow).
- **4-Corner Perspective Warp (`⬠ Perspective`):** Drag 4 corner pins directly on the canvas via `Matrix.setPolyToPoly`.
- **Surface Effects:** Stroke/Outline (solid or gradient), Outer Drop Shadow / Neon Glow, **Emboss / Bevel Lighting** (`EmbossMaskFilter`), and **Floor Mirror Reflection** (`DST_IN` alpha gradient fade).
- **Built-in Quotes Library (`❝`):** Categorized quotes in **বাংলা (Bengali)** and English.

### 3. Vector Shapes, Stickers, Images & Drawing (`⬢ Objects`)
- **14 Built-in Vector Shapes:** Rectangle (rounded), Circle/Oval, Triangle, 5-Point Star, 8-Point Burst, Hexagon, Heart, Right Arrow, Speech Bubble, Seal Badge, Diamond, Plus Cross, Hollow Ring, and Banner Ribbon — all supporting 3D extrusion, gradients, stroke blur, shadow, emboss, and perspective warp.
- **12 Crisp Studio Stickers + Gallery Image Import:**
  - Circular Avatar Mask, Crop Margin, Flip Horizontal / Vertical, Silhouette Border Outline, Tint/Gradient Overlay, and per-layer Brightness/Contrast/Saturation/Hue filters.
  - **Erase Color / Chroma Key (`🪄 Erase Color`):** Pick any background color (with Canvas Eyedropper!), adjust Tolerance and Soft Edge Feathering to remove backgrounds cleanly.
  - **Interactive Touch Eraser (`🧽 Touch Eraser`):** Dedicated finger-erase studio with adjustable Brush Size, Soft Feather, Undo Stroke, and Reset.
- **Freehand Brush (`✏ Draw`) & Bezier Tool (`✒ Bezier`):**
  - Smooth quadratic freehand pen with customizable size, color, dashed stroke, and neon glow blur.
  - Interactive Bezier curve & closed vector shape editor with draggable anchor nodes and curve handles.

### 4. Canvas Studio, Post-Effects & Export (`❑ Canvas`, `✦ Effects`, `⬇ Export`)
- **5 Background Modes:** Solid Color, Custom Gradient, **True Transparent PNG** (live checkerboard preview), **10 Procedural Studio Backdrops** (*Dark Studio Glow*, *Cyber Neon Grid*, *Golden Bokeh*, *Sunburst Rays*, *Carbon Weave*, *Tech Blueprint*, *Warm Paper Grain*, *Aurora Mesh*, *Halftone Pop*, *Royal Crimson*), and Gallery Image.
- **Aspect Ratio Presets (`📐 Image Size`):** Square `1:1`, YouTube Thumbnail `16:9` (`1920×1080`), Story/Reel `9:16` (`1080×1920`), Facebook Cover, Twitter/X Header, `4:3`, and Custom `W × H` up to `4096px`.
- **Global Post-Effects (`✦ Effects`):** Cinema Vignette, CRT Scanline Stripes, Analog Film Grain/Noise, and Global Brightness / Contrast / Saturation / Hue grading.
- **Editable `.pcs` Projects & High-Res Export:**
  - Save & reload editable JSON `.pcs` projects anytime.
  - Export crisp **PNG (with transparency)**, **JPG**, or **WebP** up to **Ultra HD (3840px)** directly to `Pictures/PixelCraft` or share via Android Share Sheet.

---

## 🛠 Building from Source

Open `android-app/` in **Android Studio** (`compileSdk 34`, Gradle 8.x), or run `python3 android-app/build_apk.py` with an Android CLI toolchain (`aapt2`, `android-34.jar`, `javac`, `dx`/`d8`, `apksigner`).

## 📜 Open-Source Font Attribution

Bundled fonts in `app/src/main/assets/fonts/` (*Anton*, *Bangers*, *Bebas Neue*, *Hind Siliguri*, *Lobster*, *Pacifico*, *Righteous*) are distributed under the **SIL Open Font License 1.1** (`OFL-LICENSE.txt`), sourced from Google Fonts (`github.com/google/fonts`).
