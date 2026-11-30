package com.imaginstudio.imagetools.pixellab;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import androidx.gridlayout.widget.GridLayout;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ShapePreviewButton;

public class shapesPickerDialog extends AlertDialog {
    View dialogLayout;
    shapePickEvent shapeEvent;

    public interface shapePickEvent {
        void onShapePicked(BoundedShape.ShapeLabel shapeLabel);
    }

    public shapesPickerDialog(Context context, final shapePickEvent shapepickevent) {
        super(context);
        this.shapeEvent = shapepickevent;
        View inflate = getLayoutInflater().inflate(R.layout.shapes_picker_dialog, (ViewGroup) null);
        this.dialogLayout = inflate;
        setView(inflate);
        this.dialogLayout.setBackgroundDrawable(new Drawable() {
            Paint pnt = new Paint(1);

            public int getOpacity() {
                return -1;
            }

            public void setAlpha(int i) {
            }

            public void setColorFilter(ColorFilter colorFilter) {
            }

            public void draw(Canvas canvas) {
                this.pnt.setShader(new RadialGradient(((float) canvas.getWidth()) * 0.5f, 0.0f, (float) canvas.getHeight(), Color.parseColor("#fefefe"), Color.parseColor("#dfdfdf"), Shader.TileMode.CLAMP));
                canvas.drawPaint(this.pnt);
            }
        });
        GridLayout gridLayout = (GridLayout) this.dialogLayout.findViewById(R.id.insertShapes);
        this.dialogLayout.findViewById(R.id.shape_picker_cancel).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                shapesPickerDialog.this.dismiss();
            }
        });
        for (final BoundedShape.ShapeLabel shapeLabel : BoundedShape.ShapeLabel.values()) {
            ShapePreviewButton shapePreviewButton = new ShapePreviewButton(getContext(), shapeLabel);
            GridLayout.LayoutParams layoutParams = new GridLayout.LayoutParams();
            int dpToPixels = dpToPixels(70);
            layoutParams.width = dpToPixels;
            layoutParams.height = dpToPixels;
            int dpToPixels2 = dpToPixels(5);
            layoutParams.bottomMargin = dpToPixels2;
            layoutParams.topMargin = dpToPixels2;
            layoutParams.rightMargin = dpToPixels2;
            layoutParams.leftMargin = dpToPixels2;
            shapePreviewButton.setLayoutParams(layoutParams);
            shapePreviewButton.setOnClickListener(new View.OnClickListener() {
                public void onClick(View view) {
                    shapePickEvent shapepickevent = shapepickevent;
                    if (shapepickevent != null) {
                        shapepickevent.onShapePicked(shapeLabel);
                        shapesPickerDialog.this.dismiss();
                    }
                }
            });
            gridLayout.addView(shapePreviewButton);
        }
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, this.dialogLayout.getResources().getDisplayMetrics());
    }
}
