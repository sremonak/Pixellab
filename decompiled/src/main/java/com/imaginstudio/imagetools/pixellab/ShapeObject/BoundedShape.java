package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.graphics.Path;
import android.graphics.Point;
import android.graphics.RectF;

public class BoundedShape {
    public handlesToggle activeHandles = new handlesToggle();
    public int aspectX = 1;
    public int aspectY = 1;
    public ShapeLabel currShapeLabel = ShapeLabel.rect;
    Path currentPath;
    boolean isPreview;
    public int rect_roundedCorners = 0;

    public enum ShapeLabel {
        rect,
        oval,
        arc,
        arrow,
        tri1,
        tri2,
        star,
        heart,
        lightning,
        diamond,
        pent,
        hex,
        bubble1,
        bubble2,
        bubble3,
        darrow,
        varrow,
        oct,
        exit,
        post,
        cpost,
        drop
    }

    public BoundedShape(ShapeLabel shapeLabel, boolean z) {
        this.currShapeLabel = shapeLabel;
        this.isPreview = z;
        setAspect();
        setHandles();
        this.currentPath = new Path();
    }

    public void setShape(ShapeLabel shapeLabel) {
        this.currShapeLabel = shapeLabel;
        setAspect();
        this.activeHandles.toggleAll(true);
        setHandles();
        this.currentPath.reset();
    }

    public RectF getInitialArea(int i, int i2, boolean z) {
        if (i == 0 || i2 == 0) {
            i = 1;
            i2 = 1;
        }
        float min = Math.min(((float) i) / ((float) this.aspectX), ((float) i2) / ((float) this.aspectY));
        RectF rectF = new RectF(0.0f, 0.0f, ((float) this.aspectX) * min, ((float) this.aspectY) * min);
        if (z) {
            rectF.right /= 2.0f;
            rectF.bottom /= 2.0f;
        }
        Point point = new Point(i / 2, i2 / 2);
        rectF.offset(((float) point.x) - rectF.centerX(), ((float) point.y) - rectF.centerY());
        return rectF;
    }

    private void addPointsToPath(float[] fArr, float[] fArr2, float f, float f2, boolean z) {
        int min = Math.min(fArr.length, fArr2.length);
        if (min > 1) {
            for (int i = 0; i < min; i++) {
                if (i == 0) {
                    this.currentPath.moveTo(fArr[i] * f, fArr2[i] * f2);
                } else {
                    this.currentPath.lineTo(fArr[i] * f, fArr2[i] * f2);
                }
            }
            if (z) {
                this.currentPath.close();
            }
        }
    }

    private void addPointsToPath(float[] fArr, float[] fArr2, float f, float f2) {
        addPointsToPath(fArr, fArr2, f, f2, true);
    }

    private void setAspect() {
        this.aspectX = 1;
        this.aspectY = 1;
        switch (AnonymousClass1.$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[this.currShapeLabel.ordinal()]) {
            case 1:
            case 2:
                this.aspectX = 26;
                this.aspectY = 5;
                return;
            case 3:
                this.aspectX = 5;
                this.aspectY = 26;
                return;
            case 4:
                this.aspectX = 9;
                this.aspectY = 7;
                return;
            case 5:
                this.aspectX = 19;
                this.aspectY = 17;
                return;
            case 6:
            case 7:
                this.aspectX = 3;
                this.aspectY = 1;
                return;
            case 8:
                this.aspectX = 2;
                this.aspectY = 1;
                return;
            default:
                return;
        }
    }

