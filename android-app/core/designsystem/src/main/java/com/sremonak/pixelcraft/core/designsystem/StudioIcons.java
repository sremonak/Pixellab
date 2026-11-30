package com.sremonak.pixelcraft.core.designsystem;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/**
 * Crisp scalable vector iconography for the Liquid Glass Studio (zero raster bloat).
 */
public final class StudioIcons {

    public static final int IC_HOME = 1;
    public static final int IC_PROJECTS = 2;
    public static final int IC_TEMPLATES = 3;
    public static final int IC_ASSETS = 4;
    public static final int IC_SETTINGS = 5;
    public static final int IC_ADD = 6;
    public static final int IC_UNDO = 7;
    public static final int IC_REDO = 8;
    public static final int IC_LAYERS = 9;
    public static final int IC_EXPORT = 10;
    public static final int IC_PHOTO_SLIDERS = 11;
    public static final int IC_CURVES = 12;
    public static final int IC_TEXT = 13;
    public static final int IC_SHAPES = 14;
    public static final int IC_BRUSH = 15;
    public static final int IC_RETOUCH = 16;
    public static final int IC_CUBE_3D = 17;
    public static final int IC_CROP = 18;
    public static final int IC_GRID = 19;
    public static final int IC_SPARKLE = 20;

    private StudioIcons() {}

