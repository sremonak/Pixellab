package com.sremonak.pixelcraft.core.rendering;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Build;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextDirectionHeuristic;
import android.text.TextDirectionHeuristics;
import android.text.TextPaint;

import com.sremonak.pixelcraft.core.document.TextLayer;

import java.util.ArrayList;
import java.util.List;

/**
 * HarfBuzz-backed Multilingual & Bengali Complex-Script Typography Renderer.
 * - Uses StaticLayout.Builder (API 23+, guaranteed on API 24+) with extra ascender/descender safety pad
 *   so Bangla যুক্তাক্ষর (conjuncts), ি/ী/ে/ৈ/ো/ৌ vowel matras, রেফ, ফলা, and চন্দ্রবিন্দু NEVER clip or break!
 * - Grapheme-safe Vertical Text via BreakIterator.getCharacterInstance()
 * - Circular Arc Path Text + 2D BitmapMesh Warps (Wave, Arch, Bulge, Flag)
 * - Procedural Typography Materials (Brushed Metal, 24K Gold, Mirror Chrome, Liquid Glass, Neon Tube)
 */
public final class TypographyRenderer {

    private TypographyRenderer() {}

    public static Bitmap renderTextLayer(Context context, TextLayer layer, BitmapCachePool pool, float scaleFactor) {
        String raw = layer.getDisplayString();
        if (raw.isEmpty()) raw = " ";

        // Grapheme-safe Vertical Stacking (preserves Bangla base + vowel matra clusters!)
        if (layer.verticalText) {
            raw = toGraphemeVerticalString(raw);
        }

        Typeface tf = FontVault.resolve(context, layer.fontKey, layer.bold, layer.italic);
        float pxSize = Math.max(10f, layer.textSize * scaleFactor);

        TextPaint paint = new TextPaint(Paint.ANTI_ALIAS_FLAG | Paint.SUBPIXEL_TEXT_FLAG);
        paint.setTypeface(tf);
        paint.setTextSize(pxSize);
        paint.setUnderlineText(layer.underline);
        if (Build.VERSION.SDK_INT >= 21) {
            paint.setLetterSpacing(layer.letterSpacing);
        }

        Bitmap flat;
        if (layer.curveAngle != 0 || layer.warpMode == TextLayer.WARP_ARC) {
            int effAngle = (layer.curveAngle != 0) ? layer.curveAngle : Math.round(layer.warpIntensity * 2.4f);
            if (effAngle == 0) effAngle = 120;
            flat = renderCurvedArcText(context, layer, pool, raw.replace('\n', ' '), paint, effAngle, scaleFactor);
        } else {
            flat = renderHarfBuzzStaticLayoutText(context, layer, pool, raw, paint, scaleFactor);
        }

        // Apply 2D Mesh Warp if Wave / Arch / Bulge / Flag is selected
        if (layer.warpMode >= TextLayer.WARP_WAVE && layer.warpIntensity != 0) {
            Bitmap warped = applyMeshWarp(flat, layer.warpMode, layer.warpIntensity / 100f);
            if (warped != flat) flat.recycle();
            flat = warped;
        }

        // Apply Mirror Floor Reflection if enabled
        if (layer.reflectionEnabled) {
            Bitmap reflected = appendMirrorReflection(flat, layer.reflectionGap * scaleFactor, layer.reflectionAlpha);
            if (reflected != flat) flat.recycle();
            flat = reflected;
        }

        return flat;
    }

