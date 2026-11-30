package com.sremonak.pixelcraft.feature.export;

import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import com.sremonak.pixelcraft.core.common.CancelToken;
import com.sremonak.pixelcraft.core.common.MemoryBudget;
import com.sremonak.pixelcraft.core.designsystem.GlassSurfaceLayout;
import com.sremonak.pixelcraft.core.designsystem.LiquidGlassTheme;
import com.sremonak.pixelcraft.core.document.ProjectDocument;
import com.sremonak.pixelcraft.core.rendering.StudioRenderEngine;
import com.sremonak.pixelcraft.core.storage.StudioExportManager;
import com.sremonak.pixelcraft.util.ExportFileProvider;

import java.io.File;
import java.util.Arrays;

/**
 * Full-Resolution Liquid Glass Export Studio Dialog:
 * - Formats: PNG, Transparent PNG, JPEG, WebP
 * - Resolutions: Original, 1080p, 2K (2560px), 4K (3840px), Custom WxH
 * - Quality slider + Privacy Metadata Strip vs Studio EXIF toggle
 * - Gallery, SAF Folder, System Share, and Batch Multi-Preset Pack
 * - Live Progress & CancelToken support
 */
public final class ExportStudioDialog {

    public interface SafFolderRequester {
        void onRequestSafExportFile(String suggestedFileName, String mimeType, StudioExportManager.ExportSpec pendingSpec);
    }

    private ExportStudioDialog() {}

    public static void show(final Context ctx, final StudioRenderEngine engine,
                            final ProjectDocument doc, final SafFolderRequester safRequester) {
        final Dialog dialog = new Dialog(ctx);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }

        final StudioExportManager.ExportSpec spec = new StudioExportManager.ExportSpec();
        spec.customWidth = doc.canvasWidth;
        spec.customHeight = doc.canvasHeight;

        GlassSurfaceLayout card = new GlassSurfaceLayout(ctx, 22f, true);
        int pad = LiquidGlassTheme.dp(ctx, 18f);
        card.setPadding(pad, pad, pad, pad);

        ScrollView scroll = new ScrollView(ctx);
        final LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(root);
        card.addView(scroll);

        TextView title = new TextView(ctx);
        title.setText("Export Full-Resolution Master");
        title.setTextSize(17f);
        title.setTypeface(LiquidGlassTheme.titleTypeface());
        title.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        root.addView(title);

