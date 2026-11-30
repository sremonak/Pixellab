package com.imaginstudio.imagetools.pixellab.Image;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.RectF;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.widget.AppCompatCheckBox;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ZoomWidget;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton;
import com.imaginstudio.imagetools.pixellab.controls.widgets.aspectButton;

public class ImageCropperDialog extends AlertDialog implements View.OnClickListener {
    int[] actualImSize;
    int[] actualImSizeCropped = new int[2];
    private LinearLayout aspectButtonsHolder;
    private ImageButton cancelButton;
    /* access modifiers changed from: private */
    public ImageButton circleButton;
    OnCropEventListener cropListener = null;
    private View dialogLayout;
    /* access modifiers changed from: private */
    public ImageButton flipHButton;
    /* access modifiers changed from: private */
    public ImageButton flipVButton;
    /* access modifiers changed from: private */
    public Bitmap image;
    /* access modifiers changed from: private */
    public ImageCropPreview imagePreview;
    private LinearLayout.LayoutParams lParamsAspectButtons;
    /* access modifiers changed from: private */
    public ImageButton lockButton;
    private ImageButton maximizeButton;
    private ImageButton okButton;
    private ImageButton rotateCCWButton;
    private ImageButton rotateCWButton;
    private TextView sizeIndicator;
    AppCompatCheckBox useNewDims;
    ZoomButton zoomButton;
    /* access modifiers changed from: private */
    public ZoomWidget zoomWidget;

    public interface OnCropEventListener {
        void cropDone(RectF rectF, int i, boolean z, boolean z2, boolean z3, int[] iArr);
    }

    public void onClick(View view) {
        if (view instanceof aspectButton) {
            aspectButton aspectbutton = (aspectButton) view;
            ImageCropPreview imageCropPreview = this.imagePreview;
            if (imageCropPreview != null) {
                imageCropPreview.setAspectAndLock(aspectbutton.aspectX, aspectbutton.aspectY);
                this.lockButton.setSelected(this.imagePreview.lockAspect);
            }
        }
    }

    public void setAspectAndLock(final int i, final int i2) {
        ImageCropPreview imageCropPreview = this.imagePreview;
        if (imageCropPreview != null) {
            imageCropPreview.post(new Runnable() {
                public void run() {
                    ImageCropperDialog.this.imagePreview.setAspectAndLock(i, i2);
                }
            });
            this.lockButton.setSelected(true);
        }
    }

    public void lockAspect(final boolean z) {
        ImageCropPreview imageCropPreview = this.imagePreview;
        if (imageCropPreview != null) {
            imageCropPreview.post(new Runnable() {
                public void run() {
                    ImageCropperDialog.this.imagePreview.toggleLockAspect(z);
                }
            });
            this.lockButton.setSelected(z);
        }
    }

    public void setCircularSupported(boolean z) {
        this.circleButton.setVisibility(z ? 0 : 8);
    }

    public void setCropListener(OnCropEventListener onCropEventListener) {
        this.cropListener = onCropEventListener;
    }