    private static Bitmap renderHarfBuzzStaticLayoutText(Context context, TextLayer layer, BitmapCachePool pool,
                                                         String text, TextPaint basePaint, float scaleFactor) {
        Layout.Alignment align = Layout.Alignment.ALIGN_CENTER;
        if (layer.alignment == TextLayer.ALIGN_LEFT) align = Layout.Alignment.ALIGN_NORMAL;
        else if (layer.alignment == TextLayer.ALIGN_RIGHT) align = Layout.Alignment.ALIGN_OPPOSITE;

        // Compute natural widest paragraph line or explicit maxWrapWidth
        int layoutWidth;
        if (layer.maxWrapWidth > 40) {
            layoutWidth = Math.max(48, Math.round(layer.maxWrapWidth * scaleFactor));
        } else {
            String[] paras = text.split("\n", -1);
            float maxLineW = 32f;
            for (String p : paras) {
                float lw = StaticLayout.getDesiredWidth(p, basePaint);
                if (lw > maxLineW) maxLineW = lw;
            }
            layoutWidth = Math.max(48, (int) Math.ceil(maxLineW + basePaint.getTextSize() * 0.25f));
        }

        TextDirectionHeuristic dir = layer.rtlForce
                ? TextDirectionHeuristics.RTL
                : TextDirectionHeuristics.FIRSTSTRONG_LTR;

        StaticLayout layout = StaticLayout.Builder.obtain(text, 0, text.length(), basePaint, layoutWidth)
                .setAlignment(align)
                .setTextDirection(dir)
                .setLineSpacing(layer.lineSpacingExtra * scaleFactor, 1.0f)
                .setIncludePad(true)
                .build();

        // Generous safety margin so Bengali upper ই/ঈ/রেফ/চন্দ্রবিন্দু & lower উ/ঊ/ৃ/্র matras NEVER clip!
        float strokeAllowance = layer.strokeEnabled ? layer.strokeWidth * scaleFactor : 0f;
        float scriptSafetyV = Math.max(12f, basePaint.getTextSize() * 0.24f);
        float boxH = layer.boxEnabled ? layer.boxPadH * scaleFactor : 0f;
        float boxV = layer.boxEnabled ? layer.boxPadV * scaleFactor : 0f;

        float padL = layer.padLeft * scaleFactor + strokeAllowance + boxH + 10f;
        float padR = layer.padRight * scaleFactor + strokeAllowance + boxH + 10f;
        float padT = layer.padTop * scaleFactor + strokeAllowance + boxV + scriptSafetyV;
        float padB = layer.padBottom * scaleFactor + strokeAllowance + boxV + scriptSafetyV;

        int bmW = Math.max(32, Math.round(layoutWidth + padL + padR));
        int bmH = Math.max(32, Math.round(layout.getHeight() + padT + padB));

        Bitmap bm = Bitmap.createBitmap(bmW, bmH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bm);
        RectF fullBounds = new RectF(0, 0, bmW, bmH);

        // 1. Optional Background Pill / Box
        if (layer.boxEnabled) {
            RectF boxRect = new RectF(
                    strokeAllowance + 4f,
                    strokeAllowance + 4f,
                    bmW - strokeAllowance - 4f,
                    bmH - strokeAllowance - 4f
            );
            Paint bp = new Paint(Paint.ANTI_ALIAS_FLAG);
            if (layer.boxFillType == TextLayer.FILL_GRADIENT) {
                bp.setShader(layer.boxGradient.buildShader(boxRect));
            } else {
                bp.setColor(layer.boxColor);
            }
            float rad = layer.boxCornerRadius * scaleFactor;
            c.drawRoundRect(boxRect, rad, rad, bp);
        }

        // 2. Optional Outline Stroke Pass (drawn behind fill so interior glyph shapes stay razor sharp!)
        if (layer.strokeEnabled && layer.strokeWidth > 0.2f) {
            TextPaint strokePaint = new TextPaint(basePaint);
            strokePaint.setStyle(Paint.Style.STROKE);
            strokePaint.setStrokeJoin(Paint.Join.ROUND);
            strokePaint.setStrokeCap(Paint.Cap.ROUND);
            strokePaint.setStrokeWidth(layer.strokeWidth * scaleFactor * 1.6f);
            if (layer.strokeFillType == TextLayer.FILL_GRADIENT) {
                strokePaint.setShader(layer.strokeGradient.buildShader(fullBounds));
            } else {
                strokePaint.setColor(layer.strokeColor);
            }
            StaticLayout strokeLayout = StaticLayout.Builder.obtain(text, 0, text.length(), strokePaint, layoutWidth)
                    .setAlignment(align)
                    .setTextDirection(dir)
                    .setLineSpacing(layer.lineSpacingExtra * scaleFactor, 1.0f)
                    .setIncludePad(true)
                    .build();
            c.save();
            c.translate(padL, padT);
            strokeLayout.draw(c);
            c.restore();
        }

        // 3. Main Fill & Procedural Typography Material Pass
        TextPaint fillPaint = new TextPaint(basePaint);
        fillPaint.setStyle(Paint.Style.FILL);
        configureTextFillAndMaterial(context, layer, pool, fillPaint, fullBounds);

        StaticLayout fillLayout = StaticLayout.Builder.obtain(text, 0, text.length(), fillPaint, layoutWidth)
                .setAlignment(align)
                .setTextDirection(dir)
                .setLineSpacing(layer.lineSpacingExtra * scaleFactor, 1.0f)
                .setIncludePad(true)
                .build();

        c.save();
        c.translate(padL, padT);
        fillLayout.draw(c);
        c.restore();

        // 4. Specular Material Rim Highlight for Liquid Glass / Chrome / Gold / Neon
        if (layer.textMaterial == TextLayer.MAT_LIQUID_GLASS
                || layer.textMaterial == TextLayer.MAT_CHROME
                || layer.textMaterial == TextLayer.MAT_WARM_GOLD) {
            TextPaint rimPaint = new TextPaint(basePaint);
            rimPaint.setStyle(Paint.Style.STROKE);
            rimPaint.setStrokeWidth(Math.max(1.2f, 1.8f * scaleFactor));
            int rimTop = (layer.textMaterial == TextLayer.MAT_WARM_GOLD) ? 0xCCFFF8DC : 0xCCFFFFFF;
            rimPaint.setShader(new LinearGradient(0, padT, 0, bmH - padB,
                    rimTop, 0x18FFFFFF, Shader.TileMode.CLAMP));
            StaticLayout rimLayout = StaticLayout.Builder.obtain(text, 0, text.length(), rimPaint, layoutWidth)
                    .setAlignment(align)
                    .setTextDirection(dir)
                    .setLineSpacing(layer.lineSpacingExtra * scaleFactor, 1.0f)
                    .setIncludePad(true)
                    .build();
            c.save();
            c.translate(padL, padT);
            rimLayout.draw(c);
            c.restore();
        }

        return bm;
    }

