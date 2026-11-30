# PixelCraft Studio v2.0 — Technical Audit & Upgrade Architecture Roadmap

**Target Package:** `com.sremonak.pixelcraft`  
**Baseline Inspected:** `PixelCraft Studio v1.0.0` (`19` Java source files, `7,590` LOC, `minSdk 24`, `targetSdk 34`, AGP `8.5.2`, Gradle `8.9`)  
**Target Release:** `PixelCraft Studio v2.0.0` — Professional Offline-First Liquid Glass Creative Studio

---

## STEP 1 — Codebase Audit of PixelCraft Studio v1.0.0

### 1.1 Inventory of Existing Modules & Verified Working Capabilities

| Package / File | LOC | Status in v1.0.0 | Audit Findings |
| :--- | ---: | :--- | :--- |
| `MainActivity.java` | 2,363 | Working (Monolithic) | Single-screen editor with 5 bottom tabs, inline sliders, and standard `AlertDialog` modals. No Home Dashboard, Project Browser, Template Gallery, Settings screen, or Liquid Glass UI. |
| `engine/RenderEngine.java` | 1,372 | Working (CPU/Alloc-heavy) | Renders solid/gradient/procedural/image backgrounds, 2D/3D text, 14 shapes, 12 vector stickers, chroma-key, touch eraser strokes, `Camera` 3D extrusion, `EmbossMaskFilter`, `Matrix.setPolyToPoly` 4-pin warp, and basic `ColorMatrix` post-FX. |
| `engine/UndoHistoryManager.java` | 63 | Working | 40-step JSON snapshot ring buffer. Needs memory-bounded delta/metadata integration and Autosave journal hook. |
| `model/ProjectDocument.java` | 555 | Working | Flat `List<LayerItem>` scene container + 12 starter presets + 8 text styles. Lacks schema migration, Layer Groups, Adjustment Layers, metadata, and portable asset-bundled archive support. |
| `model/LayerItem.java` | 239 | Working (Limited) | Base transform, opacity, shadow, emboss, 3D extrusion, 4-pin quad, color overlay. Lacks Blend Modes, Layer Masks, Clipping Masks, Skew X/Y, and Group parent/children. |
| `model/TextLayer.java` | 212 | Working (Basic Shaping) | Multiline split + `Canvas.drawText`, arc `drawTextOnPath`, stroke, pill box, reflection. Needs `StaticLayout` complex HarfBuzz shaping for Bangla যুক্তাক্ষর wrapping, vertical text, multi-mode warps, font pairing, and Metallic/Chrome/Glass/Neon multi-pass materials. |
| `model/ShapeLayer.java` | 127 | Working | 14 procedural shapes + fill/stroke. Lacks vector boolean operations (`UNION`, `DIFFERENCE`, `INTERSECT`, `XOR`) and multi-shape alignment/distribution. |
| `model/ImageStickerLayer.java` | 252 | Working | Gallery image + 12 stickers + chroma key + normalized eraser strokes + 4 basic filters. Needs non-destructive full RAW-style adjustments, selective masks, and retouch layer support. |
| `model/DrawingLayer.java` | 202 | Working (Basic) | Quadratic freehand stroke + single-control quadratic `quadTo` Bezier. Needs pressure-sensitive stamp/smudge/clone/symmetry brush engine and true cubic Bezier (`inCtrl`, `anchor`, `outCtrl`) node editing. |
| `model/PostEffects.java` | 116 | Working (Basic) | 4-slider `ColorMatrix` + Vignette + Stripes + Noise tile. Lacks Exposure, Temp/Tint, Highlights/Shadows, Whites/Blacks, Vibrance, Clarity, Dehaze, Fade, Sharpness, Denoise, RGB Curves, 8-channel HSL, 3-way Color Wheels, Split Toning, and `.cube` 3D LUTs. |
| `ui/CanvasWorkspaceView.java` | 712 | Working | Multi-touch move/scale/rotate, center snap guides, grid, pinch-zoom, 4-pin perspective drag, eyedropper. Needs stylus pressure (`getPressure()`), symmetry guides, crop/straighten overlay, retouch source crosshair, and cached layer proxies. |
| `ui/ColorAndGradientDialogs.java` | 428 | Working | HSV + Alpha + Hex + 24 swatches + 3-mode 2-stop gradient builder. Needs Liquid Glass styling, multi-stop gradients, Harmony wheels, Curves widget, and 3-way Color Wheels. |
| `ui/EraserMaskDialog.java` | 277 | Working | Interactive `PorterDuff.Mode.CLEAR` finger eraser dialog. Needs unification with non-destructive layer masks (brush, linear gradient, radial gradient, luminance/subject mask, invert, feather). |
| `util/StorageHelper.java` | 228 | Fragile Paths / Sync | Scoped `MediaStore` save works on API 29+, but `.pcs` saves raw JSON with internal `/data/user/0/...` paths (breaks on export/share), lacks SAF (`ACTION_CREATE_DOCUMENT`), lacks thumbnails, and runs compression on the main thread. |
| `util/FontRepository.java` | 117 | Working | Loads 7 bundled SIL OFL fonts (including `HindSiliguri-Bold.ttf` বাংলা) + custom `.ttf`/`.otf` imports, but uses an unbounded static `HashMap` and lacks live font previews, fallback chains, and pairing presets. |
| `util/ExportFileProvider.java` | 107 | Working & Secure | Canonical-path-validated `ContentProvider` blocking path traversal. Preserve intact. |
| Automated Tests (`src/test/`) | 0 | **Missing** | Zero unit or rendering tests exist in v1.0.0. |

