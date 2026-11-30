# PixelCraft Studio — Android App Module (`android-app/`)

**Package:** `com.sremonak.pixelcraft` | **Min SDK:** `24` (Android 7.0) | **Target/Compile SDK:** `34`

---

## 🚀 Building the APK

### Option 1: GitHub Actions (Recommended — Automated Cloud Build)
Every push affecting `android-app/` triggers [`.github/workflows/build-apk.yml`](../.github/workflows/build-apk.yml):
- **Download Artifact:** Go to **Actions → Android APK Build & Release**, select the latest run, and download `PixelCraft-Studio-v*.apk`.
- **Publish a New Release:** Click **Run workflow**, enter `version_name` (e.g. `1.1.0`), check `publish_release`, and run — or push a git tag (`v1.1.0`).

### Option 2: Android Studio / Local Gradle
1. Open the `android-app/` directory in **Android Studio Ladybug / Koala+**.
2. Sync Gradle (`AGP 8.5.2`, `Gradle 8.9`, `JDK 17`).
3. Run **Build → Generate Signed Bundle / APK** or execute:
   ```bash
   gradle assembleRelease
   ```

---

## 🧩 Clean-Room Package Architecture (`com.sremonak.pixelcraft`)

- `MainActivity.java` — Studio shell, top toolbar, live property inspectors, layer sheet, project manager, and export dialogs.
- `engine/`
  - `RenderEngine.java` — 2D/3D offscreen & onscreen renderer (`Camera` 3D tilt, Perspective & Oblique extrusion, `EmbossMaskFilter`, `Matrix.setPolyToPoly` 4-corner warp, curved arc text, `DST_IN` reflection, Chroma-Key, Touch Eraser, procedural backdrops, and `ColorMatrix` post-effects).
  - `UndoHistoryManager.java` — 40-step JSON state snapshot ring buffer.
- `model/`
  - `ProjectDocument.java` — Scene container, JSON serializer (`.pcs`), 12 starter presets, and 8 one-tap text styles.
  - `LayerItem.java`, `TextLayer.java`, `ShapeLayer.java`, `ImageStickerLayer.java`, `DrawingLayer.java` — Full layer hierarchy.
  - `CanvasBackground.java`, `GradientSpec.java`, `PostEffects.java` — Backdrop, shader, and grading specifications.
- `ui/`
  - `CanvasWorkspaceView.java` — Multi-touch interactive canvas (move, scale, rotate, snap guides, pinch-zoom, 4-pin perspective drag, freehand brush, Bezier node drag, canvas eyedropper).
  - `ColorAndGradientDialogs.java` — HSV + Alpha + Hex + Swatch + Eyedropper picker & multi-mode Gradient Builder.
  - `EraserMaskDialog.java` — Dedicated touch-eraser dialog with brush size, feather, and stroke undo.
- `util/`
  - `FontRepository.java` — Bundled SIL OFL fonts + system families + custom `.ttf`/`.otf` font importer.
  - `StorageHelper.java` — Scoped `MediaStore` gallery saver (API 29+) & `.pcs` project persistence.
  - `ExportFileProvider.java` — Canonical-path-validated `ContentProvider` for sharing exported images.
  - `QuotesCatalog.java` — Categorized Bengali & English quotes.