    private static Bitmap renderCurvedArcText(Context context, TextLayer layer, BitmapCachePool pool,
                                              String singleLine, TextPaint basePaint, int angleDeg, float scaleFactor) {
        float textAdvance = Math.max(40f, basePaint.measureText(singleLine));
        double sweepRad = Math.toRadians(Math.max(12, Math.min(345, Math.abs(angleDeg))));
        float radius = (float) (textAdvance / sweepRad);
        float pxSize = basePaint.getTextSize();
        float margin = pxSize * 1.45f + (layer.strokeEnabled ? layer.strokeWidth * scaleFactor * 2f : 0f);

        int dim = Math.max(96, Math.min(3600, Math.round((radius + margin) * 2f)));
        Bitmap bm = Bitmap.createBitmap(dim, dim, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bm);
        float cx = dim * 0.5f;
        float cy = dim * 0.5f;

        RectF oval = new RectF(cx - radius, cy - radius, cx + radius, cy + radius);
        Path arc = new Path();
        float sweepDeg = Math.abs(angleDeg);
        if (angleDeg > 0) {
            arc.addArc(oval, -90f - sweepDeg * 0.5f, sweepDeg);
        } else {
            arc.addArc(oval, 90f + sweepDeg * 0.5f, -sweepDeg);
        }

        RectF fullBounds = new RectF(0, 0, dim, dim);
        basePaint.setTextAlign(Paint.Align.CENTER);

        if (layer.strokeEnabled && layer.strokeWidth > 0.2f) {
            TextPaint sp = new TextPaint(basePaint);
            sp.setStyle(Paint.Style.STROKE);
            sp.setStrokeJoin(Paint.Join.ROUND);
            sp.setStrokeWidth(layer.strokeWidth * scaleFactor * 1.6f);
            sp.setColor(layer.strokeColor);
            c.drawTextOnPath(singleLine, arc, 0f, 0f, sp);
        }

        TextPaint fp = new TextPaint(basePaint);
        fp.setStyle(Paint.Style.FILL);
        configureTextFillAndMaterial(context, layer, pool, fp, fullBounds);
        c.drawTextOnPath(singleLine, arc, 0f, 0f, fp);

        return bm;
    }

