package com.sremonak.pixelcraft.feature.editor;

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

import com.sremonak.pixelcraft.core.designsystem.LiquidGlassTheme;
import com.sremonak.pixelcraft.core.document.DrawingLayer;
import com.sremonak.pixelcraft.core.document.ImageStickerLayer;
import com.sremonak.pixelcraft.core.document.LayerItem;
import com.sremonak.pixelcraft.core.document.LayerMask;
import com.sremonak.pixelcraft.core.document.ProjectDocument;
import com.sremonak.pixelcraft.core.rendering.StudioRenderEngine;

/**
 * Interactive Liquid Glass Studio Viewport:
 * - Pinch-Zoom (0.2x..6.0x) & Two-Finger Pan + Double-Tap Reset
 * - Transform Gizmo (Move, Corner Scale/Rotate, 4-Corner Perspective Quad)
 * - Stylus Pressure Brush + Symmetry Drawing
 * - Cubic Bezier Anchor + In/Out Tangent Handle Editing
 * - Live Photo Retouch Brush + Tap-Source Crosshair
 * - Live Layer/Selective Mask Painting
 * - Canvas Eyedropper Loupe + Rule-of-Thirds Grid + Magnetic Center Snap Guides
 */
public class StudioCanvasView extends View {

    public static final int TOOL_TRANSFORM = 0;
    public static final int TOOL_BRUSH_DRAW = 1;
    public static final int TOOL_BEZIER_EDIT = 2;
    public static final int TOOL_RETOUCH = 3;
    public static final int TOOL_MASK_BRUSH = 4;
    public static final int TOOL_EYEDROPPER = 5;

    public interface WorkspaceListener {
        void onLayerSelected(LayerItem layer);
        void onLayerDoubleTapped(LayerItem layer);
        void onDocumentMutated(boolean pushUndo);
        void onEyedropperSampled(int argbColor);
    }

    private ProjectDocument document;
    private StudioRenderEngine renderEngine;
    private WorkspaceListener listener;

    private int interactionTool = TOOL_TRANSFORM;
    private boolean showGrid = false;
    private boolean snapGuidesEnabled = true;

    // Active Brush Settings
    public int brushType = DrawingLayer.BRUSH_INK_PEN;
    public int brushColor = LiquidGlassTheme.ACCENT_GOLD;
    public float brushWidth = 14f;
    public int brushOpacity = 255;
    public int brushHardness = 85;
    public int brushSpacing = 18;
    public float brushNeonBlur = 0f;
    public boolean brushDashed = false;
    public int brushSymmetry = DrawingLayer.SYM_NONE;

    // Active Retouch Settings
    public int retouchMode = ImageStickerLayer.RETOUCH_SPOT_BLEMISH;
    public float retouchRadiusNorm = 0.045f;
    public float retouchStrength = 0.78f;
    public boolean pickingRetouchSource = false;
    public float retouchSourceNormX = 0.35f;
    public float retouchSourceNormY = 0.35f;

    // Active Mask Brush Settings
    public boolean maskRevealMode = false; // false=conceal/erase, true=reveal/restore
    public float maskBrushRadius = 32f;

    // Viewport Camera
    private float viewZoom = 1.0f;
    private float viewPanX = 0f;
    private float viewPanY = 0f;
    private final RectF stageRect = new RectF();
    private Bitmap lastPreviewFrame;

    // Gesture State
    private final ScaleGestureDetector scaleDetector;
    private final GestureDetector gestureDetector;
    private int dragSubMode = 0; // 0=none, 1=move, 2=scaleRotate, 3=perspectiveCorner, 4=bezierHandle
    private int activeIndex = -1;
    private int bezierSubPart = 0; // 0=anchor, 1=inCtrl, 2=outCtrl
    private float downDocX, downDocY;
    private float origLayerX, origLayerY, origScale, origRotZ, origDist, origAngle;
    private boolean snapLineV = false, snapLineH = false;

    private DrawingLayer.BrushStroke activeBrushStroke;
    private ImageStickerLayer.RetouchStroke activeRetouchStroke;
    private LayerMask.MaskStroke activeMaskStroke;

