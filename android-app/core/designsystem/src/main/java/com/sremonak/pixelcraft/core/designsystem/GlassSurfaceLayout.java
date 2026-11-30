package com.sremonak.pixelcraft.core.designsystem;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Build;
import android.view.View;
import android.widget.FrameLayout;

import com.sremonak.pixelcraft.core.common.FastBlur;

/**
 * Frosted Liquid Glass Surface container with:
 * - Adaptive cached downsampled backdrop blur on Android 7-11 (API 24-30)
 * - Frosted graphite/charcoal translucent tint (or opaque surface in High-Contrast Accessible mode)
 * - Diagonal specular glass reflection & dual-tone translucent white/gold rim highlight
 */
public class GlassSurfaceLayout extends FrameLayout {

    private float cornerRadiusPx;
    private boolean goldRimAccent = false;
    private View backdropSourceView;
    private Bitmap cachedBackdropBlur;
    private long lastBlurTimestamp = 0L;

    private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint sheenPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint borderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint blurBitmapPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final RectF bounds = new RectF();
    private final Path clipPath = new Path();

    public GlassSurfaceLayout(Context context) {
        this(context, 18f, false);
    }

    public GlassSurfaceLayout(Context context, float cornerRadiusDp, boolean goldRimAccent) {
        super(context);
        setWillNotDraw(false);
        this.cornerRadiusPx = LiquidGlassTheme.dp(context, cornerRadiusDp);
        this.goldRimAccent = goldRimAccent;
        this.borderPaint.setStyle(Paint.Style.STROKE);
        this.borderPaint.setStrokeWidth(Math.max(1.2f, LiquidGlassTheme.dp(context, 1f)));
        if (Build.VERSION.SDK_INT >= 21) {
            setElevation(LiquidGlassTheme.dp(context, 10f));
        }
    }

    public void setBackdropSourceView(View source) {
        this.backdropSourceView = source;
        invalidate();
    }

    public void setGoldRimAccent(boolean goldRimAccent) {
        this.goldRimAccent = goldRimAccent;
        invalidate();
    }

    public void invalidateBackdropBlur() {
        lastBlurTimestamp = 0L;
        invalidate();
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (cachedBackdropBlur != null && !cachedBackdropBlur.isRecycled()) {
            cachedBackdropBlur.recycle();
            cachedBackdropBlur = null;
        }
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 2 || h <= 2) {
            super.onDraw(canvas);
            return;
        }

        float inset = borderPaint.getStrokeWidth() * 0.5f;
        bounds.set(inset, inset, w - inset, h - inset);

        clipPath.reset();
        clipPath.addRoundRect(bounds, cornerRadiusPx, cornerRadiusPx, Path.Direction.CW);

        Context ctx = getContext();
        boolean highContrast = LiquidGlassTheme.isHighContrastSolid(ctx);
        boolean blurAllowed = LiquidGlassTheme.isBlurEnabled(ctx);

        canvas.save();
        canvas.clipPath(clipPath);

        // API 24-30 fallback: downsampled cached FastBlur of backdrop region
        if (!highContrast && blurAllowed && backdropSourceView != null && backdropSourceView.getWidth() > 0) {
            updateCachedFallbackBlurIfNeeded(w, h);
            if (cachedBackdropBlur != null && !cachedBackdropBlur.isRecycled()) {
                canvas.drawBitmap(cachedBackdropBlur, null, bounds, blurBitmapPaint);
            }
        }

        // Base charcoal glass tint
        fillPaint.setColor(highContrast ? LiquidGlassTheme.SURFACE_SOLID_ACCESS : LiquidGlassTheme.SURFACE_GLASS_TINT);
        canvas.drawRect(bounds, fillPaint);

        // Soft top specular glass sheen
        if (!highContrast) {
            sheenPaint.setShader(new LinearGradient(
                    0f, 0f, w * 0.35f, h,
                    new int[]{LiquidGlassTheme.GLASS_SHEEN_TOP, 0x05FFFFFF, 0x0A000000},
                    new float[]{0f, 0.45f, 1f},
                    Shader.TileMode.CLAMP
            ));
            canvas.drawRect(bounds, sheenPaint);
        }
        canvas.restore();

        // Specular directional glass border
        int topEdge = goldRimAccent ? LiquidGlassTheme.ACCENT_GOLD : LiquidGlassTheme.GLASS_BORDER_BRIGHT;
        int bottomEdge = goldRimAccent ? 0x44D4AF37 : LiquidGlassTheme.GLASS_BORDER_SUBTLE;
        borderPaint.setShader(new LinearGradient(
                0f, 0f, w, h,
                topEdge, bottomEdge,
                Shader.TileMode.CLAMP
        ));
        canvas.drawRoundRect(bounds, cornerRadiusPx, cornerRadiusPx, borderPaint);

        super.onDraw(canvas);
    }

    private void updateCachedFallbackBlurIfNeeded(int w, int h) {
        long now = System.currentTimeMillis();
        if (cachedBackdropBlur != null && !cachedBackdropBlur.isRecycled() && (now - lastBlurTimestamp) < 280L) {
            return;
        }
        lastBlurTimestamp = now;
        try {
            int sampleW = Math.max(16, w / 8);
            int sampleH = Math.max(16, h / 8);
            Bitmap mini = Bitmap.createBitmap(sampleW, sampleH, Bitmap.Config.ARGB_8888);
            Canvas mc = new Canvas(mini);

            int[] srcLoc = new int[2];
            int[] selfLoc = new int[2];
            backdropSourceView.getLocationOnScreen(srcLoc);
            getLocationOnScreen(selfLoc);
            float dx = selfLoc[0] - srcLoc[0];
            float dy = selfLoc[1] - srcLoc[1];

            mc.scale(1f / 8f, 1f / 8f);
            mc.translate(-dx, -dy);
            backdropSourceView.draw(mc);

            Bitmap blurred = FastBlur.blurBitmap(mini, 6, 1.0f);
            mini.recycle();
            if (cachedBackdropBlur != null && !cachedBackdropBlur.isRecycled()) {
                cachedBackdropBlur.recycle();
            }
            cachedBackdropBlur = blurred;
        } catch (Throwable ignored) {
        }
    }
}
