package com.sremonak.pixelcraft.core.designsystem;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.EditText;
import android.widget.GridLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

import java.util.Locale;

/**
 * Liquid Glass Color & Gradient Picker Sheet with HSV Wheel, Hex Input, Studio Swatches, and Canvas Eyedropper.
 */
public final class LiquidColorPickerSheet {

    public interface ColorCallback {
        void onColorPicked(int argbColor);
    }

    public interface EyedropperCallback {
        void onRequestCanvasEyedropper(ColorCallback targetCallback);
    }

    public interface GradientResultCallback {
        void onGradientConfirmed(int mode, int[] colors, float angleDeg);
    }

    private static final int[] STUDIO_SWATCHES = new int[]{
            0xFFF4F1EA, 0xFFFFFFFF, 0xFF92959D, 0xFF3A3D45, 0xFF1B1D22, 0xFF101114,
            0xFFD4AF37, 0xFFE8C864, 0xFFF59E0B, 0xFFEF5350, 0xFFEC4899, 0xFFA855F7,
            0xFF6366F1, 0xFF3B82F6, 0xFF38BDF8, 0xFF06B6D4, 0xFF14B8A6, 0xFF34D399,
            0xFF22C55E, 0xFF84CC16, 0xFFFACC15, 0xFFFB923C, 0xFFF43F5E, 0xFF8B5CF6
    };

    private LiquidColorPickerSheet() {}

    public static void showColorPicker(final Context ctx, String titleText, int initialColor,
                                       final EyedropperCallback eyedropper, final ColorCallback callback) {
        final Dialog dialog = new Dialog(ctx);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }

        final float[] hsv = new float[3];
        Color.colorToHSV(initialColor, hsv);
        final int[] alpha = new int[]{Color.alpha(initialColor)};

        GlassSurfaceLayout glassCard = new GlassSurfaceLayout(ctx, 22f, true);
        int pad = LiquidGlassTheme.dp(ctx, 18f);
        glassCard.setPadding(pad, pad, pad, pad);

        ScrollView scroll = new ScrollView(ctx);
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(root);
        glassCard.addView(scroll);

        TextView title = new TextView(ctx);
        title.setText(titleText);
        title.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        title.setTypeface(LiquidGlassTheme.titleTypeface());
        title.setTextSize(16f);
        root.addView(title);

        // Preview + Hex + Eyedropper row
        LinearLayout topRow = new LinearLayout(ctx);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        topRow.setGravity(Gravity.CENTER_VERTICAL);
        topRow.setPadding(0, LiquidGlassTheme.dp(ctx, 12f), 0, LiquidGlassTheme.dp(ctx, 8f));

        final View swatchPreview = new View(ctx);
        LinearLayout.LayoutParams prevLp = new LinearLayout.LayoutParams(LiquidGlassTheme.dp(ctx, 58f), LiquidGlassTheme.dp(ctx, 42f));
        prevLp.rightMargin = LiquidGlassTheme.dp(ctx, 10f);
        swatchPreview.setLayoutParams(prevLp);

