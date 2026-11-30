package com.sremonak.pixelcraft;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ComponentCallbacks2;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import com.sremonak.pixelcraft.core.common.AppExecutors;
import com.sremonak.pixelcraft.core.common.CancelToken;
import com.sremonak.pixelcraft.core.common.CubeLut;
import com.sremonak.pixelcraft.core.designsystem.ColorGradingWheelView;
import com.sremonak.pixelcraft.core.designsystem.GlassSurfaceLayout;
import com.sremonak.pixelcraft.core.designsystem.InteractiveCurveView;
import com.sremonak.pixelcraft.core.designsystem.LiquidColorPickerSheet;
import com.sremonak.pixelcraft.core.designsystem.LiquidGlassTheme;
import com.sremonak.pixelcraft.core.designsystem.StudioIcons;
import com.sremonak.pixelcraft.core.document.AdjustmentLayer;
import com.sremonak.pixelcraft.core.document.BlendMode;
import com.sremonak.pixelcraft.core.document.CanvasBackground;
import com.sremonak.pixelcraft.core.document.DrawingLayer;
import com.sremonak.pixelcraft.core.document.ImageStickerLayer;
import com.sremonak.pixelcraft.core.document.LayerItem;
import com.sremonak.pixelcraft.core.document.LayerMask;
import com.sremonak.pixelcraft.core.document.Material3DSpec;
import com.sremonak.pixelcraft.core.document.PhotoAdjustments;
import com.sremonak.pixelcraft.core.document.ProjectDocument;
import com.sremonak.pixelcraft.core.document.ShapeLayer;
import com.sremonak.pixelcraft.core.document.TextLayer;
import com.sremonak.pixelcraft.core.document.UndoHistoryManager;
import com.sremonak.pixelcraft.core.imageengine.CropTransformHelper;
import com.sremonak.pixelcraft.core.rendering.FontVault;
import com.sremonak.pixelcraft.core.rendering.StudioRenderEngine;
import com.sremonak.pixelcraft.core.storage.ProjectRepository;
import com.sremonak.pixelcraft.core.storage.StudioExportManager;
import com.sremonak.pixelcraft.feature.editor.StudioCanvasView;
import com.sremonak.pixelcraft.feature.export.ExportStudioDialog;
import com.sremonak.pixelcraft.feature.layers.LayerStudioSheet;
import com.sremonak.pixelcraft.util.QuotesCatalog;

import java.io.File;
import java.util.List;
import java.util.Map;

/**
 * PixelCraft Studio v2.0 — Unified Liquid Glass Creative Studio Editor.
 */
public class MainActivity extends Activity implements LiquidColorPickerSheet.EyedropperCallback {

    public static final String EXTRA_TEMPLATE_ID = "extra_template_id";
    public static final String EXTRA_PROJECT_PATH = "extra_project_path";
    public static final String EXTRA_RESTORE_AUTOSAVE = "extra_restore_autosave";
    public static final String EXTRA_NEW_WIDTH = "extra_new_width";
    public static final String EXTRA_NEW_HEIGHT = "extra_new_height";

    private static final int REQ_IMPORT_PHOTO_LAYER = 501;
    private static final int REQ_IMPORT_BG_IMAGE = 502;
    private static final int REQ_IMPORT_TEXT_TEXTURE = 503;
    private static final int REQ_IMPORT_FONT = 504;
    private static final int REQ_IMPORT_CUBE_LUT = 505;
    private static final int REQ_SAF_EXPORT_FILE = 506;
    private static final int REQ_RELINK_MISSING_LAYER = 507;

    private ProjectDocument document;
    private StudioRenderEngine renderEngine;
    private ProjectRepository repository;
    private final UndoHistoryManager history = new UndoHistoryManager();

    private StudioCanvasView canvasView;
    private TextView titleBadge;
    private Button layerCountBtn;
    private ImageButton undoBtn, redoBtn;
    private LinearLayout studioTabRow;
    private ScrollView inspectorScroll;
    private LinearLayout inspectorContent;

    private int activeStudio = 0; // 0=Canvas, 1=Photo, 2=Text, 3=Draw/Vec, 4=Retouch, 5=3D, 6=Blend/Mask
    private int photoSubTab = 0;  // 0=Light, 1=Presence, 2=Curves, 3=HSL, 4=Wheels, 5=LUT, 6=Crop
    private int activeCurveChannel = 0; // 0=Master, 1=R, 2=G, 3=B
    private int activeHslBand = 0;
    private boolean inspectorCollapsed = false;

    private LiquidColorPickerSheet.ColorCallback pendingEyedropperCallback;
    private StudioExportManager.ExportSpec pendingSafExportSpec;
    private ImageStickerLayer pendingRelinkLayer;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        renderEngine = new StudioRenderEngine(this);
        repository = new ProjectRepository(this);
        document = resolveInitialDocument(getIntent());
        history.resetWith(document);

