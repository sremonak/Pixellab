package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.app.AlertDialog;
import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ZoomWidget;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ImageShowPick;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton;

public class PickFromBgDialog extends AlertDialog {
    int currColor = -1;
    View dialogLayout;
    ImageShowPick imgShow;
    OnColorPickedBg listener;
    ZoomButton zoomButton;
    ZoomWidget zoomWidget;

    public interface OnColorPickedBg {
        void colorPicked(int i);
    }

    public PickFromBgDialog(Context context, final OnColorPickedBg onColorPickedBg) {
        super(context);
        this.listener = onColorPickedBg;
        View inflate = getLayoutInflater().inflate(R.layout.from_bg_pick, (ViewGroup) null);
        this.dialogLayout = inflate;
        setView(inflate, 0, 0, 0, 0);
        this.zoomWidget = (ZoomWidget) this.dialogLayout.findViewById(R.id.pickBgZoom);
        this.zoomButton = (ZoomButton) this.dialogLayout.findViewById(R.id.pickBgZoomButton);
        ImageShowPick imageShowPick = (ImageShowPick) this.dialogLayout.findViewById(R.id.colorPickerBg);
        this.imgShow = imageShowPick;
        this.zoomWidget.setChild(imageShowPick);
        this.zoomWidget.setNotifyOnChange(this.zoomButton);
        this.zoomButton.setZoomListener(new ZoomButton.OnZoomEvent() {
            public void zoomToggle(boolean z) {
                PickFromBgDialog.this.zoomWidget.toggleZoom(z);
            }

            public void zoomReset() {
                PickFromBgDialog.this.zoomWidget.resetZoom(false);
            }
        });
        final colorButton colorbutton = new colorButton(this.dialogLayout.getContext(), 1, this.currColor, (GradientMaker.GradientFill) null, false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(commonFuncs.dpToPxInt(35), commonFuncs.dpToPxInt(35));
        int dpToPxInt = commonFuncs.dpToPxInt(5);
        layoutParams.rightMargin = dpToPxInt;
        layoutParams.leftMargin = dpToPxInt;
        layoutParams.topMargin = dpToPxInt;
        layoutParams.bottomMargin = dpToPxInt;
        ((LinearLayout) this.dialogLayout.findViewById(R.id.pickFromBgToolBar)).addView(colorbutton, layoutParams);
        this.imgShow.setListener(new ImageShowPick.OnColorChange() {
            public void colorChanged(int i) {
                PickFromBgDialog.this.currColor = i;
                colorbutton.setDisplayColor(i);
            }
        });
        this.dialogLayout.findViewById(R.id.pickBg_done).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                OnColorPickedBg onColorPickedBg = onColorPickedBg;
                if (onColorPickedBg != null) {
                    onColorPickedBg.colorPicked(PickFromBgDialog.this.imgShow.currColor);
                }
                PickFromBgDialog.this.dismiss();
            }
        });
        this.dialogLayout.findViewById(R.id.pickBg_cancel).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                PickFromBgDialog.this.dismiss();
            }
        });
        ((ImportedImageList) this.dialogLayout.findViewById(R.id.image_list)).setSelectListener(this.imgShow);
    }

    public void onStart() {
        super.onStart();
        if (getWindow() != null) {
            getWindow().setLayout(-1, -1);
            getWindow().setFlags(1024, 1024);
        }
    }
}
