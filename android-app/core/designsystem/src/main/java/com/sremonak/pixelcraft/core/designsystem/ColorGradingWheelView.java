package com.sremonak.pixelcraft.core.designsystem;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.view.MotionEvent;
import android.view.View;

/**
 * Interactive 3-Way Color Grading Wheel (Shadows / Midtones / Highlights Hue + Saturation puck).
 */
public class ColorGradingWheelView extends View {

    public interface OnWheelChangedListener {
        void onWheelChanged(float hueDeg, float saturation01, boolean finished);
    }

    private float hueDeg = 0f;
    private float sat = 0f;
    private OnWheelChangedListener listener;

    private final Paint huePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint satMaskPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint rimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint crossPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint puckPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

    private static final int[] HUE_RING = new int[]{
            0xFFFF0000, 0xFFFFFF00, 0xFF00FF00, 0xFF00FFFF,
            0xFF0000FF, 0xFFFF00FF, 0xFFFF0000
    };

    public ColorGradingWheelView(Context context) {
        super(context);
        rimPaint.setStyle(Paint.Style.STROKE);
        rimPaint.setStrokeWidth(LiquidGlassTheme.dp(context, 1.5f));
        rimPaint.setColor(LiquidGlassTheme.GLASS_BORDER_BRIGHT);

        crossPaint.setColor(0x33FFFFFF);
        crossPaint.setStrokeWidth(LiquidGlassTheme.dp(context, 1f));

        puckPaint.setStyle(Paint.Style.STROKE);
        puckPaint.setStrokeWidth(LiquidGlassTheme.dp(context, 2.2f));
        puckPaint.setColor(LiquidGlassTheme.TEXT_PRIMARY);
    }

    public void setValues(float hueDeg, float sat01) {
        this.hueDeg = ((hueDeg % 360f) + 360f) % 360f;
        this.sat = Math.max(0f, Math.min(1f, sat01));
        invalidate();
    }

    public void setOnWheelChangedListener(OnWheelChangedListener l) {
        this.listener = l;
    }

    @Override
    protected void onDraw(Canvas canvas) {
        float cx = getWidth() * 0.5f;
        float cy = getHeight() * 0.5f;
        float radius = Math.min(cx, cy) - LiquidGlassTheme.dp(getContext(), 8f);
        if (radius <= 6f) return;

        huePaint.setShader(new SweepGradient(cx, cy, HUE_RING, null));
        huePaint.setAlpha(190);
        canvas.drawCircle(cx, cy, radius, huePaint);

        satMaskPaint.setShader(new RadialGradient(cx, cy, radius,
                0xFF22242A, 0x0022242A, Shader.TileMode.CLAMP));
        canvas.drawCircle(cx, cy, radius, satMaskPaint);

        canvas.drawLine(cx - radius, cy, cx + radius, cy, crossPaint);
        canvas.drawLine(cx, cy - radius, cx, cy + radius, crossPaint);
        canvas.drawCircle(cx, cy, radius, rimPaint);

        double rad = Math.toRadians(hueDeg);
        float px = cx + (float) Math.cos(rad) * (sat * radius);
        float py = cy + (float) Math.sin(rad) * (sat * radius);

        Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        fill.setColor(Color.HSVToColor(new float[]{hueDeg, sat, 1f}));
        float pr = LiquidGlassTheme.dp(getContext(), 6.5f);
        canvas.drawCircle(px, py, pr, fill);
        canvas.drawCircle(px, py, pr, puckPaint);
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        getParent().requestDisallowInterceptTouchEvent(true);
        float cx = getWidth() * 0.5f;
        float cy = getHeight() * 0.5f;
        float radius = Math.max(10f, Math.min(cx, cy) - LiquidGlassTheme.dp(getContext(), 8f));

        float dx = event.getX() - cx;
        float dy = event.getY() - cy;
        float dist = (float) Math.hypot(dx, dy);
        sat = Math.max(0f, Math.min(1f, dist / radius));
        float deg = (float) Math.toDegrees(Math.atan2(dy, dx));
        if (deg < 0f) deg += 360f;
        hueDeg = deg;

        int a = event.getActionMasked();
        boolean done = (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL);
        if (listener != null) {
            listener.onWheelChanged(hueDeg, sat, done);
        }
        invalidate();
        return true;
    }
}
