# PixelCraft Studio v2.0.0 — Ultimate Open Creative Suite for Android

**PixelCraft Studio** (`com.sremonak.pixelcraft`) is a 100% free, offline-first, ad-free, tracker-free Android Creative Studio (`Android 7.0 API 24` – `Android 15 API 35+`) combining **Pro Photo Color Grading**, **Multilingual & বাংলা Typography**, **Non-Destructive Layer & Mask Compositing**, **Retouching**, **Stylus Vector & Brush Illustration**, and **Coherent 3D Materials** inside a flagship **Liquid Glass** workspace.

[![Android APK Build, Test & Release](https://github.com/sremonak/Pixellab/actions/workflows/build-apk.yml/badge.svg)](https://github.com/sremonak/Pixellab/actions/workflows/build-apk.yml)

---

## Highlights in v2.0.0

- **Liquid Glass Studio UI**: Deep graphite (`#101114`), frosted charcoal glass (`#1B1D22`), warm ivory typography (`#F4F1EA`), and warm gold (`#D4AF37`) accents with adaptive blur (`RenderEffect` on Android 12+, cached downsampled `FastBlur` on Android 7–11, plus a zero-blur High-Contrast Accessible mode).
- **Home Dashboard & Portable `.pxc` Projects**: Dedicated launcher with `Home`, `Projects`, `Templates`, `Assets`, and `Settings`; portable `.pxc` ZIP bundles (with embedded media + thumbnails), full backward compatibility with `v1.0.0` `.pcs` files, missing-asset relinking, and atomic autosave + crash recovery.
- **Professional Photo & Color Grading Engine**:
  - 18 Light, Tone & Presence controls (`Exposure`, `Brightness`, `Contrast`, `Highlights`, `Shadows`, `Whites`, `Blacks`, `Fade`, `Temperature`, `Tint`, `Vibrance`, `Saturation`, `Clarity`, `Dehaze`, `Sharpness`, `Noise Reduction`)
  - Interactive **Master & RGB Spline Tone Curves**
  - **8-Band HSL Color Mixer** (`Red` through `Magenta`)
  - Interactive **3-Way Color Grading Wheels** (`Shadows`, `Midtones`, `Highlights` + `Split Balance`)
  - **`.cube` 3D LUT Support** (7 built-in 17³ trilinear Cinema LUTs + custom `.cube` file import)
  - **Selective & Layer Masks** (`Brush`, `Linear Fade`, `Radial Spotlight`, `Luminance Range`, `Invert`, `Feather`)
  - **Aspect-Locked Crop & Auto-Zoom Straighten** (`Free`, `1:1`, `4:5`, `3:4`, `16:9`, `9:16`)
- **Advanced Layer & Group Compositing**:
  - Hierarchical `GroupLayer`, non-destructive `AdjustmentLayer`, Clipping Masks, **14 Blend Modes** (`Normal`, `Multiply`, `Screen`, `Overlay`, `Soft Light`, `Hard Light`, `Darken`, `Lighten`, `Color Dodge`, `Color Burn`, `Difference`, `Exclusion`, `Add`, `XOR`), multi-select Merge, and Multi-Layer Alignment & Equal Distribution.
- **Multilingual & বাংলা (Bengali) Typography Studio**:
  - HarfBuzz `StaticLayout` shaping for complex Bangla যুক্তাক্ষর, কার, রেফ, ফলা, চন্দ্রবিন্দু, mixed Bangla/English, and RTL scripts without clipped matras.
  - 9 bundled SIL OFL fonts including **3 Bengali fonts** (`Hind Siliguri Bold`, `Galada Calligraphy`, `Atma Bold`) + custom `.ttf`/`.otf` importer + curated font pairings.
  - Circular Arc Path + **2D Mesh Text Warps** (`Sine Wave`, `Rising Arch`, `Lens Bulge`, `Banner Flag`), grapheme-safe Vertical Stacking, and **Typography Materials** (`Brushed Metal`, `24K Gold`, `Mirror Chrome`, `Frosted Liquid Glass`, `Neon Tube`).
- **Retouch, Drawing/Vector & 3D Studios**:
  - Frequency-transfer **Healing Brush**, **Clone Stamp**, **Spot/Blemish Removal**, **Bilateral Skin Smoothing**, **Dodge/Burn**, **Red-Eye Fix**, **Smart Edge-Cluster Cutout**, and **Chroma Key**.
  - Stylus pressure brushes (`Ink`, `Pencil`, `Airbrush`, `Chalk Grain`, `Smudge`, `Clone`, `Eraser`), **5 Mandala/Mirror Symmetry Modes**, **Cubic Bezier Node/Tangent Editor**, and **Compound Vector Shape Booleans** (`Union`, `Subtract`, `Intersect`, `Exclude`).
  - Coherent **3D Extrusion & Materials** (`Plastic`, `Metal`, `Chrome`, `Liquid Glass`, `24K Gold`, `Cyber Neon`) + Normal-Map Surface Bevel.
- **Async Full-Resolution 4K Export**:
  - Cancelable off-thread export (`PNG`, `Transparent PNG`, `JPEG`, `WebP`) at `Original`, `1080p`, `2K`, `4K UHD (3840px)`, or `Custom` dimensions + Batch Social Pack export.

---

## Multi-Module Architecture

```text
android-app/
├── app/                  # Launcher Dashboard, Unified 7-Studio Editor & Robolectric Suite
└── core/
    ├── common/           # Executors, MemoryBudget, CancelToken, SplineCurve, CubeLut, FastBlur
    ├── designsystem/     # LiquidGlassTheme, GlassSurfaceLayout, Curve & Color Wheel Views
    ├── document/         # v2 ProjectDocument, Group/Adjustment/Content Layers, UndoHistory
    ├── imageengine/      # PhotoProcessor, SelectiveMaskEvaluator, RetouchProcessor, CropHelper
    ├── rendering/        # StudioRenderEngine, BlendCompositor, Typography/Brush/3D Renderers
    └── storage/          # Portable .pxc ProjectRepository, Autosave & StudioExportManager
```

- Detailed v1 Audit & v2 Architecture Roadmap: [`docs/PIXELCRAFT_V2_AUDIT_AND_ROADMAP.md`](docs/PIXELCRAFT_V2_AUDIT_AND_ROADMAP.md)
- v2.0.0 Feature & Compatibility Report: [`docs/PIXELCRAFT_V2_RELEASE_REPORT.md`](docs/PIXELCRAFT_V2_RELEASE_REPORT.md)

---

## Building & Running Tests

```bash
cd android-app
gradle testDebugUnitTest assembleDebug assembleRelease
```

Pre-built **Debug** and **Signed Release** APKs (with SHA-256 checksums) are built automatically by [GitHub Actions](.github/workflows/build-apk.yml) and published on [GitHub Releases](https://github.com/sremonak/Pixellab/releases).
