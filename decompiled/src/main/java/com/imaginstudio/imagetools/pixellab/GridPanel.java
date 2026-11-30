package com.imaginstudio.imagetools.pixellab;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.controls.functions.Line2D;

public class GridPanel extends View {
    MarkerList HorizontalMarkers = new MarkerList(true);
    MarkerList VerticalMarkers = new MarkerList(false);
    OnGridUpdated controlsListener = null;
    float dX;
    float dY;
    boolean gridEnabled = false;
    float halfCircleRad = commonFuncs.dpToPx(10);
    float markerSelectionRad = commonFuncs.dpToPx(15);
    Paint pntMarker = new Paint(1);
    Paint pntMarkerSelected = new Paint(1);
    Paint pntMarkerSnap = new Paint(1);
    Paint pntMarkerStroke = new Paint(1);
    float prevX;
    float prevY;
    float remainderH = 0.0f;
    float remainderV = 0.0f;
    Marker selectedMarker = null;
    public boolean selectionEnabled = false;
    boolean snapEnabled = false;
    float snapRad = commonFuncs.dpToPx(10);
    Marker snappedToHor = null;
    Marker snappedToVer = null;

    public interface OnGridUpdated {
        void gridSelectionToggled(boolean z);

        void gridSnapToggled(boolean z);

        void gridToggled(boolean z);
    }

    public void toggle() {
        toggle(!this.gridEnabled);
    }

    public void toggle(boolean z) {
        this.gridEnabled = z;
        setVisibility(z ? 0 : 8);
        OnGridUpdated onGridUpdated = this.controlsListener;
        if (onGridUpdated != null) {
            onGridUpdated.gridToggled(this.gridEnabled);
        }
        if (!this.gridEnabled) {
            this.selectionEnabled = false;
            OnGridUpdated onGridUpdated2 = this.controlsListener;
            if (onGridUpdated2 != null) {
                onGridUpdated2.gridSelectionToggled(false);
            }
        }
    }

    public void startNewFromDialog(String str, String str2) {
        int i;
        int i2 = 3;
        try {
            i = Integer.parseInt(str);
        } catch (Exception unused) {
            i = 3;
        }
        try {
            i2 = Integer.parseInt(str2);
        } catch (Exception unused2) {
        }
        int max = Math.max(0, Math.min(i, 100));
        int max2 = Math.max(0, Math.min(i2, 100));
        int i3 = 1;
        if (max == max2 && max2 == 0) {
            max = 1;
            max2 = 1;
        }
        this.HorizontalMarkers.clear();
        this.VerticalMarkers.clear();
        if (max != 0) {
            float f = 1.0f / ((float) (max + 1));
            float[] fArr = new float[max];
            int i4 = 1;
            while (true) {
                int i5 = i4 - 1;
                if (i5 >= max) {
                    break;
                }
                fArr[i5] = ((float) i4) * f;
                i4++;
            }
            this.HorizontalMarkers.addRelativePos(fArr);
        }
        if (max2 != 0) {
            float f2 = 1.0f / ((float) (max2 + 1));
            float[] fArr2 = new float[max2];
            while (true) {
                int i6 = i3 - 1;
                if (i6 >= max2) {
                    break;
                }
                fArr2[i6] = ((float) i3) * f2;
                i3++;
            }
            this.VerticalMarkers.addRelativePos(fArr2);
        }
        invalidate();
    }

    public void setControlsListener(OnGridUpdated onGridUpdated) {
        this.controlsListener = onGridUpdated;
    }

    public GridPanel(Context context) {
        super(context);
        this.HorizontalMarkers.addRelativePos(0.25f, 0.5f, 0.75f);
        this.VerticalMarkers.addRelativePos(0.25f, 0.5f, 0.75f);
        selectMarker(this.HorizontalMarkers.find(0.5f));
        this.pntMarker.setStrokeWidth(commonFuncs.dpToPx(1));
        this.pntMarker.setColor(-1);
        this.pntMarkerStroke.setStrokeWidth(commonFuncs.dpToPx(2));
        this.pntMarkerStroke.setColor(Color.argb(60, 0, 0, 0));
        this.pntMarkerSelected.setStrokeWidth(commonFuncs.dpToPx(3));
        this.pntMarkerSelected.setColor(Color.parseColor("#C8ff9800"));
        this.pntMarkerSnap.setStrokeWidth(commonFuncs.dpToPx(3));
        this.pntMarkerSnap.setColor(Color.parseColor("#C8f44336"));
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        makeSureSomethingIsSelected();
        Canvas canvas2 = canvas;
        this.VerticalMarkers.draw(canvas2, this.pntMarker, this.pntMarkerStroke, this.pntMarkerSelected, this.pntMarkerSnap, this.selectionEnabled);
        this.HorizontalMarkers.draw(canvas2, this.pntMarker, this.pntMarkerStroke, this.pntMarkerSelected, this.pntMarkerSnap, this.selectionEnabled);
    }

