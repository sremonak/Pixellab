# Changelog

All notable changes to **PixelCraft Studio (`com.sremonak.pixelcraft`)** are documented in this file.

## [v1.0.0] — 2026-11-30

### Added
- **Clean-Room Standalone Android Studio Project (`android-app/`):** 19 modular Java classes (`7,590` LOC), zero ad/tracking SDKs, Android 7.0 (`API 24`) to Android 14/15/16+ (`targetSdk 34`) support.
- **Multi-Layer Interactive Studio:** Unlimited Text, Vector Shape, Sticker, Gallery Image, Freehand Brush, and Bezier Curve layers with 40-step Undo/Redo, magnetic X/Y center snap guides, alignment grid, pinch-to-zoom (`50%–500%`), layer lock/hide/reorder, and layer merging.
- **Rich 2D & 3D Typography Engine:**
  - 12 starter scene presets (including **বাংলা ৩ডি পোস্টার / Bengali 3D Poster**, 3D Studio Hero, Keep Calm, Meme, Cyber Neon, Gold Emboss, Curved Seal Badge, Mirror Reflection, YouTube Thumbnail, Transparent Logo) and 8 one-tap text styles.
  - 7 bundled SIL OFL Google Fonts (*Hind Siliguri Bold বাংলা*, *Bebas Neue*, *Anton*, *Bangers*, *Righteous*, *Lobster*, *Pacifico*) + custom `.ttf` / `.otf` font importer.
  - Solid color, multi-mode Gradient Builder (Linear, Radial, Sweep + Canvas Eyedropper), and Image Texture Shader.
  - Perspective 3D & Oblique 3D depth extrusion, 3D `Camera` X/Y rotation, 4-Corner Perspective Warp (`Matrix.setPolyToPoly`), Curved Arc Text (`-350°..+350°`), Stroke, Neon Glow/Shadow, Emboss/Bevel (`EmbossMaskFilter`), Background Pill Box, and Floor Mirror Reflection.
  - Categorized Quotes Library in Bengali & English.
- **Shapes, Stickers, Cutout & Drawing Tools:**
  - 14 vector shapes, 12 studio stickers, gallery image import, circular avatar mask, and H/V flip.
  - Chroma-Key **Erase Color** (with tolerance, feather, and canvas eyedropper) and interactive **Touch Eraser** studio.
  - Freehand quadratic brush (with neon glow & dashed stroke) and interactive Bezier curve editor.
- **Backgrounds, Post-Effects & Export:**
  - Transparent PNG checkerboard, solid/gradient, 10 procedural studio backdrops, gallery background, and social media canvas aspect ratio presets.
  - Vignette, CRT Scanline Stripes, Film Grain/Noise, and global Brightness/Contrast/Saturation/Hue grading.
  - Editable `.pcs` JSON project save/load and high-res PNG/JPG/WebP export up to **Ultra HD (3840px)**.
- **Automated CI/CD (`.github/workflows/build-apk.yml`):** Automated Gradle 8.9 + AGP 8.5.2 APK build, signing, verification, artifact upload, and GitHub Release publishing.
