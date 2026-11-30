package com.sremonak.pixelcraft.ui;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;

import com.sremonak.pixelcraft.model.ImageStickerLayer;
import com.sremonak.pixelcraft.util.StorageHelper;

import java.util.ArrayList;
import java.util.List;

public class EraserMaskDialog {

    public interface OnMaskApplied {
        void onApplied(List<ImageStickerLayer.EraserStroke> strokes);
    }

    public static void show(final Context ctx, final ImageStickerLayer layer, final OnMaskApplied callback) {
        final Dialog dialog = new Dialog(ctx, android.R.style.Theme_Material_NoActionBar);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);

        final List<ImageStickerLayer.EraserStroke> workingStrokes = new ArrayList<>();
        for (ImageStickerLayer.EraserStroke es : layer.eraserStrokes) {
            workingStrokes.add(es.copy());
        }

        final float[] brushRadius = new float[]{24f};
        final float[] brushFeather = new float[]{6f};

        final Bitmap previewBase;
        if (layer.sourceType == ImageStickerLayer.SOURCE_FILE && layer.imagePath != null && !layer.imagePath.isEmpty()) {
            Bitmap loaded = StorageHelper.loadScaledBitmap(layer.imagePath, 900);
            previewBase = loaded != null ? loaded : Bitmap.createBitmap(400, 400, Bitmap.Config.ARGB_8888);
        } else {
            previewBase = Bitmap.createBitmap(400, 400, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(previewBase);
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setColor(0xFF38BDF8);
            c.drawRoundRect(new RectF(30, 30, 370, 370), 40f, 40f, p);
        }

        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0F141D);

        // Header bar
        LinearLayout header = new LinearLayout(ctx);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setBackgroundColor(0xFF18202F);
        int pad = dp(ctx, 10);
        header.setPadding(pad, pad, pad, pad);

        TextView title = new TextView(ctx);
        title.setText("Touch Eraser");
        title.setTextColor(0xFFF8FAFC);
        title.setTextSize(16f);
        header.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Button undoBtn = new Button(ctx);
        undoBtn.setText("Undo");
        Button clearBtn = new Button(ctx);
        clearBtn.setText("Reset");
        Button applyBtn = new Button(ctx);
        applyBtn.setText("Done");
        applyBtn.setBackgroundColor(0xFF0EA5E9);
        applyBtn.setTextColor(0xFFFFFFFF);

        header.addView(undoBtn);
        header.addView(clearBtn);
        header.addView(applyBtn);
        root.addView(header);