    /* access modifiers changed from: package-private */
    public boolean findAndSelectMarker(float f, float f2) {
        Marker marker = this.selectedMarker;
        Marker atPos = this.HorizontalMarkers.getAtPos(f2, this.markerSelectionRad);
        Marker atPos2 = this.VerticalMarkers.getAtPos(f, this.markerSelectionRad);
        if (atPos != null && atPos2 != null) {
            if (Math.abs(atPos2.getAbsPos() - f) < Math.abs(atPos.getAbsPos() - f2)) {
                atPos = atPos2;
            }
            selectMarker(atPos);
        } else if (atPos2 == null) {
            selectMarker(atPos);
        } else {
            selectMarker(atPos2);
        }
        return marker != this.selectedMarker;
    }

    /* access modifiers changed from: package-private */
    public MarkerList getContainer(Marker marker) {
        return (marker == null || marker.isHorizontal) ? this.HorizontalMarkers : this.VerticalMarkers;
    }

    /* access modifiers changed from: package-private */
    public void currentlySnappingTo(Marker marker, boolean z) {
        this.snappedToHor = z ? marker : this.snappedToHor;
        if (z) {
            marker = this.snappedToVer;
        }
        this.snappedToVer = marker;
        invalidate();
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        makeSureSomethingIsSelected();
        if (!this.selectionEnabled) {
            return false;
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.prevX = x;
            this.prevY = y;
            this.dX = 0.0f;
            this.dY = 0.0f;
            if (!findAndSelectMarker(x, y)) {
                return true;
            }
            invalidate();
            return true;
        } else if (actionMasked != 2) {
            return true;
        } else {
            this.dX = x - this.prevX;
            this.dY = y - this.prevY;
            this.prevX = x;
            this.prevY = y;
            Marker marker = this.selectedMarker;
            if (marker == null) {
                return true;
            }
            MarkerList container = getContainer(marker);
            Marker marker2 = this.selectedMarker;
            container.moveBy(marker2, marker2.isHorizontal ? this.dY : this.dX);
            invalidate();
            return true;
        }
    }

    /* access modifiers changed from: private */
    public void selectMarker(Marker marker) {
        if (marker != null) {
            this.selectedMarker = marker;
        }
    }

    public void toggleSelection(boolean z) {
        this.selectionEnabled = z;
        OnGridUpdated onGridUpdated = this.controlsListener;
        if (onGridUpdated != null) {
            onGridUpdated.gridSelectionToggled(z);
        }
        invalidate();
    }

    public void setSnap(boolean z) {
        OnGridUpdated onGridUpdated = this.controlsListener;
        if (onGridUpdated != null) {
            onGridUpdated.gridSnapToggled(z);
        }
        this.snapEnabled = z;
    }

    public boolean isSnapEnabled() {
        return this.snapEnabled;
    }

    public void remMarker() {
        Marker marker = this.selectedMarker;
        if (marker != null) {
            getContainer(marker).remove(this.selectedMarker, true);
            if (this.selectedMarker == null) {
                toggle();
                this.HorizontalMarkers.addRelativePos(0.25f, 0.5f, 0.75f);
                this.VerticalMarkers.addRelativePos(0.25f, 0.5f, 0.75f);
                toggle(false);
                return;
            }
            invalidate();
        }
    }

    public void addVertical() {
        this.VerticalMarkers.addAfterSelected();
        invalidate();
    }

    public void addHorizontal() {
        this.HorizontalMarkers.addAfterSelected();
        invalidate();
    }

    /* access modifiers changed from: private */
    public void makeSureSomethingIsSelected() {
        if (this.selectedMarker == null) {
            Marker last = this.HorizontalMarkers.getLast();
            this.selectedMarker = last;
            if (last == null) {
                this.selectedMarker = this.VerticalMarkers.getLast();
            }
        }
    }

