package com.sremonak.pixelcraft.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;

import com.sremonak.pixelcraft.engine.RenderEngine;
import com.sremonak.pixelcraft.model.DrawingLayer;
import com.sremonak.pixelcraft.model.LayerItem;
import com.sremonak.pixelcraft.model.ProjectDocument;
import com.sremonak.pixelcraft.model.TextLayer;

public class CanvasWorkspaceView extends View {

    public static final int INTERACT_NORMAL = 0;
    public static final int INTERACT_ZOOM_PAN = 1;
    public static final int INTERACT_PERSPECTIVE = 2;
    public static final int INTERACT_FREEHAND_DRAW = 3;
    public static final int INTERACT_BEZIER_EDIT = 4;
    public static final int INTERACT_EYEDROPPER = 5;

    public interface WorkspaceListener {
        void onSelectionChanged(LayerItem selected);
        void onLayerDoubleTapped(LayerItem layer);
        void onDocumentMutated();
        void onZoomChanged(int zoomPercent);
        void onEyedropperSampled(int color);
    }

    private ProjectDocument document;
    private final RenderEngine renderEngine;
    private WorkspaceListener listener;

    private int interactionMode = INTERACT_NORMAL;
    private boolean showGrid = false;
    private boolean snapEnabled = true;
    private int gridCols = 4;
    private int gridRows = 4;

    // Viewport transform
    private float userZoom = 1.0f;
    private float userPanX = 0f;
    private float userPanY = 0f;
    private float fitScale = 1.0f;
    private final RectF canvasScreenRect = new RectF();

    // Active drag state in NORMAL mode
    private static final int DRAG_NONE = 0;
    private static final int DRAG_MOVE = 1;
    private static final int DRAG_SCALE = 2;
    private static final int DRAG_ROTATE = 3;

    private int dragAction = DRAG_NONE;
    private float touchStartCanvasX, touchStartCanvasY;
    private float initialLayerX, initialLayerY, initialScale, initialRotZ, initialDist, initialAngle;
    private boolean mutatedDuringGesture = false;
    private boolean snappedX = false;
    private boolean snappedY = false;

    // Perspective corner drag
    private int activePerspectiveCorner = -1;

    // Freehand brush config
    public int activeBrushColor = 0xFF38BDF8;
    public float activeBrushSize = 12f;
    public float activeBrushBlur = 0f;
    public boolean activeBrushDashed = false;
    private DrawingLayer.BrushStroke currentBrushStroke;

    // Bezier node drag
    private int activeBezierIndex = -1;
    private boolean draggingBezierControl = false;

    // Paints
    private final Paint borderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint handleFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint handleStrokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint snapPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint gridPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

    private final ScaleGestureDetector scaleDetector;
    private final GestureDetector gestureDetector;

