package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.R;

public class CheckeredBgProvider extends View {
    private Drawable backgroundCheckers;
    private Rect bounds;
    Paint pntCheckers = new Paint();

    public void setBounds(Rect rect) {
        if (rect != null) {
            this.bounds = new Rect(rect);
            invalidate();
        }
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        Rect rect;
        super.onDraw(canvas);
        if (!isInEditMode() && (rect = this.bounds) != null) {
            this.backgroundCheckers.setBounds(rect);
            this.backgroundCheckers.draw(canvas);
        }
    }

    static void drawGrid(Rect rect, Canvas canvas, int i, Paint paint) {
        canvas.save();
        canvas.clipRect(rect);
        canvas.drawColor(-1);
        canvas.translate((float) rect.left, (float) rect.top);
        int i2 = 0;
        while (true) {
            int i3 = i2 * i;
            if (i3 < rect.height()) {
                int i4 = 0;
                while (true) {
                    int i5 = i4 * i;
                    if (i5 >= rect.width()) {
                        break;
                    }
                    int i6 = i5 + i;
                    int i7 = i3 + i;
                    boolean z = true;
                    boolean z2 = i4 % 2 == 0;
                    if (i2 % 2 != 0) {
                        z = false;
                    }
                    if (z2 == z) {
                        float f = (float) i7;
                        canvas.drawRect((float) i5, (float) i3, (float) i6, f, paint);
                    }
                    i4++;
                }
                i2++;
            } else {
                canvas.restore();
                return;
            }
        }
    }

    /* access modifiers changed from: package-private */
    public void init() {
        this.backgroundCheckers = getResources().getDrawable(R.drawable.checkered_bg);
        this.pntCheckers.setColor(Color.parseColor("#b1b1b1"));
    }

    public CheckeredBgProvider(Context context) {
        super(context);
        init();
    }

    public CheckeredBgProvider(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }
}