    public float snapPos(float f, float f2, boolean z, boolean z2) {
        if (this.snapEnabled && this.gridEnabled) {
            MarkerList markerList = z ? this.VerticalMarkers : this.HorizontalMarkers;
            Marker atPos = markerList.getAtPos(f + f2, this.snapRad);
            currentlySnappingTo(atPos, z);
            if (!z2) {
                if (atPos != null) {
                    return atPos.getAbsPos() - f2;
                }
            } else if (atPos == null) {
                resetCurrentRemainder(z);
                return f;
            } else {
                if (markerList.getAtPos(atPos.getAbsPos() + (z ? this.remainderH : this.remainderV), this.snapRad) != atPos) {
                    float absPos = (atPos.getAbsPos() + (z ? this.remainderH : this.remainderV)) - f2;
                    resetCurrentRemainder(z);
                    return absPos;
                }
                float absPos2 = atPos.getAbsPos() - f2;
                offsetCurrentRemainder(z, f - absPos2);
                return absPos2;
            }
        }
        return f;
    }

    /* access modifiers changed from: package-private */
    public void offsetCurrentRemainder(boolean z, float f) {
        this.remainderH += z ? f : 0.0f;
        float f2 = this.remainderV;
        if (z) {
            f = 0.0f;
        }
        this.remainderV = f2 + f;
    }

    /* access modifiers changed from: package-private */
    public void resetCurrentRemainder(boolean z) {
        float f = 0.0f;
        this.remainderH = z ? 0.0f : this.remainderH;
        if (z) {
            f = this.remainderV;
        }
        this.remainderV = f;
    }

    public void actionUp() {
        this.remainderV = 0.0f;
        this.remainderH = 0.0f;
        this.snappedToVer = null;
        this.snappedToHor = null;
        invalidate();
    }

    public float getCurrentMarkerPosition() {
        Marker marker = this.selectedMarker;
        if (marker == null) {
            return 0.0f;
        }
        return marker.getRelPos();
    }

    public void setCurrentMarkerPosition(float f) {
        Marker marker = this.selectedMarker;
        if (marker != null) {
            getContainer(marker).move(this.selectedMarker, f, true);
            invalidate();
        }
    }

    class Marker {
        boolean isHorizontal;
        Marker next = null;
        private float relPos;

        public void setPos(float f) {
            this.relPos = Math.max(Math.min(f, 1.0f), 0.0f);
        }

        public float getRelPos() {
            return this.relPos;
        }

        public float getAbsPos() {
            return ((float) (this.isHorizontal ? GridPanel.this.getHeight() : GridPanel.this.getWidth())) * this.relPos;
        }

        public Marker(float f, boolean z) {
            this.relPos = Math.max(Math.min(f, 1.0f), 0.0f);
            this.isHorizontal = z;
        }
    }

    class MarkerList {
        Marker first = null;
        boolean isHorizontalList;

        public MarkerList(boolean z) {
            this.isHorizontalList = z;
        }

        public Marker getLast() {
            Marker marker = this.first;
            while (marker != null && marker.next != null) {
                marker = marker.next;
            }
            return marker;
        }

        /* access modifiers changed from: private */
        /* JADX WARNING: Removed duplicated region for block: B:13:0x0029  */
        /* JADX WARNING: Removed duplicated region for block: B:14:0x0030  */
        /* JADX WARNING: Removed duplicated region for block: B:8:0x001d  */
        /* JADX WARNING: Removed duplicated region for block: B:9:0x0022  */
        public void addAfterSelected() {
            Marker marker;
            if (GridPanel.this.selectedMarker != null) {
                GridPanel gridPanel = GridPanel.this;
                if (gridPanel.getContainer(gridPanel.selectedMarker) != this) {
                    marker = getLast();
                    GridPanel.this.selectMarker(addRelativePos(((marker == null ? marker.getRelPos() : 0.0f) + ((marker == null || marker.next == null) ? 1.0f : marker.next.getRelPos())) * 0.5f));
                }
            }
            marker = GridPanel.this.selectedMarker;
            GridPanel.this.selectMarker(addRelativePos(((marker == null ? marker.getRelPos() : 0.0f) + ((marker == null || marker.next == null) ? 1.0f : marker.next.getRelPos())) * 0.5f));
        }

        /* access modifiers changed from: package-private */
        public boolean checkIfValidRect() {
            return GridPanel.this.getWidth() > 0 && GridPanel.this.getHeight() > 0;
        }

        /* access modifiers changed from: package-private */
        public void move(Marker marker, float f, boolean z) {
            if (checkIfValidRect() && remove(marker, false)) {
                if (!z) {
                    f /= (float) (this.isHorizontalList ? GridPanel.this.getHeight() : GridPanel.this.getWidth());
                }
                marker.setPos(f);
                add(marker);
            }
        }

        /* access modifiers changed from: package-private */
        public void moveBy(Marker marker, float f) {
            move(marker, marker.getAbsPos() + f, false);
        }