        final EditText hexField = new EditText(ctx);
        hexField.setSingleLine(true);
        hexField.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        hexField.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        hexField.setTextSize(13f);
        hexField.setBackground(LiquidGlassTheme.createGlassPill(ctx, false, 10f));
        hexField.setPadding(LiquidGlassTheme.dp(ctx, 10f), LiquidGlassTheme.dp(ctx, 8f), LiquidGlassTheme.dp(ctx, 10f), LiquidGlassTheme.dp(ctx, 8f));
        topRow.addView(swatchPreview);
        topRow.addView(hexField, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        if (eyedropper != null) {
            Button eyeBtn = new Button(ctx);
            eyeBtn.setText("Eyedrop");
            eyeBtn.setAllCaps(false);
            eyeBtn.setTextSize(12f);
            eyeBtn.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
            eyeBtn.setBackground(LiquidGlassTheme.createGlassPill(ctx, true, 10f));
            LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, LiquidGlassTheme.dp(ctx, 40f));
            elp.leftMargin = LiquidGlassTheme.dp(ctx, 8f);
            eyeBtn.setLayoutParams(elp);
            eyeBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dialog.dismiss();
                    eyedropper.onRequestCanvasEyedropper(callback);
                }
            });
            topRow.addView(eyeBtn);
        }
        root.addView(topRow);

        // Interactive Color Wheel for Hue & Saturation
        final ColorGradingWheelView wheel = new ColorGradingWheelView(ctx);
        wheel.setValues(hsv[0], hsv[1]);
        LinearLayout.LayoutParams wlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, LiquidGlassTheme.dp(ctx, 150f));
        root.addView(wheel, wlp);

        final SeekBar valBar = addSlider(ctx, root, "Value / Brightness", 100, Math.round(hsv[2] * 100f));
        final SeekBar alphaBar = addSlider(ctx, root, "Opacity / Alpha", 255, alpha[0]);

        final Runnable syncUi = new Runnable() {
            @Override
            public void run() {
                int c = Color.HSVToColor(alpha[0], hsv);
                GradientDrawable gd = new GradientDrawable();
                gd.setColor(c);
                gd.setCornerRadius(LiquidGlassTheme.dp(ctx, 10f));
                gd.setStroke(LiquidGlassTheme.dp(ctx, 1f), LiquidGlassTheme.GLASS_BORDER_BRIGHT);
                swatchPreview.setBackground(gd);
                hexField.setText(String.format(Locale.US, "#%08X", c));
            }
        };
        syncUi.run();

        wheel.setOnWheelChangedListener(new ColorGradingWheelView.OnWheelChangedListener() {
            @Override
            public void onWheelChanged(float hueDeg, float saturation01, boolean finished) {
                hsv[0] = hueDeg;
                hsv[1] = saturation01;
                syncUi.run();
            }
        });

        SeekBar.OnSeekBarChangeListener sbListener = new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                updateSliderLabel(seekBar, progress);
                if (!fromUser) return;
                hsv[2] = valBar.getProgress() / 100f;
                alpha[0] = alphaBar.getProgress();
                syncUi.run();
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {}
        };
        valBar.setOnSeekBarChangeListener(sbListener);
        alphaBar.setOnSeekBarChangeListener(sbListener);

        // Studio Swatches
        GridLayout grid = new GridLayout(ctx);
        grid.setColumnCount(6);
        grid.setPadding(0, LiquidGlassTheme.dp(ctx, 10f), 0, LiquidGlassTheme.dp(ctx, 10f));
        for (final int sw : STUDIO_SWATCHES) {
            View chip = new View(ctx);
            GridLayout.LayoutParams glp = new GridLayout.LayoutParams();
            glp.width = LiquidGlassTheme.dp(ctx, 36f);
            glp.height = LiquidGlassTheme.dp(ctx, 28f);
            int m = LiquidGlassTheme.dp(ctx, 4f);
            glp.setMargins(m, m, m, m);
            chip.setLayoutParams(glp);
            GradientDrawable gd = new GradientDrawable();
            gd.setColor(sw);
            gd.setCornerRadius(LiquidGlassTheme.dp(ctx, 6f));
            gd.setStroke(1, 0x44FFFFFF);
            chip.setBackground(gd);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    Color.colorToHSV(sw, hsv);
                    alpha[0] = 255;
                    wheel.setValues(hsv[0], hsv[1]);
                    valBar.setProgress(Math.round(hsv[2] * 100f));
                    alphaBar.setProgress(255);
                    syncUi.run();
                }
            });
            grid.addView(chip);
        }
        root.addView(grid);

        // Action row
        LinearLayout actions = new LinearLayout(ctx);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.END);

        Button cancelBtn = makeSheetButton(ctx, "Cancel", false);
        cancelBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { dialog.dismiss(); }
        });

        Button applyBtn = makeSheetButton(ctx, "Apply Color", true);
        applyBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                int out = Color.HSVToColor(alpha[0], hsv);
                String typed = hexField.getText().toString().trim();
                if (!typed.isEmpty()) {
                    try {
                        if (!typed.startsWith("#")) typed = "#" + typed;
                        out = Color.parseColor(typed);
                    } catch (Exception ignored) {}
                }
                dialog.dismiss();
                callback.onColorPicked(out);
            }
        });
        actions.addView(cancelBtn);
        actions.addView(applyBtn);
        root.addView(actions);

        dialog.setContentView(glassCard);
        dialog.show();
    }

    public static void showGradientBuilder(final Context ctx, String titleText,
                                           int initMode, int[] initColors, float initAngle,
                                           final EyedropperCallback eyedropper,
                                           final GradientResultCallback callback) {
        final Dialog dialog = new Dialog(ctx);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }

        final int[] modeHolder = new int[]{initMode};
        final int[] stops = (initColors != null && initColors.length >= 2)
                ? initColors.clone()
                : new int[]{LiquidGlassTheme.ACCENT_GOLD_BRIGHT, 0xFF9E7E1E};
        final float[] angleHolder = new float[]{initAngle};

        GlassSurfaceLayout glassCard = new GlassSurfaceLayout(ctx, 22f, true);
        int pad = LiquidGlassTheme.dp(ctx, 18f);
        glassCard.setPadding(pad, pad, pad, pad);

        ScrollView scroll = new ScrollView(ctx);
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(root);
        glassCard.addView(scroll);

        TextView title = new TextView(ctx);
        title.setText(titleText);
        title.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        title.setTypeface(LiquidGlassTheme.titleTypeface());
        title.setTextSize(16f);
        root.addView(title);

        final View preview = new View(ctx) {
            private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final RectF r = new RectF();
            @Override
            protected void onDraw(Canvas c) {
                r.set(0, 0, getWidth(), getHeight());
                p.setShader(buildPreviewShader(r, modeHolder[0], stops, angleHolder[0]));
                float rad = LiquidGlassTheme.dp(ctx, 12f);
                c.drawRoundRect(r, rad, rad, p);
            }
        };
        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, LiquidGlassTheme.dp(ctx, 68f));
        plp.topMargin = LiquidGlassTheme.dp(ctx, 10f);
        plp.bottomMargin = LiquidGlassTheme.dp(ctx, 10f);
        root.addView(preview, plp);

        LinearLayout modeRow = new LinearLayout(ctx);
        String[] mNames = new String[]{"Linear", "Radial", "Sweep"};
        for (int i = 0; i < 3; i++) {
            final int mv = i;
            Button mb = makeSheetButton(ctx, mNames[i], false);
            mb.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { modeHolder[0] = mv; preview.invalidate(); }
            });
            modeRow.addView(mb, new LinearLayout.LayoutParams(0, LiquidGlassTheme.dp(ctx, 38f), 1f));
        }
        root.addView(modeRow);

        // Stop buttons (Start, Mid optional, End)
        final LinearLayout stopRow = new LinearLayout(ctx);
        stopRow.setPadding(0, LiquidGlassTheme.dp(ctx, 8f), 0, LiquidGlassTheme.dp(ctx, 4f));
        for (int i = 0; i < stops.length; i++) {
            final int sIdx = i;
            final Button sb = new Button(ctx);
            sb.setText("Stop " + (i + 1));
            sb.setAllCaps(false);
            sb.setTextSize(12f);
            sb.setTextColor(0xFFFFFFFF);
            sb.setBackgroundColor(stops[i]);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(0, LiquidGlassTheme.dp(ctx, 38f), 1f);
            slp.rightMargin = LiquidGlassTheme.dp(ctx, 4f);
            sb.setLayoutParams(slp);
            sb.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showColorPicker(ctx, "Gradient Stop " + (sIdx + 1), stops[sIdx], eyedropper, new ColorCallback() {
                        @Override
                        public void onColorPicked(int argbColor) {
                            stops[sIdx] = argbColor;
                            sb.setBackgroundColor(argbColor);
                            preview.invalidate();
                        }
                    });
                }
            });
            stopRow.addView(sb);
        }
        root.addView(stopRow);

        SeekBar angleSb = addSlider(ctx, root, "Gradient Angle (°)", 360, Math.round(angleHolder[0]));
        angleSb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                updateSliderLabel(seekBar, progress);
                angleHolder[0] = progress;
                preview.invalidate();
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {}
        });

        // Presets strip
        final int[][] presetPairs = new int[][]{
                {0xFFE8C864, 0xFF9E7E1E}, {0xFFF4F1EA, 0xFF636770}, {0xFF38BDF8, 0xFF1E3A8A},
                {0xFFF472B6, 0xFF7C3AED}, {0xFF34D399, 0xFF065F46}, {0xFFFB7185, 0xFF881337},
                {0xFF22D3EE, 0xFFD946EF}, {0xFFFBBF24, 0xFFDC2626}
        };
        HorizontalScrollView hsv = new HorizontalScrollView(ctx);
        LinearLayout pStrip = new LinearLayout(ctx);
        pStrip.setPadding(0, LiquidGlassTheme.dp(ctx, 8f), 0, LiquidGlassTheme.dp(ctx, 8f));
        for (final int[] pair : presetPairs) {
            View chip = new View(ctx);
            GradientDrawable gd = new GradientDrawable(GradientDrawable.Orientation.TL_BR, pair);
            gd.setCornerRadius(LiquidGlassTheme.dp(ctx, 8f));
            gd.setStroke(1, 0x44FFFFFF);
            chip.setBackground(gd);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(LiquidGlassTheme.dp(ctx, 48f), LiquidGlassTheme.dp(ctx, 36f));
            clp.rightMargin = LiquidGlassTheme.dp(ctx, 8f);
            chip.setLayoutParams(clp);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    stops[0] = pair[0];
                    stops[stops.length - 1] = pair[1];
                    preview.invalidate();
                }
            });
            pStrip.addView(chip);
        }
        hsv.addView(pStrip);
        root.addView(hsv);

        LinearLayout actions = new LinearLayout(ctx);
        actions.setGravity(Gravity.END);
        Button cancel = makeSheetButton(ctx, "Cancel", false);
        cancel.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { dialog.dismiss(); } });
        Button apply = makeSheetButton(ctx, "Apply Gradient", true);
        apply.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dialog.dismiss();
                callback.onGradientConfirmed(modeHolder[0], stops, angleHolder[0]);
            }
        });
        actions.addView(cancel);
        actions.addView(apply);
        root.addView(actions);

        dialog.setContentView(glassCard);
        dialog.show();
    }

    private static Shader buildPreviewShader(RectF b, int mode, int[] colors, float angleDeg) {
        float cx = b.centerX();
        float cy = b.centerY();
        if (mode == 1) {
            return new RadialGradient(cx, cy, Math.max(1f, Math.max(b.width(), b.height()) * 0.6f), colors, null, Shader.TileMode.CLAMP);
        }
        if (mode == 2) {
            return new SweepGradient(cx, cy, colors, null);
        }
        double r = Math.toRadians(angleDeg);
        float dx = (float) Math.cos(r) * b.width() * 0.5f;
        float dy = (float) Math.sin(r) * b.height() * 0.5f;
        return new LinearGradient(cx - dx, cy - dy, cx + dx, cy + dy, colors, null, Shader.TileMode.CLAMP);
    }

    private static SeekBar addSlider(Context ctx, LinearLayout parent, String label, int max, int cur) {
        TextView tv = new TextView(ctx);
        tv.setText(label + ": " + cur);
        tv.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        tv.setTextSize(12f);
        tv.setPadding(0, LiquidGlassTheme.dp(ctx, 6f), 0, LiquidGlassTheme.dp(ctx, 2f));
        parent.addView(tv);
        SeekBar sb = new SeekBar(ctx);
        sb.setTag(new Object[]{tv, label});
        sb.setMax(max);
        sb.setProgress(Math.max(0, Math.min(max, cur)));
        parent.addView(sb);
        return sb;
    }

    private static void updateSliderLabel(SeekBar sb, int val) {
        Object tag = sb.getTag();
        if (tag instanceof Object[]) {
            Object[] p = (Object[]) tag;
            ((TextView) p[0]).setText(p[1] + ": " + val);
        }
    }

    private static Button makeSheetButton(Context ctx, String label, boolean gold) {
        Button b = new Button(ctx);
        b.setText(label);
        b.setAllCaps(false);
        b.setTextSize(12.5f);
        b.setTextColor(gold ? LiquidGlassTheme.BG_DEEP_GRAPHITE : LiquidGlassTheme.TEXT_PRIMARY);
        b.setBackground(gold ? LiquidGlassTheme.createGoldButton(ctx, 10f) : LiquidGlassTheme.createGlassPill(ctx, false, 10f));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, LiquidGlassTheme.dp(ctx, 38f));
        lp.leftMargin = LiquidGlassTheme.dp(ctx, 6f);
        b.setLayoutParams(lp);
        LiquidGlassTheme.attachMicroScaleTouch(b);
        return b;
    }
}
