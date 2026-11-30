package com.imaginstudio.imagetools.pixellab.ImageInfo;

import android.graphics.Bitmap;
import android.graphics.PointF;
import android.widget.FrameLayout;
import android.widget.ScrollView;
import com.imaginstudio.imagetools.pixellab.GridPanel;
import com.imaginstudio.imagetools.pixellab.Image.BackgroundImageHolder;
import com.imaginstudio.imagetools.pixellab.ZoomWidget;
import com.imaginstudio.imagetools.pixellab.textContainer;

public class displayInfo {
    private GridPanel gridPanel;
    BackgroundImageHolder imageHolder;
    private ScrollView layerHolderScroll;
    FrameLayout previewPanel;
    private textContainer textContain;
    ZoomWidget zoom_widget;

    public displayInfo(FrameLayout frameLayout, ZoomWidget zoomWidget) {
        this.previewPanel = frameLayout;
        this.zoom_widget = zoomWidget;
    }

    public void setBgLayout(BackgroundImageHolder backgroundImageHolder) {
        this.imageHolder = backgroundImageHolder;
    }

    public boolean safetyCheck() {
        return this.previewPanel != null;
    }

    public int getContainerHeight() {
        return Math.max(1, this.previewPanel.getHeight());
    }

    public int getContainerWidth() {
        return Math.max(1, this.previewPanel.getWidth());
    }

    public float getZoomFactor() {
        ZoomWidget zoomWidget = this.zoom_widget;
        if (zoomWidget != null) {
            return Math.max(zoomWidget.getZoomFactor(), 1.0f);
        }
        return 1.0f;
    }

    public PointF getViewOrigin() {
        ZoomWidget zoomWidget = this.zoom_widget;
        return zoomWidget != null ? zoomWidget.getViewOrigin() : new PointF(0.0f, 0.0f);
    }

    public ScrollView getLayerHolderScroll() {
        return this.layerHolderScroll;
    }

    public void setLayerHolderScroll(ScrollView scrollView) {
        this.layerHolderScroll = scrollView;
    }

    public void setTextContain(textContainer textcontainer) {
        this.textContain = textcontainer;
    }

    public textContainer getTextContain() {
        return this.textContain;
    }

    public void setGridPanel(GridPanel gridPanel2) {
        this.gridPanel = gridPanel2;
    }

    public Bitmap getUsedBitmapBg() {
        BackgroundImageHolder backgroundImageHolder = this.imageHolder;
        if (backgroundImageHolder != null) {
            return backgroundImageHolder.getCurrentBitmap();
        }
        return null;
    }

    public CurrImage getUsedImageInfoBg() {
        BackgroundImageHolder backgroundImageHolder = this.imageHolder;
        if (backgroundImageHolder != null) {
            return backgroundImageHolder.getUsedImage();
        }
        return null;
    }

    public float snapPosY(float f, float f2, boolean z) {
        GridPanel gridPanel2 = this.gridPanel;
        return gridPanel2 != null ? gridPanel2.snapPos(f, f2, false, z) : f;
    }

    public float snapPosY(float f, boolean z) {
        return snapPosY(f, 0.0f, z);
    }

    public float snapPosX(float f, float f2, boolean z) {
        GridPanel gridPanel2 = this.gridPanel;
        return gridPanel2 != null ? gridPanel2.snapPos(f, f2, true, z) : f;
    }

    public float snapPosX(float f, boolean z) {
        return snapPosX(f, 0.0f, z);
    }

    public void motionActionUp() {
        GridPanel gridPanel2 = this.gridPanel;
        if (gridPanel2 != null) {
            gridPanel2.actionUp();
        }
    }

    public boolean snapEnabled() {
        GridPanel gridPanel2 = this.gridPanel;
        if (gridPanel2 == null) {
            return false;
        }
        return gridPanel2.isSnapEnabled();
    }
}