        // Interactive Erase View
        final View eraseCanvas = new View(ctx) {
            private ImageStickerLayer.EraserStroke activeStroke;
            private final RectF imgRect = new RectF();
            private float cursorX = -1f, cursorY = -1f;

            @Override
            protected void onDraw(Canvas canvas) {
                int vw = getWidth();
                int vh = getHeight();
                if (vw <= 0 || vh <= 0) return;

                float scale = Math.min((vw * 0.88f) / previewBase.getWidth(), (vh * 0.88f) / previewBase.getHeight());
                float dw = previewBase.getWidth() * scale;
                float dh = previewBase.getHeight() * scale;
                imgRect.set((vw - dw) * 0.5f, (vh - dh) * 0.5f, (vw + dw) * 0.5f, (vh + dh) * 0.5f);

                // Checkerboard
                Paint light = new Paint();
                light.setColor(0xFFCBD5E1);
                Paint dark = new Paint();
                dark.setColor(0xFF94A3B8);
                canvas.drawRect(imgRect, light);
                int cell = dp(ctx, 12);
                canvas.save();
                canvas.clipRect(imgRect);
                for (float y = imgRect.top; y < imgRect.bottom; y += cell) {
                    for (float x = imgRect.left; x < imgRect.right; x += cell) {
                        if (((int) ((x - imgRect.left) / cell) + (int) ((y - imgRect.top) / cell)) % 2 == 1) {
                            canvas.drawRect(x, y, x + cell, y + cell, dark);
                        }
                    }
                }
                canvas.restore();

                // Offscreen layer for CLEAR xfermode
                int save = canvas.saveLayer(imgRect, null);
                canvas.drawBitmap(previewBase, null, imgRect, null);

                Paint clearP = new Paint(Paint.ANTI_ALIAS_FLAG);
                clearP.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
                clearP.setStyle(Paint.Style.STROKE);
                clearP.setStrokeCap(Paint.Cap.ROUND);
                clearP.setStrokeJoin(Paint.Join.ROUND);

                for (ImageStickerLayer.EraserStroke es : workingStrokes) {
                    if (es.points.isEmpty()) continue;
                    clearP.setStrokeWidth(es.radius * 2f * (dw / Math.max(1f, layer.width)));
                    clearP.setMaskFilter(es.feather > 0.5f ? new BlurMaskFilter(es.feather, BlurMaskFilter.Blur.NORMAL) : null);
                    Path p = new Path();
                    float[] f0 = es.points.get(0);
                    p.moveTo(imgRect.left + f0[0] * dw, imgRect.top + f0[1] * dh);
                    for (int i = 1; i < es.points.size(); i++) {
                        float[] pt = es.points.get(i);
                        p.lineTo(imgRect.left + pt[0] * dw, imgRect.top + pt[1] * dh);
                    }
                    if (es.points.size() == 1) {
                        p.lineTo(imgRect.left + f0[0] * dw + 0.5f, imgRect.top + f0[1] * dh + 0.5f);
                    }
                    canvas.drawPath(p, clearP);
                }
                canvas.restoreToCount(save);

                if (cursorX >= 0 && cursorY >= 0) {
                    Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
                    ring.setStyle(Paint.Style.STROKE);
                    ring.setStrokeWidth(dp(ctx, 2));
                    ring.setColor(0xFF38BDF8);
                    canvas.drawCircle(cursorX, cursorY, brushRadius[0], ring);
                }
            }

            @Override
            public boolean onTouchEvent(MotionEvent event) {
                if (imgRect.width() <= 0 || imgRect.height() <= 0) return false;
                float tx = event.getX();
                float ty = event.getY() - dp(ctx, 28); // Slight offset above finger so user sees brush!
                cursorX = tx;
                cursorY = ty;

                float nx = (tx - imgRect.left) / imgRect.width();
                float ny = (ty - imgRect.top) / imgRect.height();

                int action = event.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN) {
                    activeStroke = new ImageStickerLayer.EraserStroke();
                    activeStroke.radius = brushRadius[0];
                    activeStroke.feather = brushFeather[0];
                    activeStroke.points.add(new float[]{nx, ny});
                    workingStrokes.add(activeStroke);
                    invalidate();
                    return true;
                } else if (action == MotionEvent.ACTION_MOVE && activeStroke != null) {
                    activeStroke.points.add(new float[]{nx, ny});
                    invalidate();
                    return true;
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                    activeStroke = null;
                    cursorX = -1f;
                    cursorY = -1f;
                    invalidate();
                    return true;
                }
                return super.onTouchEvent(event);
            }
        };
        root.addView(eraseCanvas, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        // Bottom controls: Brush Size + Feather
        LinearLayout bottom = new LinearLayout(ctx);
        bottom.setOrientation(LinearLayout.VERTICAL);
        bottom.setBackgroundColor(0xFF18202F);
        bottom.setPadding(pad, pad, pad, pad);

        final TextView sizeTv = new TextView(ctx);
        sizeTv.setText("Brush Size: 24");
        sizeTv.setTextColor(0xFFE2E8F0);
        bottom.addView(sizeTv);

        SeekBar sizeSb = new SeekBar(ctx);
        sizeSb.setMax(90);
        sizeSb.setProgress(24);
        sizeSb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                brushRadius[0] = Math.max(4, progress);
                sizeTv.setText("Brush Size: " + Math.round(brushRadius[0]));
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {}
        });
        bottom.addView(sizeSb);

        final TextView featherTv = new TextView(ctx);
        featherTv.setText("Soft Feather: 6");
        featherTv.setTextColor(0xFFE2E8F0);
        bottom.addView(featherTv);

        SeekBar featherSb = new SeekBar(ctx);
        featherSb.setMax(35);
        featherSb.setProgress(6);
        featherSb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                brushFeather[0] = progress;
                featherTv.setText("Soft Feather: " + progress);
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {}
        });
        bottom.addView(featherSb);
        root.addView(bottom);

        undoBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (!workingStrokes.isEmpty()) {
                    workingStrokes.remove(workingStrokes.size() - 1);
                    eraseCanvas.invalidate();
                }
            }
        });

        clearBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                workingStrokes.clear();
                eraseCanvas.invalidate();
            }
        });

        applyBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dialog.dismiss();
                callback.onApplied(workingStrokes);
            }
        });

        dialog.setContentView(root);
        dialog.show();
    }

    private static int dp(Context ctx, int v) {
        return Math.round(v * ctx.getResources().getDisplayMetrics().density);
    }
}