    private static void configureTextFillAndMaterial(Context context, TextLayer layer, BitmapCachePool pool,
                                                     TextPaint paint, RectF bounds) {
        switch (layer.textMaterial) {
            case TextLayer.MAT_METALLIC:
                paint.setShader(new LinearGradient(bounds.left, bounds.top, bounds.left, bounds.bottom,
                        new int[]{0xFFF8FAFC, 0xFF94A3B8, 0xFFE2E8F0, 0xFF475569, 0xFFCBD5E1},
                        new float[]{0f, 0.35f, 0.5f, 0.72f, 1f}, Shader.TileMode.CLAMP));
                return;
            case TextLayer.MAT_WARM_GOLD:
                paint.setShader(new LinearGradient(bounds.left, bounds.top, bounds.left, bounds.bottom,
                        new int[]{0xFFFFF7CC, 0xFFE8C864, 0xFFD4AF37, 0xFF8A6814, 0xFFF2D675},
                        new float[]{0f, 0.28f, 0.52f, 0.78f, 1f}, Shader.TileMode.CLAMP));
                return;
            case TextLayer.MAT_CHROME:
                paint.setShader(new LinearGradient(bounds.left, bounds.top, bounds.left, bounds.bottom,
                        new int[]{0xFF38BDF8, 0xFFFFFFFF, 0xFF1E293B, 0xFF94A3B8, 0xFFF8FAFC},
                        new float[]{0f, 0.46f, 0.50f, 0.75f, 1f}, Shader.TileMode.CLAMP));
                return;
            case TextLayer.MAT_LIQUID_GLASS:
                paint.setShader(new LinearGradient(bounds.left, bounds.top, bounds.right * 0.4f, bounds.bottom,
                        new int[]{0xCCFFFFFF, 0x55E2E8F0, 0x88CBD5E1},
                        new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP));
                return;
            case TextLayer.MAT_NEON_TUBE:
                paint.setShader(new LinearGradient(bounds.left, bounds.top, bounds.left, bounds.bottom,
                        new int[]{0xFFFFFFFF, 0xFFFBCFE8, 0xFFF472B6},
                        new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP));
                return;
            default:
                break;
        }

        if (layer.fillType == TextLayer.FILL_GRADIENT) {
            paint.setShader(layer.fillGradient.buildShader(bounds));
        } else if (layer.fillType == TextLayer.FILL_TEXTURE && layer.texturePath != null && !layer.texturePath.isEmpty() && pool != null) {
            Bitmap tex = pool.decodeSampledFile(layer.texturePath, 1024, true);
            if (tex != null) {
                BitmapShader shader = new BitmapShader(tex, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
                Matrix m = new Matrix();
                float s = Math.max(0.15f, layer.textureScale / 100f);
                m.setScale(s, s);
                shader.setLocalMatrix(m);
                paint.setShader(shader);
                return;
            }
            paint.setColor(layer.textColor);
        } else {
            paint.setColor(layer.textColor);
        }
    }

    /**
     * 2D Mesh Warp (16x8 grid) supporting Sine Wave, Rising Arch, Lens Bulge, and Banner Flag.
     */
    private static Bitmap applyMeshWarp(Bitmap src, int warpMode, float intensity) {
        int sw = src.getWidth();
        int sh = src.getHeight();
        int padY = Math.round(Math.max(24f, sh * Math.abs(intensity) * 0.55f));
        int padX = Math.round(Math.max(16f, sw * Math.abs(intensity) * 0.18f));

        int outW = sw + padX * 2;
        int outH = sh + padY * 2;
        Bitmap out = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);

        int cols = 16;
        int rows = 8;
        float[] verts = new float[(cols + 1) * (rows + 1) * 2];
        int idx = 0;

        for (int r = 0; r <= rows; r++) {
            float v = r / (float) rows; // [0..1]
            for (int col = 0; col <= cols; col++) {
                float u = col / (float) cols; // [0..1]
                float x = padX + u * sw;
                float y = padY + v * sh;

                switch (warpMode) {
                    case TextLayer.WARP_WAVE:
                        y += (float) Math.sin(u * Math.PI * 2.0) * (sh * 0.32f * intensity);
                        break;
                    case TextLayer.WARP_ARCH: {
                        float arch = (float) Math.sin(u * Math.PI);
                        y -= arch * (sh * 0.45f * intensity);
                        break;
                    }
                    case TextLayer.WARP_BULGE: {
                        float dx = u - 0.5f;
                        float dy = v - 0.5f;
                        float radial = Math.max(0f, 1f - 2f * (float) Math.hypot(dx, dy));
                        x += dx * sw * 0.30f * intensity * radial;
                        y += dy * sh * 0.55f * intensity * radial;
                        break;
                    }
                    case TextLayer.WARP_FLAG: {
                        y += (float) Math.sin(u * Math.PI * 2.5 - 0.6) * (sh * 0.28f * intensity) * (0.3f + 0.7f * u);
                        break;
                    }
                }
                verts[idx++] = x;
                verts[idx++] = y;
            }
        }
        Paint mp = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        c.drawBitmapMesh(src, cols, rows, verts, 0, null, 0, mp);
        return out;
    }

