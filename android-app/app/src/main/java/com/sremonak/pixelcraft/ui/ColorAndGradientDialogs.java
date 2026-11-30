package com.sremonak.pixelcraft.ui;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.GridLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

import com.sremonak.pixelcraft.model.GradientSpec;

import java.util.Locale;

public class ColorAndGradientDialogs {

    public interface ColorCallback {
        void onColorPicked(int color);
    }

    public interface EyedropperTrigger {
        void onRequestCanvasEyedropper(ColorCallback callback);
    }

    public interface GradientCallback {
        void onGradientPicked(GradientSpec gradient);
    }

    private static final int[] SWATCHES = new int[]{
            0xFFFFFFFF, 0xFFF8FAFC, 0xFF94A3B8, 0xFF334155, 0xFF0F172A, 0xFF000000,
            0xFFEF4444, 0xFFF97316, 0xFFF59E0B, 0xFFFACC15, 0xFF84CC16, 0xFF22C55E,
            0xFF10B981, 0xFF14B8A6, 0xFF06B6D4, 0xFF0EA5E9, 0xFF38BDF8, 0xFF2563EB,
            0xFF4F46E5, 0xFF7C3AED, 0xFFA855F7, 0xFFD946EF, 0xFFEC4899, 0xFFF43F5E
    };