        buildStudioLayout();
        syncHeaderState();
        rebuildStudioTabs();
        rebuildInspectorPanel();
    }

    private ProjectDocument resolveInitialDocument(Intent intent) {
        if (intent != null) {
            if (intent.getBooleanExtra(EXTRA_RESTORE_AUTOSAVE, false)) {
                ProjectDocument rec = repository.loadCrashRecovery();
                if (rec != null) return rec;
            }
            String projPath = intent.getStringExtra(EXTRA_PROJECT_PATH);
            if (projPath != null && !projPath.isEmpty()) {
                try {
                    return repository.openProjectFile(new File(projPath));
                } catch (Exception e) {
                    Toast.makeText(this, "Could not open project: " + e.getMessage(), Toast.LENGTH_LONG).show();
                }
            }
            int tplId = intent.getIntExtra(EXTRA_TEMPLATE_ID, -1);
            if (tplId >= 0) {
                return ProjectDocument.buildTemplate(tplId);
            }
            int nw = intent.getIntExtra(EXTRA_NEW_WIDTH, -1);
            int nh = intent.getIntExtra(EXTRA_NEW_HEIGHT, -1);
            if (nw > 0 && nh > 0) {
                ProjectDocument blank = new ProjectDocument();
                blank.canvasWidth = nw;
                blank.canvasHeight = nh;
                blank.projectTitle = "Studio " + nw + "×" + nh;
                TextLayer welcome = new TextLayer("PIXELCRAFT STUDIO");
                welcome.centerX = nw * 0.5f;
                welcome.centerY = nh * 0.5f;
                welcome.textSize = Math.max(56f, Math.min(nw, nh) * 0.09f);
                welcome.textMaterial = TextLayer.MAT_WARM_GOLD;
                blank.addLayer(welcome);
                return blank;
            }
            // External image SEND / EDIT / VIEW intent
            String action = intent.getAction();
            Uri extUri = intent.getData();
            if (extUri == null && Intent.ACTION_SEND.equals(action)) {
                extUri = intent.getParcelableExtra(Intent.EXTRA_STREAM);
            }
            if (extUri != null) {
                File imported = repository.importMediaUri(extUri, "ext_photo");
                if (imported != null) {
                    BitmapFactory.Options bo = new BitmapFactory.Options();
                    bo.inJustDecodeBounds = true;
                    BitmapFactory.decodeFile(imported.getAbsolutePath(), bo);
                    int pw = Math.max(640, Math.min(3840, bo.outWidth > 0 ? bo.outWidth : 1280));
                    int ph = Math.max(640, Math.min(3840, bo.outHeight > 0 ? bo.outHeight : 1280));
                    ProjectDocument photoDoc = new ProjectDocument();
                    photoDoc.canvasWidth = pw;
                    photoDoc.canvasHeight = ph;
                    photoDoc.projectTitle = "Photo Grade Session";
                    photoDoc.background.type = CanvasBackground.TYPE_TRANSPARENT;
                    ImageStickerLayer pl = ImageStickerLayer.createFromFile(imported.getAbsolutePath(), pw, ph);
                    pl.centerX = pw * 0.5f;
                    pl.centerY = ph * 0.5f;
                    pl.name = "Master Photo";
                    photoDoc.addLayer(pl);
                    activeStudio = 1; // Open straight in Photo Grade Studio!
                    return photoDoc;
                }
            }
        }
        return ProjectDocument.buildTemplate(0);
    }

    private void buildStudioLayout() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(LiquidGlassTheme.BG_DEEP_GRAPHITE);

        // 1. Top Floating Liquid Glass Command Bar
        GlassSurfaceLayout topBarGlass = new GlassSurfaceLayout(this, 18f, false);
        LinearLayout.LayoutParams topLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(52));
        topLp.setMargins(dp(8), dp(8), dp(8), dp(4));
        topBarGlass.setLayoutParams(topLp);

        LinearLayout topRow = new LinearLayout(this);
        topRow.setGravity(Gravity.CENTER_VERTICAL);
        topRow.setPadding(dp(8), 0, dp(8), 0);

        Button homeBtn = makeCompactBtn("← Studio", false);
        homeBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { finish(); }
        });
        topRow.addView(homeBtn);

        titleBadge = new TextView(this);
        titleBadge.setSingleLine(true);
        titleBadge.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        titleBadge.setTypeface(LiquidGlassTheme.titleTypeface());
        titleBadge.setTextSize(13f);
        titleBadge.setPadding(dp(8), 0, dp(6), 0);
        titleBadge.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { promptRenameProject(); }
        });
        topRow.addView(titleBadge, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        undoBtn = makeIconBtn(StudioIcons.IC_UNDO);
        undoBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                ProjectDocument prev = history.undo();
                if (prev != null) {
                    document = prev;
                    canvasView.setDocument(document);
                    syncHeaderState();
                    rebuildInspectorPanel();
                }
            }
        });
        topRow.addView(undoBtn);

        redoBtn = makeIconBtn(StudioIcons.IC_REDO);
        redoBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                ProjectDocument next = history.redo();
                if (next != null) {
                    document = next;
                    canvasView.setDocument(document);
                    syncHeaderState();
                    rebuildInspectorPanel();
                }
            }
        });
        topRow.addView(redoBtn);

        ImageButton gridBtn = makeIconBtn(StudioIcons.IC_GRID);
        gridBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                canvasView.setShowGrid(!canvasView.isShowGrid());
            }
        });
        topRow.addView(gridBtn);

        layerCountBtn = makeCompactBtn("Layers", false);
        layerCountBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { openLayerStudio(); }
        });
        topRow.addView(layerCountBtn);

        Button saveBtn = makeCompactBtn("Save", false);
        saveBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { saveCurrentProjectAsync(); }
        });
        topRow.addView(saveBtn);

        Button exportBtn = new Button(this);
        exportBtn.setText("Export");
        exportBtn.setAllCaps(false);
        exportBtn.setTextSize(12f);
        exportBtn.setTypeface(LiquidGlassTheme.titleTypeface());
        exportBtn.setTextColor(LiquidGlassTheme.BG_DEEP_GRAPHITE);
        exportBtn.setBackground(LiquidGlassTheme.createGoldButton(this, 11f));
        exportBtn.setPadding(dp(12), 0, dp(12), 0);
        LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(34));
        elp.leftMargin = dp(4);
        exportBtn.setLayoutParams(elp);
        exportBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { openExportStudio(); }
        });
        topRow.addView(exportBtn);

        topBarGlass.addView(topRow);
        root.addView(topBarGlass);

        // 2. Quick-Insert Pill Strip
        HorizontalScrollView quickScroll = new HorizontalScrollView(this);
        quickScroll.setHorizontalScrollBarEnabled(false);
        quickScroll.setPadding(dp(8), dp(2), dp(8), dp(4));
        LinearLayout quickRow = new LinearLayout(this);

        addQuickChip(quickRow, "+ Text", new View.OnClickListener() {
            @Override public void onClick(View v) { addNewTextLayer("STUDIO TEXT", "asset:BebasNeue-Regular.ttf"); }
        });
        addQuickChip(quickRow, "+ বাংলা", new View.OnClickListener() {
            @Override public void onClick(View v) { addNewTextLayer("সৃজনশীল বাংলা", "asset:HindSiliguri-Bold.ttf"); }
        });
        addQuickChip(quickRow, "+ Quote", new View.OnClickListener() {
            @Override public void onClick(View v) { showQuotesPickerDialog(); }
        });
        addQuickChip(quickRow, "+ Photo", new View.OnClickListener() {
            @Override public void onClick(View v) { pickGalleryImage(REQ_IMPORT_PHOTO_LAYER); }
        });
        addQuickChip(quickRow, "+ Shape", new View.OnClickListener() {
            @Override public void onClick(View v) { showAddShapeDialog(); }
        });
        addQuickChip(quickRow, "+ Sticker", new View.OnClickListener() {
            @Override public void onClick(View v) { showAddStickerDialog(); }
        });
        addQuickChip(quickRow, "+ Bezier", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                DrawingLayer bez = DrawingLayer.createDefaultBezier(document.canvasWidth * 0.5f, document.canvasHeight * 0.5f);
                document.addLayer(bez);
                canvasView.setInteractionTool(StudioCanvasView.TOOL_BEZIER_EDIT);
                activeStudio = 3;
                commitMutation(true);
                rebuildStudioTabs();
                rebuildInspectorPanel();
            }
        });
        addQuickChip(quickRow, "+ Grade Layer", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                document.addLayer(new AdjustmentLayer("Color Grade"));
                activeStudio = 1;
                commitMutation(true);
                rebuildStudioTabs();
                rebuildInspectorPanel();
            }
        });
        addQuickChip(quickRow, "Duplicate", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LayerItem sel = document.getSelectedLayer();
                if (sel != null) {
                    document.addLayer(sel.duplicate());
                    commitMutation(true);
                }
            }
        });
        addQuickChip(quickRow, "Delete", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LayerItem sel = document.getSelectedLayer();
                if (sel != null) {
                    document.removeLayer(sel.id);
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            }
        });
        quickScroll.addView(quickRow);
        root.addView(quickScroll);

        // 3. Interactive Canvas Stage
        FrameLayout stageWrap = new FrameLayout(this);
        canvasView = new StudioCanvasView(this);
        canvasView.setShowGrid(LiquidGlassTheme.isGridDefault(this));
        canvasView.setSnapGuidesEnabled(LiquidGlassTheme.isSnapDefault(this));
        canvasView.bind(document, renderEngine, new StudioCanvasView.WorkspaceListener() {
            @Override
            public void onLayerSelected(LayerItem layer) {
                syncHeaderState();
                autoFocusRelevantStudio(layer);
                rebuildStudioTabs();
                rebuildInspectorPanel();
            }

            @Override
            public void onLayerDoubleTapped(LayerItem layer) {
                if (layer instanceof TextLayer) {
                    showEditTextDialog((TextLayer) layer);
                }
            }

            @Override
            public void onDocumentMutated(boolean pushUndo) {
                commitMutation(pushUndo);
            }

            @Override
            public void onEyedropperSampled(int argbColor) {
                if (pendingEyedropperCallback != null) {
                    LiquidColorPickerSheet.ColorCallback cb = pendingEyedropperCallback;
                    pendingEyedropperCallback = null;
                    cb.onColorPicked(argbColor);
                }
            }
        });
        stageWrap.addView(canvasView, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        root.addView(stageWrap, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        // 4. Bottom Frosted Liquid Glass Studio Dock & Inspector
        GlassSurfaceLayout bottomDock = new GlassSurfaceLayout(this, 22f, true);
        bottomDock.setBackdropSourceView(canvasView);
        LinearLayout.LayoutParams dockLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dockLp.setMargins(dp(8), dp(2), dp(8), dp(8));
        bottomDock.setLayoutParams(dockLp);

        LinearLayout dockCol = new LinearLayout(this);
        dockCol.setOrientation(LinearLayout.VERTICAL);
        dockCol.setPadding(dp(10), dp(8), dp(10), dp(10));

        // Studio Switcher Tab Strip + Collapse button
        HorizontalScrollView tabScroll = new HorizontalScrollView(this);
        tabScroll.setHorizontalScrollBarEnabled(false);
        studioTabRow = new LinearLayout(this);
        studioTabRow.setGravity(Gravity.CENTER_VERTICAL);
        tabScroll.addView(studioTabRow);
        dockCol.addView(tabScroll);

        inspectorScroll = new ScrollView(this);
        inspectorContent = new LinearLayout(this);
        inspectorContent.setOrientation(LinearLayout.VERTICAL);
        inspectorContent.setPadding(dp(4), dp(8), dp(4), dp(4));
        inspectorScroll.addView(inspectorContent);
        dockCol.addView(inspectorScroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(228)));

        bottomDock.addView(dockCol);
        root.addView(bottomDock);

        setContentView(root);
    }

    private void autoFocusRelevantStudio(LayerItem layer) {
        if (layer == null) return;
        if (canvasView.getInteractionTool() != StudioCanvasView.TOOL_TRANSFORM
                && canvasView.getInteractionTool() != StudioCanvasView.TOOL_BEZIER_EDIT) {
            return;
        }
        if (layer instanceof TextLayer && activeStudio == 0) activeStudio = 2;
        else if (layer instanceof AdjustmentLayer) activeStudio = 1;
    }

    private void rebuildStudioTabs() {
        studioTabRow.removeAllViews();
        String[] names = new String[]{
                "Canvas", "Photo Grade", "Text & বাংলা", "Draw & Vector", "Retouch", "3D Studio", "Blend & Mask"
        };
        for (int i = 0; i < names.length; i++) {
            final int idx = i;
            boolean sel = (activeStudio == i) && !inspectorCollapsed;
            Button b = makeCompactBtn(names[i], sel);
            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (activeStudio == idx) {
                        inspectorCollapsed = !inspectorCollapsed;
                    } else {
                        activeStudio = idx;
                        inspectorCollapsed = false;
                    }
                    // Reset special canvas tools when leaving Draw/Retouch/Mask studios
                    if (activeStudio != 3 && activeStudio != 4 && activeStudio != 6) {
                        canvasView.setInteractionTool(StudioCanvasView.TOOL_TRANSFORM);
                    }
                    inspectorScroll.setVisibility(inspectorCollapsed ? View.GONE : View.VISIBLE);
                    rebuildStudioTabs();
                    rebuildInspectorPanel();
                }
            });
            studioTabRow.addView(b);
        }
    }

    private void rebuildInspectorPanel() {
        inspectorContent.removeAllViews();
        if (inspectorCollapsed) return;

        switch (activeStudio) {
            case 0: buildCanvasStudioPanel(); break;
            case 1: buildPhotoGradeStudioPanel(); break;
            case 2: buildTypographyStudioPanel(); break;
            case 3: buildDrawAndVectorStudioPanel(); break;
            case 4: buildRetouchStudioPanel(); break;
            case 5: build3DMaterialStudioPanel(); break;
            case 6: buildBlendAndMaskStudioPanel(); break;
        }
    }

    // =========================================================================
    // STUDIO 0: CANVAS, BACKDROP & GLOBAL CINEMA POST
    // =========================================================================

    private void buildCanvasStudioPanel() {
        addPanelTitle("Canvas Dimensions (" + document.canvasWidth + " × " + document.canvasHeight + ")");
        LinearLayout sizeRow = makeHScrollRow();
        final String[] pNames = new String[]{"1:1", "16:9 HD", "9:16 Story", "4:5", "2K", "4K UHD", "Custom"};
        final int[][] pDims = new int[][]{{1280, 1280}, {1920, 1080}, {1080, 1920}, {1080, 1350}, {2560, 1440}, {3840, 2160}, {0, 0}};
        for (int i = 0; i < pNames.length; i++) {
            final int k = i;
            addRowBtn(sizeRow, pNames[i], false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (pDims[k][0] == 0) {
                        promptCustomCanvasSize();
                    } else {
                        resizeDocumentProportionally(pDims[k][0], pDims[k][1]);
                    }
                }
            });
        }

        addPanelTitle("Backdrop Mode");
        LinearLayout bgRow = makeHScrollRow();
        addRowBtn(bgRow, "Solid Color", document.background.type == CanvasBackground.TYPE_SOLID, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LiquidColorPickerSheet.showColorPicker(MainActivity.this, "Canvas Solid Color",
                        document.background.solidColor, MainActivity.this, new LiquidColorPickerSheet.ColorCallback() {
                            @Override
                            public void onColorPicked(int argbColor) {
                                document.background.type = CanvasBackground.TYPE_SOLID;
                                document.background.solidColor = argbColor;
                                commitMutation(true);
                                rebuildInspectorPanel();
                            }
                        });
            }
        });
        addRowBtn(bgRow, "Multi-Stop Gradient", document.background.type == CanvasBackground.TYPE_GRADIENT, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LiquidColorPickerSheet.showGradientBuilder(MainActivity.this, "Canvas Gradient",
                        document.background.gradient.mode, document.background.gradient.colors,
                        document.background.gradient.angleDeg, MainActivity.this,
                        new LiquidColorPickerSheet.GradientResultCallback() {
                            @Override
                            public void onGradientConfirmed(int mode, int[] colors, float angleDeg) {
                                document.background.type = CanvasBackground.TYPE_GRADIENT;
                                document.background.gradient.mode = mode;
                                document.background.gradient.colors = colors;
                                document.background.gradient.angleDeg = angleDeg;
                                commitMutation(true);
                                rebuildInspectorPanel();
                            }
                        });
            }
        });
        addRowBtn(bgRow, "Transparent PNG", document.background.type == CanvasBackground.TYPE_TRANSPARENT, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                document.background.type = CanvasBackground.TYPE_TRANSPARENT;
                commitMutation(true);
                rebuildInspectorPanel();
            }
        });
        addRowBtn(bgRow, "Gallery Photo", document.background.type == CanvasBackground.TYPE_IMAGE, new View.OnClickListener() {
            @Override public void onClick(View v) { pickGalleryImage(REQ_IMPORT_BG_IMAGE); }
        });

        addPanelTitle("Procedural Studio Backdrops");
        LinearLayout procRow = makeHScrollRow();
        for (int i = 0; i < CanvasBackground.PROCEDURAL_NAMES.length; i++) {
            final int pIdx = i;
            boolean active = document.background.type == CanvasBackground.TYPE_PROCEDURAL && document.background.proceduralIndex == pIdx;
            addRowBtn(procRow, CanvasBackground.PROCEDURAL_NAMES[i], active, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    document.background.type = CanvasBackground.TYPE_PROCEDURAL;
                    document.background.proceduralIndex = pIdx;
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            });
        }

        addPanelTitle("Master Cinema Finish (Vignette & Film Grain)");
        addLiveSlider("Vignette Intensity", 0, 100, document.effects.vignetteEnabled ? document.effects.vignetteIntensity : 0, new SliderCommit() {
            @Override
            public void onChanged(int val, boolean done) {
                document.effects.vignetteEnabled = val > 0;
                document.effects.vignetteIntensity = val;
                commitMutation(done);
            }
        });
        addLiveSlider("Film Grain", 0, 100, document.effects.noiseEnabled ? document.effects.noiseAlpha : 0, new SliderCommit() {
            @Override
            public void onChanged(int val, boolean done) {
                document.effects.noiseEnabled = val > 0;
                document.effects.noiseAlpha = val;
                commitMutation(done);
            }
        });
    }

    // =========================================================================
    // STUDIO 1: PROFESSIONAL PHOTO & COLOR GRADING ENGINE
    // =========================================================================

    private PhotoAdjustments resolveActivePhotoTarget() {
        LayerItem sel = document.getSelectedLayer();
        if (sel instanceof ImageStickerLayer) return ((ImageStickerLayer) sel).adjustments;
        if (sel instanceof AdjustmentLayer) return ((AdjustmentLayer) sel).adjustments;
        return document.effects;
    }

    private void markPhotoTargetDirty() {
        LayerItem sel = document.getSelectedLayer();
        if (sel != null) sel.markDirty();
    }

    private void buildPhotoGradeStudioPanel() {
        LayerItem sel = document.getSelectedLayer();
        String targetDesc = (sel instanceof ImageStickerLayer) ? ("Target: Photo Layer '" + sel.name + "'")
                : (sel instanceof AdjustmentLayer ? ("Target: Adjustment Layer '" + sel.name + "'") : "Target: Master Canvas Composite");
        addPanelTitle(targetDesc);

        LinearLayout subRow = makeHScrollRow();
        String[] subs = new String[]{"Light", "Presence", "RGB Curves", "HSL Mixer", "Color Wheels", "3D LUTs", "Crop & Straighten"};
        for (int i = 0; i < subs.length; i++) {
            final int sIdx = i;
            addRowBtn(subRow, subs[i], photoSubTab == i, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    photoSubTab = sIdx;
                    rebuildInspectorPanel();
                }
            });
        }

        final PhotoAdjustments adj = resolveActivePhotoTarget();

        if (photoSubTab == 0) { // Light & Tone
            addLiveSlider("Exposure (EV ×100)", -200, 200, adj.exposure, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.exposure = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Brightness", -100, 100, adj.brightness, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.brightness = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Contrast", -100, 100, adj.contrast, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.contrast = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Highlights", -100, 100, adj.highlights, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.highlights = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Shadows", -100, 100, adj.shadows, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.shadows = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Whites", -100, 100, adj.whites, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.whites = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Blacks", -100, 100, adj.blacks, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.blacks = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Matte Fade", 0, 100, adj.fade, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.fade = v; markPhotoTargetDirty(); commitMutation(d); }
            });
        } else if (photoSubTab == 1) { // White Balance, Color & Presence
            addLiveSlider("Temperature (Cool ↔ Warm)", -100, 100, adj.temperature, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.temperature = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Tint (Green ↔ Magenta)", -100, 100, adj.tint, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.tint = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Vibrance", -100, 100, adj.vibrance, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.vibrance = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Saturation", -100, 100, adj.saturation, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.saturation = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Clarity (Midtone Detail)", -100, 100, adj.clarity, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.clarity = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Dehaze", -100, 100, adj.dehaze, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.dehaze = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Sharpness", 0, 100, adj.sharpness, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.sharpness = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider("Noise Reduction", 0, 100, adj.noiseReduction, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.noiseReduction = v; markPhotoTargetDirty(); commitMutation(d); }
            });
        } else if (photoSubTab == 2) { // Interactive RGB & Master Spline Curves!
            LinearLayout chRow = makeHScrollRow();
            final String[] chNames = new String[]{"Master RGB", "Red", "Green", "Blue"};
            final int[] chColors = new int[]{LiquidGlassTheme.TEXT_PRIMARY, 0xFFEF5350, 0xFF34D399, 0xFF38BDF8};
            for (int c = 0; c < 4; c++) {
                final int ci = c;
                addRowBtn(chRow, chNames[c], activeCurveChannel == c, new View.OnClickListener() {
                    @Override public void onClick(View v) { activeCurveChannel = ci; rebuildInspectorPanel(); }
                });
            }
            addRowBtn(chRow, "Reset Curve", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (activeCurveChannel == 0) adj.masterCurve = PhotoAdjustments.defaultCurve();
                    else if (activeCurveChannel == 1) adj.redCurve = PhotoAdjustments.defaultCurve();
                    else if (activeCurveChannel == 2) adj.greenCurve = PhotoAdjustments.defaultCurve();
                    else adj.blueCurve = PhotoAdjustments.defaultCurve();
                    markPhotoTargetDirty();
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            });

            InteractiveCurveView curveView = new InteractiveCurveView(this);
            List<float[]> curPts = (activeCurveChannel == 0) ? adj.masterCurve
                    : (activeCurveChannel == 1 ? adj.redCurve : (activeCurveChannel == 2 ? adj.greenCurve : adj.blueCurve));
            curveView.setChannel(curPts, chColors[activeCurveChannel]);
            curveView.setOnCurveChangedListener(new InteractiveCurveView.OnCurveChangedListener() {
                @Override
                public void onCurveChanged(List<float[]> updatedPoints, boolean gestureFinished) {
                    if (activeCurveChannel == 0) adj.masterCurve = updatedPoints;
                    else if (activeCurveChannel == 1) adj.redCurve = updatedPoints;
                    else if (activeCurveChannel == 2) adj.greenCurve = updatedPoints;
                    else adj.blueCurve = updatedPoints;
                    markPhotoTargetDirty();
                    commitMutation(gestureFinished);
                }
            });
            inspectorContent.addView(curveView, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(155)));
        } else if (photoSubTab == 3) { // 8-Band HSL Color Mixer
            LinearLayout bRow = makeHScrollRow();
            for (int b = 0; b < 8; b++) {
                final int bi = b;
                addRowBtn(bRow, PhotoAdjustments.HSL_BAND_NAMES[b], activeHslBand == b, new View.OnClickListener() {
                    @Override public void onClick(View v) { activeHslBand = bi; rebuildInspectorPanel(); }
                });
            }
            String bandName = PhotoAdjustments.HSL_BAND_NAMES[activeHslBand];
            addLiveSlider(bandName + " Hue", -100, 100, adj.hslHue[activeHslBand], new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.hslHue[activeHslBand] = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider(bandName + " Saturation", -100, 100, adj.hslSat[activeHslBand], new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.hslSat[activeHslBand] = v; markPhotoTargetDirty(); commitMutation(d); }
            });
            addLiveSlider(bandName + " Luminance", -100, 100, adj.hslLum[activeHslBand], new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.hslLum[activeHslBand] = v; markPhotoTargetDirty(); commitMutation(d); }
            });
        } else if (photoSubTab == 4) { // 3-Way Color Grading Wheels + Split Balance
            LinearLayout wheelsRow = new LinearLayout(this);
            wheelsRow.setOrientation(LinearLayout.HORIZONTAL);

            ColorGradingWheelView shW = new ColorGradingWheelView(this);
            shW.setValues(adj.shadowsWheelHue, adj.shadowsWheelSat);
            shW.setOnWheelChangedListener(new ColorGradingWheelView.OnWheelChangedListener() {
                @Override public void onWheelChanged(float h, float s, boolean done) {
                    adj.shadowsWheelHue = h; adj.shadowsWheelSat = s; markPhotoTargetDirty(); commitMutation(done);
                }
            });
            ColorGradingWheelView midW = new ColorGradingWheelView(this);
            midW.setValues(adj.midtonesWheelHue, adj.midtonesWheelSat);
            midW.setOnWheelChangedListener(new ColorGradingWheelView.OnWheelChangedListener() {
                @Override public void onWheelChanged(float h, float s, boolean done) {
                    adj.midtonesWheelHue = h; adj.midtonesWheelSat = s; markPhotoTargetDirty(); commitMutation(done);
                }
            });
            ColorGradingWheelView hiW = new ColorGradingWheelView(this);
            hiW.setValues(adj.highlightsWheelHue, adj.highlightsWheelSat);
            hiW.setOnWheelChangedListener(new ColorGradingWheelView.OnWheelChangedListener() {
                @Override public void onWheelChanged(float h, float s, boolean done) {
                    adj.highlightsWheelHue = h; adj.highlightsWheelSat = s; markPhotoTargetDirty(); commitMutation(done);
                }
            });

            wheelsRow.addView(wrapWheelCol("Shadows", shW), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            wheelsRow.addView(wrapWheelCol("Midtones", midW), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            wheelsRow.addView(wrapWheelCol("Highlights", hiW), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            inspectorContent.addView(wheelsRow);

            addLiveSlider("Split Balance", -100, 100, adj.splitBalance, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.splitBalance = v; markPhotoTargetDirty(); commitMutation(d); }
            });
        } else if (photoSubTab == 5) { // 3D .cube LUTs
            LinearLayout lutRow = makeHScrollRow();
            for (int i = 0; i < CubeLut.BUILTIN_LUT_NAMES.length; i++) {
                final int li = i;
                boolean active = adj.builtInLutIndex == li && (adj.customCubeLutPath == null || adj.customCubeLutPath.isEmpty());
                addRowBtn(lutRow, CubeLut.BUILTIN_LUT_NAMES[i], active, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        adj.builtInLutIndex = li;
                        adj.customCubeLutPath = "";
                        markPhotoTargetDirty();
                        commitMutation(true);
                        rebuildInspectorPanel();
                    }
                });
            }
            addRowBtn(lutRow, "+ Load .cube File", !adj.customCubeLutPath.isEmpty(), new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    Intent i = new Intent(Intent.ACTION_GET_CONTENT);
                    i.setType("*/*");
                    startActivityForResult(Intent.createChooser(i, "Select Adobe .cube 3D LUT"), REQ_IMPORT_CUBE_LUT);
                }
            });
            addLiveSlider("LUT Intensity (%)", 0, 100, adj.lutIntensity, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { adj.lutIntensity = v; markPhotoTargetDirty(); commitMutation(d); }
            });
        } else if (photoSubTab == 6) { // Crop, Aspect Lock & Auto-Zoom Straighten
            if (!(sel instanceof ImageStickerLayer)) {
                addInfoNote("Select a Photo Layer on canvas to apply Aspect Ratio Crop, Straighten, or H/V Flip.");
                return;
            }
            final ImageStickerLayer il = (ImageStickerLayer) sel;
            LinearLayout aspRow = makeHScrollRow();
            for (int a = 0; a < CropTransformHelper.ASPECT_LABELS.length; a++) {
                final int ai = a;
                addRowBtn(aspRow, CropTransformHelper.ASPECT_LABELS[a], false, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        float[] box = CropTransformHelper.computeAspectCropNormalized(
                                Math.round(il.width), Math.round(il.height), CropTransformHelper.ASPECT_RATIOS[ai]);
                        il.cropLeft = box[0]; il.cropTop = box[1]; il.cropRight = box[2]; il.cropBottom = box[3];
                        il.markDirty();
                        commitMutation(true);
                    }
                });
            }
            addLiveSlider("Straighten Angle (°)", -45, 45, Math.round(il.straightenDeg), new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { il.straightenDeg = v; il.markDirty(); commitMutation(d); }
            });
            LinearLayout flipRow = makeHScrollRow();
            addRowBtn(flipRow, "Flip Horizontal", il.flipH, new View.OnClickListener() {
                @Override public void onClick(View v) { il.flipH = !il.flipH; il.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
            });
            addRowBtn(flipRow, "Flip Vertical", il.flipV, new View.OnClickListener() {
                @Override public void onClick(View v) { il.flipV = !il.flipV; il.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
            });
            addRowBtn(flipRow, "Circular Avatar Crop", il.circularCrop, new View.OnClickListener() {
                @Override public void onClick(View v) { il.circularCrop = !il.circularCrop; il.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
            });
        }
    }

    // =========================================================================
    // STUDIO 2: MULTILINGUAL & BENGALI TYPOGRAPHY STUDIO
    // =========================================================================

    private void buildTypographyStudioPanel() {
        LayerItem sel = document.getSelectedLayer();
        if (!(sel instanceof TextLayer)) {
            addPanelTitle("Typography & বাংলা Studio");
            LinearLayout startRow = makeHScrollRow();
            addRowBtn(startRow, "+ Add Headline Text", true, new View.OnClickListener() {
                @Override public void onClick(View v) { addNewTextLayer("STUDIO HEADLINE", "asset:BebasNeue-Regular.ttf"); }
            });
            addRowBtn(startRow, "+ বাংলা যুক্তাক্ষর টেক্সট", true, new View.OnClickListener() {
                @Override public void onClick(View v) { addNewTextLayer("সৃজনশীল শিল্পকলা\nও সৌন্দর্য", "asset:HindSiliguri-Bold.ttf"); }
            });
            addRowBtn(startRow, "+ Apply Font Pairing", false, new View.OnClickListener() {
                @Override public void onClick(View v) { showFontPairingDialog(); }
            });
            return;
        }

        final TextLayer tl = (TextLayer) sel;
        LinearLayout topActions = makeHScrollRow();
        addRowBtn(topActions, "Edit Text", true, new View.OnClickListener() {
            @Override public void onClick(View v) { showEditTextDialog(tl); }
        });
        addRowBtn(topActions, "Font Vault / TTF", false, new View.OnClickListener() {
            @Override public void onClick(View v) { showFontPickerDialog(tl); }
        });
        addRowBtn(topActions, "Font Pairings", false, new View.OnClickListener() {
            @Override public void onClick(View v) { showFontPairingDialog(); }
        });
        addRowBtn(topActions, "Color", tl.fillType == TextLayer.FILL_SOLID, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LiquidColorPickerSheet.showColorPicker(MainActivity.this, "Text Fill Color", tl.textColor, MainActivity.this,
                        new LiquidColorPickerSheet.ColorCallback() {
                            @Override
                            public void onColorPicked(int c) {
                                tl.fillType = TextLayer.FILL_SOLID;
                                tl.textMaterial = TextLayer.MAT_STANDARD;
                                tl.textColor = c;
                                tl.markDirty();
                                commitMutation(true);
                            }
                        });
            }
        });
        addRowBtn(topActions, "Gradient", tl.fillType == TextLayer.FILL_GRADIENT, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LiquidColorPickerSheet.showGradientBuilder(MainActivity.this, "Text Gradient",
                        tl.fillGradient.mode, tl.fillGradient.colors, tl.fillGradient.angleDeg, MainActivity.this,
                        new LiquidColorPickerSheet.GradientResultCallback() {
                            @Override
                            public void onGradientConfirmed(int mode, int[] colors, float angleDeg) {
                                tl.fillType = TextLayer.FILL_GRADIENT;
                                tl.textMaterial = TextLayer.MAT_STANDARD;
                                tl.fillGradient.mode = mode;
                                tl.fillGradient.colors = colors;
                                tl.fillGradient.angleDeg = angleDeg;
                                tl.markDirty();
                                commitMutation(true);
                            }
                        });
            }
        });
        addRowBtn(topActions, "Photo Texture", tl.fillType == TextLayer.FILL_TEXTURE, new View.OnClickListener() {
            @Override public void onClick(View v) { pickGalleryImage(REQ_IMPORT_TEXT_TEXTURE); }
        });

        addPanelTitle("Typography Materials (Metal • Gold • Chrome • Liquid Glass • Neon)");
        LinearLayout matRow = makeHScrollRow();
        for (int m = 0; m < TextLayer.TEXT_MATERIAL_NAMES.length; m++) {
            final int mi = m;
            addRowBtn(matRow, TextLayer.TEXT_MATERIAL_NAMES[m], tl.textMaterial == mi, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    tl.textMaterial = mi;
                    tl.markDirty();
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            });
        }

        addPanelTitle("Style, Vertical & Direction");
        LinearLayout stRow = makeHScrollRow();
        addRowBtn(stRow, "Bold", tl.bold, new View.OnClickListener() {
            @Override public void onClick(View v) { tl.bold = !tl.bold; tl.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });
        addRowBtn(stRow, "Italic", tl.italic, new View.OnClickListener() {
            @Override public void onClick(View v) { tl.italic = !tl.italic; tl.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });
        addRowBtn(stRow, "Vertical Stack", tl.verticalText, new View.OnClickListener() {
            @Override public void onClick(View v) { tl.verticalText = !tl.verticalText; tl.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });
        addRowBtn(stRow, "RTL Script", tl.rtlForce, new View.OnClickListener() {
            @Override public void onClick(View v) { tl.rtlForce = !tl.rtlForce; tl.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });
        addRowBtn(stRow, "Align L/C/R", false, new View.OnClickListener() {
            @Override public void onClick(View v) { tl.alignment = (tl.alignment + 1) % 3; tl.markDirty(); commitMutation(true); }
        });
        addRowBtn(stRow, "Pill Box", tl.boxEnabled, new View.OnClickListener() {
            @Override public void onClick(View v) { tl.boxEnabled = !tl.boxEnabled; tl.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });
        addRowBtn(stRow, "Mirror Floor", tl.reflectionEnabled, new View.OnClickListener() {
            @Override public void onClick(View v) { tl.reflectionEnabled = !tl.reflectionEnabled; tl.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });

        addLiveSlider("Font Size", 16, 360, Math.round(tl.textSize), new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { tl.textSize = v; tl.markDirty(); commitMutation(d); }
        });
        addLiveSlider("Letter Spacing (×100)", -15, 80, Math.round(tl.letterSpacing * 100f), new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { tl.letterSpacing = v / 100f; tl.markDirty(); commitMutation(d); }
        });
        addLiveSlider("Line Spacing", -40, 120, Math.round(tl.lineSpacingExtra), new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { tl.lineSpacingExtra = v; tl.markDirty(); commitMutation(d); }
        });
        addLiveSlider("Outline Stroke", 0, 32, tl.strokeEnabled ? Math.round(tl.strokeWidth) : 0, new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { tl.strokeEnabled = v > 0; tl.strokeWidth = v; tl.markDirty(); commitMutation(d); }
        });

        addPanelTitle("Path Curve & 2D Mesh Text Warp");
        LinearLayout warpRow = makeHScrollRow();
        for (int w = 0; w < TextLayer.WARP_MODE_NAMES.length; w++) {
            final int wi = w;
            addRowBtn(warpRow, TextLayer.WARP_MODE_NAMES[w], tl.warpMode == wi, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    tl.warpMode = wi;
                    if (wi != TextLayer.WARP_ARC) tl.curveAngle = 0;
                    tl.markDirty();
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            });
        }
        addLiveSlider("Warp / Arc Bend", -100, 100, tl.warpIntensity, new SliderCommit() {
            @Override
            public void onChanged(int v, boolean d) {
                tl.warpIntensity = v;
                if (tl.warpMode == TextLayer.WARP_ARC) tl.curveAngle = Math.round(v * 3.2f);
                tl.markDirty();
                commitMutation(d);
            }
        });
    }

    // =========================================================================
    // STUDIO 3: CUSTOM BRUSH, SYMMETRY, CUBIC BEZIER & VECTOR BOOLEAN STUDIO
    // =========================================================================

    private void buildDrawAndVectorStudioPanel() {
        LayerItem sel = document.getSelectedLayer();

        addPanelTitle("Canvas Interaction Mode");
        LinearLayout modeRow = makeHScrollRow();
        addRowBtn(modeRow, "Move / Transform", canvasView.getInteractionTool() == StudioCanvasView.TOOL_TRANSFORM, new View.OnClickListener() {
            @Override public void onClick(View v) { canvasView.setInteractionTool(StudioCanvasView.TOOL_TRANSFORM); rebuildInspectorPanel(); }
        });
        addRowBtn(modeRow, "Paint Brush (Stylus)", canvasView.getInteractionTool() == StudioCanvasView.TOOL_BRUSH_DRAW, new View.OnClickListener() {
            @Override public void onClick(View v) { canvasView.setInteractionTool(StudioCanvasView.TOOL_BRUSH_DRAW); rebuildInspectorPanel(); }
        });
        addRowBtn(modeRow, "Cubic Bezier Handles", canvasView.getInteractionTool() == StudioCanvasView.TOOL_BEZIER_EDIT, new View.OnClickListener() {
            @Override public void onClick(View v) { canvasView.setInteractionTool(StudioCanvasView.TOOL_BEZIER_EDIT); rebuildInspectorPanel(); }
        });

        // Vector Shape & Boolean Inspector when ShapeLayer is selected
        if (sel instanceof ShapeLayer && canvasView.getInteractionTool() == StudioCanvasView.TOOL_TRANSFORM) {
            final ShapeLayer sl = (ShapeLayer) sel;
            addPanelTitle("Vector Compound Boolean Operation");
            LinearLayout boolRow = makeHScrollRow();
            for (int b = 0; b < ShapeLayer.BOOLEAN_OP_NAMES.length; b++) {
                final int bi = b;
                addRowBtn(boolRow, ShapeLayer.BOOLEAN_OP_NAMES[b], sl.booleanOp == bi, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        sl.booleanOp = bi;
                        sl.markDirty();
                        commitMutation(true);
                        rebuildInspectorPanel();
                    }
                });
            }
            if (sl.booleanOp != ShapeLayer.BOOL_NONE) {
                addLiveSlider("Boolean Cutter Offset X", -220, 220, Math.round(sl.secondaryOffsetX), new SliderCommit() {
                    @Override public void onChanged(int v, boolean d) { sl.secondaryOffsetX = v; sl.markDirty(); commitMutation(d); }
                });
                addLiveSlider("Boolean Cutter Scale (%)", 20, 130, Math.round(sl.secondaryScale * 100f), new SliderCommit() {
                    @Override public void onChanged(int v, boolean d) { sl.secondaryScale = v / 100f; sl.markDirty(); commitMutation(d); }
                });
            }
            LinearLayout shColors = makeHScrollRow();
            addRowBtn(shColors, "Shape Fill Color", sl.fillType == 0, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    LiquidColorPickerSheet.showColorPicker(MainActivity.this, "Shape Color", sl.fillColor, MainActivity.this,
                            new LiquidColorPickerSheet.ColorCallback() {
                                @Override public void onColorPicked(int c) { sl.fillType = 0; sl.fillColor = c; sl.markDirty(); commitMutation(true); }
                            });
                }
            });
            addRowBtn(shColors, "Shape Gradient", sl.fillType == 1, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    LiquidColorPickerSheet.showGradientBuilder(MainActivity.this, "Shape Gradient",
                            sl.fillGradient.mode, sl.fillGradient.colors, sl.fillGradient.angleDeg, MainActivity.this,
                            new LiquidColorPickerSheet.GradientResultCallback() {
                                @Override
                                public void onGradientConfirmed(int m, int[] cols, float ang) {
                                    sl.fillType = 1; sl.fillGradient.mode = m; sl.fillGradient.colors = cols; sl.fillGradient.angleDeg = ang;
                                    sl.markDirty(); commitMutation(true);
                                }
                            });
                }
            });
            addLiveSlider("Corner Radius", 0, 160, Math.round(sl.cornerRadius), new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { sl.cornerRadius = v; sl.markDirty(); commitMutation(d); }
            });
            addLiveSlider("Outline Stroke", 0, 32, Math.round(sl.strokeWidth), new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { sl.strokeWidth = v; sl.markDirty(); commitMutation(d); }
            });
            return;
        }

        // Cubic Bezier Node Tools
        if (sel instanceof DrawingLayer && ((DrawingLayer) sel).isBezierMode) {
            final DrawingLayer dl = (DrawingLayer) sel;
            addPanelTitle("Cubic Bezier Vector Path (" + dl.bezierNodes.size() + " anchors)");
            LinearLayout bzRow = makeHScrollRow();
            addRowBtn(bzRow, "+ Add Anchor", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dl.bezierNodes.add(new DrawingLayer.BezierNode(80f, 80f, 40f, 80f, 120f, 80f));
                    dl.markDirty(); commitMutation(true); rebuildInspectorPanel();
                }
            });
            addRowBtn(bzRow, "- Remove Anchor", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (dl.bezierNodes.size() > 2) {
                        dl.bezierNodes.remove(dl.bezierNodes.size() - 1);
                        dl.markDirty(); commitMutation(true); rebuildInspectorPanel();
                    }
                }
            });
            addRowBtn(bzRow, "Closed Path", dl.bezierClosed, new View.OnClickListener() {
                @Override public void onClick(View v) { dl.bezierClosed = !dl.bezierClosed; dl.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
            });
            addRowBtn(bzRow, "Fill Toggle", dl.bezierFillEnabled, new View.OnClickListener() {
                @Override public void onClick(View v) { dl.bezierFillEnabled = !dl.bezierFillEnabled; dl.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
            });
            return;
        }

        // Custom Brush & Symmetry Engine Controls
        addPanelTitle("Brush Preset");
        LinearLayout brRow = makeHScrollRow();
        for (int b = 0; b < DrawingLayer.BRUSH_NAMES.length; b++) {
            final int bi = b;
            addRowBtn(brRow, DrawingLayer.BRUSH_NAMES[b], canvasView.brushType == bi, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    canvasView.brushType = bi;
                    canvasView.setInteractionTool(StudioCanvasView.TOOL_BRUSH_DRAW);
                    rebuildInspectorPanel();
                }
            });
        }
        addRowBtn(brRow, "Brush Color", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LiquidColorPickerSheet.showColorPicker(MainActivity.this, "Brush Ink Color", canvasView.brushColor, MainActivity.this,
                        new LiquidColorPickerSheet.ColorCallback() {
                            @Override public void onColorPicked(int c) { canvasView.brushColor = c; }
                        });
            }
        });

        addPanelTitle("Mandala & Mirror Symmetry");
        LinearLayout symRow = makeHScrollRow();
        for (int s = 0; s < DrawingLayer.SYMMETRY_NAMES.length; s++) {
            final int si = s;
            addRowBtn(symRow, DrawingLayer.SYMMETRY_NAMES[s], canvasView.brushSymmetry == si, new View.OnClickListener() {
                @Override public void onClick(View v) { canvasView.brushSymmetry = si; rebuildInspectorPanel(); }
            });
        }

        addLiveSlider("Brush Size", 2, 120, Math.round(canvasView.brushWidth), new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { canvasView.brushWidth = v; }
        });
        addLiveSlider("Brush Hardness (%)", 5, 100, canvasView.brushHardness, new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { canvasView.brushHardness = v; }
        });
        addLiveSlider("Dab Spacing (%)", 6, 80, canvasView.brushSpacing, new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { canvasView.brushSpacing = v; }
        });
        addLiveSlider("Brush Opacity", 15, 255, canvasView.brushOpacity, new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { canvasView.brushOpacity = v; }
        });
    }

    // =========================================================================
    // STUDIO 4: RETOUCH & BACKGROUND CUTOUT STUDIO
    // =========================================================================

    private void buildRetouchStudioPanel() {
        LayerItem sel = document.getSelectedLayer();
        if (!(sel instanceof ImageStickerLayer)) {
            addInfoNote("Select or '+ Photo' add a Photo Layer to use Healing, Clone Stamp, Blemish Removal, Skin Smoothing, Dodge/Burn, Red-Eye, and Smart Cutout.");
            return;
        }
        final ImageStickerLayer il = (ImageStickerLayer) sel;
        canvasView.setInteractionTool(StudioCanvasView.TOOL_RETOUCH);

        addPanelTitle("Brush Retouch Tool (Paint directly on photo)");
        LinearLayout rtRow = makeHScrollRow();
        final String[] rNames = new String[]{
                "Healing Brush", "Clone Stamp", "Spot / Blemish", "Skin Smooth", "Dodge (Lighten)", "Burn (Darken)", "Red-Eye Fix"
        };
        for (int r = 0; r < rNames.length; r++) {
            final int ri = r;
            addRowBtn(rtRow, rNames[r], canvasView.retouchMode == ri, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    canvasView.retouchMode = ri;
                    canvasView.setInteractionTool(StudioCanvasView.TOOL_RETOUCH);
                    rebuildInspectorPanel();
                }
            });
        }

        LinearLayout srcRow = makeHScrollRow();
        if (canvasView.retouchMode == ImageStickerLayer.RETOUCH_HEAL || canvasView.retouchMode == ImageStickerLayer.RETOUCH_CLONE) {
            addRowBtn(srcRow, canvasView.pickingRetouchSource ? "Tap Photo for Source…" : "Set Heal/Clone Source",
                    canvasView.pickingRetouchSource, new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            canvasView.pickingRetouchSource = !canvasView.pickingRetouchSource;
                            rebuildInspectorPanel();
                        }
                    });
        }
        addRowBtn(srcRow, "Undo Last Retouch", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (!il.retouchStrokes.isEmpty()) {
                    il.retouchStrokes.remove(il.retouchStrokes.size() - 1);
                    il.markDirty();
                    commitMutation(true);
                }
            }
        });
        addRowBtn(srcRow, "Exit Retouch Brush", false, new View.OnClickListener() {
            @Override public void onClick(View v) { canvasView.setInteractionTool(StudioCanvasView.TOOL_TRANSFORM); }
        });

        addLiveSlider("Retouch Radius", 10, 120, Math.round(canvasView.retouchRadiusNorm * 1000f), new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { canvasView.retouchRadiusNorm = v / 1000f; }
        });
        addLiveSlider("Retouch Strength (%)", 10, 100, Math.round(canvasView.retouchStrength * 100f), new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { canvasView.retouchStrength = v / 100f; }
        });

        addPanelTitle("Background Removal (Edge-Cluster Cutout & Chroma Key)");
        LinearLayout cutRow = makeHScrollRow();
        addRowBtn(cutRow, "Smart Edge Cutout", il.smartBgCutout, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                il.smartBgCutout = !il.smartBgCutout;
                il.markDirty();
                commitMutation(true);
                rebuildInspectorPanel();
            }
        });
        addRowBtn(cutRow, "Chroma Key Color", il.chromaEnabled, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                il.chromaEnabled = !il.chromaEnabled;
                il.markDirty();
                commitMutation(true);
                rebuildInspectorPanel();
            }
        });
        addRowBtn(cutRow, "Pick Key Color", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                onRequestCanvasEyedropper(new LiquidColorPickerSheet.ColorCallback() {
                    @Override
                    public void onColorPicked(int c) {
                        il.chromaEnabled = true;
                        il.chromaColor = c;
                        il.markDirty();
                        commitMutation(true);
                        rebuildInspectorPanel();
                    }
                });
            }
        });
        addLiveSlider("Cutout / Chroma Tolerance", 5, 90, il.chromaTolerance, new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { il.chromaTolerance = v; il.markDirty(); commitMutation(d); }
        });
    }

    // =========================================================================
    // STUDIO 5: COHERENT 3D EXTRUSION, CAMERA, BEVEL & MATERIAL STUDIO
    // =========================================================================

    private void build3DMaterialStudioPanel() {
        final LayerItem sel = document.getSelectedLayer();
        if (sel == null) {
            addInfoNote("Select any Text, Vector Shape, Sticker, or Layer to apply 3D Extrusion, Camera Tilt, Perspective, and Materials.");
            return;
        }

        addPanelTitle("One-Tap 3D Material Presets");
        LinearLayout presetRow = makeHScrollRow();
        for (int m = 0; m < Material3DSpec.MATERIAL_NAMES.length; m++) {
            final int mi = m;
            boolean active = sel.extrudeEnabled && sel.material3D.materialType == mi;
            addRowBtn(presetRow, Material3DSpec.MATERIAL_NAMES[m], active, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    sel.extrudeEnabled = true;
                    sel.material3D.materialType = mi;
                    sel.shadow3dEnabled = true;
                    sel.markDirty();
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            });
        }

        LinearLayout togRow = makeHScrollRow();
        addRowBtn(togRow, "3D Extrude", sel.extrudeEnabled, new View.OnClickListener() {
            @Override public void onClick(View v) { sel.extrudeEnabled = !sel.extrudeEnabled; sel.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });
        addRowBtn(togRow, sel.extrudeMode == 0 ? "Mode: Perspective" : "Mode: Oblique", false, new View.OnClickListener() {
            @Override public void onClick(View v) { sel.extrudeMode = (sel.extrudeMode + 1) % 2; sel.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });
        addRowBtn(togRow, "Surface Bevel", sel.embossEnabled, new View.OnClickListener() {
            @Override public void onClick(View v) { sel.embossEnabled = !sel.embossEnabled; sel.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });
        addRowBtn(togRow, "3D Floor Shadow", sel.shadow3dEnabled, new View.OnClickListener() {
            @Override public void onClick(View v) { sel.shadow3dEnabled = !sel.shadow3dEnabled; sel.markDirty(); commitMutation(true); rebuildInspectorPanel(); }
        });
        addRowBtn(togRow, "4-Corner Quad Warp", sel.perspectiveEnabled, new View.OnClickListener() {
            @Override public void onClick(View v) { sel.perspectiveEnabled = !sel.perspectiveEnabled; commitMutation(true); rebuildInspectorPanel(); }
        });

        addLiveSlider("Extrude Depth", 2, 72, sel.extrudeDepth, new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { sel.extrudeDepth = v; sel.markDirty(); commitMutation(d); }
        });
        addLiveSlider("Light Azimuth (°)", 0, 360, sel.material3D.lightAzimuth, new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { sel.material3D.lightAzimuth = v; sel.embossLightAngle = v; sel.markDirty(); commitMutation(d); }
        });
        addLiveSlider("Environment Reflection", 0, 100, sel.material3D.envReflection, new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { sel.material3D.envReflection = v; sel.markDirty(); commitMutation(d); }
        });
        addLiveSlider("3D Tilt X (°)", -65, 65, Math.round(sel.rotationX), new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { sel.rotationX = v; commitMutation(d); }
        });
        addLiveSlider("3D Tilt Y (°)", -65, 65, Math.round(sel.rotationY), new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { sel.rotationY = v; commitMutation(d); }
        });
        addLiveSlider("Rotation Z (°)", -180, 180, Math.round(sel.rotationZ), new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { sel.rotationZ = v; commitMutation(d); }
        });
    }

    // =========================================================================
    // STUDIO 6: LAYER BLEND MODES, CLIPPING MASKS, LAYER MASKS & GLOW FX
    // =========================================================================

    private void buildBlendAndMaskStudioPanel() {
        final LayerItem sel = document.getSelectedLayer();
        if (sel == null) {
            addInfoNote("Select any layer to configure Blend Modes, Non-Destructive Layer Masks, Clipping Masks, and Neon Glow.");
            return;
        }

        addPanelTitle("Blend Mode & Clipping (" + sel.blendMode.label + ")");
        LinearLayout bmRow = makeHScrollRow();
        for (final BlendMode bm : BlendMode.values()) {
            addRowBtn(bmRow, bm.label, sel.blendMode == bm, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    sel.blendMode = bm;
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            });
        }

        LinearLayout clipRow = makeHScrollRow();
        addRowBtn(clipRow, "Clip to Layer Below", sel.clippingMask, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sel.clippingMask = !sel.clippingMask;
                commitMutation(true);
                rebuildInspectorPanel();
            }
        });
        addRowBtn(clipRow, "Outer Shadow / Neon", sel.shadowEnabled, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sel.shadowEnabled = !sel.shadowEnabled;
                sel.markDirty();
                commitMutation(true);
                rebuildInspectorPanel();
            }
        });
        addRowBtn(clipRow, "Shadow Color", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LiquidColorPickerSheet.showColorPicker(MainActivity.this, "Shadow / Neon Glow Color",
                        sel.shadowColor, MainActivity.this, new LiquidColorPickerSheet.ColorCallback() {
                            @Override
                            public void onColorPicked(int c) {
                                sel.shadowEnabled = true;
                                sel.shadowColor = c;
                                sel.markDirty();
                                commitMutation(true);
                            }
                        });
            }
        });

        addLiveSlider("Layer Opacity", 0, 255, sel.opacity, new SliderCommit() {
            @Override public void onChanged(int v, boolean d) { sel.opacity = v; commitMutation(d); }
        });
        if (sel.shadowEnabled) {
            addLiveSlider("Shadow / Glow Blur", 1, 60, Math.round(sel.shadowRadius), new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { sel.shadowRadius = v; sel.markDirty(); commitMutation(d); }
            });
        }

        addPanelTitle("Non-Destructive Layer / Selective Mask");
        final LayerMask mask = sel.layerMask;
        LinearLayout mkRow = makeHScrollRow();
        final String[] mkModes = new String[]{"Off", "Brush Mask", "Linear Fade", "Radial Spotlight", "Luminance Range"};
        for (int m = 0; m < mkModes.length; m++) {
            final int mi = m;
            addRowBtn(mkRow, mkModes[m], mask.mode == mi, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    mask.mode = mi;
                    canvasView.setInteractionTool(mi == LayerMask.MODE_BRUSH
                            ? StudioCanvasView.TOOL_MASK_BRUSH : StudioCanvasView.TOOL_TRANSFORM);
                    sel.markDirty();
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            });
        }
        if (mask.mode != LayerMask.MODE_NONE) {
            LinearLayout mkSub = makeHScrollRow();
            if (mask.mode == LayerMask.MODE_BRUSH) {
                addRowBtn(mkSub, canvasView.maskRevealMode ? "Brush: Reveal" : "Brush: Conceal/Erase",
                        true, new View.OnClickListener() {
                            @Override
                            public void onClick(View v) {
                                canvasView.maskRevealMode = !canvasView.maskRevealMode;
                                rebuildInspectorPanel();
                            }
                        });
            }
            addRowBtn(mkSub, "Invert Mask", mask.inverted, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    mask.inverted = !mask.inverted;
                    sel.markDirty();
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            });
            addRowBtn(mkSub, "Clear Mask", false, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    mask.strokes.clear();
                    mask.mode = LayerMask.MODE_NONE;
                    canvasView.setInteractionTool(StudioCanvasView.TOOL_TRANSFORM);
                    sel.markDirty();
                    commitMutation(true);
                    rebuildInspectorPanel();
                }
            });
            addLiveSlider("Mask Feather", 0, 48, mask.featherRadius, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { mask.featherRadius = v; sel.markDirty(); commitMutation(d); }
            });
            addLiveSlider("Mask Strength (%)", 0, 100, mask.opacity, new SliderCommit() {
                @Override public void onChanged(int v, boolean d) { mask.opacity = v; sel.markDirty(); commitMutation(d); }
            });
        }
    }

    // =========================================================================
    // Dialogs, Helpers & Lifecycle
    // =========================================================================

    private void addNewTextLayer(String content, String fontKey) {
        TextLayer tl = new TextLayer(content);
        tl.fontKey = fontKey;
        tl.centerX = document.canvasWidth * 0.5f;
        tl.centerY = document.canvasHeight * 0.5f;
        document.addLayer(tl);
        activeStudio = 2;
        commitMutation(true);
        rebuildStudioTabs();
        rebuildInspectorPanel();
    }

    private void showEditTextDialog(final TextLayer tl) {
        final EditText input = new EditText(this);
        input.setText(tl.text);
        input.setMinLines(3);
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Edit Multilingual / বাংলা Text")
                .setView(input)
                .setPositiveButton("Apply", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        tl.text = input.getText().toString();
                        tl.name = TextLayer.summarizeName(tl.text);
                        tl.markDirty();
                        commitMutation(true);
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void showFontPickerDialog(final TextLayer tl) {
        final List<FontVault.FontEntry> fonts = FontVault.listAvailableFonts(this);
        String[] labels = new String[fonts.size() + 1];
        for (int i = 0; i < fonts.size(); i++) {
            FontVault.FontEntry f = fonts.get(i);
            labels[i] = f.displayName + " — " + f.samplePreview;
        }
        labels[fonts.size()] = "+ Import Custom .TTF / .OTF Font File…";

        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Select Typeface")
                .setItems(labels, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == fonts.size()) {
                            Intent i = new Intent(Intent.ACTION_GET_CONTENT);
                            i.setType("*/*");
                            startActivityForResult(Intent.createChooser(i, "Select .ttf or .otf"), REQ_IMPORT_FONT);
                        } else {
                            tl.fontKey = fonts.get(which).key;
                            tl.markDirty();
                            commitMutation(true);
                        }
                    }
                })
                .show();
    }

    private void showFontPairingDialog() {
        final FontVault.FontPairing[] pairs = FontVault.getCuratedPairings();
        String[] names = new String[pairs.length];
        for (int i = 0; i < pairs.length; i++) names[i] = pairs[i].name;
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Insert Curated Font Pairing")
                .setItems(names, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        FontVault.FontPairing fp = pairs[which];
                        TextLayer h = new TextLayer(fp.sampleHeadline);
                        h.fontKey = fp.headlineFontKey;
                        h.textSize = 112f;
                        h.centerX = document.canvasWidth * 0.5f;
                        h.centerY = document.canvasHeight * 0.45f;
                        h.textMaterial = TextLayer.MAT_WARM_GOLD;
                        document.addLayer(h);

                        TextLayer b = new TextLayer(fp.sampleSubhead);
                        b.fontKey = fp.bodyFontKey;
                        b.textSize = 52f;
                        b.centerX = document.canvasWidth * 0.5f;
                        b.centerY = document.canvasHeight * 0.57f;
                        document.addLayer(b);
                        commitMutation(true);
                        rebuildInspectorPanel();
                    }
                })
                .show();
    }

    private void showQuotesPickerDialog() {
        final Map<String, String[]> map = QuotesCatalog.getCategories();
        final String[] cats = map.keySet().toArray(new String[0]);
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Quotes & বাংলা উক্তি")
                .setItems(cats, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int cIdx) {
                        final String cat = cats[cIdx];
                        final String[] quotes = map.get(cat);
                        new AlertDialog.Builder(MainActivity.this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                                .setTitle(cat)
                                .setItems(quotes, new DialogInterface.OnClickListener() {
                                    @Override
                                    public void onClick(DialogInterface d2, int qIdx) {
                                        String font = cat.contains("বাংলা") ? "asset:HindSiliguri-Bold.ttf" : "asset:BebasNeue-Regular.ttf";
                                        addNewTextLayer(quotes[qIdx], font);
                                    }
                                })
                                .show();
                    }
                })
                .show();
    }

    private void showAddShapeDialog() {
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Insert Vector Shape")
                .setItems(ShapeLayer.SHAPE_LABELS, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        ShapeLayer sl = new ShapeLayer(which);
                        sl.centerX = document.canvasWidth * 0.5f;
                        sl.centerY = document.canvasHeight * 0.5f;
                        document.addLayer(sl);
                        activeStudio = 3;
                        commitMutation(true);
                        rebuildStudioTabs();
                        rebuildInspectorPanel();
                    }
                })
                .show();
    }

    private void showAddStickerDialog() {
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Insert Studio Vector Sticker")
                .setItems(ImageStickerLayer.STICKER_LABELS, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        ImageStickerLayer st = ImageStickerLayer.createSticker(which);
                        st.centerX = document.canvasWidth * 0.5f;
                        st.centerY = document.canvasHeight * 0.5f;
                        document.addLayer(st);
                        commitMutation(true);
                        rebuildInspectorPanel();
                    }
                })
                .show();
    }

    private void openLayerStudio() {
        LayerStudioSheet.show(this, document, renderEngine, repository, new LayerStudioSheet.LayerActionListener() {
            @Override
            public void onLayersChanged(boolean pushUndoSnapshot) {
                commitMutation(pushUndoSnapshot);
                rebuildInspectorPanel();
            }

            @Override
            public void onRequestRelinkLayer(ImageStickerLayer missingLayer) {
                pendingRelinkLayer = missingLayer;
                pickGalleryImage(REQ_RELINK_MISSING_LAYER);
            }
        });
    }

    private void openExportStudio() {
        ExportStudioDialog.show(this, renderEngine, document, new ExportStudioDialog.SafFolderRequester() {
            @Override
            public void onRequestSafExportFile(String suggestedFileName, String mimeType, StudioExportManager.ExportSpec pendingSpec) {
                pendingSafExportSpec = pendingSpec;
                Intent create = new Intent(Intent.ACTION_CREATE_DOCUMENT);
                create.addCategory(Intent.CATEGORY_OPENABLE);
                create.setType(mimeType);
                create.putExtra(Intent.EXTRA_TITLE, suggestedFileName);
                startActivityForResult(create, REQ_SAF_EXPORT_FILE);
            }
        });
    }

    private void saveCurrentProjectAsync() {
        AppExecutors.io().execute(new Runnable() {
            @Override
            public void run() {
                try {
                    repository.saveProjectBundle(document, renderEngine);
                    AppExecutors.runOnMain(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(MainActivity.this, "Saved .pxc bundle: " + document.projectTitle, Toast.LENGTH_SHORT).show();
                        }
                    });
                } catch (final Exception e) {
                    AppExecutors.runOnMain(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(MainActivity.this, "Save failed: " + e.getMessage(), Toast.LENGTH_LONG).show();
                        }
                    });
                }
            }
        });
    }

    private void promptRenameProject() {
        final EditText et = new EditText(this);
        et.setText(document.projectTitle);
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Project Title")
                .setView(et)
                .setPositiveButton("Apply", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        String t = et.getText().toString().trim();
                        if (!t.isEmpty()) {
                            document.projectTitle = t;
                            syncHeaderState();
                        }
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void promptCustomCanvasSize() {
        LinearLayout box = new LinearLayout(this);
        box.setPadding(dp(16), dp(12), dp(16), dp(4));
        final EditText wEt = new EditText(this);
        wEt.setInputType(InputType.TYPE_CLASS_NUMBER);
        wEt.setText(String.valueOf(document.canvasWidth));
        final EditText hEt = new EditText(this);
        hEt.setInputType(InputType.TYPE_CLASS_NUMBER);
        hEt.setText(String.valueOf(document.canvasHeight));
        box.addView(wEt, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        box.addView(hEt, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Custom Canvas Size (64 – 4096 px)")
                .setView(box)
                .setPositiveButton("Resize", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        try {
                            int nw = Math.max(64, Math.min(4096, Integer.parseInt(wEt.getText().toString().trim())));
                            int nh = Math.max(64, Math.min(4096, Integer.parseInt(hEt.getText().toString().trim())));
                            resizeDocumentProportionally(nw, nh);
                        } catch (Exception ignored) {}
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void resizeDocumentProportionally(int nw, int nh) {
        float sx = nw / (float) Math.max(1, document.canvasWidth);
        float sy = nh / (float) Math.max(1, document.canvasHeight);
        for (LayerItem l : document.getFlattenedLayerList()) {
            l.centerX *= sx;
            l.centerY *= sy;
        }
        document.canvasWidth = nw;
        document.canvasHeight = nh;
        commitMutation(true);
        rebuildInspectorPanel();
    }

    private void pickGalleryImage(int reqCode) {
        Intent i = new Intent(Intent.ACTION_GET_CONTENT);
        i.setType("image/*");
        startActivityForResult(Intent.createChooser(i, "Select Image"), reqCode);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData();

        if (requestCode == REQ_IMPORT_PHOTO_LAYER) {
            File f = repository.importMediaUri(uri, "photo");
            if (f != null) {
                BitmapFactory.Options bo = new BitmapFactory.Options();
                bo.inJustDecodeBounds = true;
                BitmapFactory.decodeFile(f.getAbsolutePath(), bo);
                float maxSide = Math.min(document.canvasWidth, document.canvasHeight) * 0.72f;
                float ratio = (bo.outWidth > 0 && bo.outHeight > 0) ? (bo.outWidth / (float) bo.outHeight) : 1f;
                float w = ratio >= 1f ? maxSide : maxSide * ratio;
                float h = ratio >= 1f ? maxSide / ratio : maxSide;
                ImageStickerLayer il = ImageStickerLayer.createFromFile(f.getAbsolutePath(), w, h);
                il.centerX = document.canvasWidth * 0.5f;
                il.centerY = document.canvasHeight * 0.5f;
                document.addLayer(il);
                commitMutation(true);
                rebuildInspectorPanel();
            }
        } else if (requestCode == REQ_IMPORT_BG_IMAGE) {
            File f = repository.importMediaUri(uri, "bg");
            if (f != null) {
                document.background.type = CanvasBackground.TYPE_IMAGE;
                document.background.imagePath = f.getAbsolutePath();
                commitMutation(true);
                rebuildInspectorPanel();
            }
        } else if (requestCode == REQ_IMPORT_TEXT_TEXTURE) {
            File f = repository.importMediaUri(uri, "tex");
            LayerItem sel = document.getSelectedLayer();
            if (f != null && sel instanceof TextLayer) {
                TextLayer tl = (TextLayer) sel;
                tl.fillType = TextLayer.FILL_TEXTURE;
                tl.textMaterial = TextLayer.MAT_STANDARD;
                tl.texturePath = f.getAbsolutePath();
                tl.markDirty();
                commitMutation(true);
            }
        } else if (requestCode == REQ_IMPORT_FONT) {
            String key = FontVault.importFontUri(this, uri, uri.getLastPathSegment());
            LayerItem sel = document.getSelectedLayer();
            if (key != null && sel instanceof TextLayer) {
                ((TextLayer) sel).fontKey = key;
                sel.markDirty();
                commitMutation(true);
            }
        } else if (requestCode == REQ_IMPORT_CUBE_LUT) {
            File f = repository.importMediaUri(uri, "lut_cube");
            if (f != null) {
                PhotoAdjustments adj = resolveActivePhotoTarget();
                adj.customCubeLutPath = f.getAbsolutePath();
                markPhotoTargetDirty();
                commitMutation(true);
                rebuildInspectorPanel();
            }
        } else if (requestCode == REQ_SAF_EXPORT_FILE && pendingSafExportSpec != null) {
            pendingSafExportSpec.safDestinationUri = uri;
            StudioExportManager.exportDocumentAsync(this, renderEngine, document, pendingSafExportSpec,
                    new CancelToken(), new StudioExportManager.ExportCallback() {
                        @Override public void onProgress(int percent, String stage) {}
                        @Override
                        public void onSuccess(String displayLocation, File cachedShareFile, int finalW, int finalH) {
                            Toast.makeText(MainActivity.this, "Exported " + finalW + "×" + finalH + " to selected folder!", Toast.LENGTH_LONG).show();
                        }
                        @Override public void onCancelled() {}
                        @Override
                        public void onError(String message) {
                            Toast.makeText(MainActivity.this, "SAF Export failed: " + message, Toast.LENGTH_LONG).show();
                        }
                    });
            pendingSafExportSpec = null;
        } else if (requestCode == REQ_RELINK_MISSING_LAYER && pendingRelinkLayer != null) {
            if (repository.relinkLayerToUri(pendingRelinkLayer, uri)) {
                commitMutation(true);
                Toast.makeText(this, "Relinked missing layer asset!", Toast.LENGTH_SHORT).show();
            }
            pendingRelinkLayer = null;
        }
    }

    @Override
    public void onRequestCanvasEyedropper(LiquidColorPickerSheet.ColorCallback targetCallback) {
        this.pendingEyedropperCallback = targetCallback;
        canvasView.setInteractionTool(StudioCanvasView.TOOL_EYEDROPPER);
        Toast.makeText(this, "Tap anywhere on canvas to sample exact color", Toast.LENGTH_SHORT).show();
    }

    private void commitMutation(boolean pushUndo) {
        canvasView.refreshCanvas();
        if (pushUndo) {
            history.recordSnapshot(document);
            if (LiquidGlassTheme.isAutosaveEnabled(this)) {
                final String jsonSnap = document.toJsonString();
                AppExecutors.io().execute(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            repository.writeAutosave(ProjectDocument.fromJsonString(jsonSnap));
                        } catch (Exception ignored) {}
                    }
                });
            }
        }
        syncHeaderState();
    }

    private void syncHeaderState() {
        titleBadge.setText(document.projectTitle);
        layerCountBtn.setText("Layers (" + document.getFlattenedLayerList().size() + ")");
        undoBtn.setAlpha(history.canUndo() ? 1.0f : 0.38f);
        redoBtn.setAlpha(history.canRedo() ? 1.0f : 0.38f);
    }

    @Override
    public void onTrimMemory(int level) {
        super.onTrimMemory(level);
        if (level >= ComponentCallbacks2.TRIM_MEMORY_RUNNING_LOW && renderEngine != null) {
            renderEngine.onTrimMemory();
        }
    }

    // =========================================================================
    // Compact Liquid Glass Control Builders
    // =========================================================================

    private interface SliderCommit {
        void onChanged(int value, boolean gestureDone);
    }

    private void addPanelTitle(String text) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);
        tv.setTypeface(LiquidGlassTheme.titleTypeface());
        tv.setTextSize(11.5f);
        tv.setPadding(dp(2), dp(6), 0, dp(4));
        inspectorContent.addView(tv);
    }

    private void addInfoNote(String text) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        tv.setTextSize(12f);
        tv.setPadding(dp(6), dp(14), dp(6), dp(14));
        inspectorContent.addView(tv);
    }

    private LinearLayout makeHScrollRow() {
        HorizontalScrollView hsv = new HorizontalScrollView(this);
        hsv.setHorizontalScrollBarEnabled(false);
        hsv.setPadding(0, dp(2), 0, dp(4));
        LinearLayout row = new LinearLayout(this);
        hsv.addView(row);
        inspectorContent.addView(hsv);
        return row;
    }

    private void addRowBtn(LinearLayout row, String label, boolean active, View.OnClickListener click) {
        Button b = makeCompactBtn(label, active);
        b.setOnClickListener(click);
        row.addView(b);
    }

    private void addLiveSlider(final String name, final int min, final int max, int cur, final SliderCommit cb) {
        LinearLayout wrap = new LinearLayout(this);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setPadding(dp(2), dp(2), dp(2), dp(2));

        final TextView tv = new TextView(this);
        tv.setText(name + ": " + cur);
        tv.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        tv.setTextSize(11f);
        wrap.addView(tv);

        SeekBar sb = new SeekBar(this);
        sb.setMax(max - min);
        sb.setProgress(Math.max(0, Math.min(max - min, cur - min)));
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                int val = min + progress;
                tv.setText(name + ": " + val);
                if (fromUser) cb.onChanged(val, false);
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override
            public void onStopTrackingTouch(SeekBar seekBar) {
                cb.onChanged(min + seekBar.getProgress(), true);
            }
        });
        wrap.addView(sb);
        inspectorContent.addView(wrap);
    }

    private LinearLayout wrapWheelCol(String label, View wheel) {
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        tv.setTextSize(10.5f);
        col.addView(tv);
        col.addView(wheel, new LinearLayout.LayoutParams(dp(96), dp(96)));
        return col;
    }

    private void addQuickChip(LinearLayout parent, String text, View.OnClickListener click) {
        Button b = makeCompactBtn(text, false);
        b.setOnClickListener(click);
        parent.addView(b);
    }

    private Button makeCompactBtn(String label, boolean active) {
        Button b = new Button(this);
        b.setText(label);
        b.setAllCaps(false);
        b.setTextSize(11.5f);
        b.setTextColor(active ? LiquidGlassTheme.ACCENT_GOLD_BRIGHT : LiquidGlassTheme.TEXT_PRIMARY);
        b.setBackground(LiquidGlassTheme.createGlassPill(this, active, 11f));
        b.setPadding(dp(10), 0, dp(10), 0);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(33));
        lp.rightMargin = dp(5);
        b.setLayoutParams(lp);
        LiquidGlassTheme.attachMicroScaleTouch(b);
        return b;
    }

    private ImageButton makeIconBtn(int iconId) {
        ImageButton ib = new ImageButton(this);
        ib.setImageDrawable(StudioIcons.create(this, iconId, LiquidGlassTheme.TEXT_PRIMARY, 18f));
        ib.setScaleType(ImageView.ScaleType.CENTER);
        ib.setBackground(LiquidGlassTheme.createGlassPill(this, false, 10f));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(34), dp(34));
        lp.rightMargin = dp(4);
        ib.setLayoutParams(lp);
        return ib;
    }

    private int dp(float v) {
        return LiquidGlassTheme.dp(this, v);
    }
}
