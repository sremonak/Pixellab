package com.sremonak.pixelcraft.core.designsystem;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;

import com.sremonak.pixelcraft.core.common.SplineCurve;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/**
 * Interactive RGB & Master Spline Tone Curve Graph View.
 * Tap to insert control point, drag to shape monotone spline, drag outside vertical bounds to remove interior point.
 */
public class InteractiveCurveView extends View {

    public interface OnCurveChangedListener {
        void onCurveChanged(List<float[]> updatedPoints, boolean gestureFinished);
    }

    private List<float[]> points = new ArrayList<>();
    private int strokeColor = LiquidGlassTheme.TEXT_PRIMARY;
    private OnCurveChangedListener listener;
    private int activeIdx = -1;

    private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint gridPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint diagPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint curvePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint dotFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint dotStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF plot = new RectF();
    private final Path curvePath = new Path();

    public InteractiveCurveView(Context context) {
        super(context);
        points.add(new float[]{0f, 0f});
        points.add(new float[]{1f, 1f});

        bgPaint.setColor(0xFF14161B);
        gridPaint.setColor(0x24FFFFFF);
        gridPaint.setStrokeWidth(LiquidGlassTheme.dp(context, 1f));

        diagPaint.setColor(0x33FFFFFF);
        diagPaint.setStrokeWidth(LiquidGlassTheme.dp(context, 1f));

        curvePaint.setStyle(Paint.Style.STROKE);
        curvePaint.setStrokeCap(Paint.Cap.ROUND);
        curvePaint.setStrokeWidth(LiquidGlassTheme.dp(context, 2.4f));

        dotFill.setStyle(Paint.Style.FILL);
        dotFill.setColor(LiquidGlassTheme.BG_DEEP_GRAPHITE);

        dotStroke.setStyle(Paint.Style.STROKE);
        dotStroke.setStrokeWidth(LiquidGlassTheme.dp(context, 2f));
    }

    public void setChannel(List<float[]> channelPoints, int color) {
        this.points = new ArrayList<>();
        if (channelPoints != null && !channelPoints.isEmpty()) {
            for (float[] p : channelPoints) {
                this.points.add(new float[]{p[0], p[1]});
            }
        } else {
            this.points.add(new float[]{0f, 0f});
            this.points.add(new float[]{1f, 1f});
        }
        this.strokeColor = color;
        invalidate();
    }

    public void setOnCurveChangedListener(OnCurveChangedListener l) {
        this.listener = l;
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        float pad = LiquidGlassTheme.dp(getContext(), 12f);
        plot.set(pad, pad, w - pad, h - pad);
        if (plot.width() <= 4 || plot.height() <= 4) return;

        float r = LiquidGlassTheme.dp(getContext(), 10f);
        canvas.drawRoundRect(plot, r, r, bgPaint);

        for (int i = 1; i <= 3; i++) {
            float gx = plot.left + (plot.width() * i) / 4f;
            float gy = plot.top + (plot.height() * i) / 4f;
            canvas.drawLine(gx, plot.top, gx, plot.bottom, gridPaint);
            canvas.drawLine(plot.left, gy, plot.right, gy, gridPaint);
        }
        canvas.drawLine(plot.left, plot.bottom, plot.right, plot.top, diagPaint);

        int[] lut = SplineCurve.buildLut256(points);
        curvePath.reset();
        for (int i = 0; i < 256; i++) {
            float px = plot.left + (i / 255f) * plot.width();
            float py = plot.bottom - (lut[i] / 255f) * plot.height();
            if (i == 0) curvePath.moveTo(px, py);
            else curvePath.lineTo(px, py);
        }
        curvePaint.setColor(strokeColor);
        canvas.drawPath(curvePath, curvePaint);

        dotStroke.setColor(strokeColor);
        float dotR = LiquidGlassTheme.dp(getContext(), 5.5f);
        for (float[] pt : points) {
            float px = plot.left + pt[0] * plot.width();
            float py = plot.bottom - pt[1] * plot.height();
            canvas.drawCircle(px, py, dotR, dotFill);
            canvas.drawCircle(px, py, dotR, dotStroke);
        }
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (plot.width() <= 0 || plot.height() <= 0) return false;
        getParent().requestDisallowInterceptTouchEvent(true);

        float tx = event.getX();
        float ty = event.getY();
        float nx = Math.max(0f, Math.min(1f, (tx - plot.left) / plot.width()));
        float ny = Math.max(0f, Math.min(1f, (plot.bottom - ty) / plot.height()));

        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            activeIdx = -1;
            float best = LiquidGlassTheme.dp(getContext(), 22f);
            for (int i = 0; i < points.size(); i++) {
                float px = plot.left + points.get(i)[0] * plot.width();
                float py = plot.bottom - points.get(i)[1] * plot.height();
                float d = (float) Math.hypot(tx - px, ty - py);
                if (d < best) {
                    best = d;
                    activeIdx = i;
                }
            }
            if (activeIdx == -1 && points.size() < 12) {
                float[] added = new float[]{nx, ny};
                points.add(added);
                sortPoints();
                activeIdx = points.indexOf(added);
                notifyListener(false);
                invalidate();
            }
            return true;
        } else if (action == MotionEvent.ACTION_MOVE && activeIdx >= 0 && activeIdx < points.size()) {
            // Drag far outside plot vertically removes interior point
            boolean isEndpoint = (activeIdx == 0 || activeIdx == points.size() - 1);
            if (!isEndpoint && points.size() > 2 && (ty < plot.top - LiquidGlassTheme.dp(getContext(), 36f)
                    || ty > plot.bottom + LiquidGlassTheme.dp(getContext(), 36f))) {
                points.remove(activeIdx);
                activeIdx = -1;
                notifyListener(false);
                invalidate();
                return true;
            }
            float[] pt = points.get(activeIdx);
            if (activeIdx == 0) {
                pt[0] = 0f;
            } else if (activeIdx == points.size() - 1) {
                pt[0] = 1f;
            } else {
                float minX = points.get(activeIdx - 1)[0] + 0.02f;
                float maxX = points.get(activeIdx + 1)[0] - 0.02f;
                pt[0] = Math.max(minX, Math.min(maxX, nx));
            }
            pt[1] = ny;
            notifyListener(false);
            invalidate();
            return true;
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            activeIdx = -1;
            notifyListener(true);
            return true;
        }
        return super.onTouchEvent(event);
    }

    private void sortPoints() {
        Collections.sort(points, new Comparator<float[]>() {
            @Override
            public int compare(float[] a, float[] b) {
                return Float.compare(a[0], b[0]);
            }
        });
    }

    private void notifyListener(boolean finished) {
        if (listener != null) {
            List<float[]> copy = new ArrayList<>();
            for (float[] p : points) {
                copy.add(new float[]{p[0], p[1]});
            }
            listener.onCurveChanged(copy, finished);
        }
    }
}
