package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import android.widget.SeekBar;
import com.google.android.gms.ads.AdListener;
import com.google.android.gms.ads.AdRequest;
import com.google.android.gms.ads.AdView;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BmpPathMasks;
import com.imaginstudio.imagetools.pixellab.ZoomWidget;
import com.imaginstudio.imagetools.pixellab.appDefault;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ImageEraseView;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton;

public class EraseBitmapDialog extends AlertDialog implements View.OnClickListener {
    View EraseMode_Panel1;
    View EraseMode_Panel2;
    EraseBitmapInterface OnEraseBitmapDone;
    View SelectMode_Panel;
    View dialogLayout;
    ImageEraseView eraseView;
    SeekBar eraserBlurSeeker;
    View eraserButton;
    SeekBar eraserSizeUnder;
    SeekBar eraserStrokeSeeker;
    ImageErasePreviewer previewerView;
    View remInvertButton;
    View remSelectionButton;
    View selDelL;
    View selTypeCircle;
    View selTypeFree;
    View selTypeSquare;
    View selectButton;
    View undoButton;
    ZoomButton zoomButton;
    ZoomWidget zoomWidget;

    public interface EraseBitmapInterface {
        void OnDoneErase(BmpPathMasks bmpPathMasks);
    }

    public EraseBitmapDialog(Context context, BmpPathMasks bmpPathMasks, Bitmap bitmap, final EraseBitmapInterface eraseBitmapInterface) {
        super(context);
        this.OnEraseBitmapDone = eraseBitmapInterface;
        View inflate = getLayoutInflater().inflate(R.layout.erase_bmp, (ViewGroup) null);
        this.dialogLayout = inflate;
        setView(inflate, 0, 0, 0, 0);
        final AdView adView = (AdView) this.dialogLayout.findViewById(R.id.adView_erase);
        if (adView != null) {
            adView.setVisibility(8);
            if (!appDefault.isPremium) {
                adView.loadAd(new AdRequest.Builder().build());
                adView.setAdListener(new AdListener() {
                    public void onAdLoaded() {
                        super.onAdLoaded();
                        adView.setVisibility(0);
                    }
                });
            }
        }
        this.undoButton = this.dialogLayout.findViewById(R.id.erase_bmp_undo);
        if (bmpPathMasks == null || bmpPathMasks.isEmpty()) {
            this.undoButton.setEnabled(false);
            this.undoButton.setAlpha(0.5f);
        }
        this.selTypeFree = this.dialogLayout.findViewById(R.id.sel_type_free);
        this.selTypeSquare = this.dialogLayout.findViewById(R.id.sel_type_square);
        this.selTypeCircle = this.dialogLayout.findViewById(R.id.sel_type_circle);
        this.selTypeFree.setSelected(true);
        this.selDelL = this.dialogLayout.findViewById(R.id.sel_free_delL);
        this.remSelectionButton = this.dialogLayout.findViewById(R.id.sel_remove_selection);
        this.remInvertButton = this.dialogLayout.findViewById(R.id.sel_remove_invert);
        this.eraseView = new ImageEraseView(context, bitmap, new ImageEraseView.OnMaskChange() {
            public void imgAreaUpdated(Rect rect) {
            }

            public void masksCountChanged(int i) {
                if (i != 0) {
                    EraseBitmapDialog.this.undoButton.setEnabled(true);
                    EraseBitmapDialog.this.undoButton.animate().alpha(1.0f).setDuration(200).start();
                    return;
                }
                EraseBitmapDialog.this.undoButton.setEnabled(false);
                EraseBitmapDialog.this.undoButton.animate().alpha(0.5f).setDuration(200).start();
            }

            public void selTypeChanged(ImageEraseView.SelectionShape selectionShape) {
                boolean z = true;
                EraseBitmapDialog.this.selTypeFree.setSelected(selectionShape == ImageEraseView.SelectionShape.free);
                EraseBitmapDialog.this.selTypeSquare.setSelected(selectionShape == ImageEraseView.SelectionShape.square);
                View view = EraseBitmapDialog.this.selTypeCircle;
                if (selectionShape != ImageEraseView.SelectionShape.circle) {
                    z = false;
                }
                view.setSelected(z);
                EraseBitmapDialog.this.selDelL.setVisibility(8);
                if (selectionShape == ImageEraseView.SelectionShape.square || selectionShape == ImageEraseView.SelectionShape.circle) {
                    EraseBitmapDialog.this.remSelectionButton.setVisibility(0);
                    EraseBitmapDialog.this.remInvertButton.setVisibility(0);
                    return;
                }
                EraseBitmapDialog.this.remSelectionButton.setVisibility(8);
                EraseBitmapDialog.this.remInvertButton.setVisibility(8);
            }

            public void freeSelCountChanged(int i) {
                if (EraseBitmapDialog.this.eraseView.currSelectionShape == ImageEraseView.SelectionShape.free) {
                    int i2 = 0;
                    EraseBitmapDialog.this.selDelL.setVisibility(i > 0 ? 0 : 8);
                    EraseBitmapDialog.this.remSelectionButton.setVisibility(i > 1 ? 0 : 8);
                    View view = EraseBitmapDialog.this.remInvertButton;
                    if (i <= 1) {
                        i2 = 8;
                    }
                    view.setVisibility(i2);
                }
            }
        });
        ((ViewGroup) this.dialogLayout.findViewById(R.id.erase_bmp_content)).addView(this.eraseView, 1);
        this.dialogLayout.findViewById(R.id.erase_bmp_ok).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                eraseBitmapInterface.OnDoneErase(EraseBitmapDialog.this.eraseView.masks);
                EraseBitmapDialog.this.dismiss();
            }
        });
        this.zoomWidget = (ZoomWidget) this.dialogLayout.findViewById(R.id.erase_zoomWidget);
        this.zoomButton = (ZoomButton) this.dialogLayout.findViewById(R.id.erase_zoomButton);
        this.zoomWidget.setChild(this.dialogLayout.findViewById(R.id.erase_bmp_content));
        this.zoomWidget.setNotifyOnChange(this.zoomButton);
        this.zoomButton.setZoomListener(new ZoomButton.OnZoomEvent() {
            public void zoomToggle(boolean z) {
                EraseBitmapDialog.this.zoomWidget.toggleZoom(z);
            }

            public void zoomReset() {
                EraseBitmapDialog.this.zoomWidget.resetZoom(false);
            }
        });
        this.SelectMode_Panel = this.dialogLayout.findViewById(R.id.erase_sel_panel);
        View findViewById = this.dialogLayout.findViewById(R.id.erase_panel1);
        this.EraseMode_Panel1 = findViewById;
        findViewById.setVisibility(0);
        View findViewById2 = this.dialogLayout.findViewById(R.id.erase_panel2);
        this.EraseMode_Panel2 = findViewById2;
        if (findViewById2 != null) {
            findViewById2.setVisibility(0);
        }
        this.SelectMode_Panel.setVisibility(8);
        this.eraserStrokeSeeker = (SeekBar) this.dialogLayout.findViewById(R.id.erase_radius);
        this.eraserSizeUnder = (SeekBar) this.dialogLayout.findViewById(R.id.erase_size_under);
        this.eraserBlurSeeker = (SeekBar) this.dialogLayout.findViewById(R.id.erase_blur);
        ((RadiusIndicator) this.dialogLayout.findViewById(R.id.erase_radius_ind)).setRadius(this.eraseView.getCurrentEraserRadius() * 0.5f);
        this.eraserStrokeSeeker.setMax((int) (commonFuncs.dpToPx(40) / 2.0f));
        this.eraserStrokeSeeker.setProgress((int) (this.eraseView.currStrokeWidth * 0.5f));
        this.eraserSizeUnder.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            public void onStopTrackingTouch(SeekBar seekBar) {
            }

            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                EraseBitmapDialog.this.eraseView.setSizeUnder(i);
            }
        });
        this.eraserStrokeSeeker.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            public void onStopTrackingTouch(SeekBar seekBar) {
            }

            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                if (i <= 0) {
                    i = 1;
                }
                ((RadiusIndicator) EraseBitmapDialog.this.dialogLayout.findViewById(R.id.erase_radius_ind)).setRadius((float) i);
                EraseBitmapDialog.this.eraseView.setCurrentEraserRadius(i * 2);
            }
        });
        this.eraserBlurSeeker.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            public void onStopTrackingTouch(SeekBar seekBar) {
            }

            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                EraseBitmapDialog.this.eraseView.setCurrStrokeBlur(i);
                ((RadiusIndicator) EraseBitmapDialog.this.dialogLayout.findViewById(R.id.erase_radius_ind)).setBlur(i);
            }
        });
        this.eraserButton = this.dialogLayout.findViewById(R.id.erase_erase);
        this.selectButton = this.dialogLayout.findViewById(R.id.erase_sel);
        this.selDelL.setOnClickListener(this);
        this.selTypeFree.setOnClickListener(this);
        this.selTypeSquare.setOnClickListener(this);
        this.selTypeCircle.setOnClickListener(this);
        this.eraserButton.setOnClickListener(this);
        this.selectButton.setOnClickListener(this);
        this.remSelectionButton.setOnClickListener(this);
        this.remInvertButton.setOnClickListener(this);
        this.undoButton.setOnClickListener(this);
        this.undoButton.setOnLongClickListener(new View.OnLongClickListener() {
            public boolean onLongClick(View view) {
                AlertDialog.Builder builder = new AlertDialog.Builder(EraseBitmapDialog.this.dialogLayout.getContext());
                builder.setMessage(R.string.reset_image);
                builder.setNegativeButton(17039369, (DialogInterface.OnClickListener) null);
                builder.setPositiveButton(17039379, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        EraseBitmapDialog.this.eraseView.undoAll();
                    }
                });
                builder.show();
                return true;
            }
        });
        this.eraserButton.setSelected(true);
        this.eraseView.setMasks(bmpPathMasks);
        ImageErasePreviewer imageErasePreviewer = (ImageErasePreviewer) this.dialogLayout.findViewById(R.id.erase_content);
        this.previewerView = imageErasePreviewer;
        this.eraseView.setPreviewListener(imageErasePreviewer);
    }

    public void onClick(View view) {
        int id = view.getId();
        if (id == R.id.erase_bmp_undo) {
            this.eraseView.undoOp();
        } else if (id != R.id.erase_erase) {
            if (id != R.id.erase_sel) {
                switch (id) {
                    case R.id.sel_free_delL:
                        this.eraseView.delLastFreeSelection();
                        return;
                    case R.id.sel_remove_invert:
                        this.eraseView.removeFreeSelection(true);
                        return;
                    case R.id.sel_remove_selection:
                        this.eraseView.removeFreeSelection(false);
                        return;
                    case R.id.sel_type_circle:
                        this.eraseView.setSelectionType(ImageEraseView.SelectionShape.circle);
                        return;
                    case R.id.sel_type_free:
                        this.eraseView.setSelectionType(ImageEraseView.SelectionShape.free);
                        return;
                    case R.id.sel_type_square:
                        this.eraseView.setSelectionType(ImageEraseView.SelectionShape.square);
                        return;
                    default:
                        return;
                }
            } else if (this.eraseView.currEraserMode != ImageEraseView.EraserMode.select) {
                this.eraserButton.setSelected(false);
                this.selectButton.setSelected(true);
                this.selTypeFree.setSelected(true);
                this.selTypeSquare.setSelected(false);
                this.selTypeCircle.setSelected(false);
                this.eraseView.setMode(ImageEraseView.EraserMode.select);
                this.SelectMode_Panel.setVisibility(0);
                this.EraseMode_Panel1.setVisibility(8);
                View view2 = this.EraseMode_Panel2;
                if (view2 != null) {
                    view2.setVisibility(8);
                }
            }
        } else if (this.eraseView.currEraserMode != ImageEraseView.EraserMode.erase) {
            this.eraserButton.setSelected(true);
            this.selectButton.setSelected(false);
            this.eraseView.setMode(ImageEraseView.EraserMode.erase);
            this.SelectMode_Panel.setVisibility(8);
            this.EraseMode_Panel1.setVisibility(0);
            View view3 = this.EraseMode_Panel2;
            if (view3 != null) {
                view3.setVisibility(0);
            }
        }
    }

    public void onStart() {
        super.onStart();
        if (getWindow() != null) {
            getWindow().setLayout(-1, -1);
            getWindow().setFlags(1024, 1024);
        }
    }
}