    /* renamed from: com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape$1  reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel;

        /* JADX WARNING: Can't wrap try/catch for region: R(44:0|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|23|24|25|26|27|28|29|30|31|32|33|34|35|36|37|38|39|40|41|42|(3:43|44|46)) */
        /* JADX WARNING: Can't wrap try/catch for region: R(46:0|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|23|24|25|26|27|28|29|30|31|32|33|34|35|36|37|38|39|40|41|42|43|44|46) */
        /* JADX WARNING: Failed to process nested try/catch */
        /* JADX WARNING: Missing exception handler attribute for start block: B:11:0x003e */
        /* JADX WARNING: Missing exception handler attribute for start block: B:13:0x0049 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:15:0x0054 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:17:0x0060 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:19:0x006c */
        /* JADX WARNING: Missing exception handler attribute for start block: B:21:0x0078 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:23:0x0084 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:25:0x0090 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:27:0x009c */
        /* JADX WARNING: Missing exception handler attribute for start block: B:29:0x00a8 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:31:0x00b4 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:33:0x00c0 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:35:0x00cc */
        /* JADX WARNING: Missing exception handler attribute for start block: B:37:0x00d8 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:39:0x00e4 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:3:0x0012 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:41:0x00f0 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:43:0x00fc */
        /* JADX WARNING: Missing exception handler attribute for start block: B:5:0x001d */
        /* JADX WARNING: Missing exception handler attribute for start block: B:7:0x0028 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:9:0x0033 */
        static {
            int[] iArr = new int[ShapeLabel.values().length];
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel = iArr;
            iArr[ShapeLabel.arrow.ordinal()] = 1;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.darrow.ordinal()] = 2;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.varrow.ordinal()] = 3;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.bubble1.ordinal()] = 4;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.bubble2.ordinal()] = 5;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.post.ordinal()] = 6;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.cpost.ordinal()] = 7;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.arc.ordinal()] = 8;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.tri1.ordinal()] = 9;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.tri2.ordinal()] = 10;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.oval.ordinal()] = 11;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.rect.ordinal()] = 12;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.star.ordinal()] = 13;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.heart.ordinal()] = 14;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.lightning.ordinal()] = 15;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.diamond.ordinal()] = 16;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.pent.ordinal()] = 17;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.hex.ordinal()] = 18;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.bubble3.ordinal()] = 19;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.oct.ordinal()] = 20;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.exit.ordinal()] = 21;
            try {
                $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[ShapeLabel.drop.ordinal()] = 22;
            } catch (NoSuchFieldError unused) {
            }
        }
    }

    private void setHandles() {
        int i = AnonymousClass1.$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[this.currShapeLabel.ordinal()];
        if (i == 1 || i == 2 || i == 3) {
            this.activeHandles.toggleAll(false);
            this.activeHandles.active_1H = true;
            this.activeHandles.active_H1 = true;
            return;
        }
        switch (i) {
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
                this.activeHandles.active_00 = false;
                this.activeHandles.active_01 = false;
                this.activeHandles.active_10 = false;
                return;
            default:
                this.activeHandles.applyPreset1();
                return;
        }
    }

    public Path getPath(RectF rectF) {
        RectF rectF2;
        this.currentPath.reset();
        if (this.isPreview) {
            float min = Math.min(rectF.width() / ((float) this.aspectX), rectF.height() / ((float) this.aspectY));
            RectF rectF3 = new RectF(0.0f, 0.0f, ((float) this.aspectX) * min, min * ((float) this.aspectY));
            rectF3.offset(rectF.centerX() - rectF3.centerX(), rectF.centerY() - rectF3.centerY());
            rectF2 = rectF3;
        } else {
            rectF2 = rectF;
        }
        float width = rectF2.width();
        float height = rectF2.height();
        switch (AnonymousClass1.$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[this.currShapeLabel.ordinal()]) {
            case 1:
                float max = Math.max(width - height, width / 2.0f);
                float f = height * 0.25f;
                this.currentPath.moveTo(0.0f, f);
                this.currentPath.lineTo(max, f);
                this.currentPath.lineTo(max, 0.0f);
                this.currentPath.lineTo(width, height * 0.5f);
                this.currentPath.lineTo(max, height);
                float f2 = height * 0.75f;
                this.currentPath.lineTo(max, f2);
                this.currentPath.lineTo(0.0f, f2);
                this.currentPath.close();
                break;
            case 2:
                float min2 = Math.min(height, width * 0.375f);
                float f3 = height * 0.5f;
                this.currentPath.moveTo(0.0f, f3);
                this.currentPath.lineTo(min2, 0.0f);
                float f4 = height * 0.25f;
                this.currentPath.lineTo(min2, f4);
                float f5 = width - min2;
                this.currentPath.lineTo(f5, f4);
                this.currentPath.lineTo(f5, 0.0f);
                this.currentPath.lineTo(width, f3);
                this.currentPath.lineTo(f5, height);
                float f6 = height * 0.75f;
                this.currentPath.lineTo(f5, f6);
                this.currentPath.lineTo(min2, f6);
                this.currentPath.lineTo(min2, height);
                this.currentPath.close();
                break;
            case 3:
                float max2 = Math.max(height - width, height / 2.0f);
                float f7 = width * 0.25f;
                this.currentPath.moveTo(f7, 0.0f);
                this.currentPath.lineTo(f7, max2);
                this.currentPath.lineTo(0.0f, max2);
                this.currentPath.lineTo(width * 0.5f, height);
                this.currentPath.lineTo(width, max2);
                float f8 = width * 0.75f;
                this.currentPath.lineTo(f8, max2);
                this.currentPath.lineTo(f8, 0.0f);
                this.currentPath.close();
                break;
            case 4:
                addPointsToPath(new float[]{0.0f, 1.0f, 1.0f, 0.41f, 0.13f, 0.17f, 0.0f}, new float[]{0.0f, 0.0f, 0.8f, 0.8f, 1.0f, 0.8f, 0.8f}, width, height);
                break;
            case 5:
                float f9 = width * 0.1f;
                float f10 = height * 0.8f;
                this.currentPath.moveTo(f9, f10);
                float f11 = height * 0.67f;
                float f12 = f9;
                this.currentPath.cubicTo(f12, height * 0.73f, width * 0.05f, f11, width * 0.03f, height * 0.6f);
                float f13 = height * 0.47f;
                float f14 = width * 0.02f;
                this.currentPath.cubicTo(width * -0.02f, f13, f14, height * 0.3f, width * 0.08f, height * 0.21f);
                float f15 = width * 0.23f;
                this.currentPath.cubicTo(f15, height * 0.0f, width * 0.56f, height * -0.04f, width * 0.73f, 0.05f * height);
                float f16 = width * 1.0f;
                this.currentPath.cubicTo(width * 0.88f, height * 0.12f, f16, height * 0.27f, f16, f13);
                this.currentPath.cubicTo(f16, f11, width * 0.86f, 0.83f * height, width * 0.69f, height * 0.89f);
                this.currentPath.cubicTo(width * 0.51f, height * 0.95f, width * 0.34f, height * 0.9f, f15, height * 0.92f);
                this.currentPath.cubicTo(width * 0.14f, height * 0.93f, width * 0.09f, height * 0.97f, f14, height * 0.99f);
                float f17 = f12;
                this.currentPath.cubicTo(width * 0.04f, height * 0.94f, f17, height * 0.86f, f12, f10);
                break;
            case 6:
                float min3 = 1.0f - Math.min(height / (width * 2.0f), 0.375f);
                addPointsToPath(new float[]{0.0f, min3, 1.0f, min3, 0.0f}, new float[]{0.0f, 0.0f, 0.5f, 1.0f, 1.0f}, width, height);
                break;
            case 7:
                float min4 = Math.min(height / (width * 2.0f), 0.375f);
                float f18 = 1.0f - min4;
                addPointsToPath(new float[]{min4, f18, 1.0f, f18, min4}, new float[]{0.0f, 0.0f, 0.5f, 1.0f, 1.0f}, width, height, false);
                this.currentPath.addArc(new RectF(0.0f, 0.0f, min4 * 2.0f * width, height), 90.0f, 180.0f);
                this.currentPath.close();
                break;
            case 8:
                this.currentPath.addArc(new RectF(rectF2.left, rectF2.top, rectF2.right, rectF2.top + (rectF2.height() * 2.0f)), 180.0f, 180.0f);
                break;
            case 9:
                this.currentPath.moveTo(width * 0.5f, 0.0f);
                this.currentPath.lineTo(width, height);
                this.currentPath.lineTo(0.0f, height);
                this.currentPath.close();
                break;
            case 10:
                this.currentPath.moveTo(0.0f, 0.0f);
                this.currentPath.lineTo(0.0f, height);
                this.currentPath.lineTo(width, height);
                this.currentPath.close();
                break;
            case 11:
                this.currentPath.addOval(rectF2, Path.Direction.CW);
                break;
            case 12:
                float max3 = Math.max(rectF2.width(), rectF2.height()) * (((float) this.rect_roundedCorners) / 100.0f) * 0.5f;
                this.currentPath.addRoundRect(rectF2, max3, max3, Path.Direction.CW);
                break;
            case 13:
                addPointsToPath(new float[]{0.5f, 0.61f, 1.0f, 0.7f, 0.8f, 0.5f, 0.2f, 0.3f, 0.0f, 0.39f}, new float[]{0.0f, 0.38f, 0.38f, 0.61f, 1.0f, 0.76f, 1.0f, 0.61f, 0.38f, 0.38f}, width, height);
                break;
            case 14:
                float f19 = width * 0.5f;
                this.currentPath.moveTo(f19, height);
                float f20 = width * 0.75f;
                float f21 = height * 0.875f;
                this.currentPath.cubicTo(f20, f21, width * 1.3199999f, 0.0f, f20, 0.0f);
                float f22 = f21;
                float f23 = height * 0.1f;
                Path path = this.currentPath;
                float f24 = f19;
                path.cubicTo(width * 0.625f, 0.0f, f24, f23, f19, height * 0.2f);
                float f25 = f24;
                float f26 = width * 0.25f;
                Path path2 = this.currentPath;
                path2.cubicTo(f25, f23, width * 0.375f, 0.0f, f26, 0.0f);
                float f27 = f26;
                this.currentPath.cubicTo(width * -0.32f, 0.0f, f27, f22, f25, height);
                this.currentPath.close();
                break;
            case 15:
                addPointsToPath(new float[]{0.0f, 0.39f, 0.58f, 0.52f, 0.76f, 0.67f, 1.0f, 0.48f, 0.57f, 0.24f, 0.37f, 0.0f}, new float[]{0.18f, 0.0f, 0.28f, 0.32f, 0.55f, 0.6f, 1.0f, 0.69f, 0.65f, 0.45f, 0.39f, 0.18f}, width, height);
                break;
            case 16:
                addPointsToPath(new float[]{0.5f, 1.0f, 0.5f, 0.0f}, new float[]{0.0f, 0.5f, 1.0f, 0.5f}, width, height);
                break;
            case 17:
                addPointsToPath(new float[]{0.5f, 1.0f, 0.8f, 0.2f, 0.0f}, new float[]{0.0f, 0.38f, 1.0f, 1.0f, 0.38f}, width, height);
                break;
            case 18:
                addPointsToPath(new float[]{0.25f, 0.75f, 1.0f, 0.75f, 0.25f, 0.0f}, new float[]{0.0f, 0.0f, 0.5f, 1.0f, 1.0f, 0.5f}, width, height);
                break;
            case 19:
                this.currentPath.addOval(new RectF(0.0f, 0.0f, width, 0.66f * height), Path.Direction.CW);
                this.currentPath.addCircle(width * 0.75f, height * 0.8f, 0.09f * width, Path.Direction.CW);
                this.currentPath.addCircle(width * 0.92f, height * 0.92f, width * 0.051f, Path.Direction.CW);
                break;
            case 20:
                addPointsToPath(new float[]{0.3f, 0.7f, 1.0f, 1.0f, 0.7f, 0.3f, 0.0f, 0.0f}, new float[]{0.0f, 0.0f, 0.3f, 0.7f, 1.0f, 1.0f, 0.7f, 0.3f}, width, height);
                break;
            case 21:
                addPointsToPath(new float[]{0.1f, 0.5f, 0.9f, 1.0f, 0.6f, 1.0f, 0.9f, 0.5f, 0.1f, 0.0f, 0.4f, 0.0f}, new float[]{0.0f, 0.4f, 0.0f, 0.1f, 0.5f, 0.9f, 1.0f, 0.6f, 1.0f, 0.9f, 0.5f, 0.1f}, width, height);
                break;
            case 22:
                addPointsToPath(new float[]{1.0f, 1.0f, 0.5f}, new float[]{0.0f, 0.5f, 0.0f}, width, height, false);
                this.currentPath.addOval(new RectF(0.0f, 0.0f, width, height), Path.Direction.CW);
                this.currentPath.close();
                break;
            default:
                this.currentPath.addRect(rectF2, Path.Direction.CW);
                break;
        }
        this.currentPath.offset(rectF2.left, rectF2.top);
        return this.currentPath;
    }

    class handlesToggle {
        boolean active_00 = true;
        boolean active_01 = true;
        boolean active_0H = true;
        boolean active_10 = true;
        boolean active_11 = true;
        boolean active_1H = true;
        boolean active_H0 = true;
        boolean active_H1 = true;

        handlesToggle() {
        }

        /* access modifiers changed from: package-private */
        public void toggleMain(boolean z) {
            this.active_01 = z;
            this.active_11 = z;
            this.active_10 = z;
            this.active_00 = z;
        }

        /* access modifiers changed from: package-private */
        public void toggleSecondary(boolean z) {
            this.active_0H = z;
            this.active_H1 = z;
            this.active_1H = z;
            this.active_H0 = z;
        }

        /* access modifiers changed from: package-private */
        public void toggleAll(boolean z) {
            this.active_01 = z;
            this.active_11 = z;
            this.active_10 = z;
            this.active_00 = z;
            this.active_0H = z;
            this.active_H1 = z;
            this.active_1H = z;
            this.active_H0 = z;
        }

        public void applyPreset1() {
            this.active_11 = true;
            this.active_0H = true;
            this.active_H0 = true;
            this.active_01 = false;
            this.active_10 = false;
            this.active_00 = false;
            this.active_H1 = false;
            this.active_1H = false;
        }
    }
}