        /* access modifiers changed from: package-private */
        public boolean remove(Marker marker, boolean z) {
            Marker marker2;
            Marker marker3 = this.first;
            if (marker3 == marker) {
                this.first = marker3.next;
                marker2 = null;
            } else {
                while (marker3 != null && marker3.next != marker) {
                    marker3 = marker3.next;
                }
                if (marker3 == null) {
                    return false;
                }
                marker3.next = marker.next;
                marker2 = marker3;
            }
            if (!z) {
                return true;
            }
            if (GridPanel.this.selectedMarker != null) {
                GridPanel gridPanel = GridPanel.this;
                if (gridPanel.selectedMarker.next != null) {
                    marker2 = GridPanel.this.selectedMarker.next;
                }
                gridPanel.selectedMarker = marker2;
            }
            GridPanel.this.makeSureSomethingIsSelected();
            return true;
        }

        public Marker getAtPos(float f, float f2) {
            Marker marker = this.first;
            if (marker == null) {
                return null;
            }
            float abs = Math.abs(marker.getAbsPos() - f);
            while (marker.next != null) {
                float abs2 = Math.abs(marker.next.getAbsPos() - f);
                if (abs2 > abs) {
                    break;
                }
                marker = marker.next;
                abs = abs2;
            }
            if (Math.abs(marker.getAbsPos() - f) <= f2) {
                return marker;
            }
            return null;
        }

        /* access modifiers changed from: private */
        public void addRelativePos(float... fArr) {
            for (float addRelativePos : fArr) {
                addRelativePos(addRelativePos);
            }
        }

        private Marker addRelativePos(float f) {
            Marker marker = new Marker(f, this.isHorizontalList);
            add(marker);
            return marker;
        }

        public void clear() {
            this.first = null;
        }

        private void add(Marker marker) {
            if (this.first == null) {
                this.first = marker;
            } else if (marker.getRelPos() <= this.first.getRelPos()) {
                marker.next = this.first;
                this.first = marker;
            } else {
                Marker marker2 = this.first;
                while (marker2.next != null && marker2.next.getRelPos() <= marker.getRelPos()) {
                    marker2 = marker2.next;
                }
                Marker marker3 = marker2.next;
                marker2.next = marker;
                marker.next = marker3;
            }
        }

        public void draw(Canvas canvas, Paint paint, Paint paint2, Paint paint3, Paint paint4, boolean z) {
            float width = (float) (this.isHorizontalList ? GridPanel.this.getWidth() : GridPanel.this.getHeight());
            Marker marker = this.first;
            Line2D line2D = new Line2D();
            for (Marker marker2 = marker; marker2 != null; marker2 = marker2.next) {
                float f = 0.0f;
                float absPos = this.isHorizontalList ? 0.0f : marker2.getAbsPos();
                if (this.isHorizontalList) {
                    f = marker2.getAbsPos();
                }
                line2D.set(absPos, f, this.isHorizontalList ? width : marker2.getAbsPos(), this.isHorizontalList ? marker2.getAbsPos() : width);
                canvas.drawLine(line2D.getX1(), line2D.getY1(), line2D.getX2(), line2D.getY2(), paint2);
                if (marker2 == GridPanel.this.snappedToHor || marker2 == GridPanel.this.snappedToVer) {
                    canvas.drawLine(line2D.getX1(), line2D.getY1(), line2D.getX2(), line2D.getY2(), paint4);
                }
                if (marker2 == GridPanel.this.selectedMarker && z) {
                    canvas.drawLine(line2D.getX1(), line2D.getY1(), line2D.getX2(), line2D.getY2(), paint3);
                }
                canvas.drawLine(line2D.getX1(), line2D.getY1(), line2D.getX2(), line2D.getY2(), paint);
                if (GridPanel.this.selectionEnabled) {
                    canvas.drawCircle(line2D.getX1(), line2D.getY1(), GridPanel.this.halfCircleRad * 1.1f, paint2);
                    canvas.drawCircle(line2D.getX1(), line2D.getY1(), GridPanel.this.halfCircleRad, paint);
                    canvas.drawCircle(line2D.getX2(), line2D.getY2(), GridPanel.this.halfCircleRad * 1.1f, paint2);
                    canvas.drawCircle(line2D.getX2(), line2D.getY2(), GridPanel.this.halfCircleRad, paint);
                }
            }
        }

        private Marker find_r(Marker marker, float f) {
            if (marker == null) {
                return null;
            }
            return marker.getRelPos() == f ? marker : find_r(marker.next, f);
        }

        public Marker find(float f) {
            return find_r(this.first, f);
        }
    }
}
