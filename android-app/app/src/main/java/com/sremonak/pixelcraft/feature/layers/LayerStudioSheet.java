package com.sremonak.pixelcraft.feature.layers;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.sremonak.pixelcraft.core.designsystem.GlassSurfaceLayout;
import com.sremonak.pixelcraft.core.designsystem.LiquidGlassTheme;
import com.sremonak.pixelcraft.core.document.AdjustmentLayer;
import com.sremonak.pixelcraft.core.document.BlendMode;
import com.sremonak.pixelcraft.core.document.GroupLayer;
import com.sremonak.pixelcraft.core.document.ImageStickerLayer;
import com.sremonak.pixelcraft.core.document.LayerItem;
import com.sremonak.pixelcraft.core.document.ProjectDocument;
import com.sremonak.pixelcraft.core.rendering.StudioRenderEngine;
import com.sremonak.pixelcraft.core.storage.ProjectRepository;

import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.List;

/**
 * Advanced Liquid Glass Layer & Group Inspector Sheet:
 * - Multi-select checkboxes, Group / Ungroup, Add Adjustment Layer, Merge Selected
 * - 14 Blend Modes, Clipping Mask Toggle, Visibility, Lock, Rename, Duplicate, Reorder
 * - Multi-Layer Alignment & Equal Distribution
 * - Missing Asset Detection & Relink Hook
 */
public final class LayerStudioSheet {

    public interface LayerActionListener {
        void onLayersChanged(boolean pushUndoSnapshot);
        void onRequestRelinkLayer(ImageStickerLayer missingLayer);
    }

    private LayerStudioSheet() {}

    public static void show(final Context ctx, final ProjectDocument doc,
                            final StudioRenderEngine engine, final ProjectRepository repo,
                            final LayerActionListener listener) {
        final Dialog dialog = new Dialog(ctx);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }

        GlassSurfaceLayout card = new GlassSurfaceLayout(ctx, 22f, true);
        int pad = dp(ctx, 16);
        card.setPadding(pad, pad, pad, pad);

        final LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        card.addView(root);