    private final Paint stageBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint gizmoPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint handleFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint gridPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint snapPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint bitmapPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);

    public StudioCanvasView(Context context) {
        super(context);
        setBackgroundColor(LiquidGlassTheme.BG_CANVAS_STAGE);

        stageBorderPaint.setStyle(Paint.Style.STROKE);
        stageBorderPaint.setStrokeWidth(LiquidGlassTheme.dp(context, 1.2f));
        stageBorderPaint.setColor(0x33FFFFFF);

        gizmoPaint.setStyle(Paint.Style.STROKE);
        gizmoPaint.setStrokeWidth(LiquidGlassTheme.dp(context, 1.8f));
        gizmoPaint.setColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);

        handleFillPaint.setStyle(Paint.Style.FILL);
        handleFillPaint.setColor(LiquidGlassTheme.ACCENT_GOLD);

        gridPaint.setColor(0x2EFFFFFF);
        gridPaint.setStrokeWidth(1.2f);

        snapPaint.setColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);
        snapPaint.setStrokeWidth(LiquidGlassTheme.dp(context, 1.4f));
        snapPaint.setPathEffect(new DashPathEffect(new float[]{12f, 8f}, 0f));

        scaleDetector = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
            @Override
            public boolean onScale(ScaleGestureDetector detector) {
                viewZoom = Math.max(0.25f, Math.min(5.5f, viewZoom * detector.getScaleFactor()));
                invalidate();
                return true;
            }
        });

        gestureDetector = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() {
            @Override
            public boolean onDoubleTap(MotionEvent e) {
                float[] docPt = viewToDoc(e.getX(), e.getY());
                LayerItem hit = hitTestTopLayer(docPt[0], docPt[1]);
                if (hit != null && listener != null) {
                    document.selectedLayerId = hit.id;
                    listener.onLayerSelected(hit);
                    listener.onLayerDoubleTapped(hit);
                } else {
                    resetViewportCamera();
                }
                return true;
            }
        });
    }

    public void bind(ProjectDocument doc, StudioRenderEngine engine, WorkspaceListener wsListener) {
        this.document = doc;
        this.renderEngine = engine;
        this.listener = wsListener;
        refreshCanvas();
    }

    public void setDocument(ProjectDocument doc) {
        this.document = doc;
        refreshCanvas();
    }

    public void setInteractionTool(int tool) {
        this.interactionTool = tool;
        invalidate();
    }

    public int getInteractionTool() {
        return interactionTool;
    }

    public void setShowGrid(boolean show) {
        this.showGrid = show;
        invalidate();
    }

    public boolean isShowGrid() {
        return showGrid;
    }

    public void setSnapGuidesEnabled(boolean enabled) {
        this.snapGuidesEnabled = enabled;
    }

    public boolean isSnapGuidesEnabled() {
        return snapGuidesEnabled;
    }

    public void resetViewportCamera() {
        viewZoom = 1.0f;
        viewPanX = 0f;
        viewPanY = 0f;
        invalidate();
    }

    public void refreshCanvas() {
        if (document != null && renderEngine != null) {
            int proxyCap = LiquidGlassTheme.resolveEffectiveProxyDim(getContext());
            lastPreviewFrame = renderEngine.renderPreview(document, proxyCap, true);
        }
        invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (document == null) return;

        int vw = getWidth();
        int vh = getHeight();
        if (vw <= 4 || vh <= 4) return;

        float margin = LiquidGlassTheme.dp(getContext(), 16f);
        float availW = Math.max(40f, vw - margin * 2f);
        float availH = Math.max(40f, vh - margin * 2f);
        float fitScale = Math.min(availW / document.canvasWidth, availH / document.canvasHeight) * viewZoom;

        float drawW = document.canvasWidth * fitScale;
        float drawH = document.canvasHeight * fitScale;
        float left = (vw - drawW) * 0.5f + viewPanX;
        float top = (vh - drawH) * 0.5f + viewPanY;
        stageRect.set(left, top, left + drawW, top + drawH);

        if (lastPreviewFrame == null && renderEngine != null) {
            int proxyCap = LiquidGlassTheme.resolveEffectiveProxyDim(getContext());
            lastPreviewFrame = renderEngine.renderPreview(document, proxyCap, true);
        }
        if (lastPreviewFrame != null && !lastPreviewFrame.isRecycled()) {
            canvas.drawBitmap(lastPreviewFrame, null, stageRect, bitmapPaint);
        }
        canvas.drawRect(stageRect, stageBorderPaint);

        // Rule-of-Thirds Overlay Grid
        if (showGrid) {
            for (int i = 1; i <= 2; i++) {
                float gx = stageRect.left + (stageRect.width() * i) / 3f;
                float gy = stageRect.top + (stageRect.height() * i) / 3f;
                canvas.drawLine(gx, stageRect.top, gx, stageRect.bottom, gridPaint);
                canvas.drawLine(stageRect.left, gy, stageRect.right, gy, gridPaint);
            }
        }

        // Magnetic Center Snap Hairlines
        if (snapLineV) {
            canvas.drawLine(stageRect.centerX(), stageRect.top, stageRect.centerX(), stageRect.bottom, snapPaint);
        }
        if (snapLineH) {
            canvas.drawLine(stageRect.left, stageRect.centerY(), stageRect.right, stageRect.centerY(), snapPaint);
        }

        // Draw Selection / Perspective / Bezier / Retouch Gizmos
        LayerItem sel = document.getSelectedLayer();
        if (sel != null && sel.visible) {
            drawActiveGizmos(canvas, sel, fitScale);
        }
    }

    private void drawActiveGizmos(Canvas canvas, LayerItem sel, float docToViewScale) {
        float hRad = LiquidGlassTheme.dp(getContext(), 7f);

        // Cubic Bezier Handle Overlay
        if (interactionTool == TOOL_BEZIER_EDIT && sel instanceof DrawingLayer && ((DrawingLayer) sel).isBezierMode) {
            DrawingLayer dl = (DrawingLayer) sel;
            for (DrawingLayer.BezierNode n : dl.bezierNodes) {
                float[] anchor = docToView(dl.centerX + n.x * dl.scale, dl.centerY + n.y * dl.scale);
                float[] inPt = docToView(dl.centerX + n.inX * dl.scale, dl.centerY + n.inY * dl.scale);
                float[] outPt = docToView(dl.centerX + n.outX * dl.scale, dl.centerY + n.outY * dl.scale);

                canvas.drawLine(inPt[0], inPt[1], anchor[0], anchor[1], gizmoPaint);
                canvas.drawLine(anchor[0], anchor[1], outPt[0], outPt[1], gizmoPaint);
                canvas.drawCircle(inPt[0], inPt[1], hRad * 0.7f, gizmoPaint);
                canvas.drawCircle(outPt[0], outPt[1], hRad * 0.7f, gizmoPaint);
                canvas.drawRect(anchor[0] - hRad * 0.8f, anchor[1] - hRad * 0.8f,
                        anchor[0] + hRad * 0.8f, anchor[1] + hRad * 0.8f, handleFillPaint);
            }
            return;
        }

        // Retouch Heal/Clone Source Crosshair
        if (interactionTool == TOOL_RETOUCH && sel instanceof ImageStickerLayer
                && (retouchMode == ImageStickerLayer.RETOUCH_HEAL || retouchMode == ImageStickerLayer.RETOUCH_CLONE)) {
            ImageStickerLayer il = (ImageStickerLayer) sel;
            float sxDoc = il.centerX + (retouchSourceNormX - 0.5f) * il.width * il.scale;
            float syDoc = il.centerY + (retouchSourceNormY - 0.5f) * il.height * il.scale;
            float[] sv = docToView(sxDoc, syDoc);
            canvas.drawCircle(sv[0], sv[1], hRad * 1.4f, gizmoPaint);
            canvas.drawLine(sv[0] - hRad * 2f, sv[1], sv[0] + hRad * 2f, sv[1], gizmoPaint);
            canvas.drawLine(sv[0], sv[1] - hRad * 2f, sv[0], sv[1] + hRad * 2f, gizmoPaint);
        }

        if (interactionTool != TOOL_TRANSFORM) return;

        float[] c = docToView(sel.centerX, sel.centerY);
        float hw = Math.max(22f, sel.lastHalfWidth * docToViewScale);
        float hh = Math.max(22f, sel.lastHalfHeight * docToViewScale);

        if (sel.perspectiveEnabled) {
            float left = c[0] - hw, top = c[1] - hh, w = hw * 2f, h = hh * 2f;
            float[] q = sel.perspectiveQuad;
            for (int i = 0; i < 4; i++) {
                float px = left + q[i * 2] * w;
                float py = top + q[i * 2 + 1] * h;
                float nx = left + q[((i + 1) % 4) * 2] * w;
                float ny = top + q[((i + 1) % 4) * 2 + 1] * h;
                canvas.drawLine(px, py, nx, ny, gizmoPaint);
                canvas.drawCircle(px, py, hRad, handleFillPaint);
            }
            return;
        }

        canvas.save();
        canvas.rotate(sel.rotationZ, c[0], c[1]);
        RectF box = new RectF(c[0] - hw, c[1] - hh, c[0] + hw, c[1] + hh);
        canvas.drawRoundRect(box, 6f, 6f, gizmoPaint);
        // Bottom-right scale & rotate handle
        canvas.drawCircle(box.right, box.bottom, hRad * 1.15f, handleFillPaint);
        canvas.restore();
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (document == null) return false;
        scaleDetector.onTouchEvent(event);
        gestureDetector.onTouchEvent(event);

        if (event.getPointerCount() >= 2) {
            // Two-finger pan alongside pinch-zoom
            if (event.getActionMasked() == MotionEvent.ACTION_MOVE && event.getHistorySize() > 0) {
                float prevX = (event.getHistoricalX(0, 0) + event.getHistoricalX(1, 0)) * 0.5f;
                float prevY = (event.getHistoricalY(0, 0) + event.getHistoricalY(1, 0)) * 0.5f;
                float curX = (event.getX(0) + event.getX(1)) * 0.5f;
                float curY = (event.getY(0) + event.getY(1)) * 0.5f;
                viewPanX += (curX - prevX);
                viewPanY += (curY - prevY);
                invalidate();
            }
            return true;
        }

        float vx = event.getX();
        float vy = event.getY();
        float[] docPt = viewToDoc(vx, vy);
        int action = event.getActionMasked();

        // 1. Canvas Eyedropper Tool
        if (interactionTool == TOOL_EYEDROPPER) {
            if (lastPreviewFrame != null && stageRect.contains(vx, vy)) {
                int px = Math.max(0, Math.min(lastPreviewFrame.getWidth() - 1,
                        Math.round(((vx - stageRect.left) / stageRect.width()) * lastPreviewFrame.getWidth())));
                int py = Math.max(0, Math.min(lastPreviewFrame.getHeight() - 1,
                        Math.round(((vy - stageRect.top) / stageRect.height()) * lastPreviewFrame.getHeight())));
                int sampled = lastPreviewFrame.getPixel(px, py);
                if (action == MotionEvent.ACTION_UP) {
                    interactionTool = TOOL_TRANSFORM;
                    if (listener != null) listener.onEyedropperSampled(sampled);
                }
            }
            return true;
        }

        // 2. Stylus Pressure Brush Drawing Tool
        if (interactionTool == TOOL_BRUSH_DRAW) {
            return handleBrushTouch(event, docPt[0], docPt[1], action);
        }

        // 3. Cubic Bezier Node & Tangent Editing Tool
        if (interactionTool == TOOL_BEZIER_EDIT) {
            return handleBezierTouch(vx, vy, docPt[0], docPt[1], action);
        }

        // 4. Photo Retouch Brush Tool
        if (interactionTool == TOOL_RETOUCH) {
            return handleRetouchTouch(docPt[0], docPt[1], action);
        }

        // 5. Selective / Layer Mask Brush Tool
        if (interactionTool == TOOL_MASK_BRUSH) {
            return handleMaskBrushTouch(docPt[0], docPt[1], action);
        }

        // 6. Standard Layer Transform / Perspective Quad Tool
        return handleTransformTouch(vx, vy, docPt[0], docPt[1], action);
    }

    private boolean handleBrushTouch(MotionEvent event, float dx, float dy, int action) {
        LayerItem sel = document.getSelectedLayer();
        DrawingLayer drawLayer;
        if (sel instanceof DrawingLayer && !((DrawingLayer) sel).isBezierMode) {
            drawLayer = (DrawingLayer) sel;
        } else if (action == MotionEvent.ACTION_DOWN) {
            drawLayer = new DrawingLayer();
            drawLayer.centerX = document.canvasWidth * 0.5f;
            drawLayer.centerY = document.canvasHeight * 0.5f;
            document.addLayer(drawLayer);
            if (listener != null) listener.onLayerSelected(drawLayer);
        } else {
            return true;
        }

        float pressure = Math.max(0.2f, Math.min(1.4f, event.getPressure()));
        if (action == MotionEvent.ACTION_DOWN) {
            activeBrushStroke = new DrawingLayer.BrushStroke();
            activeBrushStroke.brushType = brushType;
            activeBrushStroke.color = brushColor;
            activeBrushStroke.strokeWidth = brushWidth;
            activeBrushStroke.opacity = brushOpacity;
            activeBrushStroke.hardness = brushHardness;
            activeBrushStroke.spacing = brushSpacing;
            activeBrushStroke.neonBlur = brushNeonBlur;
            activeBrushStroke.dashed = brushDashed;
            activeBrushStroke.symmetryMode = brushSymmetry;
            activeBrushStroke.points.add(new float[]{dx, dy, pressure});
            drawLayer.strokes.add(activeBrushStroke);
            drawLayer.markDirty();
            refreshCanvas();
        } else if (action == MotionEvent.ACTION_MOVE && activeBrushStroke != null) {
            activeBrushStroke.points.add(new float[]{dx, dy, pressure});
            drawLayer.markDirty();
            refreshCanvas();
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            activeBrushStroke = null;
            drawLayer.markDirty();
            refreshCanvas();
            if (listener != null) listener.onDocumentMutated(true);
        }
        return true;
    }

    private boolean handleBezierTouch(float vx, float vy, float dx, float dy, int action) {
        LayerItem sel = document.getSelectedLayer();
        if (!(sel instanceof DrawingLayer) || !((DrawingLayer) sel).isBezierMode) return false;
        DrawingLayer dl = (DrawingLayer) sel;

        if (action == MotionEvent.ACTION_DOWN) {
            activeIndex = -1;
            float hitRad = LiquidGlassTheme.dp(getContext(), 24f);
            for (int i = 0; i < dl.bezierNodes.size(); i++) {
                DrawingLayer.BezierNode n = dl.bezierNodes.get(i);
                float[] outV = docToView(dl.centerX + n.outX * dl.scale, dl.centerY + n.outY * dl.scale);
                if (Math.hypot(vx - outV[0], vy - outV[1]) < hitRad) {
                    activeIndex = i; bezierSubPart = 2; return true;
                }
                float[] inV = docToView(dl.centerX + n.inX * dl.scale, dl.centerY + n.inY * dl.scale);
                if (Math.hypot(vx - inV[0], vy - inV[1]) < hitRad) {
                    activeIndex = i; bezierSubPart = 1; return true;
                }
                float[] ancV = docToView(dl.centerX + n.x * dl.scale, dl.centerY + n.y * dl.scale);
                if (Math.hypot(vx - ancV[0], vy - ancV[1]) < hitRad) {
                    activeIndex = i; bezierSubPart = 0; return true;
                }
            }
        } else if (action == MotionEvent.ACTION_MOVE && activeIndex >= 0 && activeIndex < dl.bezierNodes.size()) {
            DrawingLayer.BezierNode n = dl.bezierNodes.get(activeIndex);
            float lx = (dx - dl.centerX) / Math.max(0.1f, dl.scale);
            float ly = (dy - dl.centerY) / Math.max(0.1f, dl.scale);
            if (bezierSubPart == 0) {
                float ddx = lx - n.x;
                float ddy = ly - n.y;
                n.x = lx; n.y = ly;
                n.inX += ddx; n.inY += ddy;
                n.outX += ddx; n.outY += ddy;
            } else if (bezierSubPart == 1) {
                n.inX = lx; n.inY = ly;
            } else {
                n.outX = lx; n.outY = ly;
            }
            dl.markDirty();
            refreshCanvas();
            return true;
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            if (activeIndex >= 0 && listener != null) listener.onDocumentMutated(true);
            activeIndex = -1;
        }
        return true;
    }

    private boolean handleRetouchTouch(float dx, float dy, int action) {
        LayerItem sel = document.getSelectedLayer();
        if (!(sel instanceof ImageStickerLayer)) return false;
        ImageStickerLayer il = (ImageStickerLayer) sel;

        float nx = Math.max(0f, Math.min(1f, 0.5f + (dx - il.centerX) / Math.max(1f, il.width * il.scale)));
        float ny = Math.max(0f, Math.min(1f, 0.5f + (dy - il.centerY) / Math.max(1f, il.height * il.scale)));

        if (pickingRetouchSource) {
            if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_MOVE) {
                retouchSourceNormX = nx;
                retouchSourceNormY = ny;
                invalidate();
            } else if (action == MotionEvent.ACTION_UP) {
                pickingRetouchSource = false;
                invalidate();
            }
            return true;
        }

        if (action == MotionEvent.ACTION_DOWN) {
            activeRetouchStroke = new ImageStickerLayer.RetouchStroke();
            activeRetouchStroke.mode = retouchMode;
            activeRetouchStroke.radius = retouchRadiusNorm;
            activeRetouchStroke.strength = retouchStrength;
            activeRetouchStroke.sourceOffsetX = retouchSourceNormX - nx;
            activeRetouchStroke.sourceOffsetY = retouchSourceNormY - ny;
            activeRetouchStroke.points.add(new float[]{nx, ny});
            il.retouchStrokes.add(activeRetouchStroke);
            il.markDirty();
            refreshCanvas();
        } else if (action == MotionEvent.ACTION_MOVE && activeRetouchStroke != null) {
            activeRetouchStroke.points.add(new float[]{nx, ny});
            il.markDirty();
            refreshCanvas();
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            activeRetouchStroke = null;
            il.markDirty();
            refreshCanvas();
            if (listener != null) listener.onDocumentMutated(true);
        }
        return true;
    }

    private boolean handleMaskBrushTouch(float dx, float dy, int action) {
        LayerItem sel = document.getSelectedLayer();
        if (sel == null) return false;
        LayerMask mask = sel.layerMask;
        mask.mode = LayerMask.MODE_BRUSH;

        float halfW = Math.max(20f, sel.lastHalfWidth);
        float halfH = Math.max(20f, sel.lastHalfHeight);
        float nx = Math.max(0f, Math.min(1f, 0.5f + (dx - sel.centerX) / (halfW * 2f)));
        float ny = Math.max(0f, Math.min(1f, 0.5f + (dy - sel.centerY) / (halfH * 2f)));

        if (action == MotionEvent.ACTION_DOWN) {
            activeMaskStroke = new LayerMask.MaskStroke();
            activeMaskStroke.reveal = maskRevealMode;
            activeMaskStroke.radius = maskBrushRadius;
            activeMaskStroke.points.add(new float[]{nx, ny});
            mask.strokes.add(activeMaskStroke);
            sel.markDirty();
            refreshCanvas();
        } else if (action == MotionEvent.ACTION_MOVE && activeMaskStroke != null) {
            activeMaskStroke.points.add(new float[]{nx, ny});
            sel.markDirty();
            refreshCanvas();
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            activeMaskStroke = null;
            sel.markDirty();
            refreshCanvas();
            if (listener != null) listener.onDocumentMutated(true);
        }
        return true;
    }

    private boolean handleTransformTouch(float vx, float vy, float dx, float dy, int action) {
        LayerItem sel = document.getSelectedLayer();

        if (action == MotionEvent.ACTION_DOWN) {
            snapLineV = false;
            snapLineH = false;
            dragSubMode = 0;

            if (sel != null && sel.visible && !sel.locked) {
                float docScale = stageRect.width() / Math.max(1f, document.canvasWidth);
                float[] cv = docToView(sel.centerX, sel.centerY);
                float hw = Math.max(22f, sel.lastHalfWidth * docScale);
                float hh = Math.max(22f, sel.lastHalfHeight * docScale);

                if (sel.perspectiveEnabled) {
                    float left = cv[0] - hw, top = cv[1] - hh, w = hw * 2f, h = hh * 2f;
                    for (int i = 0; i < 4; i++) {
                        float px = left + sel.perspectiveQuad[i * 2] * w;
                        float py = top + sel.perspectiveQuad[i * 2 + 1] * h;
                        if (Math.hypot(vx - px, vy - py) < LiquidGlassTheme.dp(getContext(), 26f)) {
                            dragSubMode = 3;
                            activeIndex = i;
                            return true;
                        }
                    }
                } else {
                    // Check bottom-right rotated corner handle
                    double rad = Math.toRadians(sel.rotationZ);
                    float hx = cv[0] + (float) (hw * Math.cos(rad) - hh * Math.sin(rad));
                    float hy = cv[1] + (float) (hw * Math.sin(rad) + hh * Math.cos(rad));
                    if (Math.hypot(vx - hx, vy - hy) < LiquidGlassTheme.dp(getContext(), 28f)) {
                        dragSubMode = 2;
                        origScale = sel.scale;
                        origRotZ = sel.rotationZ;
                        origDist = Math.max(10f, (float) Math.hypot(dx - sel.centerX, dy - sel.centerY));
                        origAngle = (float) Math.toDegrees(Math.atan2(dy - sel.centerY, dx - sel.centerX));
                        return true;
                    }
                }
            }

            LayerItem hit = hitTestTopLayer(dx, dy);
            if (hit != null) {
                document.selectedLayerId = hit.id;
                if (listener != null) listener.onLayerSelected(hit);
                if (!hit.locked) {
                    dragSubMode = 1;
                    downDocX = dx;
                    downDocY = dy;
                    origLayerX = hit.centerX;
                    origLayerY = hit.centerY;
                }
                invalidate();
                return true;
            } else {
                document.selectedLayerId = null;
                if (listener != null) listener.onLayerSelected(null);
                invalidate();
                return true;
            }
        } else if (action == MotionEvent.ACTION_MOVE && sel != null && !sel.locked) {
            if (dragSubMode == 1) {
                float nx = origLayerX + (dx - downDocX);
                float ny = origLayerY + (dy - downDocY);
                snapLineV = false;
                snapLineH = false;
                if (snapGuidesEnabled) {
                    float midX = document.canvasWidth * 0.5f;
                    float midY = document.canvasHeight * 0.5f;
                    if (Math.abs(nx - midX) < 14f) { nx = midX; snapLineV = true; }
                    if (Math.abs(ny - midY) < 14f) { ny = midY; snapLineH = true; }
                }
                sel.centerX = nx;
                sel.centerY = ny;
                refreshCanvas();
                return true;
            } else if (dragSubMode == 2) {
                float curDist = Math.max(10f, (float) Math.hypot(dx - sel.centerX, dy - sel.centerY));
                float curAngle = (float) Math.toDegrees(Math.atan2(dy - sel.centerY, dx - sel.centerX));
                sel.scale = Math.max(0.12f, Math.min(8f, origScale * (curDist / origDist)));
                sel.rotationZ = origRotZ + (curAngle - origAngle);
                refreshCanvas();
                return true;
            } else if (dragSubMode == 3 && activeIndex >= 0) {
                float hw = Math.max(20f, sel.lastHalfWidth);
                float hh = Math.max(20f, sel.lastHalfHeight);
                float qx = (dx - (sel.centerX - hw)) / (hw * 2f);
                float qy = (dy - (sel.centerY - hh)) / (hh * 2f);
                sel.perspectiveQuad[activeIndex * 2] = Math.max(-0.6f, Math.min(1.6f, qx));
                sel.perspectiveQuad[activeIndex * 2 + 1] = Math.max(-0.6f, Math.min(1.6f, qy));
                refreshCanvas();
                return true;
            }
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            snapLineV = false;
            snapLineH = false;
            if (dragSubMode != 0 && listener != null) {
                listener.onDocumentMutated(true);
            }
            dragSubMode = 0;
            activeIndex = -1;
            invalidate();
        }
        return true;
    }

    private LayerItem hitTestTopLayer(float docX, float docY) {
        if (document == null) return null;
        for (int i = document.layers.size() - 1; i >= 0; i--) {
            LayerItem l = document.layers.get(i);
            if (!l.visible) continue;
            float hw = Math.max(36f, l.lastHalfWidth);
            float hh = Math.max(36f, l.lastHalfHeight);
            if (Math.abs(docX - l.centerX) <= hw && Math.abs(docY - l.centerY) <= hh) {
                return l;
            }
        }
        return null;
    }

    private float[] viewToDoc(float vx, float vy) {
        if (stageRect.width() <= 1f || document == null) return new float[]{0f, 0f};
        float dx = ((vx - stageRect.left) / stageRect.width()) * document.canvasWidth;
        float dy = ((vy - stageRect.top) / stageRect.height()) * document.canvasHeight;
        return new float[]{dx, dy};
    }

    private float[] docToView(float dx, float dy) {
        if (document == null) return new float[]{0f, 0f};
        float vx = stageRect.left + (dx / Math.max(1f, document.canvasWidth)) * stageRect.width();
        float vy = stageRect.top + (dy / Math.max(1f, document.canvasHeight)) * stageRect.height();
        return new float[]{vx, vy};
    }
}