    public ImageCropperDialog(Context context, ImageSource imageSource, RectF rectF, int i, boolean z, boolean z2, boolean z3, boolean z4, boolean z5) {
        super(context);
        View inflate = getLayoutInflater().inflate(R.layout.image_cropper_dialog, (ViewGroup) null);
        this.dialogLayout = inflate;
        setView(inflate);
        ImageCropPreview imageCropPreview = (ImageCropPreview) this.dialogLayout.findViewById(R.id.cropper_preview);
        this.imagePreview = imageCropPreview;
        final ImageSource imageSource2 = imageSource;
        final RectF rectF2 = rectF;
        final int i2 = i;
        final boolean z6 = z;
        final boolean z7 = z2;
        final boolean z8 = z3;
        final boolean z9 = z4;
        imageCropPreview.post(new Runnable() {
            public void run() {
                ImageCropperDialog imageCropperDialog = ImageCropperDialog.this;
                imageCropperDialog.loadImage(imageSource2, imageCropperDialog.imagePreview.getWidth(), ImageCropperDialog.this.imagePreview.getHeight());
                if (ImageCropperDialog.this.image != null) {
                    ImageCropperDialog.this.imagePreview.setImage(ImageCropperDialog.this.image, z7 ? rectF2 : new RectF(0.0f, 0.0f, 100.0f, 100.0f), i2, z6, z8, z9);
                }
            }
        });
        ImageButton imageButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_rot_cw);
        this.rotateCWButton = imageButton;
        imageButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.rotateImg(true);
            }
        });
        ImageButton imageButton2 = (ImageButton) this.dialogLayout.findViewById(R.id.crop_rot_ccw);
        this.rotateCCWButton = imageButton2;
        imageButton2.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.rotateImg(false);
            }
        });
        this.okButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_ok);
        this.lockButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_lock);
        this.circleButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_circle);
        this.lockButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.toggleLockAspect(!ImageCropperDialog.this.imagePreview.lockAspect);
                ImageCropperDialog.this.lockButton.setSelected(ImageCropperDialog.this.imagePreview.lockAspect);
            }
        });
        this.circleButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.circularCrop = !ImageCropperDialog.this.imagePreview.circularCrop;
                ImageCropperDialog.this.imagePreview.invalidate();
                ImageCropperDialog.this.circleButton.setSelected(ImageCropperDialog.this.imagePreview.circularCrop);
            }
        });
        this.circleButton.setSelected(z);
        ImageButton imageButton3 = (ImageButton) this.dialogLayout.findViewById(R.id.crop_cancel);
        this.cancelButton = imageButton3;
        imageButton3.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ImageCropperDialog.this.dismiss();
            }
        });
        ImageButton imageButton4 = (ImageButton) this.dialogLayout.findViewById(R.id.crop_all);
        this.maximizeButton = imageButton4;
        imageButton4.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.maximize();
            }
        });
        this.flipHButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_flip_h);
        this.flipVButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_flip_v);
        this.flipHButton.setSelected(z8);
        this.flipVButton.setSelected(z9);
        this.flipHButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.flipH = !ImageCropperDialog.this.imagePreview.flipH;
                ImageCropperDialog.this.imagePreview.invalidate();
                ImageCropperDialog.this.flipHButton.setSelected(ImageCropperDialog.this.imagePreview.flipH);
            }
        });
        this.flipVButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.flipV = !ImageCropperDialog.this.imagePreview.flipV;
                ImageCropperDialog.this.imagePreview.invalidate();
                ImageCropperDialog.this.flipVButton.setSelected(ImageCropperDialog.this.imagePreview.flipV);
            }
        });
        this.aspectButtonsHolder = (LinearLayout) this.dialogLayout.findViewById(R.id.aspect_buttons_holder);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(commonFuncs.dpToPxInt(40), commonFuncs.dpToPxInt(40));
        this.lParamsAspectButtons = layoutParams;
        int dpToPxInt = commonFuncs.dpToPxInt(2);
        layoutParams.leftMargin = dpToPxInt;
        layoutParams.topMargin = dpToPxInt;
        layoutParams.bottomMargin = dpToPxInt;
        layoutParams.rightMargin = dpToPxInt;
        addAspect(1, 1);
        addAspect(16, 9);
        addAspect(4, 3);
        addAspect(3, 2);
        addAspect(9, 16);
        addAspect(3, 4);
        addAspect(2, 3);
        addAspect(4, 6);
        addAspect(6, 8);
        this.sizeIndicator = (TextView) this.dialogLayout.findViewById(R.id.newsize_indicator);
        this.imagePreview.setListener(new ImageCropperDialog$$ExternalSyntheticLambda0(this));
        ZoomWidget zoomWidget2 = (ZoomWidget) this.dialogLayout.findViewById(R.id.cropper_zoomWidget);
        this.zoomWidget = zoomWidget2;
        zoomWidget2.setChild(this.imagePreview);
        this.imagePreview.setZoomWidget(this.zoomWidget);
        ZoomButton zoomButton2 = (ZoomButton) this.dialogLayout.findViewById(R.id.cropper_zoomButton);
        this.zoomButton = zoomButton2;
        this.zoomWidget.setNotifyOnChange(zoomButton2);
        this.zoomButton.setZoomListener(new ZoomButton.OnZoomEvent() {
            public void zoomToggle(boolean z) {
                ImageCropperDialog.this.zoomWidget.toggleZoom(z);
            }

            public void zoomReset() {
                ImageCropperDialog.this.zoomWidget.resetZoom(false);
            }
        });
        this.useNewDims = (AppCompatCheckBox) this.dialogLayout.findViewById(R.id.cropper_use_newdims);
        if (!z5) {
            this.sizeIndicator.setVisibility(8);
            this.useNewDims.setVisibility(8);
        }
        this.okButton.setOnClickListener(new ImageCropperDialog$$ExternalSyntheticLambda1(this));
    }

    /* JADX WARNING: type inference failed for: r7v0, types: [boolean] */
    /* access modifiers changed from: package-private */
    /* JADX WARNING: Unknown variable types count: 1 */
    /* renamed from: lambda$new$0$com-imaginstudio-imagetools-pixellab-Image-ImageCropperDialog  reason: not valid java name */
    public /* synthetic */ void m142xd31b9c4c(float f, float f2, boolean r7) {
        int[] iArr = this.actualImSize;
        if (iArr != null) {
            int[] iArr2 = this.actualImSizeCropped;
            iArr2[0] = (int) ((f / 100.0f) * ((float) iArr[r7]));
            iArr2[1] = (int) ((f2 / 100.0f) * ((float) iArr[r7 ^ 1]));
            TextView textView = this.sizeIndicator;
            textView.setText(this.actualImSizeCropped[0] + "x" + this.actualImSizeCropped[1]);
        }
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$new$1$com-imaginstudio-imagetools-pixellab-Image-ImageCropperDialog  reason: not valid java name */
    public /* synthetic */ void m143xc6ab208d(View view) {
        RectF cropBounds;
        if (this.cropListener != null && (cropBounds = this.imagePreview.getCropBounds()) != null && cropBounds.width() > 0.0f && cropBounds.height() > 0.0f) {
            this.cropListener.cropDone(cropBounds, this.imagePreview.getImageRotation(), this.imagePreview.circularCrop, this.imagePreview.flipH, this.imagePreview.flipV, this.useNewDims.isChecked() ? this.actualImSizeCropped : null);
        }
        dismiss();
    }

    private void addAspect(int i, int i2) {
        aspectButton aspectbutton = new aspectButton(this.dialogLayout.getContext(), i, i2, this);
        aspectbutton.setBackgroundDrawable(this.dialogLayout.getResources().getDrawable(R.drawable.crop_button));
        this.aspectButtonsHolder.addView(aspectbutton, this.lParamsAspectButtons);
    }

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (getWindow() != null) {
            getWindow().setLayout(-1, -1);
            getWindow().setFlags(1024, 1024);
        }
    }

    /* access modifiers changed from: package-private */
    public void loadImage(ImageSource imageSource, int i, int i2) {
        try {
            if (!imageSource.checkValid()) {
                return;
            }
            if (imageSource.getSourceType() == ImageSource.SourceType.local_file) {
                this.actualImSize = commonFuncs.getDimensionsFromPath(imageSource.getPath());
                String path = imageSource.getPath();
                int[] iArr = this.actualImSize;
                this.image = commonFuncs.getBitmapFromPath(path, commonFuncs.getInSampleSize(iArr[0], iArr[1], i, i2));
            } else if (imageSource.getSourceType() == ImageSource.SourceType.assets) {
                String path2 = imageSource.getPath();
                if (imageSource.isAssetFolder()) {
                    String[] list = getContext().getAssets().list(imageSource.getPath());
                    path2 = path2 + "/" + list[0];
                }
                this.actualImSize = commonFuncs.getDimensionsFromAssets(path2, this.dialogLayout.getContext());
                Context context = this.dialogLayout.getContext();
                int[] iArr2 = this.actualImSize;
                this.image = commonFuncs.loadBitmapFromAsset(context, path2, commonFuncs.getInSampleSize(iArr2[0], iArr2[1], i, i2));
            }
        } catch (Exception unused) {
            Toast.makeText(this.dialogLayout.getContext(), "Error loading image", 0).show();
            dismiss();
        }
    }
}
