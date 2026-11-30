package com.imaginstudio.imagetools.pixellab;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.Spinner;
import androidx.appcompat.app.AlertDialog;
import com.google.android.gms.ads.AdListener;
import com.google.android.gms.ads.AdRequest;
import com.google.android.gms.ads.AdView;

public class export_image_dialog extends AlertDialog {
    LinearLayout customDims = ((LinearLayout) this.dialogLayout.findViewById(R.id.dimensions_panel));
    View dialogLayout;
    Spinner format;
    public Button gallerySaveButton;
    public EditText heightVal = ((EditText) this.dialogLayout.findViewById(R.id.height_val));
    Spinner quality;
    public Button shareButton;
    public EditText widthVal = ((EditText) this.dialogLayout.findViewById(R.id.width_val));

    public export_image_dialog(Context context, final int i, final int i2, boolean z, int i3, int i4, boolean z2) {
        super(context);
        View inflate = getLayoutInflater().inflate(R.layout.save_dialog, (ViewGroup) null);
        this.dialogLayout = inflate;
        setView(inflate, 0, 0, 0, 0);
        AdView adView = (AdView) this.dialogLayout.findViewById(R.id.admob_banner_save);
        adView.setVisibility(8);
        adView.loadAd(new AdRequest.Builder().build());
        adView.setAdListener(new AdListener() {
            public void onAdLoaded() {
                super.onAdLoaded();
                export_image_dialog.this.dialogLayout.findViewById(R.id.admob_banner_save).setVisibility(0);
            }
        });
        Spinner spinner = (Spinner) this.dialogLayout.findViewById(R.id.formatSpinner);
        this.format = spinner;
        if (z2) {
            spinner.setSelection(1);
        }
        Spinner spinner2 = (Spinner) this.dialogLayout.findViewById(R.id.qualiySpinner);
        this.quality = spinner2;
        spinner2.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                switch (i) {
                    case 0:
                        export_image_dialog.this.applyRes(appDefault.DIM_PRESET_DEFAULT, i, i2);
                        export_image_dialog.this.customDims.setVisibility(8);
                        return;
                    case 1:
                        export_image_dialog.this.customDims.setVisibility(0);
                        return;
                    case 2:
                        export_image_dialog.this.applyRes(appDefault.DIM_PRESET_LOW, i, i2);
                        export_image_dialog.this.customDims.setVisibility(8);
                        return;
                    case 3:
                        export_image_dialog.this.applyRes(appDefault.DIM_PRESET_DEFAULT, i, i2);
                        export_image_dialog.this.customDims.setVisibility(8);
                        return;
                    case 4:
                        export_image_dialog.this.applyRes(appDefault.DIM_PRESET_HIGH, i, i2);
                        export_image_dialog.this.customDims.setVisibility(8);
                        return;
                    case 5:
                        export_image_dialog.this.applyRes(appDefault.DIM_PRESET_VERY_HIGH, i, i2);
                        export_image_dialog.this.customDims.setVisibility(8);
                        return;
                    case 6:
                        export_image_dialog.this.applyRes(appDefault.DIM_PRESET_ULTRA, i, i2);
                        export_image_dialog.this.customDims.setVisibility(8);
                        return;
                    default:
                        return;
                }
            }
        });
        if (!z) {
            applyRes(appDefault.DIM_PRESET_DEFAULT, i, i2);
        } else {
            setDims(i3, i4);
            this.customDims.setVisibility(0);
            this.quality.setSelection(1);
        }
        this.gallerySaveButton = (Button) this.dialogLayout.findViewById(R.id.saveToGallery);
        this.shareButton = (Button) this.dialogLayout.findViewById(R.id.saveShare);
    }

    public void setOnGalleryButtonClicked(View.OnClickListener onClickListener) {
        this.gallerySaveButton.setOnClickListener(onClickListener);
    }

    public void setOnSocialMediaShare(View.OnClickListener onClickListener) {
        LinearLayout linearLayout = (LinearLayout) this.dialogLayout.findViewById(R.id.share_buttons_holder);
        for (int i = 0; i <= linearLayout.getChildCount(); i++) {
            View childAt = linearLayout.getChildAt(i);
            if (childAt instanceof ImageButton) {
                childAt.setOnClickListener(onClickListener);
            }
        }
    }

    public void setOnShareButtonClicked(View.OnClickListener onClickListener) {
        this.shareButton.setOnClickListener(onClickListener);
    }

    private void setDims(int i, int i2) {
        EditText editText = this.widthVal;
        editText.setText("" + i);
        EditText editText2 = this.heightVal;
        editText2.setText("" + i2);
    }

    /* access modifiers changed from: private */
    public void applyRes(int i, int i2, int i3) {
        if (i2 >= i3) {
            int i4 = (int) (((float) i3) * (((float) i) / ((float) i2)));
            EditText editText = this.widthVal;
            editText.setText("" + i);
            EditText editText2 = this.heightVal;
            editText2.setText("" + i4);
            return;
        }
        EditText editText3 = this.widthVal;
        editText3.setText("" + ((int) (((float) i2) * (((float) i) / ((float) i3)))));
        EditText editText4 = this.heightVal;
        editText4.setText("" + i);
    }

    public void onStart() {
        super.onStart();
        if (getWindow() != null) {
            getWindow().setLayout(-1, -2);
            getWindow().setFlags(1024, 1024);
        }
    }

    public Bitmap.CompressFormat getSelectedFormat() {
        return this.format.getSelectedItemPosition() == 1 ? Bitmap.CompressFormat.PNG : Bitmap.CompressFormat.JPEG;
    }
}
