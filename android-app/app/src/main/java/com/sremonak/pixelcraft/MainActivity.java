package com.sremonak.pixelcraft;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import com.sremonak.pixelcraft.engine.RenderEngine;
import com.sremonak.pixelcraft.engine.UndoHistoryManager;
import com.sremonak.pixelcraft.model.CanvasBackground;
import com.sremonak.pixelcraft.model.DrawingLayer;
import com.sremonak.pixelcraft.model.GradientSpec;
import com.sremonak.pixelcraft.model.ImageStickerLayer;
import com.sremonak.pixelcraft.model.LayerItem;
import com.sremonak.pixelcraft.model.ProjectDocument;
import com.sremonak.pixelcraft.model.ShapeLayer;
import com.sremonak.pixelcraft.model.TextLayer;
import com.sremonak.pixelcraft.ui.CanvasWorkspaceView;
import com.sremonak.pixelcraft.ui.ColorAndGradientDialogs;
import com.sremonak.pixelcraft.ui.EraserMaskDialog;
import com.sremonak.pixelcraft.util.ExportFileProvider;
import com.sremonak.pixelcraft.util.FontRepository;
import com.sremonak.pixelcraft.util.QuotesCatalog;
import com.sremonak.pixelcraft.util.StorageHelper;

import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;

public class MainActivity extends Activity {

    private static final int REQ_PICK_LAYER_IMAGE = 101;
    private static final int REQ_PICK_BG_IMAGE = 102;
    private static final int REQ_PICK_TEXT_TEXTURE = 103;
    private static final int REQ_PICK_CUSTOM_FONT = 104;
    private static final int REQ_PICK_PROJECT_FILE = 105;
    private static final int REQ_STORAGE_PERM = 201;

    private RenderEngine renderEngine;
    private UndoHistoryManager history;
    private ProjectDocument document;

    private CanvasWorkspaceView workspaceView;
    private LinearLayout modeBanner;
    private TextView modeBannerLabel;
    private LinearLayout inspectorHost;
    private LinearLayout inspectorContent;
    private TextView inspectorTitle;
    private LinearLayout toolStripLayout;
    private TextView[] bottomTabButtons = new TextView[5];
    private TextView undoBtn, redoBtn, zoomBtn, gridBtn;

    private int activeTabIndex = 1; // Default to Text tab
    private ColorAndGradientDialogs.ColorCallback pendingEyedropperCallback;

    private final ColorAndGradientDialogs.EyedropperTrigger eyedropperTrigger =
            new ColorAndGradientDialogs.EyedropperTrigger() {
                @Override
                public void onRequestCanvasEyedropper(ColorAndGradientDialogs.ColorCallback callback) {
                    pendingEyedropperCallback = callback;
                    enterSpecialMode(CanvasWorkspaceView.INTERACT_EYEDROPPER, "Tap anywhere on canvas to pick color");
                }
            };

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        renderEngine = new RenderEngine(this);
        history = new UndoHistoryManager();
        document = ProjectDocument.buildPreset(0);
        history.resetWith(document);