    public CanvasWorkspaceView(Context context, RenderEngine engine, ProjectDocument doc) {
        super(context);
        this.renderEngine = engine;
        this.document = doc;

        borderPaint.setStyle(Paint.Style.STROKE);
        borderPaint.setColor(0xFF38BDF8);
        borderPaint.setStrokeWidth(dp(2));
        borderPaint.setPathEffect(new DashPathEffect(new float[]{dp(6), dp(4)}, 0f));

        handleFillPaint.setStyle(Paint.Style.FILL);
        handleFillPaint.setColor(0xFFFFFFFF);

        handleStrokePaint.setStyle(Paint.Style.STROKE);
        handleStrokePaint.setStrokeWidth(dp(2));
        handleStrokePaint.setColor(0xFF0284C7);

        snapPaint.setStyle(Paint.Style.STROKE);
        snapPaint.setStrokeWidth(dp(1.5f));
        snapPaint.setColor(0xFFF43F5E);

        gridPaint.setStyle(Paint.Style.STROKE);
        gridPaint.setStrokeWidth(dp(1));
        gridPaint.setColor(0x55FFFFFF);

        scaleDetector = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
            @Override
            public boolean onScale(ScaleGestureDetector detector) {
                if (interactionMode == INTERACT_ZOOM_PAN) {
                    userZoom = Math.max(0.5f, Math.min(5.0f, userZoom * detector.getScaleFactor()));
                    if (listener != null) {
                        listener.onZoomChanged(Math.round(userZoom * 100f));
                    }
                    invalidate();
                    return true;
                }
                return false;
            }
        });

        gestureDetector = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
            @Override
            public boolean onDoubleTap(MotionEvent e) {
                if (interactionMode == INTERACT_NORMAL && document != null) {
                    LayerItem sel = document.getSelectedLayer();
                    if (sel instanceof TextLayer && !sel.locked && listener != null) {
                        listener.onLayerDoubleTapped(sel);
                        return true;
                    }
                }
                return false;
            }
        });
    }

    public void setWorkspaceListener(WorkspaceListener l) {
        this.listener = l;
    }

    public void setDocument(ProjectDocument doc) {
        this.document = doc;
        invalidate();
    }

    public ProjectDocument getDocument() {
        return document;
    }

    public void setInteractionMode(int mode) {
        this.interactionMode = mode;
        invalidate();
    }

    public int getInteractionMode() {
        return interactionMode;
    }

    public void resetZoom() {
        userZoom = 1.0f;
        userPanX = 0f;
        userPanY = 0f;
        if (listener != null) listener.onZoomChanged(100);
        invalidate();
    }

    public int getZoomPercent() {
        return Math.round(userZoom * 100f);
    }

    public boolean isShowGrid() {
        return showGrid;
    }

    public void setShowGrid(boolean show) {
        this.showGrid = show;
        invalidate();
    }

    public boolean isSnapEnabled() {
        return snapEnabled;
    }

    public void setSnapEnabled(boolean snap) {
        this.snapEnabled = snap;
        invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (document == null) return;

        int vw = getWidth();
        int vh = getHeight();
        if (vw <= 0 || vh <= 0) return;

        // Subtle dark studio backdrop
        canvas.drawColor(0xFF0F141D);

        float margin = dp(14);
        float availW = Math.max(32f, vw - margin * 2f);
        float availH = Math.max(32f, vh - margin * 2f);
        fitScale = Math.min(availW / document.canvasWidth, availH / document.canvasHeight);
        float totalScale = fitScale * userZoom;

        float drawW = document.canvasWidth * totalScale;
        float drawH = document.canvasHeight * totalScale;
        float left = (vw - drawW) * 0.5f + userPanX;
        float top = (vh - drawH) * 0.5f + userPanY;
        canvasScreenRect.set(left, top, left + drawW, top + drawH);

        // Render logical document clipped inside canvasScreenRect
        canvas.save();
        canvas.clipRect(canvasScreenRect);
        canvas.translate(left, top);
        canvas.scale(totalScale, totalScale);
        renderEngine.renderScene(canvas, document, false);
        canvas.restore();

        // Outer frame around canvas
        Paint frame = new Paint();
        frame.setStyle(Paint.Style.STROKE);
        frame.setStrokeWidth(dp(1));
        frame.setColor(0xFF334155);
        canvas.drawRect(canvasScreenRect, frame);

        // Optional Grid Overlay
        if (showGrid) {
            for (int i = 1; i < gridCols; i++) {
                float gx = left + (drawW * i) / gridCols;
                canvas.drawLine(gx, top, gx, top + drawH, gridPaint);
            }
            for (int j = 1; j < gridRows; j++) {
                float gy = top + (drawH * j) / gridRows;
                canvas.drawLine(left, gy, left + drawW, gy, gridPaint);
            }
        }

        // Magnetic Center Snap Guides during drag
        if (snappedX) {
            float cx = canvasScreenRect.centerX();
            canvas.drawLine(cx, canvasScreenRect.top, cx, canvasScreenRect.bottom, snapPaint);
        }
        if (snappedY) {
            float cy = canvasScreenRect.centerY();
            canvas.drawLine(canvasScreenRect.left, cy, canvasScreenRect.right, cy, snapPaint);
        }

        // Selection / Interactive Overlays
        LayerItem selected = document.getSelectedLayer();
        if (selected != null && selected.visible) {
            if (interactionMode == INTERACT_PERSPECTIVE && selected.perspectiveEnabled) {
                drawPerspectivePins(canvas, selected, totalScale);
            } else if (interactionMode == INTERACT_BEZIER_EDIT && selected instanceof DrawingLayer && ((DrawingLayer) selected).isBezierMode) {
                drawBezierHandles(canvas, (DrawingLayer) selected, totalScale);
            } else if (interactionMode == INTERACT_NORMAL && !selected.locked) {
                drawSelectionHandles(canvas, selected, totalScale);
            }
        }
    }

    private void drawSelectionHandles(Canvas canvas, LayerItem item, float totalScale) {
        float sx = canvasToScreenX(item.centerX, totalScale);
        float sy = canvasToScreenY(item.centerY, totalScale);
        float hw = Math.max(dp(22), item.lastHalfWidth * totalScale);
        float hh = Math.max(dp(22), item.lastHalfHeight * totalScale);

        canvas.save();
        canvas.translate(sx, sy);
        canvas.rotate(item.rotationZ);

        RectF box = new RectF(-hw, -hh, hw, hh);
        canvas.drawRect(box, borderPaint);

        // Top Rotate stem + handle
        float rotDist = dp(24);
        canvas.drawLine(0, -hh, 0, -hh - rotDist, borderPaint);
        drawHandleDot(canvas, 0, -hh - rotDist, dp(9), 0xFFFACC15);

        // Bottom-Right Scale handle
        drawHandleDot(canvas, hw, hh, dp(9), 0xFF38BDF8);

        canvas.restore();
    }

    private void drawPerspectivePins(Canvas canvas, LayerItem item, float totalScale) {
        float hw = item.lastHalfWidth;
        float hh = item.lastHalfHeight;
        float left = item.centerX - hw;
        float top = item.centerY - hh;
        float w = hw * 2f;
        float h = hh * 2f;
        float[] q = item.perspectiveQuad;

        float[] pts = new float[8];
        for (int i = 0; i < 4; i++) {
            float cx = left + q[i * 2] * w;
            float cy = top + q[i * 2 + 1] * h;
            pts[i * 2] = canvasToScreenX(cx, totalScale);
            pts[i * 2 + 1] = canvasToScreenY(cy, totalScale);
        }

        for (int i = 0; i < 4; i++) {
            int next = (i + 1) % 4;
            canvas.drawLine(pts[i * 2], pts[i * 2 + 1], pts[next * 2], pts[next * 2 + 1], borderPaint);
        }
        for (int i = 0; i < 4; i++) {
            drawHandleDot(canvas, pts[i * 2], pts[i * 2 + 1], dp(10), 0xFFF43F5E);
        }
    }

    private void drawBezierHandles(Canvas canvas, DrawingLayer d, float totalScale) {
        for (DrawingLayer.BezierNode n : d.bezierNodes) {
            float ax = canvasToScreenX(d.centerX + n.x * d.scale, totalScale);
            float ay = canvasToScreenY(d.centerY + n.y * d.scale, totalScale);
            float cx = canvasToScreenX(d.centerX + n.ctrlX * d.scale, totalScale);
            float cy = canvasToScreenY(d.centerY + n.ctrlY * d.scale, totalScale);
            canvas.drawLine(ax, ay, cx, cy, borderPaint);
            drawHandleDot(canvas, ax, ay, dp(8), 0xFF38BDF8);
            drawHandleDot(canvas, cx, cy, dp(7), 0xFFFACC15);
        }
    }

    private void drawHandleDot(Canvas canvas, float x, float y, float radius, int strokeColor) {
        canvas.drawCircle(x, y, radius, handleFillPaint);
        handleStrokePaint.setColor(strokeColor);
        canvas.drawCircle(x, y, radius, handleStrokePaint);
    }

    // =========================================================================
    // Multi-Touch Interaction
    // =========================================================================

    private float lastPanTouchX, lastPanTouchY;

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (document == null) return false;
        scaleDetector.onTouchEvent(event);
        gestureDetector.onTouchEvent(event);

        float totalScale = fitScale * userZoom;
        if (totalScale <= 0f) return false;

        // 1. Eyedropper sample mode
        if (interactionMode == INTERACT_EYEDROPPER) {
            if (event.getActionMasked() == MotionEvent.ACTION_UP) {
                float cx = screenToCanvasX(event.getX(), totalScale);
                float cy = screenToCanvasY(event.getY(), totalScale);
                int ix = Math.max(0, Math.min(document.canvasWidth - 1, Math.round(cx)));
                int iy = Math.max(0, Math.min(document.canvasHeight - 1, Math.round(cy)));
                Bitmap snap = renderEngine.renderExportBitmap(document, document.canvasWidth, document.canvasHeight);
                int sampled = snap.getPixel(ix, iy);
                snap.recycle();
                interactionMode = INTERACT_NORMAL;
                invalidate();
                if (listener != null) {
                    listener.onEyedropperSampled(sampled);
                }
            }
            return true;
        }

        // 2. Zoom & Pan mode
        if (interactionMode == INTERACT_ZOOM_PAN) {
            int action = event.getActionMasked();
            if (action == MotionEvent.ACTION_DOWN) {
                lastPanTouchX = event.getX();
                lastPanTouchY = event.getY();
                return true;
            } else if (action == MotionEvent.ACTION_MOVE && !scaleDetector.isInProgress() && event.getPointerCount() == 1) {
                userPanX += (event.getX() - lastPanTouchX);
                userPanY += (event.getY() - lastPanTouchY);
                lastPanTouchX = event.getX();
                lastPanTouchY = event.getY();
                invalidate();
                return true;
            }
            return true;
        }

        // 3. Freehand Draw mode
        if (interactionMode == INTERACT_FREEHAND_DRAW) {
            return handleFreehandTouch(event, totalScale);
        }

        // 4. Perspective 4-Pin Warp mode
        if (interactionMode == INTERACT_PERSPECTIVE) {
            return handlePerspectiveTouch(event, totalScale);
        }

        // 5. Bezier Node Edit mode
        if (interactionMode == INTERACT_BEZIER_EDIT) {
            return handleBezierTouch(event, totalScale);
        }

        // 6. Standard Select / Move / Scale / Rotate mode
        return handleNormalTouch(event, totalScale);
    }

    private boolean handleFreehandTouch(MotionEvent event, float totalScale) {
        LayerItem sel = document.getSelectedLayer();
        DrawingLayer drawLayer;
        if (sel instanceof DrawingLayer && !((DrawingLayer) sel).isBezierMode) {
            drawLayer = (DrawingLayer) sel;
        } else {
            drawLayer = new DrawingLayer();
            drawLayer.name = "Brush Sketch";
            drawLayer.centerX = document.canvasWidth * 0.5f;
            drawLayer.centerY = document.canvasHeight * 0.5f;
            document.addLayer(drawLayer);
            if (listener != null) listener.onSelectionChanged(drawLayer);
        }

        float lx = (screenToCanvasX(event.getX(), totalScale) - drawLayer.centerX) / Math.max(0.1f, drawLayer.scale);
        float ly = (screenToCanvasY(event.getY(), totalScale) - drawLayer.centerY) / Math.max(0.1f, drawLayer.scale);

        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            currentBrushStroke = new DrawingLayer.BrushStroke();
            currentBrushStroke.color = activeBrushColor;
            currentBrushStroke.strokeWidth = activeBrushSize;
            currentBrushStroke.neonBlur = activeBrushBlur;
            currentBrushStroke.dashed = activeBrushDashed;
            currentBrushStroke.points.add(new float[]{lx, ly});
            drawLayer.strokes.add(currentBrushStroke);
            invalidate();
            return true;
        } else if (action == MotionEvent.ACTION_MOVE && currentBrushStroke != null) {
            currentBrushStroke.points.add(new float[]{lx, ly});
            invalidate();
            return true;
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            currentBrushStroke = null;
            if (listener != null) listener.onDocumentMutated();
            invalidate();
            return true;
        }
        return true;
    }

    private boolean handlePerspectiveTouch(MotionEvent event, float totalScale) {
        LayerItem sel = document.getSelectedLayer();
        if (sel == null) return false;
        sel.perspectiveEnabled = true;

        float hw = Math.max(20f, sel.lastHalfWidth);
        float hh = Math.max(20f, sel.lastHalfHeight);
        float left = sel.centerX - hw;
        float top = sel.centerY - hh;
        float w = hw * 2f;
        float h = hh * 2f;

        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            activePerspectiveCorner = -1;
            float best = dp(28);
            for (int i = 0; i < 4; i++) {
                float px = canvasToScreenX(left + sel.perspectiveQuad[i * 2] * w, totalScale);
                float py = canvasToScreenY(top + sel.perspectiveQuad[i * 2 + 1] * h, totalScale);
                float d = (float) Math.hypot(event.getX() - px, event.getY() - py);
                if (d < best) {
                    best = d;
                    activePerspectiveCorner = i;
                }
            }
            return activePerspectiveCorner != -1;
        } else if (action == MotionEvent.ACTION_MOVE && activePerspectiveCorner != -1) {
            float cx = screenToCanvasX(event.getX(), totalScale);
            float cy = screenToCanvasY(event.getY(), totalScale);
            sel.perspectiveQuad[activePerspectiveCorner * 2] = (cx - left) / w;
            sel.perspectiveQuad[activePerspectiveCorner * 2 + 1] = (cy - top) / h;
            invalidate();
            return true;
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            if (activePerspectiveCorner != -1 && listener != null) {
                listener.onDocumentMutated();
            }
            activePerspectiveCorner = -1;
            return true;
        }
        return false;
    }

    private boolean handleBezierTouch(MotionEvent event, float totalScale) {
        LayerItem sel = document.getSelectedLayer();
        if (!(sel instanceof DrawingLayer) || !((DrawingLayer) sel).isBezierMode) return false;
        DrawingLayer d = (DrawingLayer) sel;

        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            activeBezierIndex = -1;
            float best = dp(26);
            for (int i = 0; i < d.bezierNodes.size(); i++) {
                DrawingLayer.BezierNode n = d.bezierNodes.get(i);
                float cx = canvasToScreenX(d.centerX + n.ctrlX * d.scale, totalScale);
                float cy = canvasToScreenY(d.centerY + n.ctrlY * d.scale, totalScale);
                float dc = (float) Math.hypot(event.getX() - cx, event.getY() - cy);
                if (dc < best) {
                    best = dc;
                    activeBezierIndex = i;
                    draggingBezierControl = true;
                }
                float ax = canvasToScreenX(d.centerX + n.x * d.scale, totalScale);
                float ay = canvasToScreenY(d.centerY + n.y * d.scale, totalScale);
                float da = (float) Math.hypot(event.getX() - ax, event.getY() - ay);
                if (da < best) {
                    best = da;
                    activeBezierIndex = i;
                    draggingBezierControl = false;
                }
            }
            return activeBezierIndex != -1;
        } else if (action == MotionEvent.ACTION_MOVE && activeBezierIndex != -1) {
            DrawingLayer.BezierNode n = d.bezierNodes.get(activeBezierIndex);
            float lx = (screenToCanvasX(event.getX(), totalScale) - d.centerX) / Math.max(0.1f, d.scale);
            float ly = (screenToCanvasY(event.getY(), totalScale) - d.centerY) / Math.max(0.1f, d.scale);
            if (draggingBezierControl) {
                n.ctrlX = lx;
                n.ctrlY = ly;
            } else {
                float dx = lx - n.x;
                float dy = ly - n.y;
                n.x = lx;
                n.y = ly;
                n.ctrlX += dx;
                n.ctrlY += dy;
            }
            invalidate();
            return true;
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            if (activeBezierIndex != -1 && listener != null) {
                listener.onDocumentMutated();
            }
            activeBezierIndex = -1;
            return true;
        }
        return false;
    }

    private boolean handleNormalTouch(MotionEvent event, float totalScale) {
        float tx = event.getX();
        float ty = event.getY();
        float cx = screenToCanvasX(tx, totalScale);
        float cy = screenToCanvasY(ty, totalScale);

        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            dragAction = DRAG_NONE;
            mutatedDuringGesture = false;
            snappedX = false;
            snappedY = false;

            LayerItem sel = document.getSelectedLayer();
            if (sel != null && sel.visible && !sel.locked) {
                // Check Rotate Handle or Scale Handle in rotated screen space
                float sx = canvasToScreenX(sel.centerX, totalScale);
                float sy = canvasToScreenY(sel.centerY, totalScale);
                float hw = Math.max(dp(22), sel.lastHalfWidth * totalScale);
                float hh = Math.max(dp(22), sel.lastHalfHeight * totalScale);

                double rad = Math.toRadians(-sel.rotationZ);
                float dx = tx - sx;
                float dy = ty - sy;
                float localX = (float) (dx * Math.cos(rad) - dy * Math.sin(rad));
                float localY = (float) (dx * Math.sin(rad) + dy * Math.cos(rad));

                if (Math.hypot(localX, localY - (-hh - dp(24))) <= dp(22)) {
                    dragAction = DRAG_ROTATE;
                    initialRotZ = sel.rotationZ;
                    initialAngle = (float) Math.toDegrees(Math.atan2(ty - sy, tx - sx));
                    return true;
                }
                if (Math.hypot(localX - hw, localY - hh) <= dp(24)) {
                    dragAction = DRAG_SCALE;
                    initialScale = sel.scale;
                    initialDist = Math.max(10f, (float) Math.hypot(tx - sx, ty - sy));
                    return true;
                }
            }

            // Hit-test topmost unlocked visible layer
            LayerItem hit = hitTestLayer(cx, cy);
            if (hit != null) {
                if (!hit.id.equals(document.selectedLayerId)) {
                    document.selectedLayerId = hit.id;
                    if (listener != null) listener.onSelectionChanged(hit);
                }
                if (!hit.locked) {
                    dragAction = DRAG_MOVE;
                    touchStartCanvasX = cx;
                    touchStartCanvasY = cy;
                    initialLayerX = hit.centerX;
                    initialLayerY = hit.centerY;
                }
                invalidate();
                return true;
            } else {
                document.selectedLayerId = null;
                if (listener != null) listener.onSelectionChanged(null);
                invalidate();
                return true;
            }
        } else if (action == MotionEvent.ACTION_MOVE) {
            LayerItem sel = document.getSelectedLayer();
            if (sel == null || sel.locked) return false;

            if (dragAction == DRAG_MOVE) {
                float nx = initialLayerX + (cx - touchStartCanvasX);
                float ny = initialLayerY + (cy - touchStartCanvasY);
                snappedX = false;
                snappedY = false;

                if (snapEnabled) {
                    float midX = document.canvasWidth * 0.5f;
                    float midY = document.canvasHeight * 0.5f;
                    if (Math.abs(nx - midX) < 14f) {
                        nx = midX;
                        snappedX = true;
                    }
                    if (Math.abs(ny - midY) < 14f) {
                        ny = midY;
                        snappedY = true;
                    }
                }
                sel.centerX = nx;
                sel.centerY = ny;
                mutatedDuringGesture = true;
                invalidate();
                return true;
            } else if (dragAction == DRAG_SCALE) {
                float sx = canvasToScreenX(sel.centerX, totalScale);
                float sy = canvasToScreenY(sel.centerY, totalScale);
                float curDist = Math.max(10f, (float) Math.hypot(tx - sx, ty - sy));
                sel.scale = Math.max(0.12f, Math.min(8.0f, initialScale * (curDist / initialDist)));
                mutatedDuringGesture = true;
                invalidate();
                return true;
            } else if (dragAction == DRAG_ROTATE) {
                float sx = canvasToScreenX(sel.centerX, totalScale);
                float sy = canvasToScreenY(sel.centerY, totalScale);
                float curAngle = (float) Math.toDegrees(Math.atan2(ty - sy, tx - sx));
                float nr = initialRotZ + (curAngle - initialAngle);
                while (nr > 180f) nr -= 360f;
                while (nr < -180f) nr += 360f;
                if (snapEnabled && Math.abs(nr) < 4f) nr = 0f;
                sel.rotationZ = nr;
                mutatedDuringGesture = true;
                invalidate();
                return true;
            }
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            snappedX = false;
            snappedY = false;
            if (mutatedDuringGesture && listener != null) {
                listener.onDocumentMutated();
            }
            dragAction = DRAG_NONE;
            invalidate();
            return true;
        }
        return false;
    }

    private LayerItem hitTestLayer(float cx, float cy) {
        for (int i = document.layers.size() - 1; i >= 0; i--) {
            LayerItem item = document.layers.get(i);
            if (!item.visible) continue;
            double rad = Math.toRadians(-item.rotationZ);
            float dx = cx - item.centerX;
            float dy = cy - item.centerY;
            float lx = (float) (dx * Math.cos(rad) - dy * Math.sin(rad));
            float ly = (float) (dx * Math.sin(rad) + dy * Math.cos(rad));
            float hw = Math.max(36f, item.lastHalfWidth + 14f);
            float hh = Math.max(36f, item.lastHalfHeight + 14f);
            if (Math.abs(lx) <= hw && Math.abs(ly) <= hh) {
                return item;
            }
        }
        return null;
    }

    private float canvasToScreenX(float cx, float totalScale) {
        return canvasScreenRect.left + cx * totalScale;
    }

    private float canvasToScreenY(float cy, float totalScale) {
        return canvasScreenRect.top + cy * totalScale;
    }

    private float screenToCanvasX(float sx, float totalScale) {
        return (sx - canvasScreenRect.left) / totalScale;
    }

    private float screenToCanvasY(float sy, float totalScale) {
        return (sy - canvasScreenRect.top) / totalScale;
    }

    private float dp(float v) {
        return v * getResources().getDisplayMetrics().density;
    }
}