    public static Drawable create(final Context ctx, final int iconId, final int color, final float sizeDp) {
        final int px = LiquidGlassTheme.dp(ctx, sizeDp);
        return new Drawable() {
            private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

            {
                p.setColor(color);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeCap(Paint.Cap.ROUND);
                p.setStrokeJoin(Paint.Join.ROUND);
                p.setStrokeWidth(Math.max(2f, px * 0.085f));
            }

            @Override
            public int getIntrinsicWidth() {
                return px;
            }

            @Override
            public int getIntrinsicHeight() {
                return px;
            }

            @Override
            public void draw(Canvas c) {
                RectF b = new RectF(getBounds());
                if (b.width() <= 0) b.set(0, 0, px, px);
                float l = b.left + b.width() * 0.16f;
                float t = b.top + b.height() * 0.16f;
                float r = b.right - b.width() * 0.16f;
                float bot = b.bottom - b.height() * 0.16f;
                float cx = b.centerX();
                float cy = b.centerY();
                float w = r - l;
                float h = bot - t;

                Path path = new Path();
                switch (iconId) {
                    case IC_HOME:
                        path.moveTo(l, cy);
                        path.lineTo(cx, t);
                        path.lineTo(r, cy);
                        path.moveTo(l + w * 0.15f, cy - h * 0.05f);
                        path.lineTo(l + w * 0.15f, bot);
                        path.lineTo(r - w * 0.15f, bot);
                        path.lineTo(r - w * 0.15f, cy - h * 0.05f);
                        c.drawPath(path, p);
                        break;
                    case IC_PROJECTS:
                        c.drawRoundRect(new RectF(l, t + h * 0.18f, r, bot), w * 0.12f, w * 0.12f, p);
                        path.moveTo(l, t + h * 0.25f);
                        path.lineTo(l, t + h * 0.05f);
                        path.lineTo(cx - w * 0.08f, t + h * 0.05f);
                        path.lineTo(cx + w * 0.06f, t + h * 0.18f);
                        c.drawPath(path, p);
                        break;
                    case IC_TEMPLATES:
                        c.drawRoundRect(new RectF(l, t, cx - w * 0.06f, cy - h * 0.06f), 4f, 4f, p);
                        c.drawRoundRect(new RectF(cx + w * 0.06f, t, r, cy + h * 0.12f), 4f, 4f, p);
                        c.drawRoundRect(new RectF(l, cy + h * 0.06f, cx - w * 0.06f, bot), 4f, 4f, p);
                        c.drawRoundRect(new RectF(cx + w * 0.06f, cy + h * 0.24f, r, bot), 4f, 4f, p);
                        break;
                    case IC_ASSETS:
                        path.moveTo(cx, t);
                        path.lineTo(r, cy);
                        path.lineTo(cx, bot);
                        path.lineTo(l, cy);
                        path.close();
                        c.drawPath(path, p);
                        c.drawCircle(cx, cy, w * 0.14f, p);
                        break;
                    case IC_SETTINGS:
                        c.drawCircle(cx, cy, w * 0.26f, p);
                        for (int i = 0; i < 6; i++) {
                            double a = Math.toRadians(i * 60);
                            c.drawLine(
                                    cx + (float) Math.cos(a) * w * 0.30f,
                                    cy + (float) Math.sin(a) * h * 0.30f,
                                    cx + (float) Math.cos(a) * w * 0.48f,
                                    cy + (float) Math.sin(a) * h * 0.48f,
                                    p
                            );
                        }
                        break;
                    case IC_ADD:
                        c.drawLine(cx, t, cx, bot, p);
                        c.drawLine(l, cy, r, cy, p);
                        break;
                    case IC_UNDO:
                        path.moveTo(l + w * 0.28f, t + h * 0.1f);
                        path.lineTo(l, cy - h * 0.12f);
                        path.lineTo(l + w * 0.28f, cy + h * 0.14f);
                        c.drawPath(path, p);
                        c.drawArc(new RectF(l, cy - h * 0.12f, r, bot), -90f, 180f, false, p);
                        break;
                    case IC_REDO:
                        path.moveTo(r - w * 0.28f, t + h * 0.1f);
                        path.lineTo(r, cy - h * 0.12f);
                        path.lineTo(r - w * 0.28f, cy + h * 0.14f);
                        c.drawPath(path, p);
                        c.drawArc(new RectF(l, cy - h * 0.12f, r, bot), -90f, -180f, false, p);
                        break;
                    case IC_LAYERS:
                        path.moveTo(cx, t);
                        path.lineTo(r, t + h * 0.28f);
                        path.lineTo(cx, cy + h * 0.06f);
                        path.lineTo(l, t + h * 0.28f);
                        path.close();
                        path.moveTo(l, cy + h * 0.12f);
                        path.lineTo(cx, cy + h * 0.38f);
                        path.lineTo(r, cy + h * 0.12f);
                        path.moveTo(l, cy + h * 0.32f);
                        path.lineTo(cx, bot);
                        path.lineTo(r, cy + h * 0.32f);
                        c.drawPath(path, p);
                        break;
                    case IC_EXPORT:
                        c.drawLine(cx, t, cx, cy + h * 0.18f, p);
                        path.moveTo(cx - w * 0.24f, cy - h * 0.04f);
                        path.lineTo(cx, cy + h * 0.20f);
                        path.lineTo(cx + w * 0.24f, cy - h * 0.04f);
                        path.moveTo(l, cy + h * 0.22f);
                        path.lineTo(l, bot);
                        path.lineTo(r, bot);
                        path.lineTo(r, cy + h * 0.22f);
                        c.drawPath(path, p);
                        break;
                    case IC_PHOTO_SLIDERS:
                        c.drawLine(l, t + h * 0.2f, r, t + h * 0.2f, p);
                        c.drawCircle(l + w * 0.32f, t + h * 0.2f, w * 0.10f, p);
                        c.drawLine(l, cy, r, cy, p);
                        c.drawCircle(l + w * 0.68f, cy, w * 0.10f, p);
                        c.drawLine(l, bot - h * 0.2f, r, bot - h * 0.2f, p);
                        c.drawCircle(l + w * 0.42f, bot - h * 0.2f, w * 0.10f, p);
                        break;
                    case IC_CURVES:
                        c.drawRect(l, t, r, bot, p);
                        path.moveTo(l, bot);
                        path.cubicTo(l + w * 0.35f, bot, r - w * 0.35f, t, r, t);
                        c.drawPath(path, p);
                        break;
                    case IC_TEXT:
                        c.drawLine(l + w * 0.1f, t, r - w * 0.1f, t, p);
                        c.drawLine(cx, t, cx, bot, p);
                        c.drawLine(cx - w * 0.18f, bot, cx + w * 0.18f, bot, p);
                        break;
                    case IC_SHAPES:
                        c.drawCircle(l + w * 0.34f, t + h * 0.34f, w * 0.28f, p);
                        c.drawRect(cx - w * 0.06f, cy - h * 0.06f, r, bot, p);
                        break;
                    case IC_BRUSH:
                        c.drawLine(l + w * 0.25f, bot - h * 0.25f, r, t, p);
                        c.drawOval(new RectF(l, bot - h * 0.34f, l + w * 0.36f, bot), p);
                        break;
                    case IC_RETOUCH:
                        c.drawRoundRect(new RectF(l + w * 0.15f, t + h * 0.15f, r - w * 0.15f, bot - h * 0.15f), w * 0.2f, w * 0.2f, p);
                        c.drawPoint(cx, cy, p);
                        break;
                    case IC_CUBE_3D:
                        path.moveTo(cx, t);
                        path.lineTo(r, t + h * 0.25f);
                        path.lineTo(r, bot - h * 0.25f);
                        path.lineTo(cx, bot);
                        path.lineTo(l, bot - h * 0.25f);
                        path.lineTo(l, t + h * 0.25f);
                        path.close();
                        path.moveTo(l, t + h * 0.25f);
                        path.lineTo(cx, cy);
                        path.lineTo(r, t + h * 0.25f);
                        path.moveTo(cx, cy);
                        path.lineTo(cx, bot);
                        c.drawPath(path, p);
                        break;
                    case IC_CROP:
                        path.moveTo(l + w * 0.18f, t);
                        path.lineTo(l + w * 0.18f, bot - h * 0.18f);
                        path.lineTo(r, bot - h * 0.18f);
                        path.moveTo(l, t + h * 0.18f);
                        path.lineTo(r - w * 0.18f, t + h * 0.18f);
                        path.lineTo(r - w * 0.18f, bot);
                        c.drawPath(path, p);
                        break;
                    case IC_GRID:
                        c.drawRect(l, t, r, bot, p);
                        c.drawLine(l + w * 0.33f, t, l + w * 0.33f, bot, p);
                        c.drawLine(l + w * 0.66f, t, l + w * 0.66f, bot, p);
                        c.drawLine(l, t + h * 0.33f, r, t + h * 0.33f, p);
                        c.drawLine(l, t + h * 0.66f, r, t + h * 0.66f, p);
                        break;
                    default:
                        path.moveTo(cx, t);
                        path.lineTo(cx + w * 0.14f, cy - h * 0.14f);
                        path.lineTo(r, cy);
                        path.lineTo(cx + w * 0.14f, cy + h * 0.14f);
                        path.lineTo(cx, bot);
                        path.lineTo(cx - w * 0.14f, cy + h * 0.14f);
                        path.lineTo(l, cy);
                        path.lineTo(cx - w * 0.14f, cy - h * 0.14f);
                        path.close();
                        c.drawPath(path, p);
                        break;
                }
            }

            @Override
            public void setAlpha(int alpha) {
                p.setAlpha(alpha);
            }

            @Override
            public void setColorFilter(ColorFilter colorFilter) {
                p.setColorFilter(colorFilter);
            }

            @Override
            public int getOpacity() {
                return PixelFormat.TRANSLUCENT;
            }
        };
    }
}