        setContentView(buildStudioLayout());
        handleIncomingIntent(getIntent());
        selectBottomTab(1);
        syncHistoryButtons();
    }

    private void handleIncomingIntent(Intent intent) {
        if (intent == null) return;
        String action = intent.getAction();
        Uri uri = null;
        if (Intent.ACTION_SEND.equals(action)) {
            uri = intent.getParcelableExtra(Intent.EXTRA_STREAM);
        } else if (Intent.ACTION_EDIT.equals(action) || Intent.ACTION_VIEW.equals(action)) {
            uri = intent.getData();
        }
        if (uri != null) {
            try {
                String path = StorageHelper.copyUriToInternal(this, uri, "imports", ".png");
                document.background.type = CanvasBackground.TYPE_IMAGE;
                document.background.imagePath = path;
                commitChange();
            } catch (Exception ignored) {
            }
        }
    }

    // =========================================================================
    // Studio Root UI Construction
    // =========================================================================

    private View buildStudioLayout() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0F141D);

        // 1. Top Studio Bar
        LinearLayout topBar = new LinearLayout(this);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setBackgroundColor(0xFF18202F);
        topBar.setPadding(dp(8), dp(6), dp(8), dp(6));

        TextView addBtn = makeTopActionChip("＋", "Add");
        addBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showQuickAddMenu();
            }
        });

        undoBtn = makeTopActionChip("↶", null);
        undoBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                ProjectDocument prev = history.undo();
                if (prev != null) {
                    loadDocumentState(prev, false);
                }
            }
        });

        redoBtn = makeTopActionChip("↷", null);
        redoBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                ProjectDocument next = history.redo();
                if (next != null) {
                    loadDocumentState(next, false);
                }
            }
        });

        zoomBtn = makeTopActionChip("100%", null);
        zoomBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (workspaceView.getInteractionMode() == CanvasWorkspaceView.INTERACT_ZOOM_PAN) {
                    exitSpecialMode();
                } else {
                    enterSpecialMode(CanvasWorkspaceView.INTERACT_ZOOM_PAN, "Pinch to Zoom / Drag to Pan");
                }
            }
        });
        zoomBtn.setOnLongClickListener(new View.OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                workspaceView.resetZoom();
                exitSpecialMode();
                Toast.makeText(MainActivity.this, "Zoom reset to 100%", Toast.LENGTH_SHORT).show();
                return true;
            }
        });

        gridBtn = makeTopActionChip("#", null);
        gridBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean next = !workspaceView.isShowGrid();
                workspaceView.setShowGrid(next);
                styleTopChip(gridBtn, next);
            }
        });

        View spacer = new View(this);
        LinearLayout.LayoutParams spLp = new LinearLayout.LayoutParams(0, 1, 1f);
        spacer.setLayoutParams(spLp);

        TextView quotesBtn = makeTopActionChip("❝", null);
        quotesBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showQuotesDialog();
            }
        });

        TextView layersBtn = makeTopActionChip("☰", "Layers");
        layersBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showLayersDialog();
            }
        });

        TextView saveBtn = makeTopActionChip("⬇", "Export");
        styleTopChip(saveBtn, true);
        saveBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showSaveAndExportMenu();
            }
        });

        topBar.addView(addBtn);
        topBar.addView(undoBtn);
        topBar.addView(redoBtn);
        topBar.addView(zoomBtn);
        topBar.addView(gridBtn);
        topBar.addView(spacer);
        topBar.addView(quotesBtn);
        topBar.addView(layersBtn);
        topBar.addView(saveBtn);
        root.addView(topBar);

        // 2. Special Mode Banner (hidden in normal mode)
        modeBanner = new LinearLayout(this);
        modeBanner.setOrientation(LinearLayout.HORIZONTAL);
        modeBanner.setGravity(Gravity.CENTER_VERTICAL);
        modeBanner.setBackgroundColor(0xFF0369A1);
        modeBanner.setPadding(dp(12), dp(6), dp(12), dp(6));
        modeBanner.setVisibility(View.GONE);

        modeBannerLabel = new TextView(this);
        modeBannerLabel.setTextColor(0xFFFFFFFF);
        modeBannerLabel.setTextSize(13f);
        modeBanner.addView(modeBannerLabel, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Button doneModeBtn = new Button(this);
        doneModeBtn.setText("✓ Done");
        doneModeBtn.setTextSize(12f);
        doneModeBtn.setTextColor(0xFF0F172A);
        doneModeBtn.setBackgroundColor(0xFFFACC15);
        doneModeBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                exitSpecialMode();
            }
        });
        modeBanner.addView(doneModeBtn);
        root.addView(modeBanner);

        // 3. Center Interactive Canvas Workspace
        workspaceView = new CanvasWorkspaceView(this, renderEngine, document);
        workspaceView.setWorkspaceListener(new CanvasWorkspaceView.WorkspaceListener() {
            @Override
            public void onSelectionChanged(LayerItem selected) {
                closeInspector();
                if (selected instanceof TextLayer && activeTabIndex != 1) {
                    selectBottomTab(1);
                } else if ((selected instanceof ShapeLayer || selected instanceof ImageStickerLayer || selected instanceof DrawingLayer)
                        && activeTabIndex != 2) {
                    selectBottomTab(2);
                } else {
                    rebuildToolStrip();
                }
            }

            @Override
            public void onLayerDoubleTapped(LayerItem layer) {
                if (layer instanceof TextLayer) {
                    showEditTextDialog((TextLayer) layer);
                }
            }

            @Override
            public void onDocumentMutated() {
                commitChange();
            }

            @Override
            public void onZoomChanged(int zoomPercent) {
                zoomBtn.setText(zoomPercent + "%");
            }

            @Override
            public void onEyedropperSampled(int color) {
                exitSpecialMode();
                if (pendingEyedropperCallback != null) {
                    ColorAndGradientDialogs.ColorCallback cb = pendingEyedropperCallback;
                    pendingEyedropperCallback = null;
                    cb.onColorPicked(color);
                }
            }
        });
        root.addView(workspaceView, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        // 4. Collapsible Live Property Inspector Drawer
        inspectorHost = new LinearLayout(this);
        inspectorHost.setOrientation(LinearLayout.VERTICAL);
        inspectorHost.setBackgroundColor(0xFF1E293B);
        inspectorHost.setVisibility(View.GONE);

        LinearLayout inspHeader = new LinearLayout(this);
        inspHeader.setOrientation(LinearLayout.HORIZONTAL);
        inspHeader.setGravity(Gravity.CENTER_VERTICAL);
        inspHeader.setPadding(dp(12), dp(6), dp(12), dp(4));

        inspectorTitle = new TextView(this);
        inspectorTitle.setTextColor(0xFF38BDF8);
        inspectorTitle.setTypeface(Typeface.DEFAULT_BOLD);
        inspectorTitle.setTextSize(13f);
        inspHeader.addView(inspectorTitle, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView closeInsp = new TextView(this);
        closeInsp.setText("✕ Done");
        closeInsp.setTextColor(0xFFCBD5E1);
        closeInsp.setTextSize(12f);
        closeInsp.setPadding(dp(8), dp(2), dp(8), dp(2));
        closeInsp.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                closeInspector();
            }
        });
        inspHeader.addView(closeInsp);
        inspectorHost.addView(inspHeader);

        ScrollView inspScroll = new ScrollView(this);
        inspectorContent = new LinearLayout(this);
        inspectorContent.setOrientation(LinearLayout.VERTICAL);
        inspectorContent.setPadding(dp(12), dp(4), dp(12), dp(10));
        inspScroll.addView(inspectorContent);
        inspectorHost.addView(inspScroll, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(165)));
        root.addView(inspectorHost);

        // 5. Horizontal Tool Strip
        HorizontalScrollView stripScroll = new HorizontalScrollView(this);
        stripScroll.setBackgroundColor(0xFF18202F);
        stripScroll.setHorizontalScrollBarEnabled(false);
        toolStripLayout = new LinearLayout(this);
        toolStripLayout.setOrientation(LinearLayout.HORIZONTAL);
        toolStripLayout.setPadding(dp(8), dp(8), dp(8), dp(8));
        stripScroll.addView(toolStripLayout);
        root.addView(stripScroll);

        // Thin divider
        View div = new View(this);
        div.setBackgroundColor(0xFF283548);
        root.addView(div, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1)));

        // 6. Bottom 5-Tab Studio Switcher
        LinearLayout bottomNav = new LinearLayout(this);
        bottomNav.setOrientation(LinearLayout.HORIZONTAL);
        bottomNav.setBackgroundColor(0xFF121824);

        String[] tabLabels = new String[]{
                "★ Presets",
                "A Text",
                "⬢ Objects",
                "❑ Canvas",
                "✦ Effects"
        };
        for (int i = 0; i < 5; i++) {
            final int idx = i;
            TextView tab = new TextView(this);
            tab.setText(tabLabels[i]);
            tab.setGravity(Gravity.CENTER);
            tab.setTextSize(12f);
            tab.setPadding(dp(4), dp(11), dp(4), dp(11));
            tab.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    selectBottomTab(idx);
                }
            });
            bottomTabButtons[i] = tab;
            bottomNav.addView(tab, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        }
        root.addView(bottomNav);

        return root;
    }

    private TextView makeTopActionChip(String symbol, String label) {
        TextView tv = new TextView(this);
        tv.setText(label == null ? symbol : (symbol + " " + label));
        tv.setTextSize(12f);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(dp(9), dp(6), dp(9), dp(6));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.rightMargin = dp(4);
        tv.setLayoutParams(lp);
        styleTopChip(tv, false);
        return tv;
    }

    private void styleTopChip(TextView tv, boolean highlighted) {
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(dp(8));
        gd.setColor(highlighted ? 0xFF0EA5E9 : 0xFF222D42);
        tv.setBackground(gd);
        tv.setTextColor(highlighted ? 0xFFFFFFFF : 0xFFE2E8F0);
    }

    private void enterSpecialMode(int mode, String bannerText) {
        workspaceView.setInteractionMode(mode);
        modeBannerLabel.setText(bannerText);
        modeBanner.setVisibility(View.VISIBLE);
        styleTopChip(zoomBtn, mode == CanvasWorkspaceView.INTERACT_ZOOM_PAN);
    }

    private void exitSpecialMode() {
        workspaceView.setInteractionMode(CanvasWorkspaceView.INTERACT_NORMAL);
        modeBanner.setVisibility(View.GONE);
        styleTopChip(zoomBtn, false);
    }

    private void selectBottomTab(int idx) {
        activeTabIndex = idx;
        closeInspector();
        for (int i = 0; i < 5; i++) {
            boolean sel = (i == idx);
            bottomTabButtons[i].setTextColor(sel ? 0xFF38BDF8 : 0xFF94A3B8);
            bottomTabButtons[i].setTypeface(sel ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
            bottomTabButtons[i].setBackgroundColor(sel ? 0xFF18202F : 0xFF121824);
        }
        rebuildToolStrip();
    }

    private void commitChange() {
        history.recordSnapshot(document);
        syncHistoryButtons();
        workspaceView.invalidate();
    }

    private void syncHistoryButtons() {
        undoBtn.setAlpha(history.canUndo() ? 1.0f : 0.38f);
        redoBtn.setAlpha(history.canRedo() ? 1.0f : 0.38f);
    }

    private void loadDocumentState(ProjectDocument nextDoc, boolean recordInHistory) {
        this.document = nextDoc;
        workspaceView.setDocument(nextDoc);
        if (recordInHistory) {
            history.recordSnapshot(nextDoc);
        }
        syncHistoryButtons();
        closeInspector();
        rebuildToolStrip();
    }

    // =========================================================================
    // Tool Strip Builder per Active Studio Tab
    // =========================================================================

    private void rebuildToolStrip() {
        toolStripLayout.removeAllViews();
        LayerItem sel = document.getSelectedLayer();

        if (activeTabIndex == 0) {
            addToolButton("📁 My Projects", new Runnable() {
                @Override public void run() { showSavedProjectsDialog(); }
            });
            for (final ProjectDocument.ScenePreset p : ProjectDocument.getBuiltInPresets()) {
                addToolButton("★ " + p.title, new Runnable() {
                    @Override
                    public void run() {
                        ProjectDocument built = ProjectDocument.buildPreset(p.presetId);
                        loadDocumentState(built, true);
                    }
                });
            }
        } else if (activeTabIndex == 1) {
            addToolButton("＋ Text", new Runnable() {
                @Override public void run() { addNewTextLayer("NEW TEXT"); }
            });
            addToolButton("❝ Quotes", new Runnable() {
                @Override public void run() { showQuotesDialog(); }
            });
            if (sel instanceof TextLayer) {
                final TextLayer tl = (TextLayer) sel;
                addToolButton("⚡ Styles", new Runnable() { @Override public void run() { showQuickTextStylesInspector(tl); } });
                addToolButton("✎ Edit", new Runnable() { @Override public void run() { showEditTextDialog(tl); } });
                addToolButton("🗑 Delete", new Runnable() { @Override public void run() { document.removeLayer(tl.id); commitChange(); rebuildToolStrip(); } });
                addToolButton("⧉ Copy", new Runnable() { @Override public void run() { document.addLayer(tl.duplicate()); commitChange(); } });
                addToolButton("↑ Front", new Runnable() { @Override public void run() { document.bringToFront(tl.id); commitChange(); } });
                addToolButton("↓ Back", new Runnable() { @Override public void run() { document.sendToBack(tl.id); commitChange(); } });
                addToolButton("✥ Position", new Runnable() { @Override public void run() { showPositionInspector(tl); } });
                addToolButton("⊞ Align Box", new Runnable() { @Override public void run() { showRelativeAlignInspector(tl); } });
                addToolButton("TT Size", new Runnable() { @Override public void run() { showTextSizeInspector(tl); } });
                addToolButton("⇔ Padding", new Runnable() { @Override public void run() { showTextPaddingInspector(tl); } });
                addToolButton("🎨 Color", new Runnable() { @Override public void run() { showTextFillInspector(tl); } });
                addToolButton("🖼 Texture", new Runnable() { @Override public void run() { showTextTextureInspector(tl); } });
                addToolButton("◐ Opacity", new Runnable() { @Override public void run() { showOpacityInspector(tl); } });
                addToolButton("↻ Rotate", new Runnable() { @Override public void run() { showRotate2DInspector(tl); } });
                addToolButton("🌐 3D Rotate", new Runnable() { @Override public void run() { showRotate3DInspector(tl); } });
                addToolButton("🧊 3D Text", new Runnable() { @Override public void run() { showExtrude3DInspector(tl); } });
                addToolButton("⬠ Perspective", new Runnable() { @Override public void run() { showPerspectiveInspector(tl); } });
                addToolButton("Ab Font", new Runnable() { @Override public void run() { showFontPickerDialog(tl); } });
                addToolButton("B I U", new Runnable() { @Override public void run() { showTextStyleFlagsInspector(tl); } });
                addToolButton("⌒ Curve", new Runnable() { @Override public void run() { showCurveInspector(tl); } });
                addToolButton("▭ Bg Pill", new Runnable() { @Override public void run() { showTextBoxInspector(tl); } });
                addToolButton("≡ Align", new Runnable() { @Override public void run() { showParagraphAlignInspector(tl); } });
                addToolButton("↔ Spacing", new Runnable() { @Override public void run() { showSpacingInspector(tl); } });
                addToolButton("◯ Stroke", new Runnable() { @Override public void run() { showTextStrokeInspector(tl); } });
                addToolButton("☁ Shadow", new Runnable() { @Override public void run() { showShadowInspector(tl); } });
                addToolButton("💎 Emboss", new Runnable() { @Override public void run() { showEmbossInspector(tl); } });
                addToolButton("🪞 Reflect", new Runnable() { @Override public void run() { showReflectionInspector(tl); } });
            }
        } else if (activeTabIndex == 2) {
            addToolButton("😊 Stickers", new Runnable() { @Override public void run() { showStickerPickerDialog(); } });
            addToolButton("🖼 Import", new Runnable() { @Override public void run() { pickImageIntent(REQ_PICK_LAYER_IMAGE); } });
            addToolButton("⬢ Shapes", new Runnable() { @Override public void run() { showShapePickerDialog(); } });
            addToolButton("✏ Draw", new Runnable() { @Override public void run() { startFreehandDrawTool(); } });
            addToolButton("✒ Bezier", new Runnable() { @Override public void run() { addBezierShapeLayer(); } });

            if (sel != null && !(sel instanceof TextLayer)) {
                addToolButton("🗑 Delete", new Runnable() { @Override public void run() { document.removeLayer(sel.id); commitChange(); rebuildToolStrip(); } });
                addToolButton("⧉ Copy", new Runnable() { @Override public void run() { document.addLayer(sel.duplicate()); commitChange(); } });
                addToolButton("↑ Front", new Runnable() { @Override public void run() { document.bringToFront(sel.id); commitChange(); } });
                addToolButton("↓ Back", new Runnable() { @Override public void run() { document.sendToBack(sel.id); commitChange(); } });
                addToolButton("⊞ Align Box", new Runnable() { @Override public void run() { showRelativeAlignInspector(sel); } });
                addToolButton("✥ Position", new Runnable() { @Override public void run() { showPositionInspector(sel); } });
                addToolButton("⤢ Size", new Runnable() { @Override public void run() { showObjectSizeInspector(sel); } });

                if (sel instanceof ShapeLayer) {
                    final ShapeLayer sl = (ShapeLayer) sel;
                    addToolButton("🎨 Shape Fill", new Runnable() { @Override public void run() { showShapeFillInspector(sl); } });
                    addToolButton("◯ Stroke", new Runnable() { @Override public void run() { showShapeStrokeInspector(sl); } });
                } else if (sel instanceof ImageStickerLayer) {
                    final ImageStickerLayer il = (ImageStickerLayer) sel;
                    addToolButton("✂ Crop / Flip", new Runnable() { @Override public void run() { showImageCropFlipInspector(il); } });
                    addToolButton("🎨 Tint Overlay", new Runnable() { @Override public void run() { showColorOverlayInspector(il); } });
                    addToolButton("◯ Border", new Runnable() { @Override public void run() { showImageBorderInspector(il); } });
                    addToolButton("🪄 Erase Color", new Runnable() { @Override public void run() { showChromaKeyInspector(il); } });
                    addToolButton("🧽 Touch Eraser", new Runnable() {
                        @Override
                        public void run() {
                            EraserMaskDialog.show(MainActivity.this, il, new EraserMaskDialog.OnMaskApplied() {
                                @Override
                                public void onApplied(List<ImageStickerLayer.EraserStroke> strokes) {
                                    il.eraserStrokes.clear();
                                    il.eraserStrokes.addAll(strokes);
                                    commitChange();
                                }
                            });
                        }
                    });
                    addToolButton("🎛 Filters", new Runnable() { @Override public void run() { showImageFiltersInspector(il); } });
                } else if (sel instanceof DrawingLayer) {
                    final DrawingLayer dl = (DrawingLayer) sel;
                    if (dl.isBezierMode) {
                        addToolButton("✒ Edit Bezier", new Runnable() { @Override public void run() { showBezierInspector(dl); } });
                    } else {
                        addToolButton("✏ Brush More", new Runnable() { @Override public void run() { startFreehandDrawTool(); } });
                    }
                    addToolButton("🎨 Tint Overlay", new Runnable() { @Override public void run() { showColorOverlayInspector(dl); } });
                }

                addToolButton("◐ Opacity", new Runnable() { @Override public void run() { showOpacityInspector(sel); } });
                addToolButton("↻ Rotate", new Runnable() { @Override public void run() { showRotate2DInspector(sel); } });
                addToolButton("🌐 3D Rotate", new Runnable() { @Override public void run() { showRotate3DInspector(sel); } });
                addToolButton("🧊 3D Shape", new Runnable() { @Override public void run() { showExtrude3DInspector(sel); } });
                addToolButton("⬠ Perspective", new Runnable() { @Override public void run() { showPerspectiveInspector(sel); } });
                addToolButton("☁ Shadow", new Runnable() { @Override public void run() { showShadowInspector(sel); } });
                addToolButton("💎 Emboss", new Runnable() { @Override public void run() { showEmbossInspector(sel); } });
            }
        } else if (activeTabIndex == 3) {
            addToolButton("🎨 Color / Grad", new Runnable() { @Override public void run() { showBackgroundColorInspector(); } });
            addToolButton("🏁 Transparent", new Runnable() {
                @Override
                public void run() {
                    document.background.type = CanvasBackground.TYPE_TRANSPARENT;
                    commitChange();
                }
            });
            addToolButton("📐 Image Size", new Runnable() { @Override public void run() { showCanvasSizeDialog(); } });
            addToolButton("🌌 Backdrops", new Runnable() { @Override public void run() { showProceduralBackdropsInspector(); } });
            addToolButton("🖼 From Gallery", new Runnable() { @Override public void run() { pickImageIntent(REQ_PICK_BG_IMAGE); } });
            addToolButton("⇄ Flip / Rotate", new Runnable() { @Override public void run() { showBgTransformInspector(); } });
        } else if (activeTabIndex == 4) {
            addToolButton("🌑 Vignette", new Runnable() { @Override public void run() { showVignetteInspector(); } });
            addToolButton("📺 Stripes", new Runnable() { @Override public void run() { showStripesInspector(); } });
            addToolButton("🎞 Film Grain", new Runnable() { @Override public void run() { showNoiseInspector(); } });
            addToolButton("☀ Brightness", new Runnable() { @Override public void run() { showGlobalColorEffectInspector(); } });
            addToolButton("↺ Reset FX", new Runnable() {
                @Override
                public void run() {
                    document.effects = new com.sremonak.pixelcraft.model.PostEffects();
                    commitChange();
                    closeInspector();
                }
            });
        }
    }

    private void addToolButton(String label, final Runnable action) {
        TextView btn = new TextView(this);
        btn.setText(label);
        btn.setTextColor(0xFFF1F5F9);
        btn.setTextSize(12.5f);
        btn.setGravity(Gravity.CENTER);
        btn.setPadding(dp(13), dp(9), dp(13), dp(9));

        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xFF243046);
        bg.setCornerRadius(dp(10));
        bg.setStroke(dp(1), 0xFF334155);
        btn.setBackground(bg);

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.rightMargin = dp(7);
        btn.setLayoutParams(lp);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                action.run();
            }
        });
        toolStripLayout.addView(btn);
    }

    // =========================================================================
    // Inspector Helpers
    // =========================================================================

    private void openInspector(String title) {
        inspectorTitle.setText(title);
        inspectorContent.removeAllViews();
        inspectorHost.setVisibility(View.VISIBLE);
    }

    private void closeInspector() {
        inspectorHost.setVisibility(View.GONE);
        inspectorContent.removeAllViews();
    }

    private interface IntSliderListener {
        void onValue(int val, boolean finished);
    }

    private void addInspectorSlider(String label, final int min, int max, int current, final IntSliderListener cb) {
        final TextView tv = new TextView(this);
        tv.setText(label + ": " + current);
        tv.setTextColor(0xFFE2E8F0);
        tv.setTextSize(12f);
        tv.setPadding(0, dp(4), 0, dp(2));
        inspectorContent.addView(tv);

        SeekBar sb = new SeekBar(this);
        sb.setMax(Math.max(1, max - min));
        sb.setProgress(Math.max(0, Math.min(max - min, current - min)));
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                if (!fromUser) return;
                int v = min + progress;
                tv.setText(label + ": " + v);
                cb.onValue(v, false);
                workspaceView.invalidate();
            }

            @Override public void onStartTrackingTouch(SeekBar seekBar) {}

            @Override
            public void onStopTrackingTouch(SeekBar seekBar) {
                int v = min + seekBar.getProgress();
                cb.onValue(v, true);
                commitChange();
            }
        });
        inspectorContent.addView(sb);
    }

    private void addInspectorSwitch(String label, boolean checked, final CompoundButton.OnCheckedChangeListener cb) {
        CheckBox box = new CheckBox(this);
        box.setText(label);
        box.setTextColor(0xFFF8FAFC);
        box.setChecked(checked);
        box.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                cb.onCheckedChanged(buttonView, isChecked);
                commitChange();
            }
        });
        inspectorContent.addView(box);
    }

    private Button makeInspectorBtn(String text, int bgColor, final Runnable onClick) {
        Button b = new Button(this);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(12f);
        b.setTextColor(0xFFFFFFFF);
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(bgColor);
        gd.setCornerRadius(dp(8));
        b.setBackground(gd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, dp(38), 1f);
        lp.setMargins(dp(3), dp(4), dp(3), dp(4));
        b.setLayoutParams(lp);
        b.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (onClick != null) {
                    onClick.run();
                }
            }
        });
        return b;
    }

    // =========================================================================
    // Text & Layer Property Inspectors
    // =========================================================================

    private void showQuickTextStylesInspector(final TextLayer tl) {
        openInspector("One-Tap Studio Text Styles");
        String[] names = new String[]{
                "Ice Pop 3D", "Royal Gold", "Neon Glow", "Meme Heavy",
                "Pill Badge", "Mirror Gloss", "Script Sticker", "Emerald 3D"
        };
        LinearLayout row1 = new LinearLayout(this);
        LinearLayout row2 = new LinearLayout(this);
        for (int i = 0; i < names.length; i++) {
            final int idx = i;
            Button b = makeInspectorBtn(names[i], 0xFF2563EB, new Runnable() {
                @Override
                public void run() {
                    ProjectDocument.applyQuickTextStyle(tl, idx);
                    commitChange();
                }
            });
            if (i < 4) row1.addView(b);
            else row2.addView(b);
        }
        inspectorContent.addView(row1);
        inspectorContent.addView(row2);
    }

    private void showPositionInspector(final LayerItem item) {
        openInspector("Fine Position Nudge");
        final int[] stepHolder = new int[]{8};
        addInspectorSlider("Nudge Step (px)", 1, 60, 8, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { stepHolder[0] = val; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("← Left", 0xFF334155, new Runnable() {
            @Override public void run() { item.centerX -= stepHolder[0]; commitChange(); }
        }));
        row.addView(makeInspectorBtn("↑ Up", 0xFF334155, new Runnable() {
            @Override public void run() { item.centerY -= stepHolder[0]; commitChange(); }
        }));
        row.addView(makeInspectorBtn("↓ Down", 0xFF334155, new Runnable() {
            @Override public void run() { item.centerY += stepHolder[0]; commitChange(); }
        }));
        row.addView(makeInspectorBtn("→ Right", 0xFF334155, new Runnable() {
            @Override public void run() { item.centerX += stepHolder[0]; commitChange(); }
        }));
        inspectorContent.addView(row);
    }

    private void showRelativeAlignInspector(final LayerItem item) {
        openInspector("Relative Canvas Alignment");
        LinearLayout row1 = new LinearLayout(this);
        row1.addView(makeInspectorBtn("⇤ Left Edge", 0xFF334155, new Runnable() {
            @Override public void run() { item.centerX = item.lastHalfWidth + 20f; commitChange(); }
        }));
        row1.addView(makeInspectorBtn("⇹ Center X", 0xFF0284C7, new Runnable() {
            @Override public void run() { item.centerX = document.canvasWidth * 0.5f; commitChange(); }
        }));
        row1.addView(makeInspectorBtn("Right Edge ⇥", 0xFF334155, new Runnable() {
            @Override public void run() { item.centerX = document.canvasWidth - item.lastHalfWidth - 20f; commitChange(); }
        }));

        LinearLayout row2 = new LinearLayout(this);
        row2.addView(makeInspectorBtn("⤒ Top Edge", 0xFF334155, new Runnable() {
            @Override public void run() { item.centerY = item.lastHalfHeight + 20f; commitChange(); }
        }));
        row2.addView(makeInspectorBtn("⇳ Center Y", 0xFF0284C7, new Runnable() {
            @Override public void run() { item.centerY = document.canvasHeight * 0.5f; commitChange(); }
        }));
        row2.addView(makeInspectorBtn("Bottom Edge ⤓", 0xFF334155, new Runnable() {
            @Override public void run() { item.centerY = document.canvasHeight - item.lastHalfHeight - 20f; commitChange(); }
        }));
        inspectorContent.addView(row1);
        inspectorContent.addView(row2);
    }

    private void showTextSizeInspector(final TextLayer tl) {
        openInspector("Text Size");
        addInspectorSlider("Font Size", 16, 360, Math.round(tl.textSize), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.textSize = val; }
        });
        addInspectorSlider("Scale (%)", 20, 400, Math.round(tl.scale * 100f), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.scale = val / 100f; }
        });
    }

    private void showTextPaddingInspector(final TextLayer tl) {
        openInspector("Text Clipping Padding");
        addInspectorSlider("Left Padding", 0, 140, tl.padLeft, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.padLeft = val; }
        });
        addInspectorSlider("Right Padding", 0, 140, tl.padRight, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.padRight = val; }
        });
    }

    private void showTextFillInspector(final TextLayer tl) {
        openInspector("Text Color & Gradient");
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("🎨 Solid Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Text Color", tl.textColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                tl.fillType = TextLayer.FILL_SOLID;
                                tl.textColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        row.addView(makeInspectorBtn("🌈 Gradient Builder", 0xFF7C3AED, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showGradientBuilder(MainActivity.this, "Text Gradient", tl.fillGradient, eyedropperTrigger,
                        new ColorAndGradientDialogs.GradientCallback() {
                            @Override
                            public void onGradientPicked(GradientSpec gradient) {
                                tl.fillType = TextLayer.FILL_GRADIENT;
                                tl.fillGradient = gradient;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
    }

    private void showTextTextureInspector(final TextLayer tl) {
        openInspector("Text Image Texture Shader");
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("🖼 Choose Image Texture", 0xFF0EA5E9, new Runnable() {
            @Override public void run() { pickImageIntent(REQ_PICK_TEXT_TEXTURE); }
        }));
        row.addView(makeInspectorBtn("✕ Remove Texture", 0xFF475569, new Runnable() {
            @Override
            public void run() {
                tl.fillType = TextLayer.FILL_SOLID;
                tl.texturePath = "";
                commitChange();
            }
        }));
        inspectorContent.addView(row);
        addInspectorSlider("Texture Scale (%)", 20, 300, tl.textureScale, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.textureScale = val; }
        });
    }

    private void showOpacityInspector(final LayerItem item) {
        openInspector("Layer Opacity");
        addInspectorSlider("Opacity (%)", 5, 100, Math.round((item.opacity / 255f) * 100f), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.opacity = Math.round((val / 100f) * 255f); }
        });
    }

    private void showRotate2DInspector(final LayerItem item) {
        openInspector("2D Rotation");
        addInspectorSlider("Angle (-180° to +180°)", -180, 180, Math.round(item.rotationZ), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.rotationZ = val; }
        });
    }

    private void showRotate3DInspector(final LayerItem item) {
        openInspector("3D Camera Tilt (X / Y Axis)");
        addInspectorSlider("X-Axis Tilt (°)", -75, 75, Math.round(item.rotationX), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.rotationX = val; }
        });
        addInspectorSlider("Y-Axis Tilt (°)", -75, 75, Math.round(item.rotationY), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.rotationY = val; }
        });
    }

    private void showExtrude3DInspector(final LayerItem item) {
        openInspector("3D Extrusion Engine");
        addInspectorSwitch("Enable 3D Depth Extrusion", item.extrudeEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { item.extrudeEnabled = c; }
        });

        LinearLayout modeRow = new LinearLayout(this);
        modeRow.addView(makeInspectorBtn("Perspective 3D", item.extrudeMode == LayerItem.EXTRUDE_PERSPECTIVE ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { item.extrudeMode = LayerItem.EXTRUDE_PERSPECTIVE; commitChange(); showExtrude3DInspector(item); }
        }));
        modeRow.addView(makeInspectorBtn("Oblique 3D", item.extrudeMode == LayerItem.EXTRUDE_OBLIQUE ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { item.extrudeMode = LayerItem.EXTRUDE_OBLIQUE; commitChange(); showExtrude3DInspector(item); }
        }));
        inspectorContent.addView(modeRow);

        addInspectorSlider("Depth", 1, 60, item.extrudeDepth, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.extrudeDepth = val; }
        });
        addInspectorSlider("Depth Darken (%)", 0, 95, item.extrudeDarken, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.extrudeDarken = val; }
        });
        if (item.extrudeMode == LayerItem.EXTRUDE_OBLIQUE) {
            addInspectorSlider("Oblique Angle (0-360°)", 0, 360, item.extrudeObliqueAngle, new IntSliderListener() {
                @Override public void onValue(int val, boolean finished) { item.extrudeObliqueAngle = val; }
            });
        }

        LinearLayout colRow = new LinearLayout(this);
        colRow.addView(makeInspectorBtn("Auto Depth Color", item.extrudeAutoColor ? 0xFF0284C7 : 0xFF334155, new Runnable() {
            @Override public void run() { item.extrudeAutoColor = true; commitChange(); showExtrude3DInspector(item); }
        }));
        colRow.addView(makeInspectorBtn("Custom Depth Color", !item.extrudeAutoColor ? 0xFF0284C7 : 0xFF334155, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "3D Depth Color", item.extrudeColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                item.extrudeAutoColor = false;
                                item.extrudeColor = color;
                                commitChange();
                                showExtrude3DInspector(item);
                            }
                        });
            }
        }));
        inspectorContent.addView(colRow);

        addInspectorSwitch("3D Floor Shadow", item.shadow3dEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { item.shadow3dEnabled = c; }
        });
    }

    private void showPerspectiveInspector(final LayerItem item) {
        openInspector("4-Corner Perspective Warp");
        addInspectorSwitch("Enable Perspective Warp", item.perspectiveEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { item.perspectiveEnabled = c; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("⬠ Drag 4 Corner Pins", 0xFF0EA5E9, new Runnable() {
            @Override
            public void run() {
                item.perspectiveEnabled = true;
                closeInspector();
                enterSpecialMode(CanvasWorkspaceView.INTERACT_PERSPECTIVE, "Drag the 4 red corner pins on canvas");
            }
        }));
        row.addView(makeInspectorBtn("↺ Reset Quad", 0xFF475569, new Runnable() {
            @Override
            public void run() {
                item.resetPerspectiveQuad();
                commitChange();
            }
        }));
        inspectorContent.addView(row);
    }

    private void showTextStyleFlagsInspector(final TextLayer tl) {
        openInspector("Typography Formatting");
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("B Bold", tl.bold ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { tl.bold = !tl.bold; commitChange(); showTextStyleFlagsInspector(tl); }
        }));
        row.addView(makeInspectorBtn("I Italic", tl.italic ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { tl.italic = !tl.italic; commitChange(); showTextStyleFlagsInspector(tl); }
        }));
        row.addView(makeInspectorBtn("U Underline", tl.underline ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { tl.underline = !tl.underline; commitChange(); showTextStyleFlagsInspector(tl); }
        }));
        row.addView(makeInspectorBtn("AA CAPS", tl.uppercase ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { tl.uppercase = !tl.uppercase; commitChange(); showTextStyleFlagsInspector(tl); }
        }));
        inspectorContent.addView(row);
    }

    private void showCurveInspector(final TextLayer tl) {
        openInspector("Curved / Circular Arc Text");
        addInspectorSlider("Bend Angle (-350° to +350°)", -350, 350, tl.curveAngle, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.curveAngle = (Math.abs(val) < 5) ? 0 : val; }
        });
    }

    private void showTextBoxInspector(final TextLayer tl) {
        openInspector("Text Background Pill / Box");
        addInspectorSwitch("Enable Background Box", tl.boxEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { tl.boxEnabled = c; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("Box Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Box Color", tl.boxColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                tl.boxEnabled = true;
                                tl.boxFillType = TextLayer.FILL_SOLID;
                                tl.boxColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        row.addView(makeInspectorBtn("Box Gradient", 0xFF7C3AED, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showGradientBuilder(MainActivity.this, "Box Gradient", tl.boxGradient, eyedropperTrigger,
                        new ColorAndGradientDialogs.GradientCallback() {
                            @Override
                            public void onGradientPicked(GradientSpec gradient) {
                                tl.boxEnabled = true;
                                tl.boxFillType = TextLayer.FILL_GRADIENT;
                                tl.boxGradient = gradient;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
        addInspectorSlider("Horizontal Pad", 0, 120, Math.round(tl.boxPadH), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.boxPadH = val; }
        });
        addInspectorSlider("Vertical Pad", 0, 100, Math.round(tl.boxPadV), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.boxPadV = val; }
        });
        addInspectorSlider("Corner Radius", 0, 120, Math.round(tl.boxCornerRadius), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.boxCornerRadius = val; }
        });
    }

    private void showParagraphAlignInspector(final TextLayer tl) {
        openInspector("Paragraph Alignment");
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("Left", tl.alignment == TextLayer.ALIGN_LEFT ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { tl.alignment = TextLayer.ALIGN_LEFT; commitChange(); showParagraphAlignInspector(tl); }
        }));
        row.addView(makeInspectorBtn("Center", tl.alignment == TextLayer.ALIGN_CENTER ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { tl.alignment = TextLayer.ALIGN_CENTER; commitChange(); showParagraphAlignInspector(tl); }
        }));
        row.addView(makeInspectorBtn("Right", tl.alignment == TextLayer.ALIGN_RIGHT ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { tl.alignment = TextLayer.ALIGN_RIGHT; commitChange(); showParagraphAlignInspector(tl); }
        }));
        inspectorContent.addView(row);
    }

    private void showSpacingInspector(final TextLayer tl) {
        openInspector("Letter & Line Spacing");
        addInspectorSlider("Letter Spacing", -10, 60, Math.round(tl.letterSpacing * 100f), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.letterSpacing = val / 100f; }
        });
        addInspectorSlider("Line Spacing", -40, 120, Math.round(tl.lineSpacingExtra), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.lineSpacingExtra = val; }
        });
    }

    private void showTextStrokeInspector(final TextLayer tl) {
        openInspector("Text Outline / Stroke");
        addInspectorSwitch("Enable Stroke", tl.strokeEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { tl.strokeEnabled = c; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("Stroke Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Stroke Color", tl.strokeColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                tl.strokeEnabled = true;
                                tl.strokeFillType = TextLayer.FILL_SOLID;
                                tl.strokeColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        row.addView(makeInspectorBtn("Stroke Gradient", 0xFF7C3AED, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showGradientBuilder(MainActivity.this, "Stroke Gradient", tl.strokeGradient, eyedropperTrigger,
                        new ColorAndGradientDialogs.GradientCallback() {
                            @Override
                            public void onGradientPicked(GradientSpec gradient) {
                                tl.strokeEnabled = true;
                                tl.strokeFillType = TextLayer.FILL_GRADIENT;
                                tl.strokeGradient = gradient;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
        addInspectorSlider("Stroke Width", 1, 60, Math.round(tl.strokeWidth), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.strokeWidth = val; }
        });
    }

    private void showShadowInspector(final LayerItem item) {
        openInspector("Drop Shadow & Neon Outer Glow");
        addInspectorSwitch("Enable Outer Shadow / Glow", item.shadowEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { item.shadowEnabled = c; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("Pick Shadow / Glow Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Shadow / Glow Color", item.shadowColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                item.shadowEnabled = true;
                                item.shadowColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
        addInspectorSlider("Blur Radius", 1, 70, Math.round(item.shadowRadius), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.shadowRadius = val; }
        });
        addInspectorSlider("Offset X", -60, 60, Math.round(item.shadowDx), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.shadowDx = val; }
        });
        addInspectorSlider("Offset Y", -60, 60, Math.round(item.shadowDy), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.shadowDy = val; }
        });
    }

    private void showEmbossInspector(final LayerItem item) {
        openInspector("Emboss & Bevel Lighting");
        addInspectorSwitch("Enable Surface Emboss", item.embossEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { item.embossEnabled = c; }
        });
        addInspectorSlider("Light Angle (0-360°)", 0, 360, item.embossLightAngle, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.embossLightAngle = val; }
        });
        addInspectorSlider("Intensity", 5, 100, item.embossIntensity, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.embossIntensity = val; }
        });
        addInspectorSlider("Ambient Light", 10, 95, item.embossAmbient, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.embossAmbient = val; }
        });
        addInspectorSlider("Bevel Width", 5, 100, item.embossBevel, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.embossBevel = val; }
        });
    }

    private void showReflectionInspector(final TextLayer tl) {
        openInspector("Floor Mirror Reflection");
        addInspectorSwitch("Enable Reflection", tl.reflectionEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { tl.reflectionEnabled = c; }
        });
        addInspectorSlider("Vertical Gap", 0, 80, Math.round(tl.reflectionGap), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.reflectionGap = val; }
        });
        addInspectorSlider("Reflection Strength", 10, 240, tl.reflectionAlpha, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { tl.reflectionAlpha = val; }
        });
    }

    // =========================================================================
    // Shape / Image / Drawing Inspectors
    // =========================================================================

    private void showObjectSizeInspector(final LayerItem item) {
        openInspector("Object Scale & Dimensions");
        addInspectorSlider("Scale (%)", 15, 450, Math.round(item.scale * 100f), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { item.scale = val / 100f; }
        });
        if (item instanceof ShapeLayer) {
            final ShapeLayer sl = (ShapeLayer) item;
            addInspectorSlider("Width", 40, 1400, Math.round(sl.width), new IntSliderListener() {
                @Override public void onValue(int val, boolean finished) { sl.width = val; }
            });
            addInspectorSlider("Height", 40, 1400, Math.round(sl.height), new IntSliderListener() {
                @Override public void onValue(int val, boolean finished) { sl.height = val; }
            });
            if (sl.shapeType == ShapeLayer.SHAPE_RECT) {
                addInspectorSlider("Corner Radius", 0, 200, Math.round(sl.cornerRadius), new IntSliderListener() {
                    @Override public void onValue(int val, boolean finished) { sl.cornerRadius = val; }
                });
            }
        } else if (item instanceof ImageStickerLayer) {
            final ImageStickerLayer il = (ImageStickerLayer) item;
            addInspectorSlider("Width", 40, 1400, Math.round(il.width), new IntSliderListener() {
                @Override public void onValue(int val, boolean finished) { il.width = val; }
            });
            addInspectorSlider("Height", 40, 1400, Math.round(il.height), new IntSliderListener() {
                @Override public void onValue(int val, boolean finished) { il.height = val; }
            });
        }
    }

    private void showShapeFillInspector(final ShapeLayer sl) {
        openInspector("Shape Fill & Opacity");
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("Solid Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Shape Color", sl.fillColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                sl.fillType = 0;
                                sl.fillColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        row.addView(makeInspectorBtn("Gradient Fill", 0xFF7C3AED, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showGradientBuilder(MainActivity.this, "Shape Gradient", sl.fillGradient, eyedropperTrigger,
                        new ColorAndGradientDialogs.GradientCallback() {
                            @Override
                            public void onGradientPicked(GradientSpec gradient) {
                                sl.fillType = 1;
                                sl.fillGradient = gradient;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
        addInspectorSlider("Fill Alpha", 0, 255, sl.fillAlpha, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { sl.fillAlpha = val; }
        });
    }

    private void showShapeStrokeInspector(final ShapeLayer sl) {
        openInspector("Shape Outline Stroke");
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("Stroke Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Stroke Color", sl.strokeColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                sl.strokeFillType = 0;
                                sl.strokeColor = color;
                                if (sl.strokeWidth < 1f) sl.strokeWidth = 6f;
                                commitChange();
                            }
                        });
            }
        }));
        row.addView(makeInspectorBtn("Stroke Gradient", 0xFF7C3AED, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showGradientBuilder(MainActivity.this, "Stroke Gradient", sl.strokeGradient, eyedropperTrigger,
                        new ColorAndGradientDialogs.GradientCallback() {
                            @Override
                            public void onGradientPicked(GradientSpec gradient) {
                                sl.strokeFillType = 1;
                                sl.strokeGradient = gradient;
                                if (sl.strokeWidth < 1f) sl.strokeWidth = 6f;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
        addInspectorSlider("Stroke Width", 0, 60, Math.round(sl.strokeWidth), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { sl.strokeWidth = val; }
        });
        addInspectorSlider("Feather / Blur", 0, 40, Math.round(sl.strokeBlur), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { sl.strokeBlur = val; }
        });
    }

    private void showImageCropFlipInspector(final ImageStickerLayer il) {
        openInspector("Image Crop & Flip");
        addInspectorSwitch("Circular Avatar / Badge Mask", il.circularCrop, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { il.circularCrop = c; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("⇄ Flip Horizontal", il.flipH ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { il.flipH = !il.flipH; commitChange(); showImageCropFlipInspector(il); }
        }));
        row.addView(makeInspectorBtn("⇅ Flip Vertical", il.flipV ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override public void run() { il.flipV = !il.flipV; commitChange(); showImageCropFlipInspector(il); }
        }));
        inspectorContent.addView(row);

        addInspectorSlider("Crop Margin (%)", 0, 35, Math.round(il.cropLeft * 100f), new IntSliderListener() {
            @Override
            public void onValue(int val, boolean finished) {
                float m = val / 100f;
                il.cropLeft = m;
                il.cropTop = m;
                il.cropRight = 1f - m;
                il.cropBottom = 1f - m;
            }
        });
    }

    private void showColorOverlayInspector(final LayerItem item) {
        openInspector("Color / Gradient Overlay");
        addInspectorSwitch("Enable Color Overlay", item.colorOverlayEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { item.colorOverlayEnabled = c; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("Solid Tint", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Overlay Color", item.colorOverlayColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                item.colorOverlayEnabled = true;
                                item.colorOverlayFillType = 0;
                                item.colorOverlayColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        row.addView(makeInspectorBtn("Gradient Tint", 0xFF7C3AED, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showGradientBuilder(MainActivity.this, "Overlay Gradient", item.colorOverlayGradient, eyedropperTrigger,
                        new ColorAndGradientDialogs.GradientCallback() {
                            @Override
                            public void onGradientPicked(GradientSpec gradient) {
                                item.colorOverlayEnabled = true;
                                item.colorOverlayFillType = 1;
                                item.colorOverlayGradient = gradient;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
    }

    private void showImageBorderInspector(final ImageStickerLayer il) {
        openInspector("Sticker / Image Border Outline");
        addInspectorSwitch("Enable Outline Border", il.strokeEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { il.strokeEnabled = c; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("Border Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Border Color", il.strokeColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                il.strokeEnabled = true;
                                il.strokeColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
        addInspectorSlider("Border Width", 1, 36, Math.round(il.strokeWidth), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { il.strokeWidth = val; }
        });
    }

    private void showChromaKeyInspector(final ImageStickerLayer il) {
        openInspector("Erase Color (Chroma Key)");
        addInspectorSwitch("Enable Erase Color", il.chromaEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { il.chromaEnabled = c; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("🎯 Eyedropper Pick", 0xFF0EA5E9, new Runnable() {
            @Override
            public void run() {
                pendingEyedropperCallback = new ColorAndGradientDialogs.ColorCallback() {
                    @Override
                    public void onColorPicked(int color) {
                        il.chromaEnabled = true;
                        il.chromaColor = color;
                        commitChange();
                        showChromaKeyInspector(il);
                    }
                };
                enterSpecialMode(CanvasWorkspaceView.INTERACT_EYEDROPPER, "Tap the color you want to erase");
            }
        }));
        row.addView(makeInspectorBtn("🎨 Choose Key Color", 0xFF334155, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Color to Erase", il.chromaColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                il.chromaEnabled = true;
                                il.chromaColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
        addInspectorSlider("Tolerance", 1, 85, il.chromaTolerance, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { il.chromaTolerance = val; }
        });
        addInspectorSlider("Smooth Edge Feather", 0, 45, il.chromaFeather, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { il.chromaFeather = val; }
        });
    }

    private void showImageFiltersInspector(final ImageStickerLayer il) {
        openInspector("Image Color Filters");
        addInspectorSlider("Brightness", -100, 100, il.brightness, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { il.brightness = val; }
        });
        addInspectorSlider("Contrast", -100, 100, il.contrast, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { il.contrast = val; }
        });
        addInspectorSlider("Saturation", -100, 100, il.saturation, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { il.saturation = val; }
        });
        addInspectorSlider("Hue Shift (°)", -180, 180, il.hue, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { il.hue = val; }
        });
    }

    // =========================================================================
    // Freehand Brush & Bezier Curve Tools
    // =========================================================================

    private void startFreehandDrawTool() {
        openInspector("Freehand Brush Studio");
        enterSpecialMode(CanvasWorkspaceView.INTERACT_FREEHAND_DRAW, "Draw directly on canvas with finger");

        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("🎨 Brush Color", 0xFF0EA5E9, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Brush Color", workspaceView.activeBrushColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                workspaceView.activeBrushColor = color;
                            }
                        });
            }
        }));
        row.addView(makeInspectorBtn("Dashed Toggle", workspaceView.activeBrushDashed ? 0xFF0EA5E9 : 0xFF334155, new Runnable() {
            @Override
            public void run() {
                workspaceView.activeBrushDashed = !workspaceView.activeBrushDashed;
                startFreehandDrawTool();
            }
        }));
        inspectorContent.addView(row);

        addInspectorSlider("Pen Size", 2, 70, Math.round(workspaceView.activeBrushSize), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { workspaceView.activeBrushSize = val; }
        });
        addInspectorSlider("Neon Glow Blur", 0, 40, Math.round(workspaceView.activeBrushBlur), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { workspaceView.activeBrushBlur = val; }
        });
    }

    private void addBezierShapeLayer() {
        DrawingLayer bez = DrawingLayer.createDefaultBezier(document.canvasWidth * 0.5f, document.canvasHeight * 0.5f);
        document.addLayer(bez);
        commitChange();
        rebuildToolStrip();
        showBezierInspector(bez);
    }

    private void showBezierInspector(final DrawingLayer dl) {
        openInspector("Bezier Curve & Node Editor");
        enterSpecialMode(CanvasWorkspaceView.INTERACT_BEZIER_EDIT, "Drag blue anchors & yellow curve handles");

        addInspectorSwitch("Close Path Loop", dl.bezierClosed, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { dl.bezierClosed = c; }
        });
        addInspectorSwitch("Fill Interior", dl.bezierFillEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { dl.bezierFillEnabled = c; }
        });

        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("＋ Add Node", 0xFF0EA5E9, new Runnable() {
            @Override
            public void run() {
                dl.bezierNodes.add(new DrawingLayer.BezierNode(0f, 0f, 60f, -60f));
                commitChange();
            }
        }));
        row.addView(makeInspectorBtn("Fill Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Bezier Fill Color", dl.bezierFillColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override public void onColorPicked(int color) { dl.bezierFillColor = color; commitChange(); }
                        });
            }
        }));
        row.addView(makeInspectorBtn("Stroke Color", 0xFF7C3AED, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Bezier Stroke Color", dl.bezierStrokeColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override public void onColorPicked(int color) { dl.bezierStrokeColor = color; commitChange(); }
                        });
            }
        }));
        inspectorContent.addView(row);

        addInspectorSlider("Stroke Width", 0, 45, Math.round(dl.bezierStrokeWidth), new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { dl.bezierStrokeWidth = val; }
        });
    }

    // =========================================================================
    // Canvas Background & Global Post-Effects Inspectors
    // =========================================================================

    private void showBackgroundColorInspector() {
        openInspector("Canvas Background Color & Gradient");
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("🎨 Solid Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Canvas Solid Color", document.background.solidColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                document.background.type = CanvasBackground.TYPE_SOLID;
                                document.background.solidColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        row.addView(makeInspectorBtn("🌈 Gradient Builder", 0xFF7C3AED, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showGradientBuilder(MainActivity.this, "Canvas Gradient", document.background.gradient, eyedropperTrigger,
                        new ColorAndGradientDialogs.GradientCallback() {
                            @Override
                            public void onGradientPicked(GradientSpec gradient) {
                                document.background.type = CanvasBackground.TYPE_GRADIENT;
                                document.background.gradient = gradient;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
    }

    private void showProceduralBackdropsInspector() {
        openInspector("Procedural Studio Backdrops");
        for (int i = 0; i < CanvasBackground.PROCEDURAL_NAMES.length; i += 2) {
            LinearLayout row = new LinearLayout(this);
            for (int k = i; k < Math.min(CanvasBackground.PROCEDURAL_NAMES.length, i + 2); k++) {
                final int pIdx = k;
                row.addView(makeInspectorBtn(CanvasBackground.PROCEDURAL_NAMES[k], 0xFF334155, new Runnable() {
                    @Override
                    public void run() {
                        document.background.type = CanvasBackground.TYPE_PROCEDURAL;
                        document.background.proceduralIndex = pIdx;
                        commitChange();
                    }
                }));
            }
            inspectorContent.addView(row);
        }
    }

    private void showBgTransformInspector() {
        openInspector("Background Orientation");
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("↻ Rotate 90°", 0xFF334155, new Runnable() {
            @Override
            public void run() {
                document.background.rotationDeg = (document.background.rotationDeg + 90) % 360;
                commitChange();
            }
        }));
        row.addView(makeInspectorBtn("⇄ Flip H", 0xFF334155, new Runnable() {
            @Override
            public void run() {
                document.background.imageFlipH = !document.background.imageFlipH;
                commitChange();
            }
        }));
        row.addView(makeInspectorBtn("⇅ Flip V", 0xFF334155, new Runnable() {
            @Override
            public void run() {
                document.background.imageFlipV = !document.background.imageFlipV;
                commitChange();
            }
        }));
        inspectorContent.addView(row);
    }

    private void showVignetteInspector() {
        openInspector("Cinema Vignette");
        addInspectorSwitch("Enable Vignette", document.effects.vignetteEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { document.effects.vignetteEnabled = c; }
        });
        LinearLayout row = new LinearLayout(this);
        row.addView(makeInspectorBtn("Vignette Color", 0xFF0284C7, new Runnable() {
            @Override
            public void run() {
                ColorAndGradientDialogs.showColorPicker(MainActivity.this, "Vignette Color", document.effects.vignetteColor, eyedropperTrigger,
                        new ColorAndGradientDialogs.ColorCallback() {
                            @Override
                            public void onColorPicked(int color) {
                                document.effects.vignetteEnabled = true;
                                document.effects.vignetteColor = color;
                                commitChange();
                            }
                        });
            }
        }));
        inspectorContent.addView(row);
        addInspectorSlider("Intensity", 0, 100, document.effects.vignetteIntensity, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { document.effects.vignetteIntensity = val; }
        });
    }

    private void showStripesInspector() {
        openInspector("CRT / Scanline Stripes");
        addInspectorSwitch("Enable Scanline Stripes", document.effects.stripesEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { document.effects.stripesEnabled = c; }
        });
        addInspectorSlider("Opacity", 5, 100, document.effects.stripesAlpha, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { document.effects.stripesAlpha = val; }
        });
        addInspectorSlider("Line Spacing", 4, 32, document.effects.stripesSpacing, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { document.effects.stripesSpacing = val; }
        });
    }

    private void showNoiseInspector() {
        openInspector("Analog Film Grain / Noise");
        addInspectorSwitch("Enable Film Grain", document.effects.noiseEnabled, new CompoundButton.OnCheckedChangeListener() {
            @Override public void onCheckedChanged(CompoundButton b, boolean c) { document.effects.noiseEnabled = c; }
        });
        addInspectorSlider("Grain Intensity", 5, 100, document.effects.noiseAlpha, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { document.effects.noiseAlpha = val; }
        });
    }

    private void showGlobalColorEffectInspector() {
        openInspector("Global Color Grading");
        addInspectorSlider("Brightness", -100, 100, document.effects.brightness, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { document.effects.brightness = val; }
        });
        addInspectorSlider("Contrast", -100, 100, document.effects.contrast, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { document.effects.contrast = val; }
        });
        addInspectorSlider("Saturation", -100, 100, document.effects.saturation, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { document.effects.saturation = val; }
        });
        addInspectorSlider("Hue Shift (°)", -180, 180, document.effects.hue, new IntSliderListener() {
            @Override public void onValue(int val, boolean finished) { document.effects.hue = val; }
        });
    }

    // =========================================================================
    // Dialogs: Quick Add, Text Edit, Fonts, Shapes, Stickers, Quotes, Layers, Size, Export
    // =========================================================================

    private void showQuickAddMenu() {
        String[] items = new String[]{
                "A  New Text",
                "📅  Current Date",
                "😊  Sticker",
                "⬢  Vector Shape",
                "🖼  Image from Gallery",
                "✏  Freehand Brush",
                "✒  Bezier Curve"
        };
        new AlertDialog.Builder(this)
                .setTitle("Add Layer")
                .setItems(items, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        switch (which) {
                            case 0:
                                addNewTextLayer("NEW TEXT");
                                break;
                            case 1:
                                String today = new SimpleDateFormat("dd MMM yyyy", Locale.US).format(new Date());
                                addNewTextLayer(today);
                                break;
                            case 2:
                                showStickerPickerDialog();
                                break;
                            case 3:
                                showShapePickerDialog();
                                break;
                            case 4:
                                pickImageIntent(REQ_PICK_LAYER_IMAGE);
                                break;
                            case 5:
                                selectBottomTab(2);
                                startFreehandDrawTool();
                                break;
                            case 6:
                                selectBottomTab(2);
                                addBezierShapeLayer();
                                break;
                        }
                    }
                })
                .show();
    }

    private void addNewTextLayer(String content) {
        TextLayer t = new TextLayer(content);
        t.centerX = document.canvasWidth * 0.5f;
        t.centerY = document.canvasHeight * 0.5f;
        t.shadowEnabled = true;
        document.addLayer(t);
        commitChange();
        selectBottomTab(1);
    }

    private void showEditTextDialog(final TextLayer tl) {
        final EditText input = new EditText(this);
        input.setText(tl.text);
        input.setMinLines(3);
        input.setGravity(Gravity.TOP | Gravity.START);
        input.setSelection(input.getText().length());

        LinearLayout wrap = new LinearLayout(this);
        wrap.setOrientation(LinearLayout.VERTICAL);
        int p = dp(16);
        wrap.setPadding(p, p, p, p);
        wrap.addView(input);

        new AlertDialog.Builder(this)
                .setTitle("Edit Text")
                .setView(wrap)
                .setPositiveButton("Apply", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        String val = input.getText().toString();
                        tl.text = val.isEmpty() ? " " : val;
                        tl.name = TextLayer.summarizeName(tl.text);
                        commitChange();
                    }
                })
                .setNeutralButton("UPPERCASE", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        tl.text = input.getText().toString().toUpperCase();
                        tl.name = TextLayer.summarizeName(tl.text);
                        commitChange();
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void showFontPickerDialog(final TextLayer tl) {
        final List<FontRepository.FontEntry> fonts = FontRepository.getAvailableFonts(this);
        String[] labels = new String[fonts.size() + 1];
        labels[0] = "➕ Import Custom Font (.ttf / .otf)";
        for (int i = 0; i < fonts.size(); i++) {
            labels[i + 1] = fonts.get(i).title;
        }

        new AlertDialog.Builder(this)
                .setTitle("Select Font")
                .setItems(labels, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
                            intent.addCategory(Intent.CATEGORY_OPENABLE);
                            intent.setType("*/*");
                            startActivityForResult(intent, REQ_PICK_CUSTOM_FONT);
                        } else {
                            tl.fontKey = fonts.get(which - 1).key;
                            commitChange();
                        }
                    }
                })
                .show();
    }

    private void showShapePickerDialog() {
        new AlertDialog.Builder(this)
                .setTitle("Add Vector Shape")
                .setItems(ShapeLayer.SHAPE_LABELS, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        ShapeLayer sl = new ShapeLayer(which);
                        sl.centerX = document.canvasWidth * 0.5f;
                        sl.centerY = document.canvasHeight * 0.5f;
                        document.addLayer(sl);
                        commitChange();
                        selectBottomTab(2);
                    }
                })
                .show();
    }

    private void showStickerPickerDialog() {
        new AlertDialog.Builder(this)
                .setTitle("Add Studio Sticker")
                .setItems(ImageStickerLayer.STICKER_LABELS, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        ImageStickerLayer st = ImageStickerLayer.createSticker(which);
                        st.centerX = document.canvasWidth * 0.5f;
                        st.centerY = document.canvasHeight * 0.5f;
                        document.addLayer(st);
                        commitChange();
                        selectBottomTab(2);
                    }
                })
                .show();
    }

    private void showQuotesDialog() {
        final Map<String, String[]> cats = QuotesCatalog.getCategories();
        final String[] catNames = cats.keySet().toArray(new String[0]);

        new AlertDialog.Builder(this)
                .setTitle("Quotes Library (উক্তি সমূহ)")
                .setItems(catNames, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int catIdx) {
                        final String cat = catNames[catIdx];
                        final String[] quotes = cats.get(cat);
                        new AlertDialog.Builder(MainActivity.this)
                                .setTitle(cat)
                                .setItems(quotes, new DialogInterface.OnClickListener() {
                                    @Override
                                    public void onClick(DialogInterface d2, int qIdx) {
                                        String chosen = quotes[qIdx];
                                        LayerItem sel = document.getSelectedLayer();
                                        if (sel instanceof TextLayer) {
                                            TextLayer tl = (TextLayer) sel;
                                            tl.text = chosen;
                                            tl.name = TextLayer.summarizeName(chosen);
                                            if (catIdx == 0) {
                                                tl.fontKey = "asset:HindSiliguri-Bold.ttf";
                                            }
                                            commitChange();
                                        } else {
                                            TextLayer tl = new TextLayer(chosen);
                                            tl.centerX = document.canvasWidth * 0.5f;
                                            tl.centerY = document.canvasHeight * 0.5f;
                                            tl.textSize = 72f;
                                            if (catIdx == 0) {
                                                tl.fontKey = "asset:HindSiliguri-Bold.ttf";
                                            }
                                            document.addLayer(tl);
                                            commitChange();
                                            selectBottomTab(1);
                                        }
                                    }
                                })
                                .show();
                    }
                })
                .show();
    }

    private void showLayersDialog() {
        ScrollView scroll = new ScrollView(this);
        final LinearLayout list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(12);
        list.setPadding(pad, pad, pad, pad);
        list.setBackgroundColor(0xFF18202F);
        scroll.addView(list);

        final AlertDialog dialog = new AlertDialog.Builder(this)
                .setTitle("Layers (" + document.layers.size() + ")")
                .setView(scroll)
                .setPositiveButton("Close", null)
                .setNeutralButton("Merge All Visible", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        mergeAllVisibleLayers();
                    }
                })
                .create();

        final Runnable populate = new Runnable() {
            @Override
            public void run() {
                list.removeAllViews();
                if (document.layers.isEmpty()) {
                    TextView empty = new TextView(MainActivity.this);
                    empty.setText("No layers on canvas.");
                    empty.setTextColor(0xFF94A3B8);
                    list.addView(empty);
                    return;
                }
                for (int i = document.layers.size() - 1; i >= 0; i--) {
                    final LayerItem layer = document.layers.get(i);
                    LinearLayout row = new LinearLayout(MainActivity.this);
                    row.setOrientation(LinearLayout.HORIZONTAL);
                    row.setGravity(Gravity.CENTER_VERTICAL);
                    row.setPadding(dp(8), dp(6), dp(8), dp(6));

                    GradientDrawable card = new GradientDrawable();
                    card.setCornerRadius(dp(8));
                    card.setColor(layer.id.equals(document.selectedLayerId) ? 0xFF1E3A5F : 0xFF222D42);
                    row.setBackground(card);
                    LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    rlp.bottomMargin = dp(6);
                    row.setLayoutParams(rlp);

                    TextView nameTv = new TextView(MainActivity.this);
                    String badge = LayerItem.KIND_TEXT.equals(layer.getKind()) ? "[A] " :
                            (LayerItem.KIND_SHAPE.equals(layer.getKind()) ? "[⬢] " : "[🖼] ");
                    nameTv.setText(badge + layer.name);
                    nameTv.setTextColor(layer.visible ? 0xFFF8FAFC : 0xFF64748B);
                    nameTv.setTextSize(13f);
                    nameTv.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            document.selectedLayerId = layer.id;
                            workspaceView.invalidate();
                            rebuildToolStrip();
                            dialog.dismiss();
                        }
                    });
                    row.addView(nameTv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

                    row.addView(makeMiniIconBtn(layer.visible ? "👁" : "🚫", new Runnable() {
                        @Override public void run() { layer.visible = !layer.visible; commitChange(); }
                    }, this));
                    row.addView(makeMiniIconBtn(layer.locked ? "🔒" : "🔓", new Runnable() {
                        @Override public void run() { layer.locked = !layer.locked; commitChange(); }
                    }, this));
                    row.addView(makeMiniIconBtn("↑", new Runnable() {
                        @Override public void run() { document.moveLayerStep(layer.id, 1); commitChange(); }
                    }, this));
                    row.addView(makeMiniIconBtn("↓", new Runnable() {
                        @Override public void run() { document.moveLayerStep(layer.id, -1); commitChange(); }
                    }, this));
                    row.addView(makeMiniIconBtn("🗑", new Runnable() {
                        @Override public void run() { document.removeLayer(layer.id); commitChange(); rebuildToolStrip(); }
                    }, this));

                    list.addView(row);
                }
            }
        };
        populate.run();
        dialog.show();
    }

    private View makeMiniIconBtn(String symbol, final Runnable action, final Runnable refreshList) {
        TextView tv = new TextView(this);
        tv.setText(symbol);
        tv.setTextSize(14f);
        tv.setPadding(dp(7), dp(4), dp(7), dp(4));
        tv.setTextColor(0xFFE2E8F0);
        tv.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                action.run();
                refreshList.run();
            }
        });
        return tv;
    }

    private void mergeAllVisibleLayers() {
        List<String> ids = new ArrayList<>();
        for (LayerItem item : document.layers) {
            if (item.visible) ids.add(item.id);
        }
        if (ids.size() < 2) {
            Toast.makeText(this, "Need at least 2 visible layers to merge", Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            ImageStickerLayer merged = renderEngine.mergeLayersToImageLayer(document, ids);
            for (String id : ids) {
                document.removeLayer(id);
            }
            document.addLayer(merged);
            commitChange();
            selectBottomTab(2);
            Toast.makeText(this, "Merged into single image layer", Toast.LENGTH_SHORT).show();
        } catch (Exception e) {
            Toast.makeText(this, "Merge failed: " + e.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    private void showCanvasSizeDialog() {
        final String[] presets = new String[]{
                "Square 1:1 (1280 × 1280)",
                "YouTube Thumbnail 16:9 (1920 × 1080)",
                "Instagram / TikTok Story 9:16 (1080 × 1920)",
                "Facebook Cover (1704 × 630)",
                "Twitter / X Header (1500 × 500)",
                "4:3 Classic Poster (1600 × 1200)",
                "Custom Width × Height..."
        };
        final int[][] dims = new int[][]{
                {1280, 1280}, {1920, 1080}, {1080, 1920},
                {1704, 630}, {1500, 500}, {1600, 1200}
        };

        new AlertDialog.Builder(this)
                .setTitle("Canvas Size (" + document.canvasWidth + " × " + document.canvasHeight + ")")
                .setItems(presets, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which < dims.length) {
                            resizeDocument(dims[which][0], dims[which][1]);
                        } else {
                            showCustomSizeInputDialog();
                        }
                    }
                })
                .show();
    }

    private void showCustomSizeInputDialog() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.HORIZONTAL);
        int p = dp(16);
        box.setPadding(p, p, p, p);

        final EditText wInput = new EditText(this);
        wInput.setInputType(InputType.TYPE_CLASS_NUMBER);
        wInput.setHint("Width");
        wInput.setText(String.valueOf(document.canvasWidth));

        final EditText hInput = new EditText(this);
        hInput.setInputType(InputType.TYPE_CLASS_NUMBER);
        hInput.setHint("Height");
        hInput.setText(String.valueOf(document.canvasHeight));

        box.addView(wInput, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        box.addView(hInput, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        new AlertDialog.Builder(this)
                .setTitle("Custom Canvas Size (px)")
                .setView(box)
                .setPositiveButton("Apply", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        try {
                            int nw = Math.max(128, Math.min(4096, Integer.parseInt(wInput.getText().toString().trim())));
                            int nh = Math.max(128, Math.min(4096, Integer.parseInt(hInput.getText().toString().trim())));
                            resizeDocument(nw, nh);
                        } catch (Exception ignored) {
                        }
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void resizeDocument(int newW, int newH) {
        float sx = (float) newW / document.canvasWidth;
        float sy = (float) newH / document.canvasHeight;
        for (LayerItem item : document.layers) {
            item.centerX *= sx;
            item.centerY *= sy;
        }
        document.canvasWidth = newW;
        document.canvasHeight = newH;
        commitChange();
    }

    // =========================================================================
    // Project Save / Load & High-Resolution Export / Share
    // =========================================================================

    private void showSaveAndExportMenu() {
        String[] actions = new String[]{
                "🖼  Save Image to Gallery (PNG / JPG / WebP)",
                "📤  Share Image...",
                "💾  Save as Editable Project (.pcs)",
                "📂  Open Saved Project"
        };
        new AlertDialog.Builder(this)
                .setTitle("Save & Export")
                .setItems(actions, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            showExportDialog(false);
                        } else if (which == 1) {
                            showExportDialog(true);
                        } else if (which == 2) {
                            showSaveProjectDialog();
                        } else {
                            showSavedProjectsDialog();
                        }
                    }
                })
                .show();
    }

    private void showSaveProjectDialog() {
        final EditText nameInput = new EditText(this);
        nameInput.setHint("Project Name");
        nameInput.setText("Design_" + new SimpleDateFormat("MMdd_HHmm", Locale.US).format(new Date()));
        LinearLayout wrap = new LinearLayout(this);
        int p = dp(16);
        wrap.setPadding(p, p, p, p);
        wrap.addView(nameInput, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        new AlertDialog.Builder(this)
                .setTitle("Save Editable Project")
                .setView(wrap)
                .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        try {
                            File f = StorageHelper.saveProjectJson(MainActivity.this, nameInput.getText().toString(), document.toJsonString());
                            Toast.makeText(MainActivity.this, "Saved project: " + f.getName(), Toast.LENGTH_SHORT).show();
                        } catch (Exception e) {
                            Toast.makeText(MainActivity.this, "Failed: " + e.getMessage(), Toast.LENGTH_SHORT).show();
                        }
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void showSavedProjectsDialog() {
        final List<File> files = StorageHelper.listSavedProjects(this);
        String[] labels = new String[files.size() + 1];
        labels[0] = "📂 Import .pcs Project File from Storage...";
        for (int i = 0; i < files.size(); i++) {
            labels[i + 1] = "📄 " + files.get(i).getName();
        }

        new AlertDialog.Builder(this)
                .setTitle("My Saved Projects")
                .setItems(labels, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
                            intent.addCategory(Intent.CATEGORY_OPENABLE);
                            intent.setType("*/*");
                            startActivityForResult(intent, REQ_PICK_PROJECT_FILE);
                        } else {
                            File chosen = files.get(which - 1);
                            try {
                                String json = StorageHelper.readTextFile(chosen);
                                ProjectDocument loaded = ProjectDocument.fromJsonString(json);
                                loadDocumentState(loaded, true);
                                Toast.makeText(MainActivity.this, "Loaded " + chosen.getName(), Toast.LENGTH_SHORT).show();
                            } catch (Exception e) {
                                Toast.makeText(MainActivity.this, "Invalid project file", Toast.LENGTH_SHORT).show();
                            }
                        }
                    }
                })
                .show();
    }

    private void showExportDialog(final boolean shareInsteadOfSave) {
        if (!shareInsteadOfSave && Build.VERSION.SDK_INT < 29) {
            if (checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) != PackageManager.PERMISSION_GRANTED) {
                requestPermissions(new String[]{Manifest.permission.WRITE_EXTERNAL_STORAGE}, REQ_STORAGE_PERM);
                return;
            }
        }

        final StorageHelper.ExportFormat[] fmtHolder = new StorageHelper.ExportFormat[]{StorageHelper.ExportFormat.PNG};
        final float[] scaleMult = new float[]{1.0f};

        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        int p = dp(16);
        box.setPadding(p, p, p, p);

        TextView fmtLabel = new TextView(this);
        fmtLabel.setText("Image Format:");
        box.addView(fmtLabel);

        LinearLayout fmtRow = new LinearLayout(this);
        final Button pngBtn = makeInspectorBtn("PNG", 0xFF0EA5E9, null);
        final Button jpgBtn = makeInspectorBtn("JPG", 0xFF334155, null);
        final Button webpBtn = makeInspectorBtn("WebP", 0xFF334155, null);

        pngBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { fmtHolder[0] = StorageHelper.ExportFormat.PNG; pngBtn.setAlpha(1f); jpgBtn.setAlpha(0.5f); webpBtn.setAlpha(0.5f); }
        });
        jpgBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { fmtHolder[0] = StorageHelper.ExportFormat.JPEG; pngBtn.setAlpha(0.5f); jpgBtn.setAlpha(1f); webpBtn.setAlpha(0.5f); }
        });
        webpBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { fmtHolder[0] = StorageHelper.ExportFormat.WEBP; pngBtn.setAlpha(0.5f); jpgBtn.setAlpha(0.5f); webpBtn.setAlpha(1f); }
        });
        jpgBtn.setAlpha(0.5f);
        webpBtn.setAlpha(0.5f);
        fmtRow.addView(pngBtn);
        fmtRow.addView(jpgBtn);
        fmtRow.addView(webpBtn);
        box.addView(fmtRow);

        final TextView resLabel = new TextView(this);
        resLabel.setPadding(0, dp(12), 0, dp(4));
        resLabel.setText("Quality Tier: Default (" + document.canvasWidth + " × " + document.canvasHeight + ")");
        box.addView(resLabel);

        LinearLayout tierRow = new LinearLayout(this);
        final float[] mults = new float[]{0.75f, 1.0f, 1.5f, 2.0f};
        final String[] tierNames = new String[]{"Compact", "Default", "Very High", "Ultra HD"};
        for (int i = 0; i < mults.length; i++) {
            final float m = mults[i];
            final String tn = tierNames[i];
            tierRow.addView(makeInspectorBtn(tn, 0xFF334155, new Runnable() {
                @Override
                public void run() {
                    scaleMult[0] = m;
                    int ew = Math.min(3840, Math.round(document.canvasWidth * m));
                    int eh = Math.min(3840, Math.round(document.canvasHeight * m));
                    resLabel.setText("Quality Tier: " + tn + " (" + ew + " × " + eh + ")");
                }
            }));
        }
        box.addView(tierRow);

        new AlertDialog.Builder(this)
                .setTitle(shareInsteadOfSave ? "Share Design" : "Export to Gallery")
                .setView(box)
                .setPositiveButton(shareInsteadOfSave ? "Share Now" : "Save to Gallery", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        int outW = Math.min(3840, Math.round(document.canvasWidth * scaleMult[0]));
                        int outH = Math.min(3840, Math.round(document.canvasHeight * scaleMult[0]));
                        try {
                            Bitmap bmp = renderEngine.renderExportBitmap(document, outW, outH);
                            if (shareInsteadOfSave) {
                                File shared = StorageHelper.saveBitmapForShare(MainActivity.this, bmp, fmtHolder[0], 95);
                                bmp.recycle();
                                Uri uri = ExportFileProvider.getUriForExportFile(shared);
                                Intent share = new Intent(Intent.ACTION_SEND);
                                share.setType(fmtHolder[0].mime);
                                share.putExtra(Intent.EXTRA_STREAM, uri);
                                share.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                                startActivity(Intent.createChooser(share, "Share Image"));
                            } else {
                                String loc = StorageHelper.saveBitmapToGallery(MainActivity.this, bmp, fmtHolder[0], 96);
                                bmp.recycle();
                                Toast.makeText(MainActivity.this, "Saved to " + loc, Toast.LENGTH_LONG).show();
                            }
                        } catch (Exception e) {
                            Toast.makeText(MainActivity.this, "Export error: " + e.getMessage(), Toast.LENGTH_LONG).show();
                        }
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    // =========================================================================
    // System File / Gallery Pickers
    // =========================================================================

    private void pickImageIntent(int reqCode) {
        Intent intent = new Intent(Intent.ACTION_GET_CONTENT);
        intent.setType("image/*");
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        startActivityForResult(Intent.createChooser(intent, "Select Image"), reqCode);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData();

        try {
            if (requestCode == REQ_PICK_LAYER_IMAGE) {
                String path = StorageHelper.copyUriToInternal(this, uri, "imports", ".png");
                Bitmap probe = StorageHelper.loadScaledBitmap(path, 1200);
                float w = 420f, h = 420f;
                if (probe != null) {
                    float ratio = (float) probe.getWidth() / Math.max(1f, probe.getHeight());
                    if (ratio >= 1f) {
                        w = 500f;
                        h = 500f / ratio;
                    } else {
                        h = 500f;
                        w = 500f * ratio;
                    }
                    probe.recycle();
                }
                ImageStickerLayer layer = ImageStickerLayer.createFromFile(path, w, h);
                layer.centerX = document.canvasWidth * 0.5f;
                layer.centerY = document.canvasHeight * 0.5f;
                document.addLayer(layer);
                commitChange();
                selectBottomTab(2);
            } else if (requestCode == REQ_PICK_BG_IMAGE) {
                String path = StorageHelper.copyUriToInternal(this, uri, "backgrounds", ".png");
                document.background.type = CanvasBackground.TYPE_IMAGE;
                document.background.imagePath = path;
                commitChange();
            } else if (requestCode == REQ_PICK_TEXT_TEXTURE) {
                LayerItem sel = document.getSelectedLayer();
                if (sel instanceof TextLayer) {
                    String path = StorageHelper.copyUriToInternal(this, uri, "textures", ".png");
                    TextLayer tl = (TextLayer) sel;
                    tl.fillType = TextLayer.FILL_TEXTURE;
                    tl.texturePath = path;
                    commitChange();
                }
            } else if (requestCode == REQ_PICK_CUSTOM_FONT) {
                String fontKey = FontRepository.importCustomFont(this, uri);
                LayerItem sel = document.getSelectedLayer();
                if (sel instanceof TextLayer) {
                    ((TextLayer) sel).fontKey = fontKey;
                    commitChange();
                }
                Toast.makeText(this, "Imported custom font!", Toast.LENGTH_SHORT).show();
            } else if (requestCode == REQ_PICK_PROJECT_FILE) {
                String json = StorageHelper.readTextUri(this, uri);
                ProjectDocument loaded = ProjectDocument.fromJsonString(json);
                loadDocumentState(loaded, true);
                Toast.makeText(this, "Project loaded!", Toast.LENGTH_SHORT).show();
            }
        } catch (Exception e) {
            Toast.makeText(this, "Import error: " + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private int dp(int val) {
        return Math.round(val * getResources().getDisplayMetrics().density);
    }
}
