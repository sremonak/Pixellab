package com.imaginstudio.imagetools.pixellab;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.EditText;
import android.widget.Spinner;
import android.widget.TextView;
import androidx.appcompat.widget.SwitchCompat;
import com.google.android.gms.common.ConnectionResult;

public class imageSizeDialog extends AlertDialog {
    int aspectX = 1;
    int aspectY = 1;
    int currHeight = 1;
    int currWidth = 1;
    View dialogLayout;
    private final EditText edit_image_height;
    private final EditText edit_image_width;
    SwitchCompat keepCropSwitch;
    imageSizeListener listener = null;
    private DialogInterface.OnClickListener onClickListener = new DialogInterface.OnClickListener() {
        public void onClick(DialogInterface dialogInterface, int i) {
            if (i == -2) {
                dialogInterface.dismiss();
            } else if (i == -1 && imageSizeDialog.this.listener != null) {
                imageSizeDialog.this.listener.onSizePicked(imageSizeDialog.this.currWidth, imageSizeDialog.this.currHeight, imageSizeDialog.this.keepCropSwitch.isChecked());
            }
        }
    };
    Spinner preset_spinner;
    private final TextView text_aspect_info;

    public interface imageSizeListener {
        void onSizePicked(int i, int i2, boolean z);
    }

    protected imageSizeDialog(Context context, boolean z, int i, int i2, imageSizeListener imagesizelistener) {
        super(context);
        View inflate = getLayoutInflater().inflate(R.layout.image_size_dialog, (ViewGroup) null);
        this.dialogLayout = inflate;
        setView(inflate);
        this.listener = imagesizelistener;
        setButton(-1, context.getString(17039370), this.onClickListener);
        setButton(-2, context.getString(17039360), this.onClickListener);
        this.currWidth = i;
        this.currHeight = i2;
        this.preset_spinner = (Spinner) this.dialogLayout.findViewById(R.id.aspectSpinner);
        this.text_aspect_info = (TextView) this.dialogLayout.findViewById(R.id.image_size_aspect);
        EditText editText = (EditText) this.dialogLayout.findViewById(R.id.image_size_width);
        this.edit_image_width = editText;
        EditText editText2 = (EditText) this.dialogLayout.findViewById(R.id.image_size_height);
        this.edit_image_height = editText2;
        this.aspectX = i;
        this.aspectY = i2;
        updateAspect();
        updateTextFieldsVal();
        this.preset_spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                imageSizeDialog.this.applyPreset(i);
            }
        });
        editText.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void afterTextChanged(Editable editable) {
                imageSizeDialog imagesizedialog = imageSizeDialog.this;
                imagesizedialog.currWidth = imagesizedialog.commitValue(editable);
                imageSizeDialog.this.updateAspect();
            }
        });
        editText2.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void afterTextChanged(Editable editable) {
                imageSizeDialog imagesizedialog = imageSizeDialog.this;
                imagesizedialog.currHeight = imagesizedialog.commitValue(editable);
                imageSizeDialog.this.updateAspect();
            }
        });
        this.keepCropSwitch = (SwitchCompat) this.dialogLayout.findViewById(R.id.keep_crop);
        this.dialogLayout.findViewById(R.id.keep_crop_holder).setVisibility(z ? 0 : 8);
    }

    /* access modifiers changed from: package-private */
    public int commitValue(Editable editable) {
        int i = 100;
        if (editable == null) {
            return 100;
        }
        try {
            i = Integer.parseInt(editable.toString());
        } catch (Exception unused) {
        }
        return Math.max(1, i);
    }

    /* access modifiers changed from: package-private */
    public void updateTextFieldsVal() {
        this.edit_image_width.setText(String.valueOf(this.currWidth));
        this.edit_image_height.setText(String.valueOf(this.currHeight));
        EditText editText = this.edit_image_height;
        editText.setSelection(editText.getText().length());
        EditText editText2 = this.edit_image_width;
        editText2.setSelection(editText2.getText().length());
    }

    /* access modifiers changed from: package-private */
    public void setSize(int i, int i2) {
        this.currWidth = i;
        this.currHeight = i2;
        this.edit_image_width.setText(String.valueOf(i));
        this.edit_image_height.setText(String.valueOf(i2));
        EditText editText = this.edit_image_height;
        editText.setSelection(editText.getText().length());
        EditText editText2 = this.edit_image_width;
        editText2.setSelection(editText2.getText().length());
        updateAspect();
    }

    /* access modifiers changed from: private */
    public void applyPreset(int i) {
        int i2;
        int i3;
        int i4 = this.currWidth;
        int i5 = this.currHeight;
        switch (i) {
            case 1:
            case 2:
                i2 = 1024;
                i3 = 1024;
                break;
            case 3:
                i2 = 2560;
                i3 = 1440;
                break;
            case 4:
                i2 = 1280;
                i3 = 720;
                break;
            case 5:
                i2 = 981;
                i3 = 363;
                break;
            case 6:
                i2 = 2120;
                i3 = 1192;
                break;
            case 7:
                i2 = ConnectionResult.DRIVE_EXTERNAL_STORAGE_REQUIRED;
                i3 = 500;
                break;
            default:
                i2 = i4;
                i3 = i5;
                break;
        }
        if (i2 != i4 || i3 != i5) {
            setSize(i2, i3);
        }
    }

    /* access modifiers changed from: package-private */
    public void updateAspect() {
        int[] asFraction = asFraction((long) this.currWidth, (long) this.currHeight);
        this.aspectX = asFraction[0];
        this.aspectY = asFraction[1];
        this.text_aspect_info.setText(this.aspectX + ":" + this.aspectY);
    }

    public static long gcm(long j, long j2) {
        return j2 == 0 ? j : gcm(j2, j % j2);
    }

    public static int[] asFraction(long j, long j2) {
        long gcm = gcm(j, j2);
        return new int[]{(int) (j / gcm), (int) (j2 / gcm)};
    }

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        try {
            getWindow().setFlags(1024, 1024);
        } catch (Exception e) {
            e.printStackTrace();
        }
        super.onCreate(bundle);
    }
}