    private static Bitmap appendMirrorReflection(Bitmap src, float gapPx, int alpha255) {
        int w = src.getWidth();
        int h = src.getHeight();
        int refH = Math.max(16, Math.round(h * 0.62f));
        int gap = Math.max(0, Math.round(gapPx));
        Bitmap out = Bitmap.createBitmap(w, h + gap + refH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);
        c.drawBitmap(src, 0, 0, null);

        Bitmap flipped = Bitmap.createBitmap(w, refH, Bitmap.Config.ARGB_8888);
        Canvas fc = new Canvas(flipped);
        Matrix m = new Matrix();
        m.preScale(1f, -1f);
        m.postTranslate(0f, h);
        fc.drawBitmap(src, m, null);

        Paint fade = new Paint();
        fade.setShader(new LinearGradient(0, 0, 0, refH,
                (Math.min(255, alpha255) << 24) | 0x00FFFFFF,
                0x00FFFFFF,
                Shader.TileMode.CLAMP));
        fade.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        fc.drawRect(0, 0, w, refH, fade);

        c.drawBitmap(flipped, 0, h + gap, null);
        flipped.recycle();
        return out;
    }

    /**
     * Deterministic Unicode Extended Grapheme + Indic Akshara cluster segmenter (API 24–35+ & JVM consistent).
     * Keeps Bengali/Indic base consonants, dependent vowel matras (Mc/Mn), anusvara/chandrabindu,
     * Juktakkhor conjuncts (Virama/Hasanta + consonant), and ZWJ sequences intact as single visual aksharas.
     */
    public static String toGraphemeVerticalString(String input) {
        if (input == null || input.isEmpty()) return "";
        List<StringBuilder> clusters = new ArrayList<>();
        boolean glueNext = false;
        int i = 0;
        final int len = input.length();
        while (i < len) {
            int cp = input.codePointAt(i);
            i += Character.charCount(cp);
            if (cp == '\r' || cp == '\n') {
                glueNext = false;
                continue;
            }
            int type = Character.getType(cp);
            boolean isCombiningOrModifier =
                    type == Character.NON_SPACING_MARK
                    || type == Character.COMBINING_SPACING_MARK
                    || type == Character.ENCLOSING_MARK
                    || type == Character.FORMAT
                    || (cp >= 0xFE00 && cp <= 0xFE0F)
                    || (cp >= 0x1F3FB && cp <= 0x1F3FF);

            if (!clusters.isEmpty() && (isCombiningOrModifier || glueNext)) {
                clusters.get(clusters.size() - 1).appendCodePoint(cp);
            } else {
                StringBuilder sb = new StringBuilder();
                sb.appendCodePoint(cp);
                clusters.add(sb);
            }
            glueNext = isIndicViramaOrZwj(cp);
        }

        StringBuilder out = new StringBuilder();
        for (int idx = 0; idx < clusters.size(); idx++) {
            if (idx > 0) out.append('\n');
            out.append(clusters.get(idx));
        }
        return out.toString();
    }

    private static boolean isIndicViramaOrZwj(int cp) {
        // ZWJ + Bengali (09CD), Devanagari (094D), Gurmukhi (0A4D), Gujarati (0ACD),
        // Odia (0B4D), Tamil (0BCD), Telugu (0C4D), Kannada (0CCD), Malayalam (0D4D)
        return cp == 0x200D
                || cp == 0x09CD || cp == 0x094D || cp == 0x0A4D || cp == 0x0ACD
                || cp == 0x0B4D || cp == 0x0BCD || cp == 0x0C4D || cp == 0x0CCD || cp == 0x0D4D;
    }
}