    public static void showColorPicker(final Context ctx, String title, int initialColor,
                                       final EyedropperTrigger eyedropper, final ColorCallback cb) {
        final float[] hsv = new float[3];
        Color.colorToHSV(initialColor, hsv);
        final int[] alphaHolder = new int[]{Color.alpha(initialColor)};

        ScrollView scroll = new ScrollView(ctx);
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(ctx, 16);
        root.setPadding(pad, pad, pad, pad);
        root.setBackgroundColor(0xFF18202F);
        scroll.addView(root);

        // Live preview bar + Hex box
        LinearLayout topRow = new LinearLayout(ctx);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        topRow.setGravity(Gravity.CENTER_VERTICAL);

        final View previewBox = new View(ctx);
        LinearLayout.LayoutParams prevLp = new LinearLayout.LayoutParams(dp(ctx, 64), dp(ctx, 44));
        prevLp.rightMargin = dp(ctx, 12);
        previewBox.setLayoutParams(prevLp);

        final EditText hexInput = new EditText(ctx);
        hexInput.setSingleLine(true);
        hexInput.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        hexInput.setTextColor(0xFFF8FAFC);
        hexInput.setHintTextColor(0xFF64748B);
        hexInput.setText(String.format(Locale.US, "#%08X", initialColor));
        LinearLayout.LayoutParams hexLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        hexInput.setLayoutParams(hexLp);

        topRow.addView(previewBox);
        topRow.addView(hexInput);

        if (eyedropper != null) {
            Button dropBtn = new Button(ctx);
            dropBtn.setText("Eyedrop");
            dropBtn.setTextSize(12f);
            dropBtn.setTextColor(0xFFF8FAFC);
            dropBtn.setBackgroundColor(0xFF0284C7);
            topRow.addView(dropBtn);
            final AlertDialog[] holder = new AlertDialog[1];
            dropBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (holder[0] != null) holder[0].dismiss();
                    eyedropper.onRequestCanvasEyedropper(cb);
                }
            });
            root.setTag(holder);
        }
        root.addView(topRow);

        final Runnable refreshPreview = new Runnable() {
            @Override
            public void run() {
                int c = Color.HSVToColor(alphaHolder[0], hsv);
                GradientDrawable gd = new GradientDrawable();
                gd.setColor(c);
                gd.setCornerRadius(dp(ctx, 8));
                gd.setStroke(dp(ctx, 1), 0xFF64748B);
                previewBox.setBackground(gd);
                hexInput.setText(String.format(Locale.US, "#%08X", c));
            }
        };
        refreshPreview.run();

        // Hue, Saturation, Value, Alpha sliders
        final SeekBar hueBar = addLabeledSeek(ctx, root, "Hue (0-360°)", 360, Math.round(hsv[0]));
        final SeekBar satBar = addLabeledSeek(ctx, root, "Saturation (%)", 100, Math.round(hsv[1] * 100f));
        final SeekBar valBar = addLabeledSeek(ctx, root, "Brightness (%)", 100, Math.round(hsv[2] * 100f));
        final SeekBar alphaBar = addLabeledSeek(ctx, root, "Opacity / Alpha", 255, alphaHolder[0]);

        SeekBar.OnSeekBarChangeListener listener = new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                updateSeekTag(seekBar, progress);
                if (!fromUser) return;
                hsv[0] = hueBar.getProgress();
                hsv[1] = satBar.getProgress() / 100f;
                hsv[2] = valBar.getProgress() / 100f;
                alphaHolder[0] = alphaBar.getProgress();
                refreshPreview.run();
            }

            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {}
        };
        hueBar.setOnSeekBarChangeListener(listener);
        satBar.setOnSeekBarChangeListener(listener);
        valBar.setOnSeekBarChangeListener(listener);
        alphaBar.setOnSeekBarChangeListener(listener);

        // Quick Swatches Grid
        TextView swTitle = new TextView(ctx);
        swTitle.setText("Studio Swatches");
        swTitle.setTextColor(0xFF94A3B8);
        swTitle.setTextSize(12f);
        swTitle.setPadding(0, dp(ctx, 12), 0, dp(ctx, 6));
        root.addView(swTitle);

        GridLayout grid = new GridLayout(ctx);
        grid.setColumnCount(6);
        for (final int sw : SWATCHES) {
            View chip = new View(ctx);
            GridLayout.LayoutParams glp = new GridLayout.LayoutParams();
            glp.width = dp(ctx, 38);
            glp.height = dp(ctx, 32);
            glp.setMargins(dp(ctx, 4), dp(ctx, 4), dp(ctx, 4), dp(ctx, 4));
            chip.setLayoutParams(glp);
            GradientDrawable gd = new GradientDrawable();
            gd.setColor(sw);
            gd.setCornerRadius(dp(ctx, 6));
            gd.setStroke(dp(ctx, 1), 0x55FFFFFF);
            chip.setBackground(gd);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    Color.colorToHSV(sw, hsv);
                    alphaHolder[0] = 255;
                    hueBar.setProgress(Math.round(hsv[0]));
                    satBar.setProgress(Math.round(hsv[1] * 100f));
                    valBar.setProgress(Math.round(hsv[2] * 100f));
                    alphaBar.setProgress(255);
                    refreshPreview.run();
                }
            });
            grid.addView(chip);
        }
        root.addView(grid);

        AlertDialog dialog = new AlertDialog.Builder(ctx)
                .setTitle(title)
                .setView(scroll)
                .setPositiveButton("Apply", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        int out = Color.HSVToColor(alphaHolder[0], hsv);
                        String typed = hexInput.getText().toString().trim();
                        if (!typed.isEmpty()) {
                            try {
                                if (!typed.startsWith("#")) typed = "#" + typed;
                                out = Color.parseColor(typed);
                            } catch (Exception ignored) {
                            }
                        }
                        cb.onColorPicked(out);
                    }
                })
                .setNegativeButton("Cancel", null)
                .create();

        if (root.getTag() instanceof AlertDialog[]) {
            ((AlertDialog[]) root.getTag())[0] = dialog;
        }
        dialog.show();
    }

    public static void showGradientBuilder(final Context ctx, String title, GradientSpec initial,
                                           final EyedropperTrigger eyedropper, final GradientCallback cb) {
        final GradientSpec working = initial != null ? initial.copy() : new GradientSpec();

        ScrollView scroll = new ScrollView(ctx);
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(ctx, 16);
        root.setPadding(pad, pad, pad, pad);
        root.setBackgroundColor(0xFF18202F);
        scroll.addView(root);

        // Live shader preview canvas view
        final View shaderPreview = new View(ctx) {
            private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final RectF r = new RectF();

            @Override
            protected void onDraw(Canvas canvas) {
                r.set(0, 0, getWidth(), getHeight());
                p.setShader(working.buildShader(r));
                canvas.drawRoundRect(r, dp(ctx, 10), dp(ctx, 10), p);
            }
        };
        LinearLayout.LayoutParams pvLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 72));
        pvLp.bottomMargin = dp(ctx, 12);
        shaderPreview.setLayoutParams(pvLp);
        root.addView(shaderPreview);

        // Mode selector row: Linear / Radial / Sweep
        LinearLayout modeRow = new LinearLayout(ctx);
        modeRow.setOrientation(LinearLayout.HORIZONTAL);
        final String[] modeNames = new String[]{"Linear", "Radial", "Sweep"};
        for (int i = 0; i < modeNames.length; i++) {
            final int modeVal = i;
            Button b = new Button(ctx);
            b.setText(modeNames[i]);
            b.setTextColor(0xFFF8FAFC);
            b.setBackgroundColor(0xFF222D42);
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            blp.setMargins(dp(ctx, 3), 0, dp(ctx, 3), dp(ctx, 8));
            b.setLayoutParams(blp);
            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    working.mode = modeVal;
                    shaderPreview.invalidate();
                }
            });
            modeRow.addView(b);
        }
        root.addView(modeRow);

        // Start Color / Swap / End Color buttons
        LinearLayout colorBtns = new LinearLayout(ctx);
        colorBtns.setOrientation(LinearLayout.HORIZONTAL);

        final Button startBtn = new Button(ctx);
        startBtn.setText("Color 1");
        startBtn.setTextColor(0xFFFFFFFF);
        startBtn.setBackgroundColor(working.startColor);
        LinearLayout.LayoutParams c1Lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        c1Lp.rightMargin = dp(ctx, 6);
        startBtn.setLayoutParams(c1Lp);

        Button swapBtn = new Button(ctx);
        swapBtn.setText("⇄");
        swapBtn.setTextColor(0xFFF8FAFC);
        swapBtn.setBackgroundColor(0xFF334155);

        final Button endBtn = new Button(ctx);
        endBtn.setText("Color 2");
        endBtn.setTextColor(0xFFFFFFFF);
        endBtn.setBackgroundColor(working.endColor);
        LinearLayout.LayoutParams c2Lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        c2Lp.leftMargin = dp(ctx, 6);
        endBtn.setLayoutParams(c2Lp);

        startBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showColorPicker(ctx, "Gradient Start Color", working.startColor, eyedropper, new ColorCallback() {
                    @Override
                    public void onColorPicked(int color) {
                        working.startColor = color;
                        startBtn.setBackgroundColor(color);
                        shaderPreview.invalidate();
                    }
                });
            }
        });

        endBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showColorPicker(ctx, "Gradient End Color", working.endColor, eyedropper, new ColorCallback() {
                    @Override
                    public void onColorPicked(int color) {
                        working.endColor = color;
                        endBtn.setBackgroundColor(color);
                        shaderPreview.invalidate();
                    }
                });
            }
        });

        swapBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                int tmp = working.startColor;
                working.startColor = working.endColor;
                working.endColor = tmp;
                startBtn.setBackgroundColor(working.startColor);
                endBtn.setBackgroundColor(working.endColor);
                shaderPreview.invalidate();
            }
        });

        colorBtns.addView(startBtn);
        colorBtns.addView(swapBtn);
        colorBtns.addView(endBtn);
        root.addView(colorBtns);

        // Angle slider
        final SeekBar angleBar = addLabeledSeek(ctx, root, "Angle (0-360°)", 360, Math.round(working.angleDeg));
        angleBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                updateSeekTag(seekBar, progress);
                working.angleDeg = progress;
                shaderPreview.invalidate();
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {}
        });

        // Built-in Gradient Presets Strip
        TextView prTitle = new TextView(ctx);
        prTitle.setText("Gradient Presets");
        prTitle.setTextColor(0xFF94A3B8);
        prTitle.setTextSize(12f);
        prTitle.setPadding(0, dp(ctx, 12), 0, dp(ctx, 6));
        root.addView(prTitle);

        HorizontalScrollView hsvScroll = new HorizontalScrollView(ctx);
        LinearLayout strip = new LinearLayout(ctx);
        strip.setOrientation(LinearLayout.HORIZONTAL);
        for (final GradientSpec gp : GradientSpec.getPresets()) {
            View card = new View(ctx) {
                private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
                private final RectF r = new RectF();
                @Override
                protected void onDraw(Canvas canvas) {
                    r.set(0, 0, getWidth(), getHeight());
                    p.setShader(gp.buildShader(r));
                    canvas.drawRoundRect(r, dp(ctx, 8), dp(ctx, 8), p);
                }
            };
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(dp(ctx, 54), dp(ctx, 42));
            clp.rightMargin = dp(ctx, 8);
            card.setLayoutParams(clp);
            card.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    working.mode = gp.mode;
                    working.startColor = gp.startColor;
                    working.endColor = gp.endColor;
                    working.angleDeg = gp.angleDeg;
                    startBtn.setBackgroundColor(working.startColor);
                    endBtn.setBackgroundColor(working.endColor);
                    angleBar.setProgress(Math.round(working.angleDeg));
                    shaderPreview.invalidate();
                }
            });
            strip.addView(card);
        }
        hsvScroll.addView(strip);
        root.addView(hsvScroll);

        new AlertDialog.Builder(ctx)
                .setTitle(title)
                .setView(scroll)
                .setPositiveButton("Apply Gradient", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        cb.onGradientPicked(working);
                    }
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private static void updateSeekTag(SeekBar sb, int progress) {
        Object tag = sb.getTag();
        if (tag instanceof Object[]) {
            Object[] pair = (Object[]) tag;
            ((TextView) pair[0]).setText(pair[1] + ": " + progress);
        }
    }

    private static SeekBar addLabeledSeek(Context ctx, LinearLayout parent, final String label, int max, int cur) {
        final TextView tv = new TextView(ctx);
        tv.setText(label + ": " + cur);
        tv.setTextColor(0xFFE2E8F0);
        tv.setTextSize(12f);
        tv.setPadding(0, dp(ctx, 8), 0, dp(ctx, 2));
        parent.addView(tv);

        SeekBar sb = new SeekBar(ctx);
        sb.setTag(new Object[]{tv, label});
        sb.setMax(max);
        sb.setProgress(Math.max(0, Math.min(max, cur)));
        parent.addView(sb);
        return sb;
    }

    private static int dp(Context ctx, int val) {
        return Math.round(val * ctx.getResources().getDisplayMetrics().density);
    }
}