        // Header
        LinearLayout header = new LinearLayout(ctx);
        header.setGravity(Gravity.CENTER_VERTICAL);
        TextView title = new TextView(ctx);
        title.setText("Layer & Group Studio");
        title.setTextSize(17f);
        title.setTypeface(LiquidGlassTheme.titleTypeface());
        title.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        header.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Button closeBtn = makeBtn(ctx, "Done", true);
        closeBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { dialog.dismiss(); }
        });
        header.addView(closeBtn);
        root.addView(header);

        // Top Studio Action Strip (Group, Ungroup, +Adjust Layer, Merge, Align/Distribute)
        HorizontalScrollView actScroll = new HorizontalScrollView(ctx);
        actScroll.setHorizontalScrollBarEnabled(false);
        actScroll.setPadding(0, dp(ctx, 10), 0, dp(ctx, 8));
        LinearLayout actRow = new LinearLayout(ctx);

        final LinearLayout listContainer = new LinearLayout(ctx);
        listContainer.setOrientation(LinearLayout.VERTICAL);

        final Runnable[] refreshRef = new Runnable[1];

        Button grpBtn = makeBtn(ctx, "+ Group Selected", false);
        grpBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                GroupLayer g = doc.groupSelectedLayers(null);
                if (g == null) {
                    Toast.makeText(ctx, "Check 2+ layers to create a group", Toast.LENGTH_SHORT).show();
                } else {
                    listener.onLayersChanged(true);
                    refreshRef[0].run();
                }
            }
        });
        actRow.addView(grpBtn);

        Button ungrpBtn = makeBtn(ctx, "Ungroup", false);
        ungrpBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LayerItem sel = doc.getSelectedLayer();
                if (sel instanceof GroupLayer && doc.ungroupLayer(sel.id)) {
                    listener.onLayersChanged(true);
                    refreshRef[0].run();
                } else {
                    Toast.makeText(ctx, "Select a Group layer to ungroup", Toast.LENGTH_SHORT).show();
                }
            }
        });
        actRow.addView(ungrpBtn);

        Button adjBtn = makeBtn(ctx, "+ Adjustment Layer", false);
        adjBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                AdjustmentLayer al = new AdjustmentLayer("Color Grade " + (doc.layers.size() + 1));
                doc.addLayer(al);
                listener.onLayersChanged(true);
                refreshRef[0].run();
            }
        });
        actRow.addView(adjBtn);

        Button mergeBtn = makeBtn(ctx, "Merge Checked", false);
        mergeBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                mergeCheckedLayers(ctx, doc, engine, repo, listener, refreshRef[0]);
            }
        });
        actRow.addView(mergeBtn);

        Button alignBtn = makeBtn(ctx, "Align / Distribute", false);
        alignBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                final String[] modes = new String[]{
                        "Align Left", "Align Center X", "Align Right",
                        "Align Top", "Align Center Y", "Align Bottom",
                        "Distribute Horizontally (3+)", "Distribute Vertically (3+)"
                };
                new AlertDialog.Builder(ctx, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                        .setTitle("Align & Distribute")
                        .setItems(modes, new DialogInterface.OnClickListener() {
                            @Override
                            public void onClick(DialogInterface d, int which) {
                                doc.alignOrDistribute(which);
                                listener.onLayersChanged(true);
                            }
                        })
                        .show();
            }
        });
        actRow.addView(alignBtn);

        actScroll.addView(actRow);
        root.addView(actScroll);

        // Scrollable Hierarchical Layer Stack (top-most rendered layer shown first!)
        ScrollView listScroll = new ScrollView(ctx);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 370));
        listScroll.addView(listContainer);
        root.addView(listScroll, slp);

        refreshRef[0] = new Runnable() {
            @Override
            public void run() {
                listContainer.removeAllViews();
                if (doc.layers.isEmpty()) {
                    TextView empty = new TextView(ctx);
                    empty.setText("No layers on canvas yet.");
                    empty.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
                    empty.setPadding(0, dp(ctx, 20), 0, 0);
                    listContainer.addView(empty);
                    return;
                }
                for (int i = doc.layers.size() - 1; i >= 0; i--) {
                    LayerItem item = doc.layers.get(i);
                    addLayerRowRecursive(ctx, listContainer, doc, item, 0, listener, refreshRef[0], dialog);
                }
            }
        };
        refreshRef[0].run();

        dialog.setContentView(card);
        dialog.show();
    }

    private static void addLayerRowRecursive(final Context ctx, LinearLayout container,
                                             final ProjectDocument doc, final LayerItem layer,
                                             int depth, final LayerActionListener listener,
                                             final Runnable refresh, final Dialog parentDialog) {
        boolean isSel = layer.id.equals(doc.selectedLayerId);
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.VERTICAL);
        row.setBackground(LiquidGlassTheme.createGlassPill(ctx, isSel, 12f));
        int leftIndent = dp(ctx, 10 + depth * 18);
        row.setPadding(leftIndent, dp(ctx, 8), dp(ctx, 10), dp(ctx, 8));
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.bottomMargin = dp(ctx, 6);
        row.setLayoutParams(rlp);

        LinearLayout mainLine = new LinearLayout(ctx);
        mainLine.setGravity(Gravity.CENTER_VERTICAL);

        CheckBox multiCb = new CheckBox(ctx);
        multiCb.setChecked(doc.multiSelectedIds.contains(layer.id));
        multiCb.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (isChecked) doc.multiSelectedIds.add(layer.id);
                else doc.multiSelectedIds.remove(layer.id);
            }
        });
        mainLine.addView(multiCb);

        LinearLayout titleCol = new LinearLayout(ctx);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        TextView nameTv = new TextView(ctx);
        String prefix = (layer instanceof GroupLayer) ? (((GroupLayer) layer).expanded ? "▾ [GRP] " : "▸ [GRP] ")
                : (layer instanceof AdjustmentLayer ? "[ADJ] " : (layer.clippingMask ? "↳ [CLIP] " : ""));
        nameTv.setText(prefix + layer.name);
        nameTv.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        nameTv.setTypeface(LiquidGlassTheme.titleTypeface());
        nameTv.setTextSize(13.5f);
        titleCol.addView(nameTv);

        TextView badgeTv = new TextView(ctx);
        badgeTv.setText(layer.getKind().toUpperCase() + " • " + layer.blendMode.label + " • " + Math.round(layer.opacity / 2.55f) + "%"
                + (layer.layerMask.isActive() ? " • MASKED" : ""));
        badgeTv.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        badgeTv.setTextSize(10.5f);
        titleCol.addView(badgeTv);

        titleCol.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                doc.selectedLayerId = layer.id;
                if (layer instanceof GroupLayer) {
                    ((GroupLayer) layer).expanded = !((GroupLayer) layer).expanded;
                }
                listener.onLayersChanged(false);
                refresh.run();
            }
        });
        mainLine.addView(titleCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        // Quick Visibility & Lock toggles
        Button visBtn = makeMiniBtn(ctx, layer.visible ? "Vis" : "Hid", layer.visible);
        visBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                layer.visible = !layer.visible;
                listener.onLayersChanged(true);
                refresh.run();
            }
        });
        mainLine.addView(visBtn);

        Button lockBtn = makeMiniBtn(ctx, layer.locked ? "Lck" : "Unl", layer.locked);
        lockBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                layer.locked = !layer.locked;
                listener.onLayersChanged(true);
                refresh.run();
            }
        });
        mainLine.addView(lockBtn);

        Button moreBtn = makeMiniBtn(ctx, "•••", false);
        moreBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showSingleLayerContextMenu(ctx, doc, layer, listener, refresh, parentDialog);
            }
        });
        mainLine.addView(moreBtn);

        row.addView(mainLine);
        container.addView(row);

        if (layer instanceof GroupLayer && ((GroupLayer) layer).expanded) {
            GroupLayer g = (GroupLayer) layer;
            for (int c = g.children.size() - 1; c >= 0; c--) {
                addLayerRowRecursive(ctx, container, doc, g.children.get(c), depth + 1, listener, refresh, parentDialog);
            }
        }
    }

    private static void showSingleLayerContextMenu(final Context ctx, final ProjectDocument doc,
                                                   final LayerItem layer, final LayerActionListener listener,
                                                   final Runnable refresh, final Dialog sheetDialog) {
        final boolean isMissingPhoto = (layer instanceof ImageStickerLayer)
                && ((ImageStickerLayer) layer).sourceType == ImageStickerLayer.SOURCE_FILE
                && !new File(((ImageStickerLayer) layer).imagePath).exists();

        List<String> items = new ArrayList<>();
        items.add("Set Blend Mode (" + layer.blendMode.label + ")");
        items.add(layer.clippingMask ? "Disable Clipping Mask" : "Enable Clipping Mask (Clip to Below)");
        items.add("Rename Layer");
        items.add("Duplicate Layer");
        items.add("Move Up");
        items.add("Move Down");
        if (isMissingPhoto) items.add("Relink Missing Source Photo…");
        items.add("Delete Layer");

        new AlertDialog.Builder(ctx, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle(layer.name)
                .setItems(items.toArray(new String[0]), new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        if (which == 0) {
                            final BlendMode[] modes = BlendMode.values();
                            String[] names = new String[modes.length];
                            for (int i = 0; i < modes.length; i++) names[i] = modes[i].label;
                            new AlertDialog.Builder(ctx, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                                    .setTitle("Layer Blend Mode")
                                    .setItems(names, new DialogInterface.OnClickListener() {
                                        @Override
                                        public void onClick(DialogInterface di, int mIdx) {
                                            layer.blendMode = modes[mIdx];
                                            listener.onLayersChanged(true);
                                            refresh.run();
                                        }
                                    })
                                    .show();
                        } else if (which == 1) {
                            layer.clippingMask = !layer.clippingMask;
                            listener.onLayersChanged(true);
                            refresh.run();
                        } else if (which == 2) {
                            final EditText et = new EditText(ctx);
                            et.setText(layer.name);
                            new AlertDialog.Builder(ctx, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                                    .setTitle("Rename Layer")
                                    .setView(et)
                                    .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                                        @Override
                                        public void onClick(DialogInterface di, int w) {
                                            String n = et.getText().toString().trim();
                                            if (!n.isEmpty()) layer.name = n;
                                            listener.onLayersChanged(true);
                                            refresh.run();
                                        }
                                    })
                                    .setNegativeButton("Cancel", null)
                                    .show();
                        } else if (which == 3) {
                            doc.addLayer(layer.duplicate());
                            listener.onLayersChanged(true);
                            refresh.run();
                        } else if (which == 4) {
                            doc.moveLayerStep(layer.id, 1);
                            listener.onLayersChanged(true);
                            refresh.run();
                        } else if (which == 5) {
                            doc.moveLayerStep(layer.id, -1);
                            listener.onLayersChanged(true);
                            refresh.run();
                        } else if (isMissingPhoto && which == 6) {
                            sheetDialog.dismiss();
                            listener.onRequestRelinkLayer((ImageStickerLayer) layer);
                        } else {
                            doc.removeLayer(layer.id);
                            listener.onLayersChanged(true);
                            refresh.run();
                        }
                    }
                })
                .show();
    }

    private static void mergeCheckedLayers(Context ctx, ProjectDocument doc, StudioRenderEngine engine,
                                           ProjectRepository repo, LayerActionListener listener, Runnable refresh) {
        List<LayerItem> subset = new ArrayList<>();
        for (LayerItem l : doc.layers) {
            if (doc.multiSelectedIds.contains(l.id)) subset.add(l);
        }
        if (subset.size() < 2) {
            Toast.makeText(ctx, "Check 2+ top-level layers to merge", Toast.LENGTH_SHORT).show();
            return;
        }
        try {
            Bitmap mergedBm = engine.renderMergedLayersSubset(doc, subset);
            File out = new File(repo.getImportedMediaDir(), "merged_" + System.currentTimeMillis() + ".png");
            try (FileOutputStream fos = new FileOutputStream(out)) {
                mergedBm.compress(Bitmap.CompressFormat.PNG, 100, fos);
            }
            mergedBm.recycle();

            doc.layers.removeAll(subset);
            doc.multiSelectedIds.clear();
            ImageStickerLayer mergedLayer = ImageStickerLayer.createFromFile(
                    out.getAbsolutePath(), doc.canvasWidth, doc.canvasHeight);
            mergedLayer.name = "Merged Layer";
            mergedLayer.centerX = doc.canvasWidth * 0.5f;
            mergedLayer.centerY = doc.canvasHeight * 0.5f;
            doc.addLayer(mergedLayer);
            listener.onLayersChanged(true);
            refresh.run();
        } catch (Exception e) {
            Toast.makeText(ctx, "Merge failed: " + e.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    private static Button makeBtn(Context ctx, String text, boolean gold) {
        Button b = new Button(ctx);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(11.5f);
        b.setTextColor(gold ? LiquidGlassTheme.ACCENT_GOLD_BRIGHT : LiquidGlassTheme.TEXT_PRIMARY);
        b.setBackground(LiquidGlassTheme.createGlassPill(ctx, gold, 10f));
        b.setPadding(dp(ctx, 10), 0, dp(ctx, 10), 0);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(ctx, 34));
        lp.rightMargin = dp(ctx, 6);
        b.setLayoutParams(lp);
        return b;
    }

    private static Button makeMiniBtn(Context ctx, String text, boolean active) {
        Button b = new Button(ctx);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(10.5f);
        b.setTextColor(active ? LiquidGlassTheme.ACCENT_GOLD_BRIGHT : LiquidGlassTheme.TEXT_SECONDARY);
        b.setBackground(LiquidGlassTheme.createGlassPill(ctx, active, 8f));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(ctx, 42), dp(ctx, 30));
        lp.leftMargin = dp(ctx, 4);
        b.setLayoutParams(lp);
        return b;
    }

    private static int dp(Context ctx, float v) {
        return LiquidGlassTheme.dp(ctx, v);
    }
}