### 1.2 Critical Bugs, Memory Risks & Bottlenecks Identified in v1.0.0

1. **Severe Per-Frame Bitmap Allocation on UI Thread (`RenderEngine.java`):**
   - `drawLayer()` calls `renderLayerUnitBitmap()` on *every* `View.onDraw()` frame during touch dragging, allocating and recycling multiple `ARGB_8888` bitmaps per layer per 16 ms frame.
   - `applyChromaKeyInPlace()` allocates `new int[w * h]` and scans every pixel on every redraw.
   - `renderScene()` allocates a full-canvas `sceneBuffer` (`cw * ch * 4` bytes) on every frame whenever brightness/contrast/saturation/hue != 0.
2. **Synchronous Main-Thread Export & Decoding (`MainActivity.java` L2299, `StorageHelper.java` L78):**
   - Exporting 2K/4K images runs synchronously inside `DialogInterface.OnClickListener` on the main UI thread, risking ANRs on mid-range/low-RAM phones and offering no progress indicator or cancellation.
3. **Unbounded Bitmap Caches (`RenderEngine.java` L47–48):**
   - `bgImageCache` and `textureCache` use plain `HashMap` without `LruCache` byte-size caps or `onTrimMemory()` eviction.
4. **Bengali Complex Script Multiline & Path Shaping (`RenderEngine.java` L536–605):**
   - Splitting strings manually and drawing line-by-line bypasses `StaticLayout` paragraph shaping, word-boundary breaking around Bengali যুক্তাক্ষর (conjuncts), কার (vowel signs), and ফলা (medial consonants), and bidirectional mixed Bangla + English text runs.
5. **Non-Portable Project Files (`StorageHelper.java` L161):**
   - `.pcs` JSON files do not bundle imported images/fonts/thumbnails or support relinking missing external assets, Autosave, or Crash Recovery.

---

## STEP 2 — Target v2.0 Multi-Module Architecture & Implementation Plan

### 2.1 Gradle Multi-Module Structure

To keep builds fast, modular, testable, and 100% offline/tracker-free while preserving backward compatibility with v1.0 `.pcs` documents:

```text
android-app/
├── settings.gradle                       # Includes :app and :core:* modules
├── build.gradle
├── core/
│   ├── common/                           # Result wrappers, CancelToken, AppExecutors, Math/Color/LUT utils, MemoryBudget
│   ├── designsystem/                     # Liquid Glass theme (#101114 / #1B1D22 / #F4F1EA / Warm Gold #D4AF37),
│   │                                     # API 31+ RenderEffect blur + API 24-30 downsampled StackBlur & specular glass views,
│   │                                     # Custom vector icon renderer, GlassBottomNav, GlassPanel, CurvesView, ColorWheelView
│   ├── document/                         # Versioned v2 Document Model (backwards-compatible with v1 .pcs):
│   │                                     # GroupLayer, AdjustmentLayer, LayerMask (Brush/Linear/Radial/Luminance),
│   │                                     # BlendMode (14 modes), ClippingMask, Cubic Bezier & Vector Boolean Ops, History
│   ├── imageengine/                      # Non-destructive Photo & Retouch Engine:
│   │                                     # 18 Basic/Tone/Presence ops (Exposure, Temp/Tint, H/S/W/B, Vibrance, Clarity, Dehaze,
│   │                                     # Fade, Sharpness, Denoise), Spline RGB Curves, 8-band HSL Mixer, 3-Way Color Wheels,
│   │                                     # Split Toning, .cube 3D LUT parser/trilinear engine, Healing/Clone/Dodge-Burn/SkinSmooth/Cutout
│   ├── rendering/                        # Memory-aware LruCache Layer Compositor, Proxy vs Full-Res Tiled Export Pipeline,
│   │                                     # StaticLayout HarfBuzz Bangla/Bidi Typography Engine, Text Warps,
│   │                                     # 3D Extrusion + Metallic/Chrome/Glass/Plastic/Neon Procedural Material Shaders,
│   │                                     # Pressure/Hardness/Spacing/Texture/Symmetry Brush Engine
│   └── storage/                          # Portable .pxc ZIP Project Bundle (document.json + manifest.json + preview.png + assets/),
│                                         # Legacy v1 .pcs importer, Autosave & Crash Recovery journal, Missing-Asset Relinker,
│                                         # Scoped MediaStore + SAF (Storage Access Framework) + Background Cancelable Exporter
└── app/                                  # Feature screens & activities/controllers:
    └── src/
        ├── main/java/com/sremonak/pixelcraft/
        │   ├── feature/home/             # Liquid Glass Home Dashboard, Recent Projects, Template Browser, Asset Library
        │   ├── feature/editor/           # Upgraded Creative Studio Workspace (Photo, Layers, Typography, Retouch, Draw, 3D)
        │   ├── feature/projects/         # Project Manager (Create, Rename, Duplicate, Delete, Relink, Import/Export .pxc)
        │   ├── feature/export/           # Async Progress/Cancel Export Studio (PNG/Transparent PNG/JPG/WebP, 1080p/2K/4K, Batch, SAF)
        │   └── feature/settings/         # Workspace Customization, Performance/Adaptive Blur Tier, Cache & Autosave Settings
        └── test/                         # Automated JUnit + Robolectric / JVM test suites covering serialization, blend modes,
                                          # tone curves, .cube LUT, Bangla text shaping metrics, undo/redo, recovery, and 4K memory bounds
```

