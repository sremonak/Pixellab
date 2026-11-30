package com.imaginstudio.imagetools.pixellab;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.Toast;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.controls.widgets.colorButton;

public class colorPickerAdvanced extends AlertDialog {
    ImageButton acceptHex;
    EditText bValue;
    int currBlueVal = 0;
    int currGreenVal = 0;
    int currRedVal = 0;
    View dialogLayout;
    EditText gValue;
    EditText hexValue;
    boolean justifiedEdit = false;
    colorButton newColorButton;
    private DialogInterface.OnClickListener onClickListener = new DialogInterface.OnClickListener() {
        public void onClick(DialogInterface dialogInterface, int i) {
            if (i == -2) {
                dialogInterface.dismiss();
            } else if (i == -1) {
                colorPickerAdvanced.this.onColorSelectedListener.colorPicked(colorPickerAdvanced.this.getCurrentColor());
            }
        }
    };
    /* access modifiers changed from: private */
    public final ColorPickedListener onColorSelectedListener;
    EditText rValue;

    public interface ColorPickedListener {
        void colorPicked(int i);
    }

    protected colorPickerAdvanced(Context context, int i, ColorPickedListener colorPickedListener) {
        super(context);
        this.onColorSelectedListener = colorPickedListener;
        View inflate = getLayoutInflater().inflate(R.layout.color_picker_advanced, (ViewGroup) null);
        this.dialogLayout = inflate;
        setView(inflate);
        setButton(-1, context.getString(17039370), this.onClickListener);
        setButton(-2, context.getString(17039360), this.onClickListener);
        this.rValue = (EditText) this.dialogLayout.findViewById(R.id.rValue);
        this.gValue = (EditText) this.dialogLayout.findViewById(R.id.gValue);
        this.bValue = (EditText) this.dialogLayout.findViewById(R.id.bValue);
        this.hexValue = (EditText) this.dialogLayout.findViewById(R.id.hexVal);
        this.acceptHex = (ImageButton) this.dialogLayout.findViewById(R.id.acceptHex);
        this.rValue.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void afterTextChanged(Editable editable) {
                colorPickerAdvanced colorpickeradvanced = colorPickerAdvanced.this;
                int commitEditTextValue = colorpickeradvanced.commitEditTextValue(colorpickeradvanced.rValue);
                if (colorPickerAdvanced.this.currRedVal != commitEditTextValue) {
                    colorPickerAdvanced.this.currRedVal = commitEditTextValue;
                    colorPickerAdvanced.this.updateHexField();
                }
            }
        });
        this.gValue.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void afterTextChanged(Editable editable) {
                colorPickerAdvanced colorpickeradvanced = colorPickerAdvanced.this;
                int commitEditTextValue = colorpickeradvanced.commitEditTextValue(colorpickeradvanced.gValue);
                if (colorPickerAdvanced.this.currGreenVal != commitEditTextValue) {
                    colorPickerAdvanced.this.currGreenVal = commitEditTextValue;
                    colorPickerAdvanced.this.updateHexField();
                }
            }
        });
        this.bValue.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void afterTextChanged(Editable editable) {
                colorPickerAdvanced colorpickeradvanced = colorPickerAdvanced.this;
                int commitEditTextValue = colorpickeradvanced.commitEditTextValue(colorpickeradvanced.bValue);
                if (colorPickerAdvanced.this.currBlueVal != commitEditTextValue) {
                    colorPickerAdvanced.this.currBlueVal = commitEditTextValue;
                    colorPickerAdvanced.this.updateHexField();
                }
            }
        });
        this.hexValue.addTextChangedListener(new TextWatcher() {
            public void afterTextChanged(Editable editable) {
            }

            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                if (!colorPickerAdvanced.this.justifiedEdit) {
                    colorPickerAdvanced.this.acceptHex.setVisibility(0);
                } else {
                    colorPickerAdvanced.this.justifiedEdit = false;
                }
            }
        });
        this.acceptHex.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                int i;
                String obj = colorPickerAdvanced.this.hexValue.getText().toString();
                try {
                    if (!obj.startsWith("#")) {
                        obj = "#" + obj;
                    }
                    i = Color.parseColor(obj);
                } catch (IllegalArgumentException unused) {
                    i = colorPickerAdvanced.this.getCurrentColor();
                    Toast.makeText(colorPickerAdvanced.this.getContext(), R.string.invalid_color, 0).show();
                }
                colorPickerAdvanced.this.setRGBFields(i);
                colorPickerAdvanced.this.acceptHex.setVisibility(8);
                colorPickerAdvanced.this.updateHexField(i);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dpToPixels(40), dpToPixels(40));
        int dpToPixels = dpToPixels(3);
        layoutParams.rightMargin = dpToPixels;
        layoutParams.leftMargin = dpToPixels;
        layoutParams.topMargin = dpToPixels;
        layoutParams.bottomMargin = dpToPixels;
        layoutParams.gravity = 17;
        int i2 = i;
        colorButton colorbutton = new colorButton(this.dialogLayout.getContext(), 1, i2, (GradientMaker.GradientFill) null, false);
        this.newColorButton = colorbutton;
        ((LinearLayout) this.dialogLayout.findViewById(R.id.color_preview_layout)).addView(colorbutton, 0, layoutParams);
        setRGBFields(i2);
        updateHexField(i2);
    }

    /* access modifiers changed from: private */
    public void updateHexField(int i) {
        String str;
        this.justifiedEdit = true;
        try {
            str = String.format("%06X", new Object[]{Integer.valueOf(i & ViewCompat.MEASURED_SIZE_MASK)});
        } catch (Exception unused) {
            str = null;
        }
        if (str != null) {
            this.hexValue.setText(str);
            EditText editText = this.hexValue;
            editText.setSelection(editText.getText().length());
        }
        this.newColorButton.setDisplayColor(Color.rgb(this.currRedVal, this.currGreenVal, this.currBlueVal));
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, this.dialogLayout.getResources().getDisplayMetrics());
    }

    /* access modifiers changed from: package-private */
    public void updateHexField() {
        updateHexField(getCurrentColor());
    }

    /* access modifiers changed from: package-private */
    public void setRGBFields(int i) {
        this.currRedVal = Color.red(i);
        this.currGreenVal = Color.green(i);
        this.currBlueVal = Color.blue(i);
        this.gValue.setText(String.valueOf(this.currGreenVal));
        this.bValue.setText(String.valueOf(this.currBlueVal));
        this.rValue.setText(String.valueOf(this.currRedVal));
    }

    /* access modifiers changed from: package-private */
    public int commitEditTextValue(EditText editText) {
        boolean z;
        int i;
        if (editText == null || editText.getText() == null) {
            return 0;
        }
        try {
            i = Integer.parseInt(editText.getText().toString());
            z = true;
        } catch (Exception unused) {
            i = 0;
            z = false;
        }
        if (z && i >= 0 && i <= 255) {
            return i;
        }
        int max = Math.max(Math.min(i, 255), 0);
        editText.setText(String.valueOf(max));
        editText.setSelection(editText.getText().length());
        return max;
    }

    /* access modifiers changed from: private */
    public int getCurrentColor() {
        return Color.rgb(this.currRedVal, this.currGreenVal, this.currBlueVal);
    }
}