        final TextView resSummary = new TextView(ctx);
        resSummary.setTextColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);
        resSummary.setTextSize(12f);
        resSummary.setPadding(0, dp(ctx, 4), 0, dp(ctx, 10));
        root.addView(resSummary);

        // 1. Format Selector
        addLabel(ctx, root, "Format");
        final LinearLayout fmtRow = new LinearLayout(ctx);
        final String[] fmtLabels = new String[]{"PNG", "Alpha PNG", "JPEG", "WebP"};
        final Button[] fmtBtns = new Button[4];
        for (int i = 0; i < 4; i++) {
            final int fIdx = i;
            Button b = makePillBtn(ctx, fmtLabels[i], spec.format == i);
            fmtBtns[i] = b;
            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    spec.format = fIdx;
                    for (int k = 0; k < 4; k++) fmtBtns[k].setBackground(LiquidGlassTheme.createGlassPill(ctx, k == fIdx, 10f));
                }
            });
            fmtRow.addView(b, new LinearLayout.LayoutParams(0, dp(ctx, 38), 1f));
        }
        root.addView(fmtRow);

        // 2. Resolution Preset Selector
        addLabel(ctx, root, "Resolution Tier");
        final LinearLayout resRow = new LinearLayout(ctx);
        final String[] resLabels = new String[]{"Orig", "1080p", "2K", "4K", "Custom"};
        final Button[] resBtns = new Button[5];

        final LinearLayout customBox = new LinearLayout(ctx);
        customBox.setVisibility(View.GONE);
        customBox.setPadding(0, dp(ctx, 8), 0, 0);
        final EditText wInput = makeNumberField(ctx, String.valueOf(doc.canvasWidth));
        final EditText hInput = makeNumberField(ctx, String.valueOf(doc.canvasHeight));
        customBox.addView(wInput, new LinearLayout.LayoutParams(0, dp(ctx, 40), 1f));
        TextView xSep = new TextView(ctx);
        xSep.setText("  ×  ");
        xSep.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        customBox.addView(xSep);
        customBox.addView(hInput, new LinearLayout.LayoutParams(0, dp(ctx, 40), 1f));

        final Runnable updateSummary = new Runnable() {
            @Override
            public void run() {
                if (spec.resolutionPreset == StudioExportManager.RES_CUSTOM) {
                    try {
                        spec.customWidth = Integer.parseInt(wInput.getText().toString().trim());
                        spec.customHeight = Integer.parseInt(hInput.getText().toString().trim());
                    } catch (Exception ignored) {}
                }
                int[] raw = StudioExportManager.resolvePresetDimensions(doc, spec);
                int[] safe = MemoryBudget.resolveSafeDimensions(raw[0], raw[1]);
                resSummary.setText("Output Frame: " + safe[0] + " × " + safe[1] + " px  •  Memory-Safe Verified");
            }
        };
        updateSummary.run();

        for (int i = 0; i < 5; i++) {
            final int rIdx = i;
            Button b = makePillBtn(ctx, resLabels[i], spec.resolutionPreset == i);
            resBtns[i] = b;
            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    spec.resolutionPreset = rIdx;
                    for (int k = 0; k < 5; k++) resBtns[k].setBackground(LiquidGlassTheme.createGlassPill(ctx, k == rIdx, 10f));
                    customBox.setVisibility(rIdx == StudioExportManager.RES_CUSTOM ? View.VISIBLE : View.GONE);
                    updateSummary.run();
                }
            });
            resRow.addView(b, new LinearLayout.LayoutParams(0, dp(ctx, 38), 1f));
        }
        root.addView(resRow);
        root.addView(customBox);

        // 3. Quality Slider
        final TextView qLabel = addLabel(ctx, root, "Compression Quality: 95%");
        SeekBar qSeek = new SeekBar(ctx);
        qSeek.setMax(90);
        qSeek.setProgress(85);
        qSeek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                spec.quality = 10 + progress;
                qLabel.setText("Compression Quality: " + spec.quality + "%");
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {}
        });
        root.addView(qSeek);

        // 4. EXIF Metadata Privacy Toggle
        final CheckBox exifCheck = new CheckBox(ctx);
        exifCheck.setText("Include minimal PixelCraft Studio EXIF tag (off = clean stripped metadata)");
        exifCheck.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        exifCheck.setTextSize(11.5f);
        root.addView(exifCheck);

        // 5. Progress & Cancel Section (shown while rendering)
        final LinearLayout progressBox = new LinearLayout(ctx);
        progressBox.setOrientation(LinearLayout.VERTICAL);
        progressBox.setVisibility(View.GONE);
        progressBox.setPadding(0, dp(ctx, 12), 0, dp(ctx, 6));

        final ProgressBar pb = new ProgressBar(ctx, null, android.R.attr.progressBarStyleHorizontal);
        pb.setMax(100);
        progressBox.addView(pb);

        final TextView stageTv = new TextView(ctx);
        stageTv.setTextColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);
        stageTv.setTextSize(12f);
        progressBox.addView(stageTv);

        final CancelToken[] activeToken = new CancelToken[]{null};
        Button cancelRunBtn = makePillBtn(ctx, "Cancel Rendering", false);
        cancelRunBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (activeToken[0] != null) activeToken[0].cancel();
            }
        });
        progressBox.addView(cancelRunBtn);
        root.addView(progressBox);

        // 6. Export Action Buttons
        LinearLayout actionRow1 = new LinearLayout(ctx);
        actionRow1.setPadding(0, dp(ctx, 12), 0, 0);

        Button saveGalleryBtn = new Button(ctx);
        saveGalleryBtn.setText("Save to Gallery");
        saveGalleryBtn.setAllCaps(false);
        saveGalleryBtn.setTextColor(LiquidGlassTheme.BG_DEEP_GRAPHITE);
        saveGalleryBtn.setTypeface(LiquidGlassTheme.titleTypeface());
        saveGalleryBtn.setBackground(LiquidGlassTheme.createGoldButton(ctx, 12f));
        saveGalleryBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                updateSummary.run();
                spec.writeStudioExif = exifCheck.isChecked();
                runExport(ctx, dialog, engine, doc, spec, false, progressBox, pb, stageTv, activeToken);
            }
        });
        actionRow1.addView(saveGalleryBtn, new LinearLayout.LayoutParams(0, dp(ctx, 42), 1.2f));

        Button shareBtn = makePillBtn(ctx, "Share", false);
        shareBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                updateSummary.run();
                spec.writeStudioExif = exifCheck.isChecked();
                runExport(ctx, dialog, engine, doc, spec, true, progressBox, pb, stageTv, activeToken);
            }
        });
        actionRow1.addView(shareBtn, new LinearLayout.LayoutParams(0, dp(ctx, 42), 0.8f));
        root.addView(actionRow1);

        LinearLayout actionRow2 = new LinearLayout(ctx);
        actionRow2.setPadding(0, dp(ctx, 8), 0, 0);

        Button safBtn = makePillBtn(ctx, "Save to Folder (SAF)", false);
        safBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                updateSummary.run();
                spec.writeStudioExif = exifCheck.isChecked();
                dialog.dismiss();
                if (safRequester != null) {
                    String ext = StudioExportManager.formatExtension(spec.format);
                    safRequester.onRequestSafExportFile("PixelCraft_Master." + ext, StudioExportManager.mimeType(spec.format), spec);
                }
            }
        });
        actionRow2.addView(safBtn, new LinearLayout.LayoutParams(0, dp(ctx, 38), 1f));

        Button batchBtn = makePillBtn(ctx, "Batch Pack (Orig+1080p+4K)", false);
        batchBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                progressBox.setVisibility(View.VISIBLE);
                activeToken[0] = new CancelToken();
                ProjectDocument snap = copyDoc(doc);
                StudioExportManager.exportBatchPackAsync(ctx, engine, snap,
                        Arrays.asList(StudioExportManager.RES_ORIGINAL, StudioExportManager.RES_1080P, StudioExportManager.RES_4K),
                        spec.format, spec.quality, activeToken[0],
                        new StudioExportManager.ExportCallback() {
                            @Override
                            public void onProgress(int percent, String stage) {
                                pb.setProgress(percent);
                                stageTv.setText(stage);
                            }
                            @Override
                            public void onSuccess(String displayLocation, File cachedShareFile, int finalW, int finalH) {
                                dialog.dismiss();
                                Toast.makeText(ctx, "Batch Exported: " + displayLocation, Toast.LENGTH_LONG).show();
                            }
                            @Override
                            public void onCancelled() {
                                progressBox.setVisibility(View.GONE);
                                Toast.makeText(ctx, "Batch export cancelled", Toast.LENGTH_SHORT).show();
                            }
                            @Override
                            public void onError(String message) {
                                progressBox.setVisibility(View.GONE);
                                Toast.makeText(ctx, message, Toast.LENGTH_LONG).show();
                            }
                        });
            }
        });
        actionRow2.addView(batchBtn, new LinearLayout.LayoutParams(0, dp(ctx, 38), 1.2f));
        root.addView(actionRow2);

        dialog.setContentView(card);
        dialog.show();
    }

    private static void runExport(final Context ctx, final Dialog dialog, StudioRenderEngine engine,
                                  ProjectDocument doc, final StudioExportManager.ExportSpec spec,
                                  final boolean triggerShare, final LinearLayout progressBox,
                                  final ProgressBar pb, final TextView stageTv,
                                  final CancelToken[] tokenHolder) {
        progressBox.setVisibility(View.VISIBLE);
        tokenHolder[0] = new CancelToken();
        ProjectDocument snapshot = copyDoc(doc);

        StudioExportManager.exportDocumentAsync(ctx, engine, snapshot, spec, tokenHolder[0],
                new StudioExportManager.ExportCallback() {
                    @Override
                    public void onProgress(int percent, String stage) {
                        pb.setProgress(percent);
                        stageTv.setText(stage);
                    }

                    @Override
                    public void onSuccess(String displayLocation, File cachedShareFile, int finalW, int finalH) {
                        dialog.dismiss();
                        Toast.makeText(ctx, "Saved " + finalW + "×" + finalH + " → " + displayLocation, Toast.LENGTH_LONG).show();
                        if (triggerShare && cachedShareFile != null) {
                            Uri shareUri = ExportFileProvider.getUriForExportFile(cachedShareFile);
                            Intent send = new Intent(Intent.ACTION_SEND);
                            send.setType(StudioExportManager.mimeType(spec.format));
                            send.putExtra(Intent.EXTRA_STREAM, shareUri);
                            send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                            ctx.startActivity(Intent.createChooser(send, "Share Masterpiece"));
                        }
                    }

                    @Override
                    public void onCancelled() {
                        progressBox.setVisibility(View.GONE);
                        Toast.makeText(ctx, "Export cancelled.", Toast.LENGTH_SHORT).show();
                    }

                    @Override
                    public void onError(String message) {
                        progressBox.setVisibility(View.GONE);
                        Toast.makeText(ctx, "Export error: " + message, Toast.LENGTH_LONG).show();
                    }
                });
    }

    private static ProjectDocument copyDoc(ProjectDocument doc) {
        try {
            return ProjectDocument.fromJsonString(doc.toJsonString());
        } catch (Exception e) {
            return doc;
        }
    }

    private static TextView addLabel(Context ctx, LinearLayout parent, String text) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        tv.setTextSize(12f);
        tv.setPadding(0, dp(ctx, 10), 0, dp(ctx, 4));
        parent.addView(tv);
        return tv;
    }

    private static Button makePillBtn(Context ctx, String text, boolean active) {
        Button b = new Button(ctx);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(11.5f);
        b.setTextColor(active ? LiquidGlassTheme.ACCENT_GOLD_BRIGHT : LiquidGlassTheme.TEXT_PRIMARY);
        b.setBackground(LiquidGlassTheme.createGlassPill(ctx, active, 10f));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(ctx, 38));
        lp.rightMargin = dp(ctx, 4);
        b.setLayoutParams(lp);
        return b;
    }

    private static EditText makeNumberField(Context ctx, String val) {
        EditText et = new EditText(ctx);
        et.setText(val);
        et.setInputType(InputType.TYPE_CLASS_NUMBER);
        et.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        et.setGravity(Gravity.CENTER);
        et.setBackground(LiquidGlassTheme.createGlassPill(ctx, false, 8f));
        return et;
    }

    private static int dp(Context ctx, float v) {
        return LiquidGlassTheme.dp(ctx, v);
    }
}