### 2.2 Phased Execution Plan (Steps 3 → 10)

- **STEP 3 — Liquid Glass Design System (`:core:designsystem`):** Graphite/charcoal palette (`#101114`, `#1B1D22`, `#F4F1EA`, `#92959D`, warm gold `#D4AF37`), adaptive real-time `RenderEffect` blur (API 31+) + cached downsampled fast blur & translucent specular rim highlights (API 24–30) + accessibility high-contrast/no-blur toggle, custom crisp vector icons, Glass Toolbar, Floating Glass Bottom Navigation, Glass Inspector Sheets, Curves & Color Wheel controls.
- **STEP 4 — Document & Non-Destructive Compositor Refactor (`:core:common`, `:core:document`, `:core:rendering`):** Dirty-hash `LruCache` per layer + `onTrimMemory()` release, preview proxy scaling, 14 Blend Modes, `GroupLayer`, `AdjustmentLayer`, `LayerMask` (Brush, Linear, Radial, Subject/Luminance, Invert, Feather, Opacity), Clipping Masks (`clipToBelow`), Skew X/Y, Multi-select & Alignment/Distribution, backward-compatible v1 `.pcs` reader.
- **STEP 5 — Professional Photo Editing Engine (`:core:imageengine`):** Real math pipeline (linear/gamma-aware Exposure EV, Kelvin Temperature & Tint, Highlights/Shadows/Whites/Blacks tone recovery, Vibrance, Clarity local contrast, Dehaze dark-channel/atmospheric estimate, Fade, Unsharp Mask, Edge-preserving Denoise, Monotone Cubic Spline RGB/Luma Curves, 8-hue HSL Mixer, 3-Way Shadows/Midtones/Highlights Wheels, Split Toning, `.cube` 3D LUT support, Selective Masks, Aspect/Free Crop + Straighten + Perspective Correction).
- **STEP 6 — Advanced Layer & Bengali-First Typography Studio:** `StaticLayout` HarfBuzz complex shaping for Bangla যুক্তাক্ষর/কার/ফলা + mixed Bangla/English + RTL, additional bundled OFL Bangla font support, Font Manager with live preview & pairing presets, Vertical text, Multi-mode Text Warp (Arc, Wave, Arch, Bulge, Flag), and Metallic/Gold/Chrome/Liquid-Glass/Neon typography materials.
- **STEP 7 — Advanced Drawing, Vector, Retouch & 3D Studio:** Stamp-based brush engine (`MotionEvent.getPressure()`, size, opacity, hardness, spacing, pencil/pen/airbrush/texture/smudge/clone, Mirror/Radial/Kaleidoscope symmetry), true Cubic Bezier Pen & Node Editor, Vector Boolean Operations (`Path.Op`), Retouch tools (Patch Healing Brush, Clone Stamp, Blemish/Spot Removal, Frequency-aware Skin Smoothing, Dodge & Burn, Red-Eye Correction, Smart Subject/Chroma/Edge Cutout), and upgraded 3D Material Studio (Metallic, Chrome, Glass, Plastic, Neon, Environment Rim Lighting, 3D Preset Library).
- **STEP 8 — Portable `.pxc` Project System & Async 4K/SAF Export (`:core:storage`, `feature:projects`, `feature:export`):** Versioned `.pxc` ZIP bundle preserving full layer hierarchy/masks/effects/assets + `preview.png` thumbnail, Autosave & Crash Recovery banner, Rename/Duplicate/Delete/Relink Missing Files, and background cancelable Export Engine (PNG, Transparent PNG, JPEG, WebP; Original, Custom, 1080p, 2K, memory-safe 4K; EXIF strip/keep; Batch preset export; Gallery `MediaStore` + SAF folder export).
- **STEP 9 — Memory, GPU & API 24–35 Optimization:** Proxy downsampling on low-RAM devices (`ActivityManager.isLowRamDevice()`), `BitmapPool` / `LruCache`, tiled/striped high-res rendering fallback when 4K heap budget is tight, zero main-thread heavy image ops.
- **STEP 10 — Automated Tests, Gradle Verification & GitHub Actions Debug + Release APKs:** Comprehensive automated test suite (`gradle test`), lint/compile verification, updated `.github/workflows/build-apk.yml` running `gradle test assembleDebug assembleRelease` and uploading both Debug & Signed Release APKs.
