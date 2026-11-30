package com.imaginstudio.imagetools.pixellab;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.imaginstudio.imagetools.pixellab.ColorPicker;
import com.imaginstudio.imagetools.pixellab.ColorPickerSlider;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.colorPickerAdvanced;
import com.imaginstudio.imagetools.pixellab.controls.widgets.PickFromBgDialog;
import com.imaginstudio.imagetools.pixellab.controls.widgets.colorButton;

public class colorPickerDialog extends AlertDialog {
    /* access modifiers changed from: private */
    public ColorPicker colorPickerView;
    View dialogLayout;
    private DialogInterface.OnClickListener onClickListener = new DialogInterface.OnClickListener() {
        public void onClick(DialogInterface dialogInterface, int i) {
            if (i == -2) {
                dialogInterface.dismiss();
            } else if (i == -1) {
                colorPickerDialog.this.onColorSelectedListener.onColorSelected(colorPickerDialog.this.colorPickerView.getColor());
            }
        }
    };
    /* access modifiers changed from: private */
    public final OnColorSelectedListener onColorSelectedListener;

    public interface OnColorSelectedListener {
        void onColorSelected(int i);
    }

    public colorPickerDialog(Context context, int i, OnColorSelectedListener onColorSelectedListener2) {
        super(context);
        this.onColorSelectedListener = onColorSelectedListener2;
        this.dialogLayout = getLayoutInflater().inflate(R.layout.color_picker_layout, (ViewGroup) null);
        setButton(-1, context.getString(17039370), this.onClickListener);
        setButton(-2, context.getString(17039360), this.onClickListener);
        setView(this.dialogLayout);
        ColorPicker colorPicker = (ColorPicker) this.dialogLayout.findViewById(R.id.color_picker_view);
        this.colorPickerView = colorPicker;
        colorPicker.setColor(i, Color.alpha(i));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dpToPixels(40), dpToPixels(40));
        int dpToPixels = dpToPixels(3);
        layoutParams.rightMargin = dpToPixels;
        layoutParams.leftMargin = dpToPixels;
        layoutParams.topMargin = dpToPixels;
        layoutParams.bottomMargin = dpToPixels;
        int i2 = i;
        colorButton colorbutton = new colorButton(this.dialogLayout.getContext(), 1, i2, (GradientMaker.GradientFill) null, false);
        ((LinearLayout) this.dialogLayout.findViewById(R.id.colorPicker_layout)).addView(colorbutton, 0, layoutParams);
        final TextView textView = (TextView) this.dialogLayout.findViewById(R.id.color_info_text);
        textView.setText(describeColor(i2));
        final ColorPickerSlider colorPickerSlider = (ColorPickerSlider) this.dialogLayout.findViewById(R.id.saturation_control);
        colorPickerSlider.initialize(i2, 1);
        colorPickerSlider.setColorListener(new ColorPickerSlider.colorSliderEvent() {
            public void onColorChanged(float f) {
                colorPickerDialog.this.colorPickerView.setSaturation(f);
            }
        });
        ColorPickerSlider colorPickerSlider2 = (ColorPickerSlider) this.dialogLayout.findViewById(R.id.value_control);
        colorPickerSlider2.initialize(i2, 2);
        colorPickerSlider2.setColorListener(new ColorPickerSlider.colorSliderEvent() {
            public void onColorChanged(float f) {
                colorPickerDialog.this.colorPickerView.setValue(f);
            }
        });
        final ColorPickerSlider colorPickerSlider3 = (ColorPickerSlider) this.dialogLayout.findViewById(R.id.alpha_control);
        colorPickerSlider3.initialize(i2, 3);
        colorPickerSlider3.setColorListener(new ColorPickerSlider.colorSliderEvent() {
            public void onColorChanged(float f) {
                colorPickerDialog.this.colorPickerView.setAlphaVal((int) (f * 255.0f));
            }
        });
        this.dialogLayout.findViewById(R.id.pickFromBg).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                new PickFromBgDialog(colorPickerDialog.this.dialogLayout.getContext(), new PickFromBgDialog.OnColorPickedBg() {
                    public void colorPicked(int i) {
                        colorPickerDialog.this.colorPickerView.setColor(i, Color.alpha(i));
                    }
                }).show();
            }
        });
        final colorButton colorbutton2 = colorbutton;
        final ColorPickerSlider colorPickerSlider4 = colorPickerSlider2;
        this.colorPickerView.setOnColorChangedListener(new ColorPicker.ColorChangedListener() {
            public void colorChange() {
                int color = colorPickerDialog.this.colorPickerView.getColor();
                colorPickerSlider.setColor(colorPickerDialog.this.colorPickerView.getAlphaVal(), colorPickerDialog.this.colorPickerView.getColorHSV());
                colorPickerSlider4.setColor(colorPickerDialog.this.colorPickerView.getAlphaVal(), colorPickerDialog.this.colorPickerView.getColorHSV());
                colorPickerSlider3.setColor(colorPickerDialog.this.colorPickerView.getAlphaVal(), colorPickerDialog.this.colorPickerView.getColorHSV());
                colorbutton2.setDisplayColor(color);
                textView.setText(colorPickerDialog.this.describeColor(color));
            }
        });
        this.dialogLayout.findViewById(R.id.color_advanced).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                new colorPickerAdvanced(colorPickerDialog.this.dialogLayout.getContext(), colorPickerDialog.this.colorPickerView.getColor(), new colorPickerAdvanced.ColorPickedListener() {
                    public void colorPicked(int i) {
                        colorPickerDialog.this.colorPickerView.setColor(i);
                    }
                }).show();
            }
        });
    }

    /* access modifiers changed from: private */
    public String describeColor(int i) {
        try {
            return String.format("#%06X", new Object[]{Integer.valueOf(16777215 & i)}) + " - (" + Color.alpha(i) + "," + Color.red(i) + "," + Color.green(i) + "," + Color.blue(i) + ")";
        } catch (Exception unused) {
            return "error";
        }
    }

    public void onStart() {
        super.onStart();
        if (getWindow() != null) {
            getWindow().setLayout(-1, -1);
            getWindow().setFlags(1024, 1024);
        }
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, this.dialogLayout.getResources().getDisplayMetrics());
    }
}
