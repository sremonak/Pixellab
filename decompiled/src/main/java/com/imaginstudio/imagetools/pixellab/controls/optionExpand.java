package com.imaginstudio.imagetools.pixellab.controls;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Bundle;
import android.util.Log;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.Toast;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import androidx.fragment.app.Fragment;
import com.arasthel.asyncjob.AsyncJob;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanelRenderer;
import com.imaginstudio.imagetools.pixellab.ShapeObject.PerspectiveTool;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapesCreatorRenderer;
import com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.appDefault;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;
import com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector;
import com.imaginstudio.imagetools.pixellab.controls.functions.interval;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.controls.functions.uniformScale;
import com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools;
import com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_label;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_toggle;
import com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.presets_holder;
import com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools;
import com.imaginstudio.imagetools.pixellab.controls.widgets.scrollableLinearLayout;
import com.imaginstudio.imagetools.pixellab.controls.widgets.section_title;
import com.imaginstudio.imagetools.pixellab.controls.widgets.seekArc_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector;
import com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector;
import com.imaginstudio.imagetools.pixellab.effects.noise_bg;
import com.imaginstudio.imagetools.pixellab.effects.stripes_bg;
import com.imaginstudio.imagetools.pixellab.effects.vignette_fg;
import com.imaginstudio.imagetools.pixellab.textContainer;
import com.imaginstudio.imagetools.pixellab.undo.History;
import com.imaginstudio.imagetools.pixellab.undo.HistoryType;
import info.hoang8f.android.segmented.SegmentedGroup;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;

public class optionExpand extends Fragment {
    static final int STICKER_TYPE_EMOJI = 2;
    static final int STICKER_TYPE_PRO = 4;
    static final int STICKER_TYPE_STICKER = 1;
    /* access modifiers changed from: private */
    public MainActivity callback;
    ImageButton cancelAbility;
    Runnable cancelAction;
    View.OnClickListener cancelButtonListener;
    boolean cancelled = false;
    LinearLayout controlsLayout;
    int currentStickersJob = 1;
    ImageButton doneAbility;
    View.OnClickListener doneButtonListener;
    int newShapeSize;
    Runnable positiveAction;
    ArrayList<String> references;
    ImageButton resetAbility;
    View v;

    public int toNum(int i, int i2) {
        return (int) ((((float) i) * ((float) i2)) / 100.0f);
    }

    public int toPercent(int i, int i2) {
        return (int) ((((float) i) / ((float) i2)) * 100.0f);
    }

    public void DoStickersJob(presets_holder presets_holder, int i, int i2) {
        this.currentStickersJob = i2;
        presets_holder.removeAll();
        presets_holder.startLoading();
        String str = "stickers";
        if (i2 != 1) {
            if (i2 == 2) {
                str = "emojis";
            } else if (appDefault.isPremium && i2 == 4) {
                str = "pro_stickers";
            }
        }
        final String str2 = str;
        final AssetManager assets = this.v.getContext().getAssets();
        final presets_holder presets_holder2 = presets_holder;
        final int i3 = i2;
        AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() {
            public void doOnBackground() {
                String[] strArr = new String[0];
                try {
                    if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob) {
                        strArr = assets.list(str2);
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                }
                String[] strArr2 = strArr;
                if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob) {
                    for (String str : strArr2) {
                        if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob) {
                            final String str2 = str2 + "/" + str;
                            String[] strArr3 = new String[0];
                            try {
                                if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob) {
                                    strArr3 = assets.list(str2);
                                }
                            } catch (IOException e2) {
                                e2.printStackTrace();
                            }
                            String str3 = "";
                            boolean z = false;
                            for (String str4 : strArr3) {
                                if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob && !z && str4.contains("thumb")) {
                                    str3 = str2 + "/" + str4;
                                    z = true;
                                }
                            }
                            if (!z) {
                                for (String str5 : strArr3) {
                                    if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob && !z && str5.contains("1")) {
                                        str3 = str2 + "/" + str5;
                                        z = true;
                                    }
                                }
                            }
                            if (z && !str3.isEmpty() && !optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                                final preset_ui preset_ui = new preset_ui(optionExpand.this.v.getContext(), optionExpand.this.dpToPixels(55), optionExpand.this.dpToPixels(55), optionExpand.this.dpToPixels(3), true);
                                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                    public void doInUIThread() {
                                        if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob) {
                                            presets_holder2.addPreset(preset_ui);
                                        }
                                    }
                                });
                                Bitmap bitmap = null;
                                try {
                                    if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob) {
                                        bitmap = BitmapFactory.decodeStream(assets.open(str3));
                                    }
                                } catch (IOException unused) {
                                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                        public void doInUIThread() {
                                            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob) {
                                                presets_holder2.removeView(preset_ui);
                                            }
                                        }
                                    });
                                }
                                final Bitmap bitmap2 = bitmap;
                                if (bitmap2 != null) {
                                    final float width = (float) bitmap2.getWidth();
                                    final float height = (float) bitmap2.getHeight();
                                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                        public void doInUIThread() {
                                            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob) {
                                                preset_ui.setContent(bitmap2, new View.OnClickListener() {
                                                    public void onClick(View view) {
                                                        if (optionExpand.this.getTextContainer() != null) {
                                                            optionExpand.this.getTextContainer().editCurrShape(ShapeComponent.SHAPE_TYPE_STICKER, new ImageSource(str2, true), true, (int) ((((float) optionExpand.this.newShapeSize) * width) / Math.max(width, height)), (int) ((((float) optionExpand.this.newShapeSize) * height) / Math.max(width, height)));
                                                        }
                                                    }
                                                });
                                            }
                                        }
                                    });
                                }
                            }
                        }
                    }
                }
                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                    public void doInUIThread() {
                        if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && i3 == optionExpand.this.currentStickersJob) {
                            presets_holder2.hideProgress();
                        }
                    }
                });
            }
        });
    }

    public void DoBgImagesJob(final presets_holder presets_holder, int i) {
        final AssetManager assets = this.v.getContext().getAssets();
        AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() {
            public void doOnBackground() {
                int i = 0;
                String[] strArr = new String[0];
                try {
                    if (!(optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null)) {
                        strArr = assets.list("bg");
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                }
                if (!(optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null)) {
                    int length = strArr.length;
                    int i2 = 0;
                    while (i2 < length) {
                        String str = strArr[i2];
                        if (!(optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null)) {
                            String str2 = "bg/" + str;
                            String[] strArr2 = new String[i];
                            try {
                                if (!(optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null)) {
                                    strArr2 = assets.list(str2);
                                }
                            } catch (IOException e2) {
                                e2.printStackTrace();
                            }
                            int length2 = strArr2.length;
                            final Bitmap bitmap = null;
                            int i3 = i;
                            int i4 = i3;
                            String str3 = null;
                            final String str4 = null;
                            while (i3 < length2) {
                                String str5 = strArr2[i3];
                                if (!(optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null)) {
                                    if (str5.contains("thumb")) {
                                        str3 = str2 + "/" + str5;
                                        i4 = 1;
                                    } else {
                                        str4 = str2 + "/" + str5;
                                    }
                                }
                                i3++;
                            }
                            if (i4 == 0) {
                                for (String str6 : strArr2) {
                                    if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && str6.contains("1")) {
                                        str3 = str2 + "/" + str6;
                                        i4 = 1;
                                    }
                                }
                            }
                            if (!(i4 == 0 || str3 == null || str4 == null || optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null)) {
                                final preset_ui preset_ui = new preset_ui(optionExpand.this.v.getContext());
                                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                    public void doInUIThread() {
                                        if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                                            presets_holder.addPreset(preset_ui);
                                        }
                                    }
                                });
                                try {
                                    if (!(optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null)) {
                                        bitmap = BitmapFactory.decodeStream(assets.open(str3));
                                    }
                                } catch (IOException unused) {
                                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                        public void doInUIThread() {
                                            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                                                presets_holder.removeView(preset_ui);
                                            }
                                        }
                                    });
                                }
                                if (bitmap != null) {
                                    bitmap.getWidth();
                                    bitmap.getHeight();
                                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                        public void doInUIThread() {
                                            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                                                preset_ui.setContent(bitmap, new View.OnClickListener() {
                                                    public void onClick(View view) {
                                                        if (optionExpand.this.callback != null) {
                                                            try {
                                                                optionExpand.this.callback.usedImage.setAsBitmapAssets(optionExpand.this.v.getContext(), str4);
                                                                optionExpand.this.callback.updateBackground(true);
                                                            } catch (Exception e) {
                                                                e.printStackTrace();
                                                                Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_invalid), 0).show();
                                                            }
                                                        }
                                                    }
                                                });
                                            }
                                        }
                                    });
                                }
                            }
                        }
                        i2++;
                        i = 0;
                    }
                }
                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                    public void doInUIThread() {
                        presets_holder.hideProgress();
                    }
                });
            }
        });
    }

    public static optionExpand newInstance(int i, History.ComponentType componentType, ArrayList<String> arrayList) {
        optionExpand optionexpand = new optionExpand();
        Bundle bundle = new Bundle(2);
        bundle.putInt("editFor", i);
        bundle.putSerializable("type", componentType);
        bundle.putStringArrayList("references", arrayList);
        optionexpand.setArguments(bundle);
        return optionexpand;
    }

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        ArrayList<String> arrayList;
        this.v = layoutInflater.inflate(R.layout.fragment_option_expand, viewGroup, false);
        this.newShapeSize = dpToPixels(60);
        this.controlsLayout = (LinearLayout) this.v.findViewById(R.id.controls_layout);
        this.cancelAbility = (ImageButton) this.v.findViewById(R.id.option_edit_cancel);
        this.resetAbility = (ImageButton) this.v.findViewById(R.id.option_edit_reset);
        this.doneAbility = (ImageButton) this.v.findViewById(R.id.option_edit_done);
        final int i = getArguments().getInt("editFor");
        this.cancelButtonListener = new View.OnClickListener() {
            /* access modifiers changed from: package-private */
            public void continueCancel() {
                if (optionExpand.this.cancelAction != null) {
                    optionExpand.this.cancelAction.run();
                }
                if (optionExpand.this.callback != null) {
                    optionExpand.this.callback.undoAddLastHistory();
                    optionExpand.this.callback.doneEditing();
                }
            }

            public void onClick(View view) {
                if (i < 0) {
                    AlertDialog.Builder builder = new AlertDialog.Builder(optionExpand.this.v.getContext());
                    builder.setTitle(optionExpand.this.getString(R.string.operation_confirmation));
                    builder.setMessage(R.string.confirm_stop_op);
                    builder.setPositiveButton(optionExpand.this.v.getContext().getString(17039379), new DialogInterface.OnClickListener() {
                        public void onClick(DialogInterface dialogInterface, int i) {
                            AnonymousClass3.this.continueCancel();
                        }
                    });
                    builder.setNegativeButton(optionExpand.this.v.getContext().getString(17039369), (DialogInterface.OnClickListener) null);
                    builder.show();
                    return;
                }
                continueCancel();
            }
        };
        AnonymousClass4 r4 = new View.OnClickListener() {
            public void onClick(View view) {
                if (optionExpand.this.positiveAction != null) {
                    optionExpand.this.positiveAction.run();
                }
                if (optionExpand.this.callback != null) {
                    optionExpand.this.callback.doneEditing();
                }
            }
        };
        this.doneButtonListener = r4;
        this.doneAbility.setOnClickListener(r4);
        this.cancelAbility.setOnClickListener(this.cancelButtonListener);
        History.ComponentType componentType = (History.ComponentType) getArguments().getSerializable("type");
        this.references = getArguments().getStringArrayList("references");
        if (i >= 0 || i == -16 || i == -83) {
            if (componentType == History.ComponentType.shape) {
                try {
                    this.callback.history.addAction(getSelectedShape().saveToBundle(), HistoryType.shape_action, getSelectedShape().reference);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            } else if (componentType == History.ComponentType.text) {
                try {
                    this.callback.history.addAction(getSelectedText().saveToBundle(), HistoryType.text_action, getSelectedText().reference);
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            } else if (componentType == History.ComponentType.multiple && (arrayList = this.references) != null && arrayList.size() > 0) {
                try {
                    this.callback.saveStatesForReferences(this.references);
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
            }
        }
        addControlsForMessage(i);
        return this.v;
    }

    public void doCancelAction() {
        this.cancelAbility.performClick();
    }

    /* JADX WARNING: Removed duplicated region for block: B:239:0x2893  */
    /* JADX WARNING: Removed duplicated region for block: B:405:? A[RETURN, SYNTHETIC] */
    private void addControlsForMessage(int i) {
        int i2;
        int i3;
        final int i4;
        int i5;
        int i6;
        boolean z;
        final LinearLayout linearLayout;
        final LinearLayout linearLayout2;
        int i7;
        optionExpand optionexpand = this;
        int i8 = i;
        History.ComponentType componentType = (History.ComponentType) optionexpand.getArguments().getSerializable("type");
        if (optionexpand.v != null && optionexpand.callback != null) {
            if (componentType == History.ComponentType.multiple) {
                optionexpand.cancelAbility.setVisibility(8);
                if (i8 == 74) {
                    scrollableLinearLayout scrollablelinearlayout = new scrollableLinearLayout(optionexpand.v.getContext());
                    scrollableLinearLayout scrollablelinearlayout2 = new scrollableLinearLayout(optionexpand.v.getContext());
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                    ImageButton imageButton = new ImageButton(optionexpand.v.getContext());
                    ImageButton imageButton2 = new ImageButton(optionexpand.v.getContext());
                    ImageButton imageButton3 = new ImageButton(optionexpand.v.getContext());
                    ImageButton imageButton4 = new ImageButton(optionexpand.v.getContext());
                    ImageButton imageButton5 = new ImageButton(optionexpand.v.getContext());
                    ImageButton imageButton6 = new ImageButton(optionexpand.v.getContext());
                    imageButton.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton3.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton4.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton6.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton2.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton5.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton.setColorFilter(appDefault.blueHighlightColor);
                    imageButton3.setColorFilter(appDefault.blueHighlightColor);
                    imageButton4.setColorFilter(appDefault.blueHighlightColor);
                    imageButton6.setColorFilter(appDefault.blueHighlightColor);
                    imageButton2.setColorFilter(appDefault.blueHighlightColor);
                    imageButton5.setColorFilter(appDefault.blueHighlightColor);
                    imageButton.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_left_controls));
                    imageButton3.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_right_controls));
                    imageButton4.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_top_controls));
                    imageButton6.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_bottom_controls));
                    imageButton2.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_horizontal_center));
                    imageButton5.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_vertical_center));
                    imageButton.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.left);
                        }
                    });
                    imageButton2.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.center_hor);
                        }
                    });
                    imageButton3.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.right);
                        }
                    });
                    imageButton4.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.top);
                        }
                    });
                    imageButton5.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.center_ver);
                        }
                    });
                    imageButton6.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.bottom);
                        }
                    });
                    layoutParams2.rightMargin = optionexpand.dpToPixels(5);
                    layoutParams2.leftMargin = optionexpand.dpToPixels(5);
                    layoutParams.gravity = 17;
                    layoutParams.topMargin = optionexpand.dpToPixels(7);
                    scrollablelinearlayout.add(imageButton, layoutParams2);
                    scrollablelinearlayout.add(imageButton2, layoutParams2);
                    scrollablelinearlayout.add(imageButton3, layoutParams2);
                    scrollablelinearlayout2.add(imageButton4, layoutParams2);
                    scrollablelinearlayout2.add(imageButton5, layoutParams2);
                    scrollablelinearlayout2.add(imageButton6, layoutParams2);
                    optionexpand.controlsLayout.addView(scrollablelinearlayout, layoutParams);
                    optionexpand.controlsLayout.addView(scrollablelinearlayout2, layoutParams);
                } else if (i8 == 70) {
                    slider_ui slider_ui = new slider_ui(optionexpand.v.getContext(), 6, 70, 20);
                    final option_label option_label = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_size), true, 100, 2);
                    slider_ui.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        float oldFactor = 1.0f;

                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            float scaleObjects = (float) uniformScale.scaleObjects(i);
                            option_label.setValue((int) scaleObjects);
                            float f = scaleObjects / 100.0f;
                            optionExpand.this.getTextContainer().scaleObjects(optionExpand.this.references, f / this.oldFactor);
                            this.oldFactor = f;
                        }
                    });
                    optionexpand.controlsLayout.addView(option_label);
                    optionexpand.controlsLayout.addView(slider_ui);
                } else if (i8 == 73) {
                    scrollableLinearLayout scrollablelinearlayout3 = new scrollableLinearLayout(optionexpand.v.getContext());
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
                    LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                    ImageButton imageButton7 = new ImageButton(optionexpand.v.getContext());
                    ImageButton imageButton8 = new ImageButton(optionexpand.v.getContext());
                    ImageButton imageButton9 = new ImageButton(optionexpand.v.getContext());
                    ImageButton imageButton10 = new ImageButton(optionexpand.v.getContext());
                    imageButton7.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton8.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton9.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton10.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                    imageButton7.setColorFilter(appDefault.blueHighlightColor);
                    imageButton8.setColorFilter(appDefault.blueHighlightColor);
                    imageButton9.setColorFilter(appDefault.blueHighlightColor);
                    imageButton10.setColorFilter(appDefault.blueHighlightColor);
                    imageButton7.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_left));
                    imageButton8.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_right));
                    imageButton9.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_top));
                    imageButton10.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_bottom));
                    final option_label option_label2 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_move_by), true, optionexpand.dpToPixels(3), 5);
                    final slider_ui slider_ui2 = new slider_ui(optionexpand.v.getContext(), 1, optionexpand.dpToPixels(10), optionexpand.dpToPixels(3));
                    slider_ui2.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            option_label2.setValue(i);
                        }
                    });
                    imageButton7.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().positionObjects(optionExpand.this.references, (float) (-slider_ui2.getBarValue()), 0.0f);
                        }
                    });
                    imageButton8.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().positionObjects(optionExpand.this.references, (float) slider_ui2.getBarValue(), 0.0f);
                        }
                    });
                    imageButton9.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().positionObjects(optionExpand.this.references, 0.0f, (float) (-slider_ui2.getBarValue()));
                        }
                    });
                    imageButton10.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().positionObjects(optionExpand.this.references, 0.0f, (float) slider_ui2.getBarValue());
                        }
                    });
                    layoutParams4.rightMargin = optionexpand.dpToPixels(5);
                    layoutParams4.leftMargin = optionexpand.dpToPixels(5);
                    layoutParams3.gravity = 17;
                    layoutParams3.topMargin = optionexpand.dpToPixels(7);
                    scrollablelinearlayout3.add(imageButton7, layoutParams4);
                    scrollablelinearlayout3.add(imageButton8, layoutParams4);
                    scrollablelinearlayout3.add(imageButton9, layoutParams4);
                    scrollablelinearlayout3.add(imageButton10, layoutParams4);
                    optionexpand.controlsLayout.addView(option_label2);
                    optionexpand.controlsLayout.addView(slider_ui2);
                    optionexpand.controlsLayout.addView(scrollablelinearlayout3, layoutParams3);
                } else if (i8 == 68) {
                    slider_ui slider_ui3 = new slider_ui(optionexpand.v.getContext(), -180, 180, 0);
                    final option_label option_label3 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_angle), true, 0, 1);
                    slider_ui3.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        int oldVal = 0;

                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            optionExpand.this.getTextContainer().rotateObjects(optionExpand.this.references, i - this.oldVal);
                            option_label3.setValue(i);
                            this.oldVal = i;
                        }
                    });
                    optionexpand.controlsLayout.addView(option_label3);
                    optionexpand.controlsLayout.addView(slider_ui3);
                }
            }
            if (optionexpand.callback.bg_layout != null) {
                if (i8 == 53) {
                    final int brightness = optionexpand.callback.bg_layout.getBrightness();
                    final slider_ui slider_ui4 = new slider_ui(optionexpand.v.getContext(), -100, 100, brightness);
                    final option_label option_label4 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.effect_brightness), true, brightness, 3);
                    slider_ui4.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            optionExpand.this.callback.bg_layout.setBrightness(i);
                            option_label4.setValue(i);
                        }
                    });
                    optionexpand.controlsLayout.addView(option_label4);
                    optionexpand.controlsLayout.addView(slider_ui4);
                    optionexpand.cancelAction = new Runnable() {
                        public void run() {
                            optionExpand.this.callback.bg_layout.setBrightness(brightness);
                        }
                    };
                    optionexpand.resetAbility.setVisibility(0);
                    optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            slider_ui4.setBarValue(0);
                        }
                    });
                } else if (i8 == 54) {
                    final int contrast = optionexpand.callback.bg_layout.getContrast();
                    final slider_ui slider_ui5 = new slider_ui(optionexpand.v.getContext(), 0, 100, contrast);
                    final option_label option_label5 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.effect_contrast), true, contrast, 3);
                    slider_ui5.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            optionExpand.this.callback.bg_layout.setContrast(i);
                            option_label5.setValue(i);
                        }
                    });
                    optionexpand.controlsLayout.addView(option_label5);
                    optionexpand.controlsLayout.addView(slider_ui5);
                    optionexpand.cancelAction = new Runnable() {
                        public void run() {
                            optionExpand.this.callback.bg_layout.setContrast(contrast);
                        }
                    };
                    optionexpand.resetAbility.setVisibility(0);
                    optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            slider_ui5.setBarValue(0);
                        }
                    });
                }
                if (i8 == 56) {
                    final int saturation = optionexpand.callback.bg_layout.getSaturation();
                    final slider_ui slider_ui6 = new slider_ui(optionexpand.v.getContext(), -100, 100, saturation);
                    final option_label option_label6 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.effect_saturation), true, saturation, 3);
                    slider_ui6.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            optionExpand.this.callback.bg_layout.setSaturation(i);
                            option_label6.setValue(i);
                        }
                    });
                    optionexpand.controlsLayout.addView(option_label6);
                    optionexpand.controlsLayout.addView(slider_ui6);
                    optionexpand.cancelAction = new Runnable() {
                        public void run() {
                            optionExpand.this.callback.bg_layout.setSaturation(saturation);
                        }
                    };
                    optionexpand.resetAbility.setVisibility(0);
                    optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            slider_ui6.setBarValue(0);
                        }
                    });
                }
            }
            if (i8 == 55) {
                final int hue = optionexpand.callback.bg_layout.getHue();
                final slider_ui slider_ui7 = new slider_ui(optionexpand.v.getContext(), -180, 180, hue);
                option_label option_label7 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.effect_hue), true, hue, 3);
                slider_ui7.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda0(optionexpand, option_label7));
                optionexpand.controlsLayout.addView(option_label7);
                optionexpand.controlsLayout.addView(slider_ui7);
                optionexpand.cancelAction = new Runnable() {
                    public void run() {
                        optionExpand.this.callback.bg_layout.setHue(hue);
                    }
                };
                optionexpand.resetAbility.setVisibility(0);
                optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View view) {
                        slider_ui7.setBarValue(0);
                    }
                });
            }
            if (i8 == 40) {
                final int visibility = optionexpand.callback.vignetteEffect.getVisibility();
                boolean z2 = optionexpand.callback.vignetteEffect.getVisibility() == 0;
                int vignetteColor = optionexpand.callback.vignetteEffect.getVignetteColor();
                int vignetteColorAlpha = optionexpand.callback.vignetteEffect.getVignetteColorAlpha();
                final LinearLayout linearLayout3 = new LinearLayout(optionexpand.v.getContext());
                linearLayout3.setVisibility(z2 ? 0 : 8);
                linearLayout3.setOrientation(1);
                unifiedColor_selector unifiedcolor_selector = new unifiedColor_selector(optionexpand.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, vignetteColor, (GradientMaker.GradientFill) null);
                final int i9 = vignetteColor;
                option_toggle option_toggle = new option_toggle(optionexpand.v.getContext(), z2, new CompoundButton.OnCheckedChangeListener() {
                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                        int i = 0;
                        linearLayout3.setVisibility(z ? 0 : 8);
                        vignette_fg vignette_fg = optionExpand.this.callback.vignetteEffect;
                        if (!z) {
                            i = 8;
                        }
                        vignette_fg.setVisibility(i);
                    }
                });
                unifiedcolor_selector.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                    public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                        optionExpand.this.callback.vignetteEffect.setVignetteColor(i2);
                    }
                });
                final option_label option_label8 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_alpha), true, vignetteColorAlpha, 3);
                final int i10 = vignetteColorAlpha;
                slider_ui slider_ui8 = new slider_ui(optionexpand.v.getContext(), 30, 255, i10);
                slider_ui8.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label8.setValue(i);
                        optionExpand.this.callback.vignetteEffect.setVignetteAlpha(i);
                    }
                });
                optionexpand.controlsLayout.addView(option_toggle);
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams5.topMargin = optionexpand.dpToPixels(7);
                optionexpand.controlsLayout.addView(linearLayout3, layoutParams5);
                linearLayout3.addView(unifiedcolor_selector);
                linearLayout3.addView(option_label8);
                linearLayout3.addView(slider_ui8);
                optionexpand.cancelAction = new Runnable() {
                    public void run() {
                        optionExpand.this.callback.vignetteEffect.setVignetteAlpha(i10);
                        optionExpand.this.callback.vignetteEffect.setVignetteColor(i9);
                        optionExpand.this.callback.vignetteEffect.setVisibility(visibility);
                    }
                };
            } else if (i8 == 41) {
                final int visibility2 = optionexpand.callback.quoteEffect.getVisibility();
                boolean z3 = optionexpand.callback.quoteEffect.getVisibility() == 0;
                int effectAlpha = optionexpand.callback.quoteEffect.getEffectAlpha();
                int numberToRepeat = optionexpand.callback.quoteEffect.getNumberToRepeat();
                final LinearLayout linearLayout4 = new LinearLayout(optionexpand.v.getContext());
                linearLayout4.setVisibility(z3 ? 0 : 8);
                linearLayout4.setOrientation(1);
                option_toggle option_toggle2 = new option_toggle(optionexpand.v.getContext(), z3, new CompoundButton.OnCheckedChangeListener() {
                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                        int i = 0;
                        linearLayout4.setVisibility(z ? 0 : 8);
                        noise_bg noise_bg = optionExpand.this.callback.quoteEffect;
                        if (!z) {
                            i = 8;
                        }
                        noise_bg.setVisibility(i);
                    }
                });
                final option_label option_label9 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_alpha), true, effectAlpha, 3);
                final int i11 = effectAlpha;
                final option_label option_label10 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_enhance), true, numberToRepeat, 3);
                final int i12 = numberToRepeat;
                slider_ui slider_ui9 = new slider_ui(optionexpand.v.getContext(), 30, 100, i11);
                slider_ui9.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label9.setValue(i);
                        optionExpand.this.callback.quoteEffect.setEffectAlpha(i);
                    }
                });
                slider_ui slider_ui10 = new slider_ui(optionexpand.v.getContext(), 2, 15, i12);
                slider_ui10.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label10.setValue(i);
                        optionExpand.this.callback.quoteEffect.setNumberToRepeat(i);
                    }
                });
                optionexpand.controlsLayout.addView(option_toggle2);
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams6.topMargin = optionexpand.dpToPixels(7);
                optionexpand.controlsLayout.addView(linearLayout4, layoutParams6);
                linearLayout4.addView(option_label9);
                linearLayout4.addView(slider_ui9);
                linearLayout4.addView(option_label10);
                linearLayout4.addView(slider_ui10);
                optionexpand.cancelAction = new Runnable() {
                    public void run() {
                        optionExpand.this.callback.quoteEffect.setEffectAlpha(i11);
                        optionExpand.this.callback.quoteEffect.setNumberToRepeat(i12);
                        optionExpand.this.callback.quoteEffect.setVisibility(visibility2);
                    }
                };
            } else if (i8 == 42) {
                final int visibility3 = optionexpand.callback.stripesEffect.getVisibility();
                boolean z4 = optionexpand.callback.stripesEffect.getVisibility() == 0;
                int effectAlpha2 = optionexpand.callback.stripesEffect.getEffectAlpha();
                int numberToRepeat2 = optionexpand.callback.stripesEffect.getNumberToRepeat();
                final LinearLayout linearLayout5 = new LinearLayout(optionexpand.v.getContext());
                linearLayout5.setVisibility(z4 ? 0 : 8);
                linearLayout5.setOrientation(1);
                option_toggle option_toggle3 = new option_toggle(optionexpand.v.getContext(), z4, new CompoundButton.OnCheckedChangeListener() {
                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                        int i = 0;
                        linearLayout5.setVisibility(z ? 0 : 8);
                        stripes_bg stripes_bg = optionExpand.this.callback.stripesEffect;
                        if (!z) {
                            i = 8;
                        }
                        stripes_bg.setVisibility(i);
                    }
                });
                final option_label option_label11 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_alpha), true, effectAlpha2, 3);
                final int i13 = effectAlpha2;
                final option_label option_label12 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_repeat), true, numberToRepeat2, 3);
                final int i14 = numberToRepeat2;
                slider_ui slider_ui11 = new slider_ui(optionexpand.v.getContext(), 5, 255, i13);
                slider_ui11.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label11.setValue(i);
                        optionExpand.this.callback.stripesEffect.setEffectAlpha(i);
                    }
                });
                slider_ui slider_ui12 = new slider_ui(optionexpand.v.getContext(), 2, 15, i14);
                slider_ui12.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label12.setValue(i);
                        optionExpand.this.callback.stripesEffect.setNumberToRepeat(i);
                    }
                });
                optionexpand.controlsLayout.addView(option_toggle3);
                LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams7.topMargin = optionexpand.dpToPixels(7);
                optionexpand.controlsLayout.addView(linearLayout5, layoutParams7);
                linearLayout5.addView(option_label11);
                linearLayout5.addView(slider_ui11);
                linearLayout5.addView(option_label12);
                linearLayout5.addView(slider_ui12);
                optionexpand.cancelAction = new Runnable() {
                    public void run() {
                        optionExpand.this.callback.stripesEffect.setEffectAlpha(i13);
                        optionExpand.this.callback.stripesEffect.setNumberToRepeat(i14);
                        optionExpand.this.callback.stripesEffect.setVisibility(visibility3);
                    }
                };
            }
            if (optionexpand.callback.perspectiveTool == null || optionexpand.getSelectedShape() == null || i8 != 51) {
                i2 = 50;
            } else {
                final PointF pointF = new PointF(optionexpand.getSelectedShape().perspectivePoint1.x, optionexpand.getSelectedShape().perspectivePoint1.y);
                final PointF pointF2 = new PointF(optionexpand.getSelectedShape().perspectivePoint2.x, optionexpand.getSelectedShape().perspectivePoint2.y);
                final PointF pointF3 = new PointF(optionexpand.getSelectedShape().perspectivePoint3.x, optionexpand.getSelectedShape().perspectivePoint3.y);
                final PointF pointF4 = new PointF(optionexpand.getSelectedShape().perspectivePoint4.x, optionexpand.getSelectedShape().perspectivePoint4.y);
                final boolean isPerspectiveEnabled = optionexpand.getSelectedShape().isPerspectiveEnabled();
                optionexpand.callback.perspectiveTool.setComponentReference(optionexpand.getSelectedShape());
                optionexpand.callback.perspectiveTool.setVisibility(0);
                optionexpand.callback.perspectiveTool.setPerspectiveToolInterface(new PerspectiveTool.PerspectiveToolInterface() {
                    public void handlesDragged(PointF pointF, PointF pointF2, PointF pointF3, PointF pointF4) {
                        optionExpand.this.getSelectedShape().setPerspectivePoints(pointF, pointF2, pointF3, pointF4);
                    }
                });
                optionexpand.callback.perspectiveTool.setHandles(optionexpand.getSelectedShape().perspectivePoint1, optionexpand.getSelectedShape().perspectivePoint2, optionexpand.getSelectedShape().perspectivePoint3, optionexpand.getSelectedShape().perspectivePoint4, new RectF(optionexpand.getSelectedShape().getX(), optionexpand.getSelectedShape().getY(), optionexpand.getSelectedShape().getX() + optionexpand.getSelectedShape().getShapeWidth(), optionexpand.getSelectedShape().getY() + optionexpand.getSelectedShape().getShapeHeight()));
                option_toggle option_toggle4 = new option_toggle(optionexpand.v.getContext(), isPerspectiveEnabled, new CompoundButton.OnCheckedChangeListener() {
                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                        optionExpand.this.getSelectedShape().setPerspectiveEnabled(z);
                    }
                });
                ImageButton imageButton11 = new ImageButton(optionexpand.v.getContext());
                imageButton11.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                imageButton11.setColorFilter(appDefault.blueHighlightColor);
                imageButton11.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_clear));
                imageButton11.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View view) {
                        optionExpand.this.getSelectedShape().restorePerspectivePoints();
                        optionExpand.this.callback.perspectiveTool.setHandles(optionExpand.this.getSelectedShape().perspectivePoint1, optionExpand.this.getSelectedShape().perspectivePoint2, optionExpand.this.getSelectedShape().perspectivePoint3, optionExpand.this.getSelectedShape().perspectivePoint4);
                    }
                });
                LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                layoutParams8.gravity = 1;
                optionexpand.controlsLayout.addView(option_toggle4);
                optionexpand.controlsLayout.addView(imageButton11, layoutParams8);
                i2 = 50;
                boolean z5 = R.drawable.round_button_style;
                optionexpand.cancelAction = new Runnable() {
                    public void run() {
                        optionExpand.this.getSelectedShape().setPerspectiveEnabled(isPerspectiveEnabled);
                        optionExpand.this.getSelectedShape().setPerspectivePoints(pointF, pointF2, pointF3, pointF4);
                    }
                };
            }
            if (optionexpand.callback.arrowPanel != null && i8 == -84) {
                final option_label option_label13 = new option_label(optionexpand.v.getContext(), optionexpand.getString(R.string.begin_size), true, 200, 2);
                final slider_ui slider_ui13 = new slider_ui(optionexpand.v.getContext(), 10, 60, 20);
                final SegmentedSelector segmentedSelector = new SegmentedSelector(optionexpand.v.getContext());
                HorizontalScrollView horizontalScrollView = new HorizontalScrollView(optionexpand.v.getContext());
                segmentedSelector.addItems(ArrowPanel.getArrowInstances());
                final SegmentedSelector segmentedSelector2 = new SegmentedSelector(optionexpand.v.getContext());
                HorizontalScrollView horizontalScrollView2 = new HorizontalScrollView(optionexpand.v.getContext());
                segmentedSelector2.addItems(ArrowPanel.getArrowInstances());
                option_label option_label14 = new option_label(optionexpand.v.getContext(), optionexpand.getString(R.string.end_size), true, 200, 2);
                final slider_ui slider_ui14 = new slider_ui(optionexpand.v.getContext(), 10, 60, 20);
                if (optionexpand.callback.arrowPanel.editShapeReference != null) {
                    optionexpand.callback.arrowPanel.editShapeReference.hideTemp();
                }
                HorizontalScrollView horizontalScrollView3 = horizontalScrollView2;
                final option_label option_label15 = option_label14;
                optionexpand.callback.arrowPanel.initiate(new ArrowPanel.OnArrowListener() {
                    public void startChanged(ArrowPanel.ArrowHead arrowHead) {
                        if (arrowHead.isAdjustableSize()) {
                            option_label13.setValue(slider_ui13.getBarValue() * 10);
                            slider_ui13.setVisibility(0);
                            return;
                        }
                        option_label13.setValue(100);
                        slider_ui13.setVisibility(8);
                    }

                    public void endChanged(ArrowPanel.ArrowHead arrowHead) {
                        if (arrowHead.isAdjustableSize()) {
                            option_label15.setValue(slider_ui13.getBarValue() * 10);
                            slider_ui14.setVisibility(0);
                            return;
                        }
                        option_label15.setValue(100);
                        slider_ui14.setVisibility(8);
                    }
                });
                segmentedSelector.setListener(new SegmentedSelector.OnSegmentedSelect() {
                    public void selected(int i) {
                        optionExpand.this.callback.arrowPanel.setStartArrowHead(segmentedSelector.getArrowHeadFromId(i));
                    }
                });
                segmentedSelector2.setListener(new SegmentedSelector.OnSegmentedSelect() {
                    public void selected(int i) {
                        optionExpand.this.callback.arrowPanel.setEndArrowHead(segmentedSelector2.getArrowHeadFromId(i));
                    }
                });
                segmentedSelector2.setSelected(1);
                segmentedSelector.setSelected(0);
                final option_label option_label16 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_size), true, ArrowPanel.defaultMiddleSize, 3);
                slider_ui slider_ui15 = new slider_ui(optionexpand.v.getContext(), 1, optionexpand.dpToPixels(i2), ArrowPanel.defaultMiddleSize);
                slider_ui13.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label13.setValue(i * 10);
                        optionExpand.this.callback.arrowPanel.setBeginArrowMultiplier(((float) i) / 10.0f);
                    }
                });
                slider_ui14.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label15.setValue(i * 10);
                        optionExpand.this.callback.arrowPanel.setEndArrowMultiplier(((float) i) / 10.0f);
                    }
                });
                slider_ui15.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label16.setValue(i);
                        optionExpand.this.callback.arrowPanel.setArrowSize(i);
                    }
                });
                final option_label option_label17 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_opacity), true, 100, 2);
                final slider_ui slider_ui16 = new slider_ui(optionexpand.v.getContext(), 0, 100, 100);
                slider_ui16.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label17.setValue(i);
                        if (z) {
                            optionExpand.this.callback.arrowPanel.setFillOpacity(i);
                        }
                    }
                });
                unifiedColor_selector unifiedcolor_selector2 = new unifiedColor_selector(optionexpand.v.getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
                unifiedcolor_selector2.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                    public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                        optionExpand.this.callback.arrowPanel.setFill(i, i2, gradientFill);
                        slider_ui16.setBarValue(i == unifiedColor_selector.TYPE_GRADIENT ? 100 : (int) (((float) Color.alpha(i2)) * 0.39215687f));
                    }
                });
                final option_label option_label18 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_stroke_width), true, optionexpand.callback.arrowPanel.fillOptions.getStroke_width(), 3);
                unifiedColor_selector unifiedcolor_selector3 = unifiedcolor_selector2;
                option_label option_label19 = option_label17;
                slider_ui slider_ui17 = slider_ui16;
                slider_ui slider_ui18 = slider_ui14;
                slider_ui slider_ui19 = new slider_ui(optionexpand.v.getContext(), 0, optionexpand.dpToPixels(20), optionexpand.callback.arrowPanel.fillOptions.getStroke_width());
                slider_ui19.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label18.setValue(i);
                        optionExpand.this.callback.arrowPanel.setStrokeWidth(i);
                    }
                });
                final option_label option_label20 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_opacity), true, 50, 2);
                option_label option_label21 = option_label18;
                final slider_ui slider_ui20 = new slider_ui(optionexpand.v.getContext(), 0, 100, 50);
                slider_ui20.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }

                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                        option_label20.setValue(i);
                        if (z) {
                            optionExpand.this.callback.arrowPanel.setStrokeOpacity(i);
                        }
                    }
                });
                unifiedColor_selector unifiedcolor_selector4 = new unifiedColor_selector(optionexpand.v.getContext(), true, unifiedColor_selector.TYPE_COLOR, -7829368, new GradientMaker.GradientFill());
                unifiedcolor_selector4.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                    public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                        optionExpand.this.callback.arrowPanel.setStroke(i, i2, gradientFill);
                        slider_ui20.setBarValue(i == unifiedColor_selector.TYPE_GRADIENT ? 100 : (int) (((float) Color.alpha(i2)) * 0.39215687f));
                    }
                });
                LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams9.gravity = 1;
                int dpToPxInt = commonFuncs.dpToPxInt(10);
                layoutParams9.bottomMargin = dpToPxInt;
                layoutParams9.topMargin = dpToPxInt;
                optionexpand.controlsLayout.addView(option_label16);
                optionexpand.controlsLayout.addView(slider_ui15);
                optionexpand.controlsLayout.addView(option_label13);
                optionexpand.controlsLayout.addView(slider_ui13);
                horizontalScrollView.addView(segmentedSelector);
                horizontalScrollView3.addView(segmentedSelector2);
                optionexpand.controlsLayout.addView(horizontalScrollView, layoutParams9);
                optionexpand.controlsLayout.addView(option_label15);
                optionexpand.controlsLayout.addView(slider_ui18);
                optionexpand.controlsLayout.addView(horizontalScrollView3, layoutParams9);
                optionexpand.controlsLayout.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.fill_fill)));
                optionexpand.controlsLayout.addView(option_label19);
                optionexpand.controlsLayout.addView(slider_ui17);
                optionexpand.controlsLayout.addView(new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.fill_color), false, 0, 3));
                optionexpand.controlsLayout.addView(unifiedcolor_selector3);
                optionexpand.controlsLayout.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.fill_stroke)));
                optionexpand.controlsLayout.addView(option_label21);
                optionexpand.controlsLayout.addView(slider_ui19);
                optionexpand.controlsLayout.addView(option_label20);
                optionexpand.controlsLayout.addView(slider_ui20);
                optionexpand.controlsLayout.addView(new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.stroke_fill_color), false, 0, 3));
                optionexpand.controlsLayout.addView(unifiedcolor_selector4);
                optionexpand.positiveAction = new Runnable() {
                    public void run() {
                        String str;
                        try {
                            Bundle bundle = optionExpand.this.callback.arrowPanel.toBundle();
                            Bitmap bitmapFromBezierPanel = optionExpand.this.callback.arrowPanel.getBitmapFromBezierPanel((int) 2.0f);
                            File cacheFile = commonFuncs.getCacheFile(commonFuncs.generateName("drawingArrow"), optionExpand.this.v.getContext());
                            Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(bitmapFromBezierPanel);
                            if (!(autoCropBound.right == -1 || autoCropBound.left == -1 || autoCropBound.top == -1)) {
                                if (autoCropBound.bottom != -1) {
                                    Bitmap autoCropBitmap = DrawingPanelRenderer.autoCropBitmap(bitmapFromBezierPanel, autoCropBound);
                                    float f = ((float) autoCropBound.left) / 2.0f;
                                    float f2 = ((float) autoCropBound.top) / 2.0f;
                                    float width = ((float) autoCropBound.width()) / 2.0f;
                                    float height = ((float) autoCropBound.height()) / 2.0f;
                                    commonFuncs.saveFile(autoCropBitmap, cacheFile, 1);
                                    if (optionExpand.this.callback.arrowPanel.editShapeReference != null) {
                                        str = optionExpand.this.callback.arrowPanel.editShapeReference.reference;
                                        optionExpand.this.callback.saveCurrShapeState(optionExpand.this.callback.arrowPanel.editShapeReference);
                                        float f3 = width;
                                        ShapeComponent shapeComponent = optionExpand.this.callback.arrowPanel.editShapeReference;
                                        shapeComponent.editSrc(ShapeComponent.SHAPE_TYPE_ARROW, new ImageSource(cacheFile.getPath()), true, f3, height);
                                        if (optionExpand.this.callback.arrowPanel.changedGeometry) {
                                            optionExpand.this.callback.arrowPanel.editShapeReference.rotateShape(0);
                                            optionExpand.this.callback.arrowPanel.editShapeReference.setX(f);
                                            optionExpand.this.callback.arrowPanel.editShapeReference.setY(f2);
                                        }
                                    } else {
                                        str = optionExpand.this.getTextContainer().addNewShape(ShapeComponent.SHAPE_TYPE_ARROW, new ImageSource(cacheFile.getPath()), false, f, f2, width, height);
                                    }
                                    optionExpand.this.getTextContainer().getShapeByRef(str).setArrowData(bundle);
                                    return;
                                }
                            }
                            Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_save_image), 0).show();
                        } catch (Exception unused) {
                            Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_save_image), 0).show();
                        }
                    }
                };
            }
            if (optionexpand.callback.bezierPanel != null) {
                i3 = i;
                if (i3 == -82) {
                    final BezierTools bezierTools = new BezierTools(optionexpand.v.getContext(), optionexpand.callback.bezierPanel, false);
                    ShapeComponent shapeComponent = optionexpand.callback.bezierPanel.editShapeReference;
                    optionexpand.callback.bezierPanel.restoreOptions();
                    optionexpand.callback.bezierPanel.editShapeReference = shapeComponent;
                    if (optionexpand.callback.bezierPanel.editShapeReference != null) {
                        optionexpand.callback.bezierPanel.editShapeReference.hideTemp();
                    }
                    optionexpand.callback.bezierPanel.initiate();
                    optionexpand.callback.bezierPanel.setListener(new BezierPanel.OnBezierPanelAction() {
                        public void selectionChanged(int i) {
                            bezierTools.updateFor(i, optionExpand.this.callback.bezierPanel.customBeziers);
                        }

                        public void pathChanged(int i, boolean z, boolean z2, boolean z3) {
                            bezierTools.updateActionsVisibility(i, z, z2, z3);
                        }

                        public void updateMode(BezierPanel.BezierMode bezierMode) {
                            bezierTools.setMode(bezierMode);
                        }
                    });
                    optionexpand.positiveAction = new Runnable() {
                        public void run() {
                            String str;
                            try {
                                Bundle pathsToBundle = optionExpand.this.callback.bezierPanel.pathsToBundle(true);
                                pathsToBundle.putStringArrayList(appStateConstants.BEZIER_CURVE_RECT, commonFuncs.rectFToArr(new RectF(0.0f, 0.0f, (float) MainActivity.helperClass.getContainerWidth(), (float) MainActivity.helperClass.getContainerHeight())));
                                Bitmap bitmapFromBezierPanel = optionExpand.this.callback.bezierPanel.getBitmapFromBezierPanel((int) 2.0f);
                                File cacheFile = commonFuncs.getCacheFile(commonFuncs.generateName("drawingBezier"), optionExpand.this.v.getContext());
                                Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(bitmapFromBezierPanel);
                                if (!(autoCropBound.right == -1 || autoCropBound.left == -1 || autoCropBound.top == -1)) {
                                    if (autoCropBound.bottom != -1) {
                                        Bitmap autoCropBitmap = DrawingPanelRenderer.autoCropBitmap(bitmapFromBezierPanel, autoCropBound);
                                        float f = ((float) autoCropBound.left) / 2.0f;
                                        float f2 = ((float) autoCropBound.top) / 2.0f;
                                        float width = ((float) autoCropBound.width()) / 2.0f;
                                        float height = ((float) autoCropBound.height()) / 2.0f;
                                        commonFuncs.saveFile(autoCropBitmap, cacheFile, 1);
                                        if (optionExpand.this.callback.bezierPanel.editShapeReference != null) {
                                            str = optionExpand.this.callback.bezierPanel.editShapeReference.reference;
                                            float min = Math.min(optionExpand.this.callback.bezierPanel.editShapeReference.width_f / width, optionExpand.this.callback.bezierPanel.editShapeReference.height_f / height);
                                            optionExpand.this.callback.saveCurrShapeState(optionExpand.this.callback.bezierPanel.editShapeReference);
                                            optionExpand.this.callback.bezierPanel.editShapeReference.editSrc(ShapeComponent.SHAPE_TYPE_BEZIER, new ImageSource(cacheFile.getPath()), true, (float) ((int) (width * min)), (float) ((int) (min * height)));
                                        } else {
                                            str = optionExpand.this.getTextContainer().addNewShape(ShapeComponent.SHAPE_TYPE_BEZIER, new ImageSource(cacheFile.getPath()), false, f, f2, width, height);
                                        }
                                        optionExpand.this.getTextContainer().getShapeByRef(str).setBezierShapeData(pathsToBundle);
                                        return;
                                    }
                                }
                                Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_save_image), 0).show();
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        }
                    };
                    optionexpand.controlsLayout.addView(bezierTools);
                }
            } else {
                i3 = i;
            }
            if (optionexpand.callback.shapesCreatorTool != null && i3 == -60) {
                optionexpand.callback.shapesCreatorTool.init();
                if (optionexpand.callback.shapesCreatorTool.editShapeReference != null) {
                    optionexpand.callback.shapesCreatorTool.editShapeReference.hideTemp();
                }
                option_label option_label22 = new option_label(optionexpand.v.getContext(), optionexpand.getString(R.string.option_label_radius), true, 0, 2);
                slider_ui slider_ui21 = new slider_ui(optionexpand.v.getContext(), 0, 100, 0);
                ShapeChoiceId shapeChoiceId = new ShapeChoiceId(optionexpand.v.getContext(), BoundedShape.ShapeLabel.rect);
                LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(70), optionexpand.dpToPixels(55));
                layoutParams10.gravity = 17;
                layoutParams10.bottomMargin = optionexpand.dpToPixels(5);
                option_label option_label23 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_opacity), true, 100, 2);
                slider_ui slider_ui22 = new slider_ui(optionexpand.v.getContext(), 0, 100, 100);
                unifiedColor_selector unifiedcolor_selector5 = new unifiedColor_selector(optionexpand.v.getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
                option_label option_label24 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_stroke_width), true, 0, 3);
                slider_ui slider_ui23 = new slider_ui(optionexpand.v.getContext(), 0, optionexpand.dpToPixels(20), 0);
                option_label option_label25 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_opacity), true, 100, 2);
                slider_ui slider_ui24 = new slider_ui(optionexpand.v.getContext(), 0, 100, 100);
                unifiedColor_selector unifiedcolor_selector6 = new unifiedColor_selector(optionexpand.v.getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
                option_label option_label26 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_blur_radius), true, 0, 3);
                slider_ui slider_ui25 = new slider_ui(optionexpand.v.getContext(), 0, 25, 0);
                SegmentedSelector segmentedSelector3 = new SegmentedSelector(optionexpand.getContext());
                segmentedSelector3.addItems(R.drawable.round_cap24, R.drawable.butt_cap24, R.drawable.square_cap24);
                slider_ui slider_ui26 = slider_ui22;
                slider_ui slider_ui27 = slider_ui25;
                slider_ui slider_ui28 = slider_ui23;
                slider_ui slider_ui29 = slider_ui24;
                SegmentedSelector segmentedSelector4 = segmentedSelector3;
                option_label option_label27 = option_label23;
                unifiedColor_selector unifiedcolor_selector7 = unifiedcolor_selector5;
                option_label option_label28 = option_label24;
                option_label option_label29 = option_label25;
                optionexpand.callback.shapesCreatorTool.updateControlsFromBundle(shapeChoiceId, option_label22, slider_ui21, option_label27, slider_ui26, unifiedcolor_selector7, option_label28, slider_ui28, option_label29, slider_ui29, unifiedcolor_selector6, segmentedSelector4, option_label26, slider_ui27);
                option_label option_label30 = option_label27;
                slider_ui slider_ui30 = slider_ui26;
                unifiedColor_selector unifiedcolor_selector8 = unifiedcolor_selector7;
                option_label option_label31 = option_label28;
                slider_ui slider_ui31 = slider_ui28;
                option_label option_label32 = option_label29;
                slider_ui slider_ui32 = slider_ui29;
                unifiedColor_selector unifiedcolor_selector9 = unifiedcolor_selector6;
                SegmentedSelector segmentedSelector5 = segmentedSelector4;
                option_label option_label33 = option_label26;
                LinearLayout.LayoutParams layoutParams11 = layoutParams10;
                LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams12.gravity = 17;
                layoutParams12.bottomMargin = commonFuncs.dpToPxInt(10);
                shapeChoiceId.setChangeListener(new optionExpand$$ExternalSyntheticLambda2(optionexpand, option_label22, slider_ui21));
                slider_ui21.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda3(optionexpand, option_label22));
                slider_ui30.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda4(optionexpand, option_label30));
                unifiedcolor_selector8.setOnColorChangeListener(new optionExpand$$ExternalSyntheticLambda5(optionexpand));
                slider_ui31.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda6(optionexpand, option_label31));
                slider_ui32.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda7(optionexpand, option_label32));
                unifiedcolor_selector9.setOnColorChangeListener(new optionExpand$$ExternalSyntheticLambda8(optionexpand));
                slider_ui27.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda9(optionexpand, option_label33));
                SegmentedSelector segmentedSelector6 = segmentedSelector4;
                segmentedSelector6.setListener(new optionExpand$$ExternalSyntheticLambda10(optionexpand));
                optionexpand.controlsLayout.addView(shapeChoiceId, layoutParams11);
                optionexpand.controlsLayout.addView(option_label22);
                optionexpand.controlsLayout.addView(slider_ui21);
                optionexpand.controlsLayout.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.fill_fill)));
                optionexpand.controlsLayout.addView(option_label30);
                optionexpand.controlsLayout.addView(slider_ui30);
                optionexpand.controlsLayout.addView(new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.fill_color), false, 0, 3));
                optionexpand.controlsLayout.addView(unifiedcolor_selector8);
                optionexpand.controlsLayout.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.fill_stroke)));
                optionexpand.controlsLayout.addView(option_label31);
                optionexpand.controlsLayout.addView(slider_ui31);
                optionexpand.controlsLayout.addView(option_label32);
                optionexpand.controlsLayout.addView(slider_ui32);
                optionexpand.controlsLayout.addView(new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.stroke_fill_color), false, 0, 3));
                optionexpand.controlsLayout.addView(unifiedcolor_selector9);
                optionexpand.controlsLayout.addView(segmentedSelector6, layoutParams12);
                optionexpand.controlsLayout.addView(option_label33);
                optionexpand.controlsLayout.addView(slider_ui27);
                optionexpand.positiveAction = new Runnable() {
                    public void run() {
                        String str;
                        try {
                            Bundle bundle = optionExpand.this.callback.shapesCreatorTool.toBundle();
                            Rect boundingBox = optionExpand.this.callback.shapesCreatorTool.getBoundingBox();
                            if (!commonFuncs.isValidRect(boundingBox)) {
                                Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_save_image), 0).show();
                                return;
                            }
                            Bitmap bitmapFromShape = ShapesCreatorRenderer.getBitmapFromShape(optionExpand.this.callback.shapesCreatorTool, 2, boundingBox);
                            File cacheFile = commonFuncs.getCacheFile(commonFuncs.generateName("drawingShape"), optionExpand.this.v.getContext());
                            commonFuncs.saveFile(bitmapFromShape, cacheFile, 1);
                            if (optionExpand.this.callback.shapesCreatorTool.editShapeReference != null) {
                                str = optionExpand.this.callback.shapesCreatorTool.editShapeReference.reference;
                                optionExpand.this.callback.saveCurrShapeState(optionExpand.this.callback.shapesCreatorTool.editShapeReference);
                                optionExpand.this.callback.shapesCreatorTool.editShapeReference.editSrc(ShapeComponent.SHAPE_TYPE_SHAPE, new ImageSource(cacheFile.getPath()), true, (float) boundingBox.width(), (float) boundingBox.height());
                                if (optionExpand.this.callback.shapesCreatorTool.changedGeometry) {
                                    optionExpand.this.callback.shapesCreatorTool.editShapeReference.rotateShape(0);
                                    optionExpand.this.callback.shapesCreatorTool.editShapeReference.setX((float) boundingBox.left);
                                    optionExpand.this.callback.shapesCreatorTool.editShapeReference.setY((float) boundingBox.top);
                                }
                            } else {
                                str = optionExpand.this.getTextContainer().addNewShape(ShapeComponent.SHAPE_TYPE_SHAPE, new ImageSource(cacheFile.getPath()), false, (float) boundingBox.left, (float) boundingBox.top, (float) boundingBox.width(), (float) boundingBox.height());
                            }
                            optionExpand.this.getTextContainer().getShapeByRef(str).setShapeData(bundle);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                };
            }
            if (optionexpand.callback.drawingPanel != null) {
                i4 = i;
                if (i4 == -30) {
                    optionexpand.callback.drawingPanel.setVisibility(0);
                    optionexpand.callback.drawingPanel.restoreOptions();
                    optionexpand.callback.drawingPanel.setCurrColor(ViewCompat.MEASURED_STATE_MASK);
                    optionexpand.callback.drawingPanel.setCurrStrokeWidth(optionexpand.dpToPixels(5));
                    optionexpand.callback.drawingPanel.setCurrBlur(0);
                    optionexpand.callback.drawingPanel.setCurrFill(false);
                    optionexpand.callback.drawingPanel.setCurrNeon(false);
                    optionexpand.callback.drawingPanel.setCurrDashed(false);
                    LinearLayout linearLayout6 = new LinearLayout(optionexpand.v.getContext());
                    linearLayout6.setOrientation(0);
                    LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(-2, -2);
                    LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(40), optionexpand.dpToPixels(40));
                    ImageButton imageButton12 = new ImageButton(optionexpand.v.getContext());
                    ImageButton imageButton13 = new ImageButton(optionexpand.v.getContext());
                    final ImageButton imageButton14 = new ImageButton(optionexpand.v.getContext());
                    imageButton12.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand.v.getContext(), R.drawable.round_button_style));
                    imageButton13.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand.v.getContext(), R.drawable.round_button_style));
                    imageButton14.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand.v.getContext(), R.drawable.round_button_style));
                    imageButton12.setColorFilter(appDefault.blueHighlightColor);
                    imageButton13.setColorFilter(appDefault.blueHighlightColor);
                    imageButton14.setColorFilter(appDefault.blueHighlightColor);
                    imageButton12.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_undo));
                    imageButton13.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_clear));
                    imageButton14.setImageDrawable(ContextCompat.getDrawable(optionexpand.v.getContext(), R.drawable.draw_erase));
                    imageButton12.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.callback.drawingPanel.undo();
                        }
                    });
                    imageButton13.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View view) {
                            optionExpand.this.callback.drawingPanel.clearMe();
                        }
                    });
                    final unifiedColor_selector unifiedcolor_selector10 = new unifiedColor_selector(optionexpand.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, ViewCompat.MEASURED_STATE_MASK, (GradientMaker.GradientFill) null);
                    imageButton14.setOnClickListener(new View.OnClickListener() {
                        boolean enabled = false;

                        public void onClick(View view) {
                            boolean z = !this.enabled;
                            this.enabled = z;
                            imageButton14.setSelected(z);
                            optionExpand.this.callback.drawingPanel.setCurrPenType(this.enabled ? DrawingPanel.PenType.eraser : DrawingPanel.PenType.default_pen);
                            unifiedcolor_selector10.setVisibility(this.enabled ? 8 : 0);
                        }
                    });
                    layoutParams14.rightMargin = optionexpand.dpToPixels(5);
                    layoutParams14.leftMargin = optionexpand.dpToPixels(5);
                    layoutParams13.gravity = 17;
                    linearLayout6.addView(imageButton12, layoutParams14);
                    linearLayout6.addView(imageButton13, layoutParams14);
                    linearLayout6.addView(imageButton14, layoutParams14);
                    optionexpand.controlsLayout.addView(linearLayout6, layoutParams13);
                    unifiedcolor_selector10.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                        public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                            optionExpand.this.callback.drawingPanel.setCurrColor(i2);
                        }
                    });
                    final option_label option_label34 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_pen_size), true, optionexpand.dpToPixels(5), 3);
                    slider_ui slider_ui33 = new slider_ui(optionexpand.v.getContext(), 1, optionexpand.dpToPixels(40), optionexpand.callback.drawingPanel.getCurrStrokeWidth());
                    final option_label option_label35 = new option_label(optionexpand.v.getContext(), optionexpand.getString(R.string.smoothness), true, optionexpand.callback.drawingPanel.getSmoothness(), 2);
                    slider_ui slider_ui34 = new slider_ui(optionexpand.v.getContext(), 0, 100, optionexpand.callback.drawingPanel.getSmoothness());
                    slider_ui34.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            optionExpand.this.callback.drawingPanel.setSmoothness(i);
                            option_label35.setValue(i);
                        }
                    });
                    final option_label option_label36 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_blur_radius), true, 0, 3);
                    slider_ui slider_ui35 = new slider_ui(optionexpand.v.getContext(), 0, 25, 0);
                    final option_toggle option_toggle5 = new option_toggle(optionexpand.v.getContext(), false, (CompoundButton.OnCheckedChangeListener) null);
                    final option_toggle option_toggle6 = new option_toggle(optionexpand.v.getContext(), false, (CompoundButton.OnCheckedChangeListener) null);
                    option_toggle5.setOnCheckedChange(new CompoundButton.OnCheckedChangeListener() {
                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                            if (option_toggle6.getState() && z) {
                                option_toggle6.toggle(false);
                            }
                            optionExpand.this.callback.drawingPanel.setCurrFill(z);
                        }
                    });
                    option_toggle6.setOnCheckedChange(new CompoundButton.OnCheckedChangeListener() {
                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                            if (option_toggle5.getState() && z) {
                                option_toggle5.toggle(false);
                            }
                            optionExpand.this.callback.drawingPanel.setCurrDashed(z);
                        }
                    });
                    option_toggle option_toggle7 = new option_toggle(optionexpand.v.getContext(), false, new CompoundButton.OnCheckedChangeListener() {
                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                            optionExpand.this.callback.drawingPanel.setCurrNeon(z);
                        }
                    });
                    option_toggle5.setToggleLabel(optionexpand.callback.getString(R.string.drawing_fill));
                    option_toggle6.setToggleLabel(optionexpand.callback.getString(R.string.drawing_dashed));
                    option_toggle7.setToggleLabel(optionexpand.callback.getString(R.string.drawing_neon));
                    slider_ui33.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            optionExpand.this.callback.drawingPanel.setCurrStrokeWidth(i);
                            option_label34.setValue(i);
                        }
                    });
                    slider_ui35.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            optionExpand.this.callback.drawingPanel.setCurrBlur(i);
                            option_label36.setValue(i);
                        }
                    });
                    optionexpand.controlsLayout.addView(unifiedcolor_selector10);
                    optionexpand.controlsLayout.addView(option_label34);
                    optionexpand.controlsLayout.addView(slider_ui33);
                    optionexpand.controlsLayout.addView(option_label35);
                    optionexpand.controlsLayout.addView(slider_ui34);
                    optionexpand.controlsLayout.addView(option_toggle5);
                    optionexpand.controlsLayout.addView(option_toggle6);
                    optionexpand.controlsLayout.addView(option_toggle7);
                    optionexpand.controlsLayout.addView(option_label36);
                    optionexpand.controlsLayout.addView(slider_ui35);
                    optionexpand.positiveAction = new Runnable() {
                        public void run() {
                            if (!optionExpand.this.callback.drawingPanel.drawingsEmpty()) {
                                Bitmap bitmapFromDrawing = DrawingPanelRenderer.getBitmapFromDrawing(optionExpand.this.callback.drawingPanel, (int) 2.0f);
                                Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(bitmapFromDrawing);
                                if (autoCropBound.right == -1 || autoCropBound.left == -1 || autoCropBound.top == -1 || autoCropBound.bottom == -1) {
                                    Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_no_draw), 0).show();
                                    return;
                                }
                                Bitmap autoCropBitmap = DrawingPanelRenderer.autoCropBitmap(bitmapFromDrawing, autoCropBound);
                                String generateName = commonFuncs.generateName("drawing");
                                float f = ((float) autoCropBound.left) / 2.0f;
                                float f2 = ((float) autoCropBound.top) / 2.0f;
                                float width = ((float) autoCropBound.width()) / 2.0f;
                                float height = ((float) autoCropBound.height()) / 2.0f;
                                File cacheFile = commonFuncs.getCacheFile(generateName, optionExpand.this.v.getContext());
                                commonFuncs.saveFile(autoCropBitmap, cacheFile, 1);
                                optionExpand.this.getTextContainer().addNewShape(ShapeComponent.SHAPE_TYPE_DRAWING, new ImageSource(cacheFile.getPath()), false, f, f2, width, height);
                                return;
                            }
                            Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_no_draw), 0).show();
                        }
                    };
                }
            } else {
                i4 = i;
            }
            if (i4 == 33) {
                final int type = optionexpand.callback.usedImage.getType();
                final int currColor = optionexpand.callback.usedImage.getCurrColor();
                final GradientMaker.GradientFill currGradient = optionexpand.callback.usedImage.getCurrGradient();
                unifiedColor_selector unifiedcolor_selector11 = new unifiedColor_selector(optionexpand.v.getContext(), true, (type == unifiedColor_selector.TYPE_COLOR || type == unifiedColor_selector.TYPE_GRADIENT) ? type : unifiedColor_selector.TYPE_COLOR, currColor, currGradient);
                unifiedcolor_selector11.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                    public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                        if (i == unifiedColor_selector.TYPE_COLOR) {
                            optionExpand.this.callback.usedImage.setAsColor(i2);
                        } else if (i == unifiedColor_selector.TYPE_GRADIENT) {
                            optionExpand.this.callback.usedImage.setAsGradient(gradientFill);
                        }
                        optionExpand.this.callback.updateBackground();
                    }
                });
                optionexpand.controlsLayout.addView(unifiedcolor_selector11);
                optionexpand.cancelAction = new Runnable() {
                    public void run() {
                        optionExpand.this.callback.setBgFillOptions(type, currColor, currGradient);
                    }
                };
            } else if (i4 == 43) {
                final CurrImage copy = optionexpand.callback.usedImage.copy();
                copy.shouldUnloadBitmap = true;
                presets_holder presets_holder = new presets_holder(optionexpand.v.getContext());
                optionexpand.controlsLayout.addView(presets_holder);
                optionexpand.cancelAction = new Runnable() {
                    public void run() {
                        optionExpand.this.callback.setUsedImage(copy);
                        optionExpand.this.callback.updateBackground(true);
                    }
                };
                optionexpand.DoBgImagesJob(presets_holder, i4);
            }
            if (optionexpand.getSelectedShape() != null) {
                if ((i4 == 21 || i4 == 22) && optionexpand.getSelectedShape().getShapeType() == ShapeComponent.SHAPE_TYPE_STICKER) {
                    final presets_holder presets_holder2 = new presets_holder(optionexpand.v.getContext());
                    LinearLayout linearLayout7 = new LinearLayout(optionexpand.v.getContext());
                    View.inflate(optionexpand.v.getContext(), R.layout.sticker_type, linearLayout7);
                    final ImageSource imageSource = optionexpand.getSelectedShape().getImageSource();
                    final SegmentedGroup segmentedGroup = (SegmentedGroup) linearLayout7.findViewById(R.id.segmented_types);
                    if (appDefault.isPremium) {
                        i7 = 1;
                        ((RadioButton) segmentedGroup.findViewById(R.id.premium_rButton)).setChecked(true);
                    } else {
                        i7 = 1;
                    }
                    segmentedGroup.setLayerType(i7, (Paint) null);
                    segmentedGroup.setTintColor(Color.parseColor("#e91e63"), -1);
                    LinearLayout.LayoutParams layoutParams15 = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams15.gravity = i7;
                    optionexpand.controlsLayout.addView(linearLayout7, layoutParams15);
                    optionexpand.controlsLayout.addView(presets_holder2);
                    optionexpand.cancelAction = new Runnable() {
                        public void run() {
                            int i = i4;
                            if (i == 21) {
                                optionExpand.this.getTextContainer().removeCurrentObject();
                            } else if (i == 22) {
                                optionExpand.this.getTextContainer().editCurrShape(ShapeComponent.SHAPE_TYPE_STICKER, imageSource, false, 0, 0);
                            }
                        }
                    };
                    optionexpand.positiveAction = new Runnable() {
                        public void run() {
                            if (i4 == 21 && optionExpand.this.getSelectedShape().isEmptySticker()) {
                                optionExpand.this.getTextContainer().removeCurrentObject();
                            }
                        }
                    };
                    segmentedGroup.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
                        public void onCheckedChanged(RadioGroup radioGroup, int i) {
                            int i2 = 1;
                            if (i != R.id.premium_rButton || appDefault.isPremium) {
                                if (i != R.id.sticker_rButton) {
                                    i2 = i == R.id.emoji_rButton ? 2 : 4;
                                }
                                optionExpand.this.DoStickersJob(presets_holder2, i4, i2);
                                return;
                            }
                            optionExpand.this.callback.unlockPremium();
                            ((RadioButton) segmentedGroup.findViewById(R.id.sticker_rButton)).setChecked(true);
                        }
                    });
                    optionexpand.DoStickersJob(presets_holder2, i4, appDefault.isPremium ? 4 : 1);
                } else if (i4 == 38) {
                    final float f = optionexpand.getSelectedShape().width_f;
                    final float f2 = optionexpand.getSelectedShape().height_f;
                    int max = Math.max(1, (int) ((f / ((float) MainActivity.helperClass.getContainerWidth())) * 100.0f));
                    int max2 = Math.max(1, (int) ((f2 / ((float) MainActivity.helperClass.getContainerHeight())) * 100.0f));
                    final option_label option_label37 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_width), true, max, 2);
                    final option_label option_label38 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_height), true, max2, 2);
                    option_toggle option_toggle8 = new option_toggle(optionexpand.v.getContext(), true, (CompoundButton.OnCheckedChangeListener) null);
                    slider_ui slider_ui36 = new slider_ui(optionexpand.v.getContext(), 1, 100, max);
                    slider_ui slider_ui37 = new slider_ui(optionexpand.v.getContext(), 1, 100, max2);
                    optionexpand.controlsLayout.addView(new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_maintain_ratio), false, 0, 3));
                    optionexpand.controlsLayout.addView(option_toggle8);
                    optionexpand.controlsLayout.addView(option_label37);
                    optionexpand.controlsLayout.addView(slider_ui36);
                    optionexpand.controlsLayout.addView(option_label38);
                    optionexpand.controlsLayout.addView(slider_ui37);
                    final slider_ui slider_ui38 = slider_ui37;
                    final option_toggle option_toggle9 = option_toggle8;
                    slider_ui slider_ui39 = slider_ui38;
                    slider_ui36.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            if (z) {
                                float f = optionExpand.this.getSelectedShape().width_f;
                                float f2 = optionExpand.this.getSelectedShape().height_f;
                                float containerWidth = (((float) i) / 100.0f) * ((float) MainActivity.helperClass.getContainerWidth());
                                float f3 = (containerWidth / f) * f2;
                                ShapeComponent access$200 = optionExpand.this.getSelectedShape();
                                if (option_toggle9.getState()) {
                                    f2 = f3;
                                }
                                access$200.setDims(containerWidth, f2);
                                option_label37.setValue(Math.max(1, (int) ((containerWidth / ((float) MainActivity.helperClass.getContainerWidth())) * 100.0f)));
                                if (option_toggle9.getState()) {
                                    int max = Math.max(1, (int) ((f3 / ((float) MainActivity.helperClass.getContainerHeight())) * 100.0f));
                                    slider_ui38.setBarValue(max);
                                    option_label38.setValue(max);
                                }
                            }
                        }
                    });
                    final option_label option_label39 = option_label37;
                    final option_label option_label40 = option_label38;
                    optionexpand = this;
                    final slider_ui slider_ui40 = slider_ui36;
                    slider_ui39.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }

                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                            if (z) {
                                float f = optionExpand.this.getSelectedShape().width_f;
                                float f2 = optionExpand.this.getSelectedShape().height_f;
                                float containerHeight = (((float) i) / 100.0f) * ((float) MainActivity.helperClass.getContainerHeight());
                                float f3 = (containerHeight / f2) * f;
                                ShapeComponent access$200 = optionExpand.this.getSelectedShape();
                                if (option_toggle9.getState()) {
                                    f = f3;
                                }
                                access$200.setDims(f, containerHeight);
                                option_label40.setValue(Math.max(1, (int) ((containerHeight / ((float) MainActivity.helperClass.getContainerHeight())) * 100.0f)));
                                if (option_toggle9.getState()) {
                                    int max = Math.max(1, (int) ((f3 / ((float) MainActivity.helperClass.getContainerWidth())) * 100.0f));
                                    slider_ui40.setBarValue(max);
                                    option_label39.setValue(max);
                                }
                            }
                        }
                    });
                    optionexpand.cancelAction = new Runnable() {
                        public void run() {
                            optionExpand.this.getSelectedShape().setDims(f, f2);
                        }
                    };
                } else {
                    if (i4 == 36) {
                        final float x = optionexpand.getSelectedShape().getX();
                        final float y = optionexpand.getSelectedShape().getY();
                        scrollableLinearLayout scrollablelinearlayout4 = new scrollableLinearLayout(optionexpand.v.getContext());
                        LinearLayout.LayoutParams layoutParams16 = new LinearLayout.LayoutParams(-2, -2);
                        LinearLayout.LayoutParams layoutParams17 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                        ImageButton imageButton15 = new ImageButton(optionexpand.v.getContext());
                        ImageButton imageButton16 = new ImageButton(optionexpand.v.getContext());
                        ImageButton imageButton17 = new ImageButton(optionexpand.v.getContext());
                        ImageButton imageButton18 = new ImageButton(optionexpand.v.getContext());
                        imageButton15.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                        imageButton16.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                        imageButton17.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                        imageButton18.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                        imageButton15.setColorFilter(appDefault.blueHighlightColor);
                        imageButton16.setColorFilter(appDefault.blueHighlightColor);
                        imageButton17.setColorFilter(appDefault.blueHighlightColor);
                        imageButton18.setColorFilter(appDefault.blueHighlightColor);
                        imageButton15.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_left));
                        imageButton16.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_right));
                        imageButton17.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_top));
                        imageButton18.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_bottom));
                        final option_label option_label41 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_move_by), true, optionexpand.dpToPixels(3), 5);
                        final slider_ui slider_ui41 = new slider_ui(optionexpand.v.getContext(), 1, optionexpand.dpToPixels(10), optionexpand.dpToPixels(3));
                        slider_ui41.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }

                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                option_label41.setValue(i);
                            }
                        });
                        imageButton15.setOnClickListener(new View.OnClickListener() {
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setX(optionExpand.this.getSelectedShape().getX() - ((float) slider_ui41.getBarValue()));
                            }
                        });
                        imageButton16.setOnClickListener(new View.OnClickListener() {
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setX(optionExpand.this.getSelectedShape().getX() + ((float) slider_ui41.getBarValue()));
                            }
                        });
                        imageButton17.setOnClickListener(new View.OnClickListener() {
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setY(optionExpand.this.getSelectedShape().getY() - ((float) slider_ui41.getBarValue()));
                            }
                        });
                        imageButton18.setOnClickListener(new View.OnClickListener() {
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setY(optionExpand.this.getSelectedShape().getY() + ((float) slider_ui41.getBarValue()));
                            }
                        });
                        layoutParams17.rightMargin = optionexpand.dpToPixels(5);
                        layoutParams17.leftMargin = optionexpand.dpToPixels(5);
                        layoutParams16.gravity = 17;
                        layoutParams16.topMargin = optionexpand.dpToPixels(7);
                        scrollablelinearlayout4.add(imageButton15, layoutParams17);
                        scrollablelinearlayout4.add(imageButton16, layoutParams17);
                        scrollablelinearlayout4.add(imageButton17, layoutParams17);
                        scrollablelinearlayout4.add(imageButton18, layoutParams17);
                        optionexpand.controlsLayout.addView(option_label41);
                        optionexpand.controlsLayout.addView(slider_ui41);
                        optionexpand.controlsLayout.addView(scrollablelinearlayout4, layoutParams16);
                        optionexpand.cancelAction = new Runnable() {
                            public void run() {
                                optionExpand.this.getSelectedShape().setX(x);
                                optionExpand.this.getSelectedShape().setY(y);
                            }
                        };
                    } else {
                        i6 = i;
                        if (i6 == 37) {
                            final float x2 = optionexpand.getSelectedShape().getX();
                            final float y2 = optionexpand.getSelectedShape().getY();
                            scrollableLinearLayout scrollablelinearlayout5 = new scrollableLinearLayout(optionexpand.v.getContext());
                            scrollableLinearLayout scrollablelinearlayout6 = new scrollableLinearLayout(optionexpand.v.getContext());
                            LinearLayout.LayoutParams layoutParams18 = new LinearLayout.LayoutParams(-2, -2);
                            LinearLayout.LayoutParams layoutParams19 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                            ImageButton imageButton19 = new ImageButton(optionexpand.v.getContext());
                            ImageButton imageButton20 = new ImageButton(optionexpand.v.getContext());
                            ImageButton imageButton21 = new ImageButton(optionexpand.v.getContext());
                            ImageButton imageButton22 = new ImageButton(optionexpand.v.getContext());
                            ImageButton imageButton23 = new ImageButton(optionexpand.v.getContext());
                            ImageButton imageButton24 = new ImageButton(optionexpand.v.getContext());
                            imageButton19.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                            imageButton21.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                            imageButton22.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                            imageButton24.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                            imageButton20.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                            imageButton23.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                            imageButton19.setColorFilter(appDefault.blueHighlightColor);
                            imageButton21.setColorFilter(appDefault.blueHighlightColor);
                            imageButton22.setColorFilter(appDefault.blueHighlightColor);
                            imageButton24.setColorFilter(appDefault.blueHighlightColor);
                            imageButton20.setColorFilter(appDefault.blueHighlightColor);
                            imageButton23.setColorFilter(appDefault.blueHighlightColor);
                            imageButton19.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_left_controls));
                            imageButton21.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_right_controls));
                            imageButton22.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_top_controls));
                            imageButton24.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_bottom_controls));
                            imageButton20.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_horizontal_center));
                            imageButton23.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_vertical_center));
                            imageButton19.setOnClickListener(new View.OnClickListener() {
                                public void onClick(View view) {
                                    optionExpand.this.getSelectedShape().setX(0.0f);
                                }
                            });
                            imageButton20.setOnClickListener(new View.OnClickListener() {
                                public void onClick(View view) {
                                    optionExpand.this.getSelectedShape().setX((((float) MainActivity.helperClass.getContainerWidth()) / 2.0f) - (optionExpand.this.getSelectedShape().width_f / 2.0f));
                                }
                            });
                            imageButton21.setOnClickListener(new View.OnClickListener() {
                                public void onClick(View view) {
                                    optionExpand.this.getSelectedShape().setX(((float) MainActivity.helperClass.getContainerWidth()) - optionExpand.this.getSelectedShape().width_f);
                                }
                            });
                            imageButton22.setOnClickListener(new View.OnClickListener() {
                                public void onClick(View view) {
                                    optionExpand.this.getSelectedShape().setY(0.0f);
                                }
                            });
                            imageButton23.setOnClickListener(new View.OnClickListener() {
                                public void onClick(View view) {
                                    optionExpand.this.getSelectedShape().setY((((float) MainActivity.helperClass.getContainerHeight()) / 2.0f) - (optionExpand.this.getSelectedShape().height_f / 2.0f));
                                }
                            });
                            imageButton24.setOnClickListener(new View.OnClickListener() {
                                public void onClick(View view) {
                                    optionExpand.this.getSelectedShape().setY(((float) MainActivity.helperClass.getContainerHeight()) - optionExpand.this.getSelectedShape().height_f);
                                }
                            });
                            layoutParams19.rightMargin = optionexpand.dpToPixels(5);
                            layoutParams19.leftMargin = optionexpand.dpToPixels(5);
                            layoutParams18.gravity = 17;
                            layoutParams18.topMargin = optionexpand.dpToPixels(7);
                            scrollablelinearlayout5.add(imageButton19, layoutParams19);
                            scrollablelinearlayout5.add(imageButton20, layoutParams19);
                            scrollablelinearlayout5.add(imageButton21, layoutParams19);
                            scrollablelinearlayout6.add(imageButton22, layoutParams19);
                            scrollablelinearlayout6.add(imageButton23, layoutParams19);
                            scrollablelinearlayout6.add(imageButton24, layoutParams19);
                            optionexpand.controlsLayout.addView(scrollablelinearlayout5, layoutParams18);
                            optionexpand.controlsLayout.addView(scrollablelinearlayout6, layoutParams18);
                            optionexpand.cancelAction = new Runnable() {
                                public void run() {
                                    optionExpand.this.getSelectedShape().setX(x2);
                                    optionExpand.this.getSelectedShape().setY(y2);
                                }
                            };
                        } else if (i6 == 61) {
                            boolean isEmbossEnabled = optionexpand.getSelectedShape().isEmbossEnabled();
                            Boolean valueOf = Boolean.valueOf(isEmbossEnabled);
                            int embossLightAngle = optionexpand.getSelectedShape().getEmbossLightAngle();
                            int embossIntensity = optionexpand.getSelectedShape().getEmbossIntensity();
                            int embossAmbient = optionexpand.getSelectedShape().getEmbossAmbient();
                            int embossHardness = optionexpand.getSelectedShape().getEmbossHardness();
                            int embossBevel = optionexpand.getSelectedShape().getEmbossBevel();
                            final LinearLayout linearLayout8 = new LinearLayout(optionexpand.v.getContext());
                            valueOf.getClass();
                            linearLayout8.setVisibility(isEmbossEnabled ? 0 : 8);
                            linearLayout8.setOrientation(1);
                            Context context = optionexpand.v.getContext();
                            valueOf.getClass();
                            option_toggle option_toggle10 = new option_toggle(context, isEmbossEnabled, new CompoundButton.OnCheckedChangeListener() {
                                public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                    linearLayout8.setVisibility(z ? 0 : 8);
                                    optionExpand.this.getSelectedShape().setEmboss(z, optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                                }
                            });
                            final option_label option_label42 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_light_direction), true, embossLightAngle, 1);
                            seekArc_ui seekarc_ui = new seekArc_ui(optionexpand.v.getContext(), embossLightAngle, new SeekArc.OnSeekArcChangeListener() {
                                public void onStartTrackingTouch(SeekArc seekArc) {
                                }

                                public void onStopTrackingTouch(SeekArc seekArc) {
                                }

                                public void onProgressChanged(SeekArc seekArc, int i, boolean z) {
                                    int i2 = i;
                                    optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), i2, optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                                    option_label42.setValue(i2);
                                }
                            });
                            seekarc_ui.ignoreInterceptTouchFor(optionexpand.getScroller());
                            final option_label option_label43 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_intensity), true, embossIntensity, 3);
                            Boolean bool = valueOf;
                            slider_ui slider_ui42 = new slider_ui(optionexpand.v.getContext(), 0, 100, embossIntensity);
                            final option_label option_label44 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_ambient_light), true, embossAmbient, 3);
                            int i15 = embossLightAngle;
                            int i16 = embossIntensity;
                            slider_ui slider_ui43 = new slider_ui(optionexpand.v.getContext(), 0, 100, embossAmbient);
                            final option_label option_label45 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_specular_hardness), true, embossHardness, 3);
                            int i17 = embossAmbient;
                            int i18 = embossBevel;
                            slider_ui slider_ui44 = new slider_ui(optionexpand.v.getContext(), 0, 100, embossHardness);
                            final option_label option_label46 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_bevel), true, i18, 3);
                            final int i19 = i18;
                            slider_ui slider_ui45 = new slider_ui(optionexpand.v.getContext(), 1, 100, i19);
                            slider_ui42.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    int i2 = i;
                                    optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), i2, optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                                    option_label43.setValue(i2);
                                }
                            });
                            slider_ui43.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    int i2 = i;
                                    optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getEmbossIntensity(), i2, optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                                    option_label44.setValue(i2);
                                }
                            });
                            slider_ui44.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    int i2 = i;
                                    optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), i2, optionExpand.this.getSelectedShape().getEmbossBevel());
                                    option_label45.setValue(i2);
                                }
                            });
                            slider_ui45.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    int i2 = i;
                                    optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), i2);
                                    option_label46.setValue(i2);
                                }
                            });
                            linearLayout8.addView(option_label42);
                            linearLayout8.addView(seekarc_ui);
                            linearLayout8.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.advanced)));
                            linearLayout8.addView(option_label43);
                            linearLayout8.addView(slider_ui42);
                            linearLayout8.addView(option_label44);
                            linearLayout8.addView(slider_ui43);
                            linearLayout8.addView(option_label45);
                            linearLayout8.addView(slider_ui44);
                            linearLayout8.addView(option_label46);
                            linearLayout8.addView(slider_ui45);
                            optionexpand.controlsLayout.addView(option_toggle10);
                            optionexpand.controlsLayout.addView(linearLayout8, new LinearLayout.LayoutParams(-2, -2));
                            final int i20 = embossHardness;
                            final Boolean bool2 = bool;
                            final int i21 = i15;
                            final int i22 = i16;
                            final int i23 = i17;
                            optionexpand.cancelAction = new Runnable() {
                                public void run() {
                                    optionExpand.this.getSelectedShape().setEmboss(bool2.booleanValue(), i21, i22, i23, i20, i19);
                                }
                            };
                        } else if (i == 63) {
                            int dpToPixels = optionexpand.dpToPixels(120);
                            int sqrt = (int) (Math.sqrt(Math.pow((double) MainActivity.helperClass.getContainerHeight(), 2.0d) + Math.pow((double) MainActivity.helperClass.getContainerWidth(), 2.0d)) * 0.6000000238418579d);
                            boolean isThreeDEnabled = optionexpand.getSelectedShape().isThreeDEnabled();
                            int threeDViewType = optionexpand.getSelectedShape().getThreeDViewType();
                            int threeDDepth = optionexpand.getSelectedShape().getThreeDDepth();
                            int threeDDepthFillType = optionexpand.getSelectedShape().getThreeDDepthFillType();
                            int threeDDepthColorFill = optionexpand.getSelectedShape().getThreeDDepthColorFill();
                            GradientMaker.GradientFill threeDDepthGradientFill = optionexpand.getSelectedShape().getThreeDDepthGradientFill();
                            boolean isThreeDDepthColorAutomatic = optionexpand.getSelectedShape().isThreeDDepthColorAutomatic();
                            int threeDDepthDarken = optionexpand.getSelectedShape().getThreeDDepthDarken();
                            boolean isThreeDStokeInclude = optionexpand.getSelectedShape().isThreeDStokeInclude();
                            int textRotationX = optionexpand.getSelectedShape().getTextRotationX();
                            int textRotationY = optionexpand.getSelectedShape().getTextRotationY();
                            int i24 = optionexpand.getSelectedShape().angle;
                            int threeDObliqueAngle = optionexpand.getSelectedShape().getThreeDObliqueAngle();
                            boolean isThreeDLightingEnabled = optionexpand.getSelectedShape().isThreeDLightingEnabled();
                            int embossLightAngle2 = optionexpand.getSelectedShape().getEmbossLightAngle();
                            int threeDLightingIntensity = optionexpand.getSelectedShape().getThreeDLightingIntensity();
                            int threeDLightingShadow = optionexpand.getSelectedShape().getThreeDLightingShadow();
                            int threeDLightingSpecularHardness = optionexpand.getSelectedShape().getThreeDLightingSpecularHardness();
                            int i25 = i24;
                            final LinearLayout linearLayout9 = new LinearLayout(optionexpand.v.getContext());
                            linearLayout9.setVisibility(isThreeDEnabled ? 0 : 8);
                            linearLayout9.setOrientation(1);
                            int i26 = sqrt;
                            int i27 = dpToPixels;
                            option_toggle option_toggle11 = new option_toggle(optionexpand.v.getContext(), isThreeDEnabled, new CompoundButton.OnCheckedChangeListener() {
                                public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                    linearLayout9.setVisibility(z ? 0 : 8);
                                    optionExpand.this.getSelectedShape().set3dEnabled(z);
                                }
                            });
                            LinearLayout linearLayout10 = new LinearLayout(optionexpand.v.getContext());
                            option_toggle option_toggle12 = option_toggle11;
                            View.inflate(optionexpand.v.getContext(), R.layout.type_preset, linearLayout10);
                            SegmentedGroup segmentedGroup2 = (SegmentedGroup) linearLayout10.findViewById(R.id.segmented_types);
                            LinearLayout linearLayout11 = linearLayout10;
                            segmentedGroup2.setLayerType(1, (Paint) null);
                            boolean z6 = isThreeDEnabled;
                            segmentedGroup2.setTintColor(Color.parseColor("#e91e63"), -1);
                            RadioButton radioButton = (RadioButton) segmentedGroup2.findViewById(R.id.perspective_rButton);
                            RadioButton radioButton2 = (RadioButton) segmentedGroup2.findViewById(R.id.oblique_rButton);
                            int i28 = threeDObliqueAngle;
                            option_label option_label47 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.depth1), true, optionexpand.toPercent(threeDDepth, threeDDepthFillType == 3 ? i26 : i27), 3);
                            int i29 = threeDDepthFillType;
                            int i30 = threeDDepth;
                            slider_ui slider_ui46 = new slider_ui(optionexpand.v.getContext(), 1, 100, optionexpand.toPercent(threeDDepth, threeDDepthFillType == 3 ? i26 : i27));
                            option_label option_label48 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.depth_color), false, 0, 3);
                            option_label option_label49 = option_label48;
                            unifiedColor_selector unifiedcolor_selector12 = new unifiedColor_selector(optionexpand.v.getContext(), true, i29, threeDDepthColorFill, threeDDepthGradientFill);
                            unifiedColor_selector unifiedcolor_selector13 = unifiedcolor_selector12;
                            GradientMaker.GradientFill gradientFill = threeDDepthGradientFill;
                            unifiedcolor_selector13.setIsAutomatic(isThreeDDepthColorAutomatic);
                            unifiedcolor_selector13.setShowAutomatic(true, isThreeDDepthColorAutomatic);
                            option_label option_label50 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.darken), true, threeDDepthDarken, 2);
                            int i31 = threeDDepthDarken;
                            boolean z7 = isThreeDDepthColorAutomatic;
                            int i32 = embossLightAngle2;
                            slider_ui slider_ui47 = new slider_ui(optionexpand.v.getContext(), 0, 100, i31);
                            option_label option_label51 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.extrude_stroke), false, 0, 3);
                            int i33 = i31;
                            option_toggle option_toggle13 = new option_toggle(optionexpand.v.getContext(), isThreeDStokeInclude, new CompoundButton.OnCheckedChangeListener() {
                                public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                    optionExpand.this.getSelectedShape().set3dDepth(optionExpand.this.getSelectedShape().getThreeDDepth(), optionExpand.this.getSelectedShape().getThreeDDepthDarken(), optionExpand.this.getSelectedShape().getThreeDQuality(), z);
                                }
                            });
                            boolean z8 = isThreeDStokeInclude;
                            option_label option_label52 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.x_rot), true, textRotationX, 1);
                            slider_ui slider_ui48 = slider_ui47;
                            int i34 = threeDLightingIntensity;
                            option_toggle option_toggle14 = option_toggle13;
                            slider_ui slider_ui49 = new slider_ui(optionexpand.v.getContext(), -80, 80, textRotationX);
                            option_label option_label53 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.y_rot), true, textRotationY, 1);
                            option_label option_label54 = option_label51;
                            slider_ui slider_ui50 = new slider_ui(optionexpand.v.getContext(), -80, 80, textRotationY);
                            int i35 = i25;
                            option_label option_label55 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.z_rot), true, i25, 1);
                            LinearLayout linearLayout12 = linearLayout9;
                            slider_ui slider_ui51 = new slider_ui(optionexpand.v.getContext(), -180, 180, i35);
                            int i36 = i28;
                            final option_label option_label56 = new option_label(optionexpand.v.getContext(), "oblique angle", true, i36, 1);
                            int i37 = i36;
                            int i38 = i35;
                            slider_ui slider_ui52 = slider_ui51;
                            seekArc_ui seekarc_ui2 = new seekArc_ui(optionexpand.v.getContext(), i37, new SeekArc.OnSeekArcChangeListener() {
                                public void onStartTrackingTouch(SeekArc seekArc) {
                                }

                                public void onStopTrackingTouch(SeekArc seekArc) {
                                }

                                public void onProgressChanged(SeekArc seekArc, int i, boolean z) {
                                    optionExpand.this.getSelectedShape().set3dObliqueAngle(i);
                                    option_label56.setValue(i);
                                }
                            });
                            seekarc_ui2.ignoreInterceptTouchFor(optionexpand.getScroller());
                            final LinearLayout linearLayout13 = new LinearLayout(optionexpand.v.getContext());
                            int i39 = i37;
                            LinearLayout linearLayout14 = new LinearLayout(optionexpand.v.getContext());
                            linearLayout13.setOrientation(1);
                            linearLayout14.setOrientation(1);
                            linearLayout13.addView(option_label52);
                            linearLayout13.addView(slider_ui49);
                            linearLayout13.addView(option_label53);
                            linearLayout13.addView(slider_ui50);
                            linearLayout14.addView(option_label56);
                            linearLayout14.addView(seekarc_ui2);
                            final LinearLayout linearLayout15 = new LinearLayout(optionexpand.v.getContext());
                            linearLayout15.setOrientation(1);
                            option_label option_label57 = option_label52;
                            option_toggle option_toggle15 = new option_toggle(optionexpand.v.getContext(), isThreeDLightingEnabled, new CompoundButton.OnCheckedChangeListener() {
                                public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                    linearLayout15.setVisibility(z ? 0 : 8);
                                    optionExpand.this.getSelectedShape().set3dLighting(z, optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getThreeDLightingIntensity(), optionExpand.this.getSelectedShape().getThreeDLightingShadow(), optionExpand.this.getSelectedShape().getThreeDLightingSpecularHardness());
                                }
                            });
                            int i40 = i32;
                            slider_ui slider_ui53 = slider_ui50;
                            final option_label option_label58 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_light_direction), true, i40, 1);
                            int i41 = i40;
                            boolean z9 = isThreeDLightingEnabled;
                            option_toggle option_toggle16 = option_toggle15;
                            seekArc_ui seekarc_ui3 = new seekArc_ui(optionexpand.v.getContext(), i41, new SeekArc.OnSeekArcChangeListener() {
                                public void onStartTrackingTouch(SeekArc seekArc) {
                                }

                                public void onStopTrackingTouch(SeekArc seekArc) {
                                }

                                public void onProgressChanged(SeekArc seekArc, int i, boolean z) {
                                    int i2 = i;
                                    optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), i2, optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                                    option_label58.setValue(i2);
                                }
                            });
                            seekarc_ui3.ignoreInterceptTouchFor(optionexpand.getScroller());
                            int i42 = i34;
                            int i43 = i41;
                            final option_label option_label59 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_intensity), true, i42, 3);
                            int i44 = i42;
                            option_label option_label60 = option_label53;
                            slider_ui slider_ui54 = slider_ui46;
                            slider_ui slider_ui55 = slider_ui49;
                            slider_ui slider_ui56 = new slider_ui(optionexpand.v.getContext(), 0, 100, i44);
                            int i45 = threeDLightingShadow;
                            final option_label option_label61 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.shadow), true, i45, 3);
                            int i46 = i45;
                            int i47 = i44;
                            SegmentedGroup segmentedGroup3 = segmentedGroup2;
                            RadioButton radioButton3 = radioButton2;
                            slider_ui slider_ui57 = new slider_ui(optionexpand.v.getContext(), 0, 100, i46);
                            int i48 = threeDLightingSpecularHardness;
                            option_label option_label62 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_specular_hardness), true, i48, 3);
                            int i49 = i48;
                            int i50 = i46;
                            LinearLayout linearLayout16 = linearLayout14;
                            slider_ui slider_ui58 = new slider_ui(optionexpand.v.getContext(), 0, 100, i49);
                            linearLayout15.addView(option_label58);
                            linearLayout15.addView(seekarc_ui3);
                            linearLayout15.addView(option_label59);
                            linearLayout15.addView(slider_ui56);
                            linearLayout15.addView(option_label61);
                            linearLayout15.addView(slider_ui57);
                            linearLayout15.addView(option_label62);
                            linearLayout15.addView(slider_ui58);
                            if (threeDViewType == 1) {
                                radioButton.setChecked(true);
                                linearLayout13.setVisibility(0);
                                linearLayout2 = linearLayout16;
                                linearLayout2.setVisibility(8);
                            } else {
                                linearLayout2 = linearLayout16;
                                if (threeDViewType == 3) {
                                    radioButton3.setChecked(true);
                                    linearLayout13.setVisibility(8);
                                    linearLayout2.setVisibility(0);
                                }
                            }
                            segmentedGroup3.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
                                public void onCheckedChanged(RadioGroup radioGroup, int i) {
                                    if (i == R.id.oblique_rButton) {
                                        optionExpand.this.getSelectedShape().set3dViewType(3);
                                        linearLayout13.setVisibility(8);
                                        linearLayout2.setVisibility(0);
                                    } else if (i == R.id.perspective_rButton) {
                                        optionExpand.this.getSelectedShape().set3dViewType(1);
                                        linearLayout13.setVisibility(0);
                                        linearLayout2.setVisibility(8);
                                    }
                                }
                            });
                            LinearLayout linearLayout17 = linearLayout2;
                            optionexpand = this;
                            slider_ui slider_ui59 = slider_ui58;
                            int i51 = threeDViewType;
                            LinearLayout linearLayout18 = linearLayout13;
                            LinearLayout linearLayout19 = linearLayout15;
                            int i52 = i49;
                            final unifiedColor_selector unifiedcolor_selector14 = unifiedcolor_selector12;
                            final int i53 = i29;
                            final option_label option_label63 = option_label50;
                            slider_ui slider_ui60 = slider_ui48;
                            final option_label option_label64 = option_label57;
                            final option_label option_label65 = option_label62;
                            final int i54 = i26;
                            final int i55 = i27;
                            final option_label option_label66 = option_label47;
                            slider_ui slider_ui61 = slider_ui54;
                            slider_ui61.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    optionExpand.this.getSelectedShape().set3dDepth(optionExpand.this.toNum(i, i53 == 3 ? i54 : i55), optionExpand.this.getSelectedShape().getThreeDDepthDarken(), optionExpand.this.getSelectedShape().getThreeDQuality(), optionExpand.this.getSelectedShape().isThreeDStokeInclude());
                                    option_label66.setValue(i);
                                }
                            });
                            unifiedcolor_selector14.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                    optionExpand.this.getSelectedShape().set3dDepthColor(i, i2, gradientFill, unifiedcolor_selector14.isAutomatic());
                                }
                            });
                            slider_ui60.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    optionExpand.this.getSelectedShape().set3dDepth(optionExpand.this.getSelectedShape().getThreeDDepth(), i, optionExpand.this.getSelectedShape().getThreeDQuality(), optionExpand.this.getSelectedShape().isThreeDStokeInclude());
                                    option_label63.setValue(i);
                                }
                            });
                            slider_ui55.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    optionExpand.this.getSelectedShape().rotate3d(i, optionExpand.this.getSelectedShape().getTextRotationY());
                                    option_label64.setValue(i);
                                }
                            });
                            final option_label option_label67 = option_label60;
                            slider_ui53.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    optionExpand.this.getSelectedShape().rotate3d(optionExpand.this.getSelectedShape().getTextRotationX(), i);
                                    option_label67.setValue(i);
                                }
                            });
                            final option_label option_label68 = option_label55;
                            slider_ui slider_ui62 = slider_ui52;
                            slider_ui62.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    optionExpand.this.getSelectedShape().rotateShape(i);
                                    option_label68.setValue(i);
                                }
                            });
                            slider_ui56.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    int i2 = i;
                                    optionExpand.this.getSelectedShape().set3dLighting(optionExpand.this.getSelectedShape().isThreeDLightingEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), i2, optionExpand.this.getSelectedShape().getThreeDLightingShadow(), optionExpand.this.getSelectedShape().getThreeDLightingSpecularHardness());
                                    option_label59.setValue(i2);
                                }
                            });
                            slider_ui57.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    int i2 = i;
                                    optionExpand.this.getSelectedShape().set3dLighting(optionExpand.this.getSelectedShape().isThreeDLightingEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getThreeDLightingIntensity(), i2, optionExpand.this.getSelectedShape().getThreeDLightingSpecularHardness());
                                    option_label61.setValue(i2);
                                }
                            });
                            slider_ui59.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }

                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                    int i2 = i;
                                    optionExpand.this.getSelectedShape().set3dLighting(optionExpand.this.getSelectedShape().isThreeDLightingEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getThreeDLightingIntensity(), optionExpand.this.getSelectedShape().getThreeDLightingShadow(), i2);
                                    option_label65.setValue(i2);
                                }
                            });
                            LinearLayout linearLayout20 = linearLayout12;
                            linearLayout20.addView(new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.view_type), false, 0, 3));
                            linearLayout20.addView(linearLayout11);
                            linearLayout20.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.depth)));
                            linearLayout20.addView(option_label66);
                            linearLayout20.addView(slider_ui61);
                            linearLayout20.addView(option_label48);
                            linearLayout20.addView(unifiedcolor_selector14);
                            linearLayout20.addView(option_label63);
                            linearLayout20.addView(slider_ui60);
                            if (optionexpand.getSelectedShape().getStrokeEnabled()) {
                                linearLayout20.addView(option_label54);
                                linearLayout20.addView(option_toggle14);
                            }
                            linearLayout20.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.rotation_3d)));
                            linearLayout20.addView(linearLayout18);
                            linearLayout20.addView(linearLayout17);
                            linearLayout20.addView(option_label68);
                            linearLayout20.addView(slider_ui62);
                            linearLayout20.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.simulate_lighting)));
                            linearLayout20.addView(option_toggle16);
                            linearLayout20.addView(linearLayout19);
                            optionexpand.controlsLayout.addView(option_toggle12);
                            optionexpand.controlsLayout.addView(linearLayout20);
                            final int i56 = i53;
                            final int i57 = i51;
                            final int i58 = i52;
                            final int i59 = i47;
                            final boolean z10 = z7;
                            final int i60 = threeDDepthColorFill;
                            final GradientMaker.GradientFill gradientFill2 = threeDDepthGradientFill;
                            final boolean z11 = z8;
                            final int i61 = i43;
                            final int i62 = i33;
                            final int i63 = textRotationX;
                            final int i64 = i38;
                            final boolean z12 = z9;
                            final int i65 = textRotationY;
                            final int i66 = i50;
                            final boolean z13 = z6;
                            final int i67 = i30;
                            final int i68 = i39;
                            optionexpand.cancelAction = new Runnable() {
                                public void run() {
                                    optionExpand.this.getSelectedShape().freezeFullRedraw();
                                    optionExpand.this.getSelectedShape().set3dEnabled(z13);
                                    optionExpand.this.getSelectedShape().set3dViewType(i57);
                                    optionExpand.this.getSelectedShape().set3dDepth(i67, i62, optionExpand.this.getSelectedShape().getThreeDQuality(), z11);
                                    optionExpand.this.getSelectedShape().set3dDepthColor(i56, i60, gradientFill2, z10);
                                    optionExpand.this.getSelectedShape().set3dLighting(z12, i61, i59, i66, i58);
                                    optionExpand.this.getSelectedShape().set3dObliqueAngle(i68);
                                    optionExpand.this.getSelectedShape().rotate3d(i63, i65);
                                    optionExpand.this.getSelectedShape().UnFreezeFullRedraw();
                                    optionExpand.this.getSelectedShape().rotateShape(i64);
                                }
                            };
                        } else {
                            i6 = i;
                            if (i6 == 46) {
                                final int textRotationX2 = optionexpand.getSelectedShape().getTextRotationX();
                                final int textRotationY2 = optionexpand.getSelectedShape().getTextRotationY();
                                final slider_ui slider_ui63 = new slider_ui(optionexpand.v.getContext(), -180, 180, textRotationX2);
                                final option_label option_label69 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_x_axis), true, textRotationX2, 1);
                                final slider_ui slider_ui64 = new slider_ui(optionexpand.v.getContext(), -180, 180, textRotationY2);
                                final option_label option_label70 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_y_axis), true, textRotationY2, 1);
                                slider_ui63.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                    }

                                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                    }

                                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                        optionExpand.this.getSelectedShape().rotate3d(slider_ui63.getBarValue(), slider_ui64.getBarValue());
                                        option_label69.setValue(i);
                                    }
                                });
                                slider_ui64.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                    }

                                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                    }

                                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                        optionExpand.this.getSelectedShape().rotate3d(slider_ui63.getBarValue(), slider_ui64.getBarValue());
                                        option_label70.setValue(i);
                                    }
                                });
                                optionexpand.cancelAction = new Runnable() {
                                    public void run() {
                                        optionExpand.this.getSelectedShape().rotate3d(textRotationX2, textRotationY2);
                                    }
                                };
                                optionexpand.resetAbility.setVisibility(0);
                                optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                                    public void onClick(View view) {
                                        slider_ui63.setBarValue(0);
                                        slider_ui64.setBarValue(0);
                                    }
                                });
                                optionexpand.controlsLayout.addView(option_label69);
                                optionexpand.controlsLayout.addView(slider_ui63);
                                optionexpand.controlsLayout.addView(option_label70);
                                optionexpand.controlsLayout.addView(slider_ui64);
                            } else if (i6 == 25) {
                                final int i69 = optionexpand.getSelectedShape().angle;
                                final slider_ui slider_ui65 = new slider_ui(optionexpand.v.getContext(), -180, 180, i69);
                                final option_label option_label71 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_angle), true, i69, 1);
                                optionexpand.getSelectedShape().setRotationListener(new optionExpand$$ExternalSyntheticLambda11(slider_ui65));
                                slider_ui65.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                    }

                                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                    }

                                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                        optionExpand.this.getSelectedShape().rotateShape(slider_ui65.getBarValue());
                                        option_label71.setValue(i);
                                    }
                                });
                                optionexpand.cancelAction = new Runnable() {
                                    public void run() {
                                        optionExpand.this.getSelectedShape().rotateShape(i69);
                                    }
                                };
                                optionexpand.resetAbility.setVisibility(0);
                                optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                                    public void onClick(View view) {
                                        slider_ui65.setBarValue(0);
                                    }
                                });
                                optionexpand.controlsLayout.addView(option_label71);
                                optionexpand.controlsLayout.addView(slider_ui65);
                            } else if (i6 == 59) {
                                final boolean strokeEnabled = optionexpand.getSelectedShape().getStrokeEnabled();
                                int strokeColor = optionexpand.getSelectedShape().getStrokeColor();
                                int strokeRadius = optionexpand.getSelectedShape().getStrokeRadius();
                                final LinearLayout linearLayout21 = new LinearLayout(optionexpand.v.getContext());
                                linearLayout21.setVisibility(strokeEnabled ? 0 : 8);
                                linearLayout21.setOrientation(1);
                                final unifiedColor_selector unifiedcolor_selector15 = new unifiedColor_selector(optionexpand.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, strokeColor, (GradientMaker.GradientFill) null);
                                final int i70 = strokeColor;
                                final option_label option_label72 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_stroke_width), true, strokeRadius, 3);
                                final int i71 = strokeRadius;
                                final slider_ui slider_ui66 = new slider_ui(optionexpand.v.getContext(), 1, 30, i71);
                                final option_toggle option_toggle17 = new option_toggle(optionexpand.v.getContext(), strokeEnabled, new CompoundButton.OnCheckedChangeListener() {
                                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                        linearLayout21.setVisibility(z ? 0 : 8);
                                        optionExpand.this.getSelectedShape().setStroke(z, slider_ui66.getBarValue(), unifiedcolor_selector15.getCurrColor());
                                    }
                                });
                                slider_ui66.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                    }

                                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                    }

                                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                        optionExpand.this.getSelectedShape().setStroke(option_toggle17.getState(), i, unifiedcolor_selector15.getCurrColor());
                                        option_label72.setValue(i);
                                    }
                                });
                                unifiedcolor_selector15.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                    public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                        optionExpand.this.getSelectedShape().setStroke(option_toggle17.getState(), slider_ui66.getBarValue(), i2);
                                    }
                                });
                                linearLayout21.addView(unifiedcolor_selector15);
                                linearLayout21.addView(option_label72);
                                linearLayout21.addView(slider_ui66);
                                optionexpand.controlsLayout.addView(option_toggle17);
                                optionexpand.controlsLayout.addView(linearLayout21, new LinearLayout.LayoutParams(-2, -2));
                                optionexpand.cancelAction = new Runnable() {
                                    public void run() {
                                        optionExpand.this.getSelectedShape().setStroke(strokeEnabled, i71, i70);
                                    }
                                };
                            } else if (i6 == 91) {
                                int hue2 = optionexpand.getSelectedShape().getHue();
                                int saturation2 = optionexpand.getSelectedShape().getSaturation();
                                int brightness2 = optionexpand.getSelectedShape().getBrightness();
                                int contrast2 = optionexpand.getSelectedShape().getContrast();
                                slider_ui slider_ui67 = new slider_ui(optionexpand.v.getContext(), -180, 180, hue2);
                                int i72 = hue2;
                                option_label option_label73 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.effect_hue), true, i72, 3);
                                int i73 = i72;
                                slider_ui slider_ui68 = new slider_ui(optionexpand.v.getContext(), -100, 100, saturation2);
                                int i74 = saturation2;
                                option_label option_label74 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.effect_saturation), true, i74, 3);
                                int i75 = i74;
                                slider_ui slider_ui69 = new slider_ui(optionexpand.v.getContext(), -100, 100, brightness2);
                                int i76 = brightness2;
                                slider_ui slider_ui70 = slider_ui68;
                                option_label option_label75 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.effect_brightness), true, i76, 3);
                                int i77 = i76;
                                slider_ui slider_ui71 = new slider_ui(optionexpand.v.getContext(), 0, 100, contrast2);
                                int i78 = contrast2;
                                option_label option_label76 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.effect_contrast), true, i78, 3);
                                slider_ui slider_ui72 = slider_ui69;
                                slider_ui slider_ui73 = slider_ui70;
                                slider_ui slider_ui74 = slider_ui67;
                                option_label option_label77 = option_label73;
                                slider_ui74.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda12(optionexpand, option_label73, slider_ui74, slider_ui73, slider_ui72, slider_ui71));
                                slider_ui73.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda13(this, option_label74, slider_ui74, slider_ui73, slider_ui72, slider_ui71));
                                slider_ui72.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda14(this, option_label75, slider_ui74, slider_ui73, slider_ui72, slider_ui71));
                                option_label option_label78 = option_label76;
                                slider_ui slider_ui75 = slider_ui72;
                                slider_ui slider_ui76 = slider_ui71;
                                slider_ui76.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda15(this, option_label78, slider_ui74, slider_ui73, slider_ui72, slider_ui71));
                                int i79 = i73;
                                option_label option_label79 = option_label78;
                                int i80 = i79;
                                optionexpand = this;
                                optionexpand.cancelAction = new optionExpand$$ExternalSyntheticLambda16(optionexpand, i80, i77, i75, i78);
                                optionexpand.resetAbility.setVisibility(0);
                                final slider_ui slider_ui77 = slider_ui74;
                                final slider_ui slider_ui78 = slider_ui76;
                                final slider_ui slider_ui79 = slider_ui73;
                                final slider_ui slider_ui80 = slider_ui75;
                                optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                                    public void onClick(View view) {
                                        slider_ui77.setBarValue(0);
                                        slider_ui79.setBarValue(0);
                                        slider_ui80.setBarValue(0);
                                        slider_ui78.setBarValue(0);
                                    }
                                });
                                optionexpand.controlsLayout.addView(option_label77);
                                optionexpand.controlsLayout.addView(slider_ui77);
                                optionexpand.controlsLayout.addView(option_label74);
                                optionexpand.controlsLayout.addView(slider_ui79);
                                optionexpand.controlsLayout.addView(option_label75);
                                optionexpand.controlsLayout.addView(slider_ui80);
                                optionexpand.controlsLayout.addView(option_label79);
                                optionexpand.controlsLayout.addView(slider_ui78);
                            } else if (i6 == 57) {
                                final int shapeOpacity = optionexpand.getSelectedShape().getShapeOpacity();
                                final boolean isShapeOpacityShadowInclude = optionexpand.getSelectedShape().isShapeOpacityShadowInclude();
                                option_label option_label80 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_opacity), true, shapeOpacity, 2);
                                slider_ui slider_ui81 = new slider_ui(optionexpand.v.getContext(), 0, 100, shapeOpacity);
                                option_toggle option_toggle18 = new option_toggle(optionexpand.v.getContext(), isShapeOpacityShadowInclude, new CompoundButton.OnCheckedChangeListener() {
                                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                        optionExpand.this.getSelectedShape().setShapeOpacityShadowInclude(z);
                                    }
                                });
                                slider_ui81.setNotifyValueChange(new optionExpand$$ExternalSyntheticLambda17(optionexpand, option_label80));
                                optionexpand.controlsLayout.addView(option_label80);
                                optionexpand.controlsLayout.addView(slider_ui81);
                                optionexpand.controlsLayout.addView(new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_affect_shadow), false, 0, 3));
                                optionexpand.controlsLayout.addView(option_toggle18);
                                optionexpand.cancelAction = new Runnable() {
                                    public void run() {
                                        optionExpand.this.getSelectedShape().setShapeOpacity(shapeOpacity);
                                        optionExpand.this.getSelectedShape().setShapeOpacityShadowInclude(isShapeOpacityShadowInclude);
                                    }
                                };
                            } else if (i6 == -83) {
                                final boolean isBezierMaskEnabled = optionexpand.getSelectedShape().isBezierMaskEnabled();
                                final boolean isBezierMaskIn = optionexpand.getSelectedShape().isBezierMaskIn();
                                final BezierTools bezierTools2 = new BezierTools(optionexpand.v.getContext(), optionexpand.callback.bezierPanel, true);
                                optionexpand.callback.bezierPanel.restoreOptions();
                                optionexpand.callback.bezierPanel.initiateMaskMode((TextComponent) null, optionexpand.getSelectedShape());
                                optionexpand.callback.bezierPanel.setListener(new BezierPanel.OnBezierPanelAction() {
                                    public void selectionChanged(int i) {
                                        bezierTools2.updateFor(i, optionExpand.this.callback.bezierPanel.customBeziers);
                                    }

                                    public void pathChanged(int i, boolean z, boolean z2, boolean z3) {
                                        bezierTools2.updateActionsVisibility(i, z, z2, z3);
                                    }

                                    public void updateMode(BezierPanel.BezierMode bezierMode) {
                                        bezierTools2.setMode(bezierMode);
                                    }
                                });
                                LinearLayout linearLayout22 = new LinearLayout(optionexpand.v.getContext());
                                View.inflate(optionexpand.v.getContext(), R.layout.mask_mode, linearLayout22);
                                SegmentedGroup segmentedGroup4 = (SegmentedGroup) linearLayout22.findViewById(R.id.segmented_mask_mode);
                                RadioButton radioButton4 = (RadioButton) linearLayout22.findViewById(R.id.out_rButton);
                                RadioButton radioButton5 = (RadioButton) linearLayout22.findViewById(R.id.in_rButton);
                                segmentedGroup4.setLayerType(1, (Paint) null);
                                segmentedGroup4.setTintColor(Color.parseColor("#e91e63"), -1);
                                segmentedGroup4.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
                                    public void onCheckedChanged(RadioGroup radioGroup, int i) {
                                        optionExpand.this.getSelectedShape().setBezierMaskIn(i == R.id.in_rButton);
                                    }
                                });
                                if (isBezierMaskIn) {
                                    radioButton5.setChecked(true);
                                } else {
                                    radioButton4.setChecked(true);
                                }
                                final LinearLayout linearLayout23 = new LinearLayout(optionexpand.v.getContext());
                                linearLayout23.setOrientation(1);
                                linearLayout23.setVisibility(isBezierMaskEnabled ? 0 : 8);
                                option_toggle option_toggle19 = new option_toggle(optionexpand.v.getContext(), isBezierMaskEnabled, new CompoundButton.OnCheckedChangeListener() {
                                    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                        linearLayout23.setVisibility(z ? 0 : 8);
                                        optionExpand.this.getSelectedShape().setBezierMaskEnabled(z);
                                    }
                                });
                                linearLayout23.addView(new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.mask_mode), false, 0, 0));
                                linearLayout23.addView(linearLayout22);
                                LinearLayout.LayoutParams layoutParams20 = new LinearLayout.LayoutParams(-1, commonFuncs.dpToPxInt(1));
                                int dpToPixels2 = optionexpand.dpToPixels(15);
                                layoutParams20.rightMargin = dpToPixels2;
                                layoutParams20.leftMargin = dpToPixels2;
                                int dpToPixels3 = optionexpand.dpToPixels(5);
                                layoutParams20.bottomMargin = dpToPixels3;
                                layoutParams20.topMargin = dpToPixels3;
                                View view = new View(optionexpand.v.getContext());
                                view.setBackgroundColor(Color.parseColor("#d0d0d0"));
                                linearLayout23.addView(view, layoutParams20);
                                linearLayout23.addView(bezierTools2);
                                optionexpand.controlsLayout.addView(option_toggle19);
                                optionexpand.controlsLayout.addView(linearLayout23);
                                optionexpand.positiveAction = new Runnable() {
                                    public void run() {
                                        RectF rectF = new RectF(optionExpand.this.getSelectedShape().getX(), optionExpand.this.getSelectedShape().getY(), optionExpand.this.getSelectedShape().getX() + optionExpand.this.getSelectedShape().width_f, optionExpand.this.getSelectedShape().getY() + optionExpand.this.getSelectedShape().height_f);
                                        Bundle pathsToBundle = optionExpand.this.callback.bezierPanel.pathsToBundle(false);
                                        pathsToBundle.putStringArrayList(appStateConstants.BEZIER_CURVE_RECT, commonFuncs.rectFToArr(rectF));
                                        optionExpand.this.getSelectedShape().setBezierMaskBundle(pathsToBundle);
                                    }
                                };
                                optionexpand.cancelAction = new Runnable() {
                                    public void run() {
                                        optionExpand.this.getSelectedShape().bezierMaskEnabled = isBezierMaskEnabled;
                                        optionExpand.this.getSelectedShape().bezierMaskIn = isBezierMaskIn;
                                        optionExpand.this.getSelectedShape().setBezierMaskPath((ArrayList<Path>) null);
                                    }
                                };
                            } else if (i6 == 85) {
                                final textureSelector textureselector = new textureSelector(optionexpand.v.getContext(), true, optionexpand.getSelectedShape().getTextureSrc(), optionexpand.getSelectedShape().isTextureMaintainAspect(), optionexpand.getSelectedShape().getTextureScale(), new textureSelector.textureSelectorInterface() {
                                    public void scaleChanged(int i) {
                                        optionExpand.this.getSelectedShape().setTextureScale(i);
                                    }

                                    public void maintainChanged(boolean z) {
                                        optionExpand.this.getSelectedShape().setTextureMaintainAspect(z);
                                    }
                                });
                                textureselector.setNewTextureOnClick(new View.OnClickListener() {
                                    public void onClick(View view) {
                                        optionExpand.this.callback.pickNewTexture(true);
                                    }
                                });
                                textureselector.setDeleteTextureOnClick(new View.OnClickListener() {
                                    public void onClick(View view) {
                                        optionExpand.this.getSelectedShape().removeTexture();
                                        textureselector.setImagePath(new ImageSource());
                                    }
                                });
                                optionexpand.cancelAbility.setVisibility(8);
                                optionexpand.controlsLayout.addView(textureselector);
                            } else {
                                if (i6 == 52) {
                                    ArrayList<ShapeComponent.ColorTolerance> removeColorsTolerances = optionexpand.getSelectedShape().getRemoveColorsTolerances(true);
                                    ArrayList<ShapeComponent.ColorTolerance> removeColorsTolerances2 = optionexpand.getSelectedShape().getRemoveColorsTolerances(false);
                                    boolean isRemoveColorEnabled = optionexpand.getSelectedShape().isRemoveColorEnabled();
                                    int removeColorBlur = optionexpand.getSelectedShape().getRemoveColorBlur();
                                    final LinearLayout linearLayout24 = (LinearLayout) ((Activity) optionexpand.v.getContext()).getLayoutInflater().inflate(R.layout.pick_color_prompt, (ViewGroup) null);
                                    linearLayout24.setVisibility(8);
                                    ImageButton imageButton25 = (ImageButton) linearLayout24.findViewById(R.id.buttonColorPickerOk);
                                    ImageButton imageButton26 = (ImageButton) linearLayout24.findViewById(R.id.buttonColorPickerCancel);
                                    imageButton25.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton26.setColorFilter(appDefault.blueHighlightColor);
                                    final LinearLayout linearLayout25 = new LinearLayout(optionexpand.v.getContext());
                                    LinearLayout linearLayout26 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout25.setVisibility(isRemoveColorEnabled ? 0 : 8);
                                    linearLayout25.setOrientation(1);
                                    linearLayout26.setOrientation(1);
                                    LinearLayout linearLayout27 = linearLayout26;
                                    final option_toggle option_toggle20 = new option_toggle(optionexpand.v.getContext(), isRemoveColorEnabled, new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            linearLayout25.setVisibility(z ? 0 : 8);
                                            optionExpand.this.getSelectedShape().setRemoveColorEnabled(z);
                                        }
                                    });
                                    LinearLayout.LayoutParams layoutParams21 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(35), optionexpand.dpToPixels(35));
                                    layoutParams21.bottomMargin = optionexpand.dpToPixels(5);
                                    layoutParams21.topMargin = optionexpand.dpToPixels(5);
                                    layoutParams21.leftMargin = optionexpand.dpToPixels(5);
                                    layoutParams21.rightMargin = optionexpand.dpToPixels(5);
                                    layoutParams21.gravity = 17;
                                    LinearLayout.LayoutParams layoutParams22 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                                    layoutParams22.bottomMargin = optionexpand.dpToPixels(5);
                                    layoutParams22.topMargin = optionexpand.dpToPixels(5);
                                    layoutParams22.leftMargin = optionexpand.dpToPixels(5);
                                    layoutParams22.rightMargin = optionexpand.dpToPixels(5);
                                    layoutParams22.gravity = 17;
                                    removeColorTools removecolortools = new removeColorTools(optionexpand.v.getContext(), removeColorsTolerances2.get(0).c);
                                    imageButton26.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            linearLayout25.setVisibility(option_toggle20.getState() ? 0 : 8);
                                            option_toggle20.setVisibility(0);
                                            linearLayout24.setVisibility(8);
                                            optionExpand.this.callback.colorPickerTool.disable();
                                        }
                                    });
                                    final removeColorTools removecolortools2 = removecolortools;
                                    LinearLayout linearLayout28 = linearLayout27;
                                    imageButton25.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            removecolortools2.setCurrColor(optionExpand.this.callback.colorPickerTool.getPickedColor());
                                            linearLayout25.setVisibility(option_toggle20.getState() ? 0 : 8);
                                            option_toggle20.setVisibility(0);
                                            linearLayout24.setVisibility(8);
                                            optionExpand.this.callback.colorPickerTool.disable();
                                        }
                                    });
                                    option_toggle option_toggle21 = option_toggle20;
                                    final option_label option_label81 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_tolerance), true, removeColorsTolerances2.get(0).t / 10, 3);
                                    final removeColorTools removecolortools3 = removecolortools2;
                                    i5 = 10;
                                    final slider_ui slider_ui82 = new slider_ui(optionexpand.v.getContext(), 0, 100, uniformScale.removeColorToleranceInverse(removeColorsTolerances2.get(0).t / 10));
                                    final option_label option_label82 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_smooth_edge), true, removeColorBlur, 3);
                                    int i81 = removeColorBlur;
                                    ArrayList<ShapeComponent.ColorTolerance> arrayList = removeColorsTolerances;
                                    slider_ui slider_ui83 = new slider_ui(optionexpand.v.getContext(), 0, 20, i81);
                                    final boolean z14 = isRemoveColorEnabled;
                                    final LinearLayout linearLayout29 = linearLayout24;
                                    final LinearLayout linearLayout30 = linearLayout25;
                                    final ArrayList<ShapeComponent.ColorTolerance> arrayList2 = removeColorsTolerances2;
                                    final option_toggle option_toggle22 = option_toggle21;
                                    LinearLayout linearLayout31 = linearLayout29;
                                    AnonymousClass141 r7 = new removeColorTools.OnRemoveColorToolsAction() {
                                        /* access modifiers changed from: package-private */
                                        public void updateDisplayedTolerance() {
                                            slider_ui82.setBarValue(uniformScale.removeColorToleranceInverse(((ShapeComponent.ColorTolerance) arrayList2.get(removecolortools3.getCurrIndex())).t / 10));
                                        }

                                        public void changedColor(int i) {
                                            removecolortools3.modifyCurrentColor(arrayList2, i);
                                            optionExpand.this.getSelectedShape().fullRedraw();
                                            removecolortools3.setCurrColor(i);
                                        }

                                        public void pickColor() {
                                            if (optionExpand.this.callback.colorPickerTool != null) {
                                                linearLayout30.setVisibility(8);
                                                option_toggle22.setVisibility(8);
                                                linearLayout29.setVisibility(0);
                                                optionExpand.this.callback.colorPickerTool.enable(new RectF(optionExpand.this.getSelectedShape().getX(), optionExpand.this.getSelectedShape().getY(), optionExpand.this.getSelectedShape().getX() + optionExpand.this.getSelectedShape().getShapeWidth(), optionExpand.this.getSelectedShape().getY() + optionExpand.this.getSelectedShape().getShapeHeight()), optionExpand.this.getSelectedShape());
                                            }
                                        }

                                        public void requestAdd() {
                                            arrayList2.add(new ShapeComponent.ColorTolerance(-1, 100));
                                            optionExpand.this.getSelectedShape().fullRedraw();
                                            removeColorTools removecolortools = removecolortools3;
                                            ArrayList arrayList = arrayList2;
                                            removecolortools.setCurrIndex(arrayList, arrayList.size() - 1);
                                            updateDisplayedTolerance();
                                        }

                                        public void requestRemove() {
                                            if (arrayList2.size() > 1 && removecolortools3.getCurrIndex() < arrayList2.size()) {
                                                arrayList2.remove(removecolortools3.getCurrIndex());
                                                optionExpand.this.getSelectedShape().fullRedraw();
                                                removeColorTools removecolortools = removecolortools3;
                                                removecolortools.setCurrIndex(arrayList2, Math.max(removecolortools.getCurrIndex() - 1, 0));
                                                updateDisplayedTolerance();
                                            }
                                        }

                                        public void requestNext() {
                                            if (removecolortools3.getCurrIndex() + 1 < arrayList2.size()) {
                                                removeColorTools removecolortools = removecolortools3;
                                                removecolortools.setCurrIndex(arrayList2, removecolortools.getCurrIndex() + 1);
                                                updateDisplayedTolerance();
                                            }
                                        }

                                        public void requestPrev() {
                                            if (removecolortools3.getCurrIndex() - 1 >= 0) {
                                                removeColorTools removecolortools = removecolortools3;
                                                removecolortools.setCurrIndex(arrayList2, removecolortools.getCurrIndex() - 1);
                                                updateDisplayedTolerance();
                                            }
                                        }
                                    };
                                    LinearLayout linearLayout32 = linearLayout30;
                                    LinearLayout linearLayout33 = linearLayout31;
                                    option_toggle option_toggle23 = option_toggle22;
                                    slider_ui slider_ui84 = slider_ui82;
                                    final removeColorTools removecolortools4 = removecolortools3;
                                    removecolortools4.setListener(r7);
                                    slider_ui84.toggleBubble(false);
                                    slider_ui84.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            int removeColorTolerance = uniformScale.removeColorTolerance(i);
                                            option_label81.setValue(removeColorTolerance);
                                            int i2 = removeColorTolerance * 10;
                                            removecolortools4.modifyCurrentTolerance(arrayList2, i2);
                                            Log.d("RemoveColor", "slider val : " + i + ", sent : " + i2);
                                            optionExpand.this.getSelectedShape().fullRedraw();
                                        }
                                    });
                                    slider_ui83.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedShape().setRemoveColorBlur(i);
                                            option_label82.setValue(i);
                                        }
                                    });
                                    LinearLayout.LayoutParams layoutParams23 = new LinearLayout.LayoutParams(-2, -2);
                                    LinearLayout.LayoutParams layoutParams24 = new LinearLayout.LayoutParams(-2, -2);
                                    optionexpand.setLParamMarginHor(layoutParams24, optionexpand.dpToPixels(4));
                                    optionexpand.setLParamMarginVer(layoutParams24, optionexpand.dpToPixels(8));
                                    optionexpand.setLParamMarginHor(layoutParams23, optionexpand.dpToPixels(8));
                                    optionexpand.setLParamMarginVer(layoutParams23, optionexpand.dpToPixels(3));
                                    LinearLayout linearLayout34 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout34.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand.v.getContext(), R.drawable.card_bg));
                                    linearLayout28.addView(removecolortools4);
                                    linearLayout28.addView(option_label81);
                                    linearLayout28.addView(slider_ui84);
                                    linearLayout34.addView(linearLayout28, layoutParams23);
                                    linearLayout32.addView(linearLayout34, layoutParams24);
                                    linearLayout32.addView(option_label82);
                                    linearLayout32.addView(slider_ui83);
                                    optionexpand.controlsLayout.addView(linearLayout33);
                                    optionexpand.controlsLayout.addView(option_toggle23);
                                    optionexpand.controlsLayout.addView(linearLayout32);
                                    final ArrayList<ShapeComponent.ColorTolerance> arrayList3 = arrayList;
                                    final int i82 = i81;
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedShape().setRemoveColorOptions(z14, i82, arrayList3);
                                        }
                                    };
                                    i6 = i;
                                } else {
                                    i5 = 10;
                                    i6 = i;
                                    if (i6 == 35) {
                                        final boolean isColorOverlayEnabled = optionexpand.getSelectedShape().isColorOverlayEnabled();
                                        final int colorOverlayColor = optionexpand.getSelectedShape().getColorOverlayColor();
                                        final int colorOverlayFillType = optionexpand.getSelectedShape().getColorOverlayFillType();
                                        GradientMaker.GradientFill colorOverlayGradient = optionexpand.getSelectedShape().getColorOverlayGradient();
                                        final LinearLayout linearLayout35 = new LinearLayout(optionexpand.v.getContext());
                                        linearLayout35.setVisibility(isColorOverlayEnabled ? 0 : 8);
                                        linearLayout35.setOrientation(1);
                                        unifiedColor_selector unifiedcolor_selector16 = new unifiedColor_selector(optionexpand.v.getContext(), true, colorOverlayFillType, colorOverlayColor, colorOverlayGradient);
                                        option_toggle option_toggle24 = new option_toggle(optionexpand.v.getContext(), isColorOverlayEnabled, new CompoundButton.OnCheckedChangeListener() {
                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                linearLayout35.setVisibility(z ? 0 : 8);
                                                optionExpand.this.getSelectedShape().setColorOverlayEnabled(z);
                                            }
                                        });
                                        unifiedcolor_selector16.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                            public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                                optionExpand.this.getSelectedShape().setColorOverlay(optionExpand.this.getSelectedShape().isColorOverlayEnabled(), i, i2, gradientFill);
                                            }
                                        });
                                        optionexpand.controlsLayout.addView(option_toggle24);
                                        LinearLayout.LayoutParams layoutParams25 = new LinearLayout.LayoutParams(-1, -2);
                                        layoutParams25.topMargin = optionexpand.dpToPixels(7);
                                        optionexpand.controlsLayout.addView(linearLayout35, layoutParams25);
                                        linearLayout35.addView(unifiedcolor_selector16);
                                        final GradientMaker.GradientFill gradientFill3 = colorOverlayGradient;
                                        optionexpand.cancelAction = new Runnable() {
                                            public void run() {
                                                optionExpand.this.getSelectedShape().setColorOverlay(isColorOverlayEnabled, colorOverlayFillType, colorOverlayColor, gradientFill3);
                                            }
                                        };
                                    } else if (i6 == 27) {
                                        boolean shadowEnabled = optionexpand.getSelectedShape().getShadowEnabled();
                                        int shadowColor = optionexpand.getSelectedShape().getShadowColor();
                                        int shadow_radius = optionexpand.getSelectedShape().getShadow_radius();
                                        int shadow_dx = optionexpand.getSelectedShape().getShadow_dx();
                                        int shadow_dy = optionexpand.getSelectedShape().getShadow_dy();
                                        LinearLayout linearLayout36 = new LinearLayout(optionexpand.v.getContext());
                                        linearLayout36.setVisibility(shadowEnabled ? 0 : 8);
                                        linearLayout36.setOrientation(1);
                                        final unifiedColor_selector unifiedcolor_selector17 = new unifiedColor_selector(optionexpand.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, shadowColor, (GradientMaker.GradientFill) null);
                                        option_label option_label83 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_blur_radius), true, shadow_radius, 3);
                                        int i83 = shadow_radius;
                                        final slider_ui slider_ui85 = new slider_ui(optionexpand.v.getContext(), 0, 25, i83);
                                        int i84 = shadow_dx;
                                        option_label option_label84 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_x), true, i84, 3);
                                        int i85 = i84;
                                        final slider_ui slider_ui86 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), i85);
                                        int i86 = shadow_dy;
                                        option_label option_label85 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_y), true, i86, 3);
                                        int i87 = i86;
                                        LinearLayout linearLayout37 = linearLayout36;
                                        final slider_ui slider_ui87 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), i87);
                                        Context context2 = optionexpand.v.getContext();
                                        final LinearLayout linearLayout38 = linearLayout37;
                                        AnonymousClass148 r1 = new CompoundButton.OnCheckedChangeListener() {
                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                linearLayout38.setVisibility(z ? 0 : 8);
                                                optionExpand.this.getSelectedShape().setShadow(z, (float) slider_ui85.getBarValue(), slider_ui86.getBarValue(), slider_ui87.getBarValue(), unifiedcolor_selector17.getCurrColor());
                                            }
                                        };
                                        slider_ui slider_ui88 = slider_ui87;
                                        final unifiedColor_selector unifiedcolor_selector18 = unifiedcolor_selector17;
                                        option_toggle option_toggle25 = new option_toggle(context2, shadowEnabled, r1);
                                        slider_ui slider_ui89 = slider_ui85;
                                        final slider_ui slider_ui90 = slider_ui86;
                                        final slider_ui slider_ui91 = slider_ui88;
                                        slider_ui slider_ui92 = slider_ui89;
                                        final option_toggle option_toggle26 = option_toggle25;
                                        LinearLayout linearLayout39 = linearLayout37;
                                        final option_label option_label86 = option_label83;
                                        AnonymousClass149 r12 = new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                optionExpand.this.getSelectedShape().setShadow(option_toggle26.getState(), (float) i, slider_ui90.getBarValue(), slider_ui91.getBarValue(), unifiedcolor_selector18.getCurrColor());
                                                option_label86.setValue(i);
                                            }
                                        };
                                        slider_ui slider_ui93 = slider_ui91;
                                        slider_ui slider_ui94 = slider_ui90;
                                        slider_ui92.setNotifyValueChange(r12);
                                        final slider_ui slider_ui95 = slider_ui93;
                                        slider_ui slider_ui96 = slider_ui92;
                                        slider_ui slider_ui97 = slider_ui90;
                                        final slider_ui slider_ui98 = slider_ui96;
                                        optionexpand = this;
                                        final option_label option_label87 = option_label84;
                                        slider_ui97.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedShape().setShadow(option_toggle26.getState(), (float) slider_ui98.getBarValue(), i2, slider_ui95.getBarValue(), unifiedcolor_selector18.getCurrColor());
                                                option_label87.setValue(i2);
                                            }
                                        });
                                        boolean z15 = shadowEnabled;
                                        slider_ui slider_ui99 = slider_ui95;
                                        final slider_ui slider_ui100 = slider_ui97;
                                        option_label option_label88 = option_label87;
                                        final option_label option_label89 = option_label85;
                                        AnonymousClass151 r0 = new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedShape().setShadow(option_toggle26.getState(), (float) slider_ui98.getBarValue(), slider_ui100.getBarValue(), i2, unifiedcolor_selector18.getCurrColor());
                                                option_label89.setValue(i2);
                                            }
                                        };
                                        unifiedColor_selector unifiedcolor_selector19 = unifiedcolor_selector18;
                                        slider_ui99.setNotifyValueChange(r0);
                                        final slider_ui slider_ui101 = slider_ui99;
                                        unifiedcolor_selector19.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                            public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                                optionExpand.this.getSelectedShape().setShadow(option_toggle26.getState(), (float) slider_ui98.getBarValue(), slider_ui100.getBarValue(), slider_ui101.getBarValue(), i2);
                                            }
                                        });
                                        linearLayout39.addView(unifiedcolor_selector19);
                                        linearLayout39.addView(option_label83);
                                        linearLayout39.addView(slider_ui98);
                                        linearLayout39.addView(option_label88);
                                        linearLayout39.addView(slider_ui100);
                                        linearLayout39.addView(option_label85);
                                        linearLayout39.addView(slider_ui101);
                                        optionexpand.controlsLayout.addView(option_toggle26);
                                        optionexpand.controlsLayout.addView(linearLayout39, new LinearLayout.LayoutParams(-2, -2));
                                        final int i88 = i83;
                                        final int i89 = i87;
                                        final int i90 = i85;
                                        final int i91 = shadowColor;
                                        final boolean z16 = z15;
                                        optionexpand.cancelAction = new Runnable() {
                                            public void run() {
                                                optionExpand.this.getSelectedShape().setShadow(z16, (float) i88, i90, i89, i91);
                                            }
                                        };
                                    } else if (i6 == 62) {
                                        boolean innerShadowEnabled = optionexpand.getSelectedShape().getInnerShadowEnabled();
                                        int innerShadowColor = optionexpand.getSelectedShape().getInnerShadowColor();
                                        int innerShadow_radius = optionexpand.getSelectedShape().getInnerShadow_radius();
                                        int innerShadow_dx = optionexpand.getSelectedShape().getInnerShadow_dx();
                                        int innerShadow_dy = optionexpand.getSelectedShape().getInnerShadow_dy();
                                        final LinearLayout linearLayout40 = new LinearLayout(optionexpand.v.getContext());
                                        linearLayout40.setVisibility(innerShadowEnabled ? 0 : 8);
                                        linearLayout40.setOrientation(1);
                                        int i92 = innerShadowColor;
                                        final unifiedColor_selector unifiedcolor_selector20 = new unifiedColor_selector(optionexpand.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, i92, (GradientMaker.GradientFill) null);
                                        int i93 = i92;
                                        int i94 = innerShadow_radius;
                                        option_label option_label90 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_blur_radius), true, i94, 3);
                                        int i95 = i94;
                                        final slider_ui slider_ui102 = new slider_ui(optionexpand.v.getContext(), 0, 25, i95);
                                        option_label option_label91 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_x), true, innerShadow_dx, 3);
                                        Context context3 = optionexpand.v.getContext();
                                        slider_ui slider_ui103 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), innerShadow_dx);
                                        int i96 = innerShadow_dy;
                                        option_label option_label92 = new option_label(context3, optionexpand.callback.getString(R.string.option_label_offset_y), true, i96, 3);
                                        int i97 = i95;
                                        final slider_ui slider_ui104 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), i96);
                                        Context context4 = optionexpand.v.getContext();
                                        int i98 = innerShadow_dx;
                                        final slider_ui slider_ui105 = slider_ui103;
                                        AnonymousClass154 r13 = new CompoundButton.OnCheckedChangeListener() {
                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                linearLayout40.setVisibility(z ? 0 : 8);
                                                optionExpand.this.getSelectedShape().setInnerShadow(z, slider_ui102.getBarValue(), slider_ui105.getBarValue(), slider_ui104.getBarValue(), unifiedcolor_selector20.getCurrColor());
                                            }
                                        };
                                        LinearLayout linearLayout41 = linearLayout40;
                                        slider_ui slider_ui106 = slider_ui104;
                                        final unifiedColor_selector unifiedcolor_selector21 = unifiedcolor_selector20;
                                        option_toggle option_toggle27 = new option_toggle(context4, innerShadowEnabled, r13);
                                        slider_ui slider_ui107 = slider_ui102;
                                        final slider_ui slider_ui108 = slider_ui105;
                                        final slider_ui slider_ui109 = slider_ui106;
                                        final option_toggle option_toggle28 = option_toggle27;
                                        final option_label option_label93 = option_label90;
                                        slider_ui slider_ui110 = slider_ui107;
                                        AnonymousClass155 r14 = new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedShape().setInnerShadow(option_toggle28.getState(), i2, slider_ui108.getBarValue(), slider_ui109.getBarValue(), unifiedcolor_selector21.getCurrColor());
                                                option_label93.setValue(i2);
                                            }
                                        };
                                        slider_ui slider_ui111 = slider_ui109;
                                        option_label option_label94 = option_label93;
                                        slider_ui slider_ui112 = slider_ui108;
                                        slider_ui110.setNotifyValueChange(r14);
                                        final slider_ui slider_ui113 = slider_ui111;
                                        slider_ui slider_ui114 = slider_ui110;
                                        slider_ui slider_ui115 = slider_ui108;
                                        final slider_ui slider_ui116 = slider_ui114;
                                        final option_label option_label95 = option_label91;
                                        slider_ui115.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedShape().setInnerShadow(option_toggle28.getState(), slider_ui116.getBarValue(), i2, slider_ui113.getBarValue(), unifiedcolor_selector21.getCurrColor());
                                                option_label95.setValue(i2);
                                            }
                                        });
                                        slider_ui slider_ui117 = slider_ui115;
                                        slider_ui slider_ui118 = slider_ui113;
                                        final slider_ui slider_ui119 = slider_ui117;
                                        final option_label option_label96 = option_label92;
                                        AnonymousClass157 r15 = new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedShape().setInnerShadow(option_toggle28.getState(), slider_ui116.getBarValue(), slider_ui119.getBarValue(), i2, unifiedcolor_selector21.getCurrColor());
                                                option_label96.setValue(i2);
                                            }
                                        };
                                        option_label option_label97 = option_label96;
                                        unifiedColor_selector unifiedcolor_selector22 = unifiedcolor_selector21;
                                        slider_ui118.setNotifyValueChange(r15);
                                        final slider_ui slider_ui120 = slider_ui118;
                                        optionexpand = this;
                                        unifiedcolor_selector22.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                            public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                                optionExpand.this.getSelectedShape().setInnerShadow(option_toggle28.getState(), slider_ui116.getBarValue(), slider_ui119.getBarValue(), slider_ui120.getBarValue(), i2);
                                            }
                                        });
                                        linearLayout41.addView(unifiedcolor_selector22);
                                        linearLayout41.addView(option_label94);
                                        linearLayout41.addView(slider_ui116);
                                        linearLayout41.addView(option_label91);
                                        linearLayout41.addView(slider_ui119);
                                        linearLayout41.addView(option_label97);
                                        linearLayout41.addView(slider_ui120);
                                        optionexpand.controlsLayout.addView(option_toggle28);
                                        optionexpand.controlsLayout.addView(linearLayout41, new LinearLayout.LayoutParams(-2, -2));
                                        final boolean z17 = innerShadowEnabled;
                                        final int i99 = i98;
                                        final int i100 = i96;
                                        final int i101 = i93;
                                        final int i102 = i97;
                                        optionexpand.cancelAction = new Runnable() {
                                            public void run() {
                                                optionExpand.this.getSelectedShape().setInnerShadow(z17, i102, i99, i100, i101);
                                            }
                                        };
                                    }
                                }
                                if (optionexpand.getSelectedText() != null) {
                                    return;
                                }
                                if (i6 == 5) {
                                    final int i103 = optionexpand.getSelectedText().angle;
                                    final slider_ui slider_ui121 = new slider_ui(optionexpand.v.getContext(), -180, 180, i103);
                                    optionexpand.getSelectedText().setRotationListener(new optionExpand$$ExternalSyntheticLambda18(slider_ui121));
                                    final option_label option_label98 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_angle), true, i103, 1);
                                    slider_ui121.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().rotateText(slider_ui121.getBarValue());
                                            option_label98.setValue(i);
                                        }
                                    });
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().rotateText(i103);
                                        }
                                    };
                                    optionexpand.resetAbility.setVisibility(0);
                                    optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            slider_ui121.setBarValue(0);
                                        }
                                    });
                                    optionexpand.controlsLayout.addView(option_label98);
                                    optionexpand.controlsLayout.addView(slider_ui121);
                                    return;
                                } else if (i6 == 36) {
                                    final float x3 = optionexpand.getSelectedText().getX();
                                    final float y3 = optionexpand.getSelectedText().getY();
                                    scrollableLinearLayout scrollablelinearlayout7 = new scrollableLinearLayout(optionexpand.v.getContext());
                                    LinearLayout.LayoutParams layoutParams26 = new LinearLayout.LayoutParams(-2, -2);
                                    LinearLayout.LayoutParams layoutParams27 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                                    ImageButton imageButton27 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton28 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton29 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton30 = new ImageButton(optionexpand.v.getContext());
                                    imageButton27.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand.v.getContext(), R.drawable.round_button_style));
                                    imageButton28.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand.v.getContext(), R.drawable.round_button_style));
                                    imageButton29.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand.v.getContext(), R.drawable.round_button_style));
                                    imageButton30.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand.v.getContext(), R.drawable.round_button_style));
                                    imageButton27.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton28.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton29.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton30.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton27.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_left));
                                    imageButton28.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_right));
                                    imageButton29.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_top));
                                    imageButton30.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_bottom));
                                    final option_label option_label99 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_move_by), true, optionexpand.dpToPixels(3), 5);
                                    final slider_ui slider_ui122 = new slider_ui(optionexpand.v.getContext(), 1, optionexpand.dpToPixels(i5), optionexpand.dpToPixels(3));
                                    slider_ui122.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            option_label99.setValue(i);
                                        }
                                    });
                                    imageButton27.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setX(optionExpand.this.getSelectedText().getX() - ((float) slider_ui122.getBarValue()));
                                        }
                                    });
                                    imageButton28.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setX(optionExpand.this.getSelectedText().getX() + ((float) slider_ui122.getBarValue()));
                                        }
                                    });
                                    imageButton29.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setY(optionExpand.this.getSelectedText().getY() - ((float) slider_ui122.getBarValue()));
                                        }
                                    });
                                    imageButton30.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setY(optionExpand.this.getSelectedText().getY() + ((float) slider_ui122.getBarValue()));
                                        }
                                    });
                                    layoutParams27.rightMargin = optionexpand.dpToPixels(5);
                                    layoutParams27.leftMargin = optionexpand.dpToPixels(5);
                                    layoutParams26.gravity = 17;
                                    layoutParams26.topMargin = optionexpand.dpToPixels(7);
                                    scrollablelinearlayout7.add(imageButton27, layoutParams27);
                                    scrollablelinearlayout7.add(imageButton28, layoutParams27);
                                    scrollablelinearlayout7.add(imageButton29, layoutParams27);
                                    scrollablelinearlayout7.add(imageButton30, layoutParams27);
                                    optionexpand.controlsLayout.addView(option_label99);
                                    optionexpand.controlsLayout.addView(slider_ui122);
                                    optionexpand.controlsLayout.addView(scrollablelinearlayout7, layoutParams26);
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setX(x3);
                                            optionExpand.this.getSelectedText().setY(y3);
                                        }
                                    };
                                    return;
                                } else if (i6 == 37) {
                                    final float x4 = optionexpand.getSelectedText().getX();
                                    final float y4 = optionexpand.getSelectedText().getY();
                                    scrollableLinearLayout scrollablelinearlayout8 = new scrollableLinearLayout(optionexpand.v.getContext());
                                    scrollableLinearLayout scrollablelinearlayout9 = new scrollableLinearLayout(optionexpand.v.getContext());
                                    LinearLayout.LayoutParams layoutParams28 = new LinearLayout.LayoutParams(-2, -2);
                                    LinearLayout.LayoutParams layoutParams29 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                                    ImageButton imageButton31 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton32 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton33 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton34 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton35 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton36 = new ImageButton(optionexpand.v.getContext());
                                    imageButton31.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton33.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton34.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton36.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton32.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton35.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton31.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton33.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton34.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton36.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton32.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton35.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton31.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_left_controls));
                                    imageButton33.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_right_controls));
                                    imageButton34.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_top_controls));
                                    imageButton36.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_bottom_controls));
                                    imageButton32.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_horizontal_center));
                                    imageButton35.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.align_vertical_center));
                                    imageButton31.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setX(0.0f);
                                        }
                                    });
                                    imageButton32.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setX((((float) MainActivity.helperClass.getContainerWidth()) / 2.0f) - (((float) optionExpand.this.getSelectedText().textWidth) / 2.0f));
                                        }
                                    });
                                    imageButton33.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setX((float) (MainActivity.helperClass.getContainerWidth() - optionExpand.this.getSelectedText().textWidth));
                                        }
                                    });
                                    imageButton34.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setY(0.0f);
                                        }
                                    });
                                    imageButton35.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setY((((float) MainActivity.helperClass.getContainerHeight()) / 2.0f) - (((float) optionExpand.this.getSelectedText().textHeight) / 2.0f));
                                        }
                                    });
                                    imageButton36.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setY((float) (MainActivity.helperClass.getContainerHeight() - optionExpand.this.getSelectedText().textHeight));
                                        }
                                    });
                                    layoutParams29.rightMargin = optionexpand.dpToPixels(5);
                                    layoutParams29.leftMargin = optionexpand.dpToPixels(5);
                                    layoutParams28.gravity = 17;
                                    layoutParams28.topMargin = optionexpand.dpToPixels(7);
                                    scrollablelinearlayout8.add(imageButton31, layoutParams29);
                                    scrollablelinearlayout8.add(imageButton32, layoutParams29);
                                    scrollablelinearlayout8.add(imageButton33, layoutParams29);
                                    scrollablelinearlayout9.add(imageButton34, layoutParams29);
                                    scrollablelinearlayout9.add(imageButton35, layoutParams29);
                                    scrollablelinearlayout9.add(imageButton36, layoutParams29);
                                    optionexpand.controlsLayout.addView(scrollablelinearlayout8, layoutParams28);
                                    optionexpand.controlsLayout.addView(scrollablelinearlayout9, layoutParams28);
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setX(x4);
                                            optionExpand.this.getSelectedText().setY(y4);
                                        }
                                    };
                                    return;
                                } else if (i6 == 9) {
                                    final boolean textJustify = optionexpand.getSelectedText().getTextJustify();
                                    final int textAlign = optionexpand.getSelectedText().getTextAlign();
                                    scrollableLinearLayout scrollablelinearlayout10 = new scrollableLinearLayout(optionexpand.v.getContext());
                                    LinearLayout.LayoutParams layoutParams30 = new LinearLayout.LayoutParams(-2, -2);
                                    LinearLayout.LayoutParams layoutParams31 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                                    ImageButton imageButton37 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton38 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton39 = new ImageButton(optionexpand.v.getContext());
                                    imageButton37.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton38.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton39.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton37.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton38.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton39.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton37.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_align_left));
                                    imageButton39.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_align_right));
                                    imageButton38.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_align_center));
                                    option_toggle option_toggle29 = new option_toggle(optionexpand.v.getContext(), textJustify, new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            optionExpand.this.getSelectedText().setJustify(z);
                                        }
                                    });
                                    option_toggle29.setToggleLabel(optionexpand.getString(R.string.justify));
                                    imageButton37.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setTextAlign(3);
                                        }
                                    });
                                    imageButton38.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setTextAlign(17);
                                        }
                                    });
                                    imageButton39.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setTextAlign(5);
                                        }
                                    });
                                    layoutParams31.rightMargin = optionexpand.dpToPixels(10);
                                    layoutParams31.leftMargin = optionexpand.dpToPixels(10);
                                    layoutParams30.gravity = 17;
                                    scrollablelinearlayout10.add(imageButton37, layoutParams31);
                                    scrollablelinearlayout10.add(imageButton38, layoutParams31);
                                    scrollablelinearlayout10.add(imageButton39, layoutParams31);
                                    optionexpand.controlsLayout.addView(scrollablelinearlayout10, layoutParams30);
                                    optionexpand.controlsLayout.addView(option_toggle29);
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setTextAlign(textAlign);
                                            optionExpand.this.getSelectedText().setJustify(textJustify);
                                        }
                                    };
                                    return;
                                } else if (i6 == 6) {
                                    final int textSize = (int) optionexpand.getSelectedText().getTextSize();
                                    slider_ui slider_ui123 = new slider_ui(optionexpand.v.getContext(), appDefault.minTextSizePx, Math.max(appDefault.maxTextSizePx, textSize), textSize);
                                    final option_label option_label100 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_size), true, textSize, 3);
                                    optionexpand.getSelectedText().setResizeListener(new optionExpand$$ExternalSyntheticLambda19(optionexpand, slider_ui123));
                                    slider_ui123.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            option_label100.setValue(i);
                                            if (z) {
                                                optionExpand.this.getSelectedText().setTextSize((float) i);
                                            }
                                        }
                                    });
                                    optionexpand.controlsLayout.addView(option_label100);
                                    optionexpand.controlsLayout.addView(slider_ui123);
                                    ImageButton imageButton40 = new ImageButton(optionexpand.v.getContext());
                                    imageButton40.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton40.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton40.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_fit_text));
                                    LinearLayout.LayoutParams layoutParams32 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                                    layoutParams32.topMargin = optionexpand.dpToPixels(5);
                                    layoutParams32.gravity = 17;
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setTextSize((float) textSize);
                                        }
                                    };
                                    return;
                                } else if (i6 == 86) {
                                    int pxToDp = (int) commonFuncs.pxToDp(optionexpand.getSelectedText().getInPaddingLeft());
                                    int pxToDp2 = (int) commonFuncs.pxToDp(optionexpand.getSelectedText().getInPaddingRight());
                                    int i104 = pxToDp;
                                    final option_label option_label101 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_padding_left), true, i104, 3);
                                    final int i105 = i104;
                                    final slider_ui slider_ui124 = new slider_ui(optionexpand.v.getContext(), -20, 100, i105);
                                    final option_label option_label102 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_padding_right), true, pxToDp2, 3);
                                    final int i106 = pxToDp2;
                                    final slider_ui slider_ui125 = new slider_ui(optionexpand.v.getContext(), -20, 100, i106);
                                    slider_ui124.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            option_label101.setValue(i);
                                            optionExpand.this.getSelectedText().setInPadding(optionExpand.this.dpToPixels(slider_ui124.getBarValue()), optionExpand.this.dpToPixels(slider_ui125.getBarValue()));
                                        }
                                    });
                                    slider_ui125.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            option_label102.setValue(i);
                                            optionExpand.this.getSelectedText().setInPadding(optionExpand.this.dpToPixels(slider_ui124.getBarValue()), optionExpand.this.dpToPixels(slider_ui125.getBarValue()));
                                        }
                                    });
                                    optionexpand.setResetAbility(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            slider_ui125.setBarValue(0);
                                            slider_ui124.setBarValue(0);
                                        }
                                    });
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            slider_ui124.setBarValue(i105);
                                            slider_ui125.setBarValue(i106);
                                        }
                                    };
                                    optionexpand.controlsLayout.addView(option_label101);
                                    optionexpand.controlsLayout.addView(slider_ui124);
                                    optionexpand.controlsLayout.addView(option_label102);
                                    optionexpand.controlsLayout.addView(slider_ui125);
                                    return;
                                } else if (i6 == 49) {
                                    final textureSelector textureselector2 = new textureSelector(optionexpand.v.getContext(), true, optionexpand.getSelectedText().getTextureSrc(), optionexpand.getSelectedText().isTextureMaintainAspect(), optionexpand.getSelectedText().getTextureScale(), new textureSelector.textureSelectorInterface() {
                                        public void scaleChanged(int i) {
                                            optionExpand.this.getSelectedText().setTextureScale(i);
                                        }

                                        public void maintainChanged(boolean z) {
                                            optionExpand.this.getSelectedText().setTextureMaintainAspect(z);
                                        }
                                    });
                                    textureselector2.setNewTextureOnClick(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.callback.pickNewTexture(false);
                                        }
                                    });
                                    textureselector2.setDeleteTextureOnClick(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().removeTexture();
                                            textureselector2.setImagePath(new ImageSource());
                                        }
                                    });
                                    optionexpand.cancelAbility.setVisibility(8);
                                    optionexpand.controlsLayout.addView(textureselector2);
                                    return;
                                } else if (i6 == 50) {
                                    final int textOpacity = optionexpand.getSelectedText().getTextOpacity();
                                    final boolean isTextOpacityShadowInclude = optionexpand.getSelectedText().isTextOpacityShadowInclude();
                                    final option_label option_label103 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_opacity), true, textOpacity, 2);
                                    slider_ui slider_ui126 = new slider_ui(optionexpand.v.getContext(), 0, 100, textOpacity);
                                    option_label option_label104 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_affect_shadow), false, 0, 3);
                                    option_toggle option_toggle30 = new option_toggle(optionexpand.v.getContext(), isTextOpacityShadowInclude, new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            optionExpand.this.getSelectedText().setTextOpacityShadowInclude(z);
                                        }
                                    });
                                    slider_ui126.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            option_label103.setValue(i);
                                            optionExpand.this.getSelectedText().setTextOpacity(i);
                                        }
                                    });
                                    optionexpand.controlsLayout.addView(option_label103);
                                    optionexpand.controlsLayout.addView(slider_ui126);
                                    optionexpand.controlsLayout.addView(option_label104);
                                    optionexpand.controlsLayout.addView(option_toggle30);
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setTextOpacity(textOpacity);
                                            optionExpand.this.getSelectedText().setTextOpacityShadowInclude(isTextOpacityShadowInclude);
                                        }
                                    };
                                    return;
                                } else if (i6 == 4) {
                                    final int fill_type = optionexpand.getSelectedText().getFill_type();
                                    final spansIntervals colors = optionexpand.getSelectedText().getColors();
                                    interval lastAttr = colors.getLastAttr();
                                    int color = lastAttr != null ? lastAttr.getColor() : -7829368;
                                    final GradientMaker.GradientFill gradientFill4 = optionexpand.getSelectedText().getGradientFill();
                                    unifiedColor_selector unifiedcolor_selector23 = new unifiedColor_selector(optionexpand.v.getContext(), true, fill_type, color, gradientFill4);
                                    section_title section_title = new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.selection));
                                    LinearLayout.LayoutParams layoutParams33 = new LinearLayout.LayoutParams(-2, -2);
                                    layoutParams33.bottomMargin = optionexpand.dpToPixels(5);
                                    layoutParams33.gravity = 1;
                                    final textSelector textselector = new textSelector(optionexpand.v.getContext());
                                    textselector.setShowBackground(true);
                                    textselector.setParentTouchInterceptor(optionexpand.getScroller());
                                    textselector.updateText(optionexpand.getSelectedText().returnText());
                                    unifiedcolor_selector23.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                        public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                            if (i == unifiedColor_selector.TYPE_COLOR) {
                                                optionExpand.this.getSelectedText().setColorFill(i2, textselector.selectionStart, textselector.selectionEnd);
                                            } else if (i == unifiedColor_selector.TYPE_GRADIENT) {
                                                optionExpand.this.getSelectedText().setGradientFill(gradientFill);
                                            }
                                        }
                                    });
                                    optionexpand.controlsLayout.addView(unifiedcolor_selector23);
                                    optionexpand.controlsLayout.addView(section_title);
                                    optionexpand.controlsLayout.addView(textselector, layoutParams33);
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            if (fill_type == unifiedColor_selector.TYPE_COLOR) {
                                                optionExpand.this.getSelectedText().setColors(colors);
                                                optionExpand.this.getSelectedText().updateSpans(false);
                                            } else if (fill_type == unifiedColor_selector.TYPE_GRADIENT) {
                                                optionExpand.this.getSelectedText().setGradientFill(gradientFill4);
                                            }
                                        }
                                    };
                                    return;
                                } else if (i6 == 7) {
                                    boolean background_enabled = optionexpand.getSelectedText().getBackground_enabled();
                                    int background_usedType = optionexpand.getSelectedText().getBackground_usedType();
                                    int background_color = optionexpand.getSelectedText().getBackground_color();
                                    GradientMaker.GradientFill background_usedGradient = optionexpand.getSelectedText().getBackground_usedGradient();
                                    float background_addHorizontalL = optionexpand.getSelectedText().getBackground_addHorizontalL();
                                    float background_addHorizontalR = optionexpand.getSelectedText().getBackground_addHorizontalR();
                                    float background_addVerticalT = optionexpand.getSelectedText().getBackground_addVerticalT();
                                    float background_addVerticalB = optionexpand.getSelectedText().getBackground_addVerticalB();
                                    int background_border_radius = optionexpand.getSelectedText().getBackground_border_radius();
                                    LinearLayout linearLayout42 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout42.setVisibility(background_enabled ? 0 : 8);
                                    linearLayout42.setOrientation(1);
                                    GradientMaker.GradientFill gradientFill5 = background_usedGradient;
                                    int i107 = background_usedType;
                                    int i108 = background_color;
                                    unifiedColor_selector unifiedcolor_selector24 = new unifiedColor_selector(optionexpand.v.getContext(), true, i107, i108, gradientFill5);
                                    int i109 = i107;
                                    int i110 = i108;
                                    GradientMaker.GradientFill gradientFill6 = gradientFill5;
                                    int ceil = (int) Math.ceil((double) (((float) MainActivity.helperClass.getContainerWidth()) * 0.5f));
                                    int ceil2 = (int) Math.ceil((double) (((float) MainActivity.helperClass.getContainerHeight()) * 0.5f));
                                    int i111 = (int) background_addHorizontalL;
                                    option_label option_label105 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_padding_left), true, i111, 3);
                                    int i112 = -((int) Math.ceil((double) (((float) optionexpand.getSelectedText().textWidth) * 0.75f)));
                                    slider_ui slider_ui127 = new slider_ui(optionexpand.v.getContext(), i112, ceil, i111);
                                    int i113 = (int) background_addHorizontalR;
                                    option_label option_label106 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_padding_right), true, i113, 3);
                                    slider_ui slider_ui128 = new slider_ui(optionexpand.v.getContext(), i112, ceil, i113);
                                    int i114 = (int) background_addVerticalT;
                                    option_label option_label107 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_padding_top), true, i114, 3);
                                    int i115 = -((int) Math.ceil((double) (((float) optionexpand.getSelectedText().textHeight) * 0.75f)));
                                    slider_ui slider_ui129 = new slider_ui(optionexpand.v.getContext(), i115, ceil2, i114);
                                    int i116 = (int) background_addVerticalB;
                                    option_label option_label108 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_padding_bottom), true, i116, 3);
                                    final slider_ui slider_ui130 = new slider_ui(optionexpand.v.getContext(), i115, ceil2, i116);
                                    slider_ui slider_ui131 = slider_ui128;
                                    final slider_ui slider_ui132 = slider_ui129;
                                    option_label option_label109 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_radius), true, background_border_radius, 3);
                                    int i117 = background_border_radius;
                                    final slider_ui slider_ui133 = slider_ui131;
                                    final slider_ui slider_ui134 = slider_ui127;
                                    final slider_ui slider_ui135 = new slider_ui(optionexpand.v.getContext(), 0, optionexpand.dpToPixels(50), i117);
                                    float f3 = background_addHorizontalL;
                                    final LinearLayout linearLayout43 = linearLayout42;
                                    float f4 = background_addHorizontalR;
                                    final unifiedColor_selector unifiedcolor_selector25 = unifiedcolor_selector24;
                                    LinearLayout linearLayout44 = linearLayout43;
                                    final option_toggle option_toggle31 = new option_toggle(optionexpand.v.getContext(), background_enabled, new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            linearLayout43.setVisibility(z ? 0 : 8);
                                            optionExpand.this.getSelectedText().updateBackground(z, unifiedcolor_selector25.getFillType(), unifiedcolor_selector25.getCurrColor(), unifiedcolor_selector25.getCurrGradient(), (float) slider_ui134.getBarValue(), (float) slider_ui133.getBarValue(), (float) slider_ui132.getBarValue(), (float) slider_ui130.getBarValue(), slider_ui135.getBarValue());
                                        }
                                    });
                                    slider_ui slider_ui136 = slider_ui134;
                                    final slider_ui slider_ui137 = slider_ui133;
                                    final slider_ui slider_ui138 = slider_ui132;
                                    final slider_ui slider_ui139 = slider_ui130;
                                    final slider_ui slider_ui140 = slider_ui135;
                                    final option_label option_label110 = option_label105;
                                    AnonymousClass196 r02 = new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().updateBackground(option_toggle31.getState(), unifiedcolor_selector25.getFillType(), unifiedcolor_selector25.getCurrColor(), unifiedcolor_selector25.getCurrGradient(), (float) i, (float) slider_ui137.getBarValue(), (float) slider_ui138.getBarValue(), (float) slider_ui139.getBarValue(), slider_ui140.getBarValue());
                                            option_label110.setValue(i);
                                        }
                                    };
                                    slider_ui slider_ui141 = slider_ui140;
                                    slider_ui slider_ui142 = slider_ui139;
                                    slider_ui slider_ui143 = slider_ui138;
                                    slider_ui slider_ui144 = slider_ui137;
                                    slider_ui136.setNotifyValueChange(r02);
                                    boolean z18 = background_enabled;
                                    final slider_ui slider_ui145 = slider_ui136;
                                    slider_ui slider_ui146 = slider_ui144;
                                    final slider_ui slider_ui147 = slider_ui143;
                                    final slider_ui slider_ui148 = slider_ui142;
                                    final slider_ui slider_ui149 = slider_ui141;
                                    final option_label option_label111 = option_label106;
                                    AnonymousClass197 r03 = new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().updateBackground(option_toggle31.getState(), unifiedcolor_selector25.getFillType(), unifiedcolor_selector25.getCurrColor(), unifiedcolor_selector25.getCurrGradient(), (float) slider_ui145.getBarValue(), (float) i, (float) slider_ui147.getBarValue(), (float) slider_ui148.getBarValue(), slider_ui149.getBarValue());
                                            option_label111.setValue(i);
                                        }
                                    };
                                    slider_ui slider_ui150 = slider_ui149;
                                    slider_ui slider_ui151 = slider_ui148;
                                    slider_ui slider_ui152 = slider_ui147;
                                    slider_ui146.setNotifyValueChange(r03);
                                    final slider_ui slider_ui153 = slider_ui146;
                                    float f5 = background_addVerticalT;
                                    slider_ui slider_ui154 = slider_ui152;
                                    final slider_ui slider_ui155 = slider_ui151;
                                    final slider_ui slider_ui156 = slider_ui150;
                                    final option_label option_label112 = option_label107;
                                    AnonymousClass198 r04 = new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().updateBackground(option_toggle31.getState(), unifiedcolor_selector25.getFillType(), unifiedcolor_selector25.getCurrColor(), unifiedcolor_selector25.getCurrGradient(), (float) slider_ui145.getBarValue(), (float) slider_ui153.getBarValue(), (float) i, (float) slider_ui155.getBarValue(), slider_ui156.getBarValue());
                                            option_label112.setValue(i);
                                        }
                                    };
                                    slider_ui slider_ui157 = slider_ui156;
                                    slider_ui slider_ui158 = slider_ui155;
                                    slider_ui154.setNotifyValueChange(r04);
                                    final slider_ui slider_ui159 = slider_ui154;
                                    float f6 = background_addVerticalB;
                                    slider_ui slider_ui160 = slider_ui158;
                                    final slider_ui slider_ui161 = slider_ui157;
                                    final option_label option_label113 = option_label108;
                                    slider_ui160.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().updateBackground(option_toggle31.getState(), unifiedcolor_selector25.getFillType(), unifiedcolor_selector25.getCurrColor(), unifiedcolor_selector25.getCurrGradient(), (float) slider_ui145.getBarValue(), (float) slider_ui153.getBarValue(), (float) slider_ui159.getBarValue(), (float) i, slider_ui161.getBarValue());
                                            option_label113.setValue(i);
                                        }
                                    });
                                    final option_label option_label114 = option_label109;
                                    slider_ui slider_ui162 = slider_ui161;
                                    final slider_ui slider_ui163 = slider_ui160;
                                    AnonymousClass200 r16 = new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            int i2 = i;
                                            optionExpand.this.getSelectedText().updateBackground(option_toggle31.getState(), unifiedcolor_selector25.getFillType(), unifiedcolor_selector25.getCurrColor(), unifiedcolor_selector25.getCurrGradient(), (float) slider_ui145.getBarValue(), (float) slider_ui153.getBarValue(), (float) slider_ui159.getBarValue(), (float) slider_ui163.getBarValue(), i2);
                                            option_label114.setValue(i2);
                                        }
                                    };
                                    option_label option_label115 = option_label114;
                                    unifiedColor_selector unifiedcolor_selector26 = unifiedcolor_selector25;
                                    slider_ui162.setNotifyValueChange(r16);
                                    final slider_ui slider_ui164 = slider_ui145;
                                    final slider_ui slider_ui165 = slider_ui153;
                                    final slider_ui slider_ui166 = slider_ui159;
                                    final slider_ui slider_ui167 = slider_ui163;
                                    final slider_ui slider_ui168 = slider_ui162;
                                    unifiedcolor_selector26.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                        public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                            optionExpand.this.getSelectedText().updateBackground(option_toggle31.getState(), i, i2, gradientFill, (float) slider_ui164.getBarValue(), (float) slider_ui165.getBarValue(), (float) slider_ui166.getBarValue(), (float) slider_ui167.getBarValue(), slider_ui168.getBarValue());
                                        }
                                    });
                                    linearLayout44.addView(unifiedcolor_selector26);
                                    linearLayout44.addView(option_label105);
                                    linearLayout44.addView(slider_ui164);
                                    linearLayout44.addView(option_label106);
                                    linearLayout44.addView(slider_ui165);
                                    linearLayout44.addView(option_label107);
                                    linearLayout44.addView(slider_ui166);
                                    linearLayout44.addView(option_label108);
                                    linearLayout44.addView(slider_ui167);
                                    linearLayout44.addView(option_label115);
                                    linearLayout44.addView(slider_ui168);
                                    this.controlsLayout.addView(option_toggle31);
                                    this.controlsLayout.addView(linearLayout44, new LinearLayout.LayoutParams(-2, -2));
                                    final float f7 = f4;
                                    final int i118 = i117;
                                    final boolean z19 = z18;
                                    final float f8 = f3;
                                    final float f9 = f5;
                                    final float f10 = f6;
                                    final int i119 = i109;
                                    final int i120 = i110;
                                    final GradientMaker.GradientFill gradientFill7 = gradientFill6;
                                    this.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().updateBackground(z19, i119, i120, gradientFill7, f8, f7, f9, f10, i118);
                                        }
                                    };
                                    return;
                                } else if (i6 == 18) {
                                    spansIntervals bolds = optionexpand.getSelectedText().getBolds();
                                    spansIntervals italics = optionexpand.getSelectedText().getItalics();
                                    final spansIntervals unders = optionexpand.getSelectedText().getUnders();
                                    scrollableLinearLayout scrollablelinearlayout11 = new scrollableLinearLayout(optionexpand.v.getContext());
                                    LinearLayout.LayoutParams layoutParams34 = new LinearLayout.LayoutParams(-2, -2);
                                    LinearLayout.LayoutParams layoutParams35 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                                    LinearLayout.LayoutParams layoutParams36 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(1), optionexpand.dpToPixels(40));
                                    layoutParams35.gravity = 1;
                                    ImageButton imageButton41 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton42 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton43 = new ImageButton(optionexpand.v.getContext());
                                    ImageButton imageButton44 = new ImageButton(optionexpand.v.getContext());
                                    imageButton41.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton42.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton43.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton44.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton41.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton42.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton43.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton44.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton41.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.style_bold_white));
                                    imageButton42.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.style_italic_white));
                                    imageButton43.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.style_under_white));
                                    imageButton44.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.style_clear_white));
                                    View view2 = new View(optionexpand.v.getContext());
                                    view2.setBackgroundColor(Color.parseColor("#FFD8D8D8"));
                                    spansIntervals spansintervals = bolds;
                                    section_title section_title2 = new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.selection));
                                    LinearLayout.LayoutParams layoutParams37 = new LinearLayout.LayoutParams(-2, -2);
                                    layoutParams37.bottomMargin = optionexpand.dpToPixels(5);
                                    layoutParams37.gravity = 1;
                                    final textSelector textselector2 = new textSelector(optionexpand.v.getContext());
                                    textselector2.setShowBackground(true);
                                    textselector2.setParentTouchInterceptor(optionexpand.getScroller());
                                    textselector2.updateText(optionexpand.getSelectedText().returnText());
                                    imageButton41.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setBold(textselector2.selectionStart, textselector2.selectionEnd);
                                        }
                                    });
                                    imageButton42.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setItalic(textselector2.selectionStart, textselector2.selectionEnd);
                                        }
                                    });
                                    imageButton43.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().setUnderline(textselector2.selectionStart, textselector2.selectionEnd);
                                        }
                                    });
                                    imageButton44.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            optionExpand.this.getSelectedText().clearStyles(textselector2.selectionStart, textselector2.selectionEnd);
                                        }
                                    });
                                    spansIntervals spansintervals2 = italics;
                                    layoutParams35.rightMargin = optionexpand.dpToPixels(5);
                                    layoutParams35.leftMargin = optionexpand.dpToPixels(5);
                                    layoutParams36.rightMargin = optionexpand.dpToPixels(3);
                                    layoutParams36.leftMargin = optionexpand.dpToPixels(3);
                                    layoutParams36.gravity = 16;
                                    layoutParams34.gravity = 17;
                                    layoutParams34.topMargin = optionexpand.dpToPixels(7);
                                    scrollablelinearlayout11.add(imageButton41, layoutParams35);
                                    scrollablelinearlayout11.add(imageButton42, layoutParams35);
                                    scrollablelinearlayout11.add(imageButton43, layoutParams35);
                                    scrollablelinearlayout11.add(view2, layoutParams36);
                                    scrollablelinearlayout11.add(imageButton44, layoutParams35);
                                    optionexpand.controlsLayout.addView(scrollablelinearlayout11, layoutParams34);
                                    optionexpand.controlsLayout.addView(section_title2);
                                    optionexpand.controlsLayout.addView(textselector2, layoutParams37);
                                    final spansIntervals spansintervals3 = spansintervals;
                                    final spansIntervals spansintervals4 = spansintervals2;
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setBolds(spansintervals3);
                                            optionExpand.this.getSelectedText().setItalics(spansintervals4);
                                            optionExpand.this.getSelectedText().setUnders(unders);
                                            optionExpand.this.getSelectedText().updateSpans(true);
                                        }
                                    };
                                    return;
                                } else if (i6 == -16) {
                                    final boolean isBezierMaskEnabled2 = optionexpand.getSelectedText().isBezierMaskEnabled();
                                    final boolean isBezierMaskIn2 = optionexpand.getSelectedText().isBezierMaskIn();
                                    final BezierTools bezierTools3 = new BezierTools(optionexpand.v.getContext(), optionexpand.callback.bezierPanel, true);
                                    optionexpand.callback.bezierPanel.restoreOptions();
                                    optionexpand.callback.bezierPanel.initiateMaskMode(optionexpand.getSelectedText(), (ShapeComponent) null);
                                    optionexpand.callback.bezierPanel.setListener(new BezierPanel.OnBezierPanelAction() {
                                        public void selectionChanged(int i) {
                                            bezierTools3.updateFor(i, optionExpand.this.callback.bezierPanel.customBeziers);
                                        }

                                        public void pathChanged(int i, boolean z, boolean z2, boolean z3) {
                                            bezierTools3.updateActionsVisibility(i, z, z2, z3);
                                        }

                                        public void updateMode(BezierPanel.BezierMode bezierMode) {
                                            bezierTools3.setMode(bezierMode);
                                        }
                                    });
                                    LinearLayout linearLayout45 = new LinearLayout(optionexpand.v.getContext());
                                    View.inflate(optionexpand.v.getContext(), R.layout.mask_mode, linearLayout45);
                                    SegmentedGroup segmentedGroup5 = (SegmentedGroup) linearLayout45.findViewById(R.id.segmented_mask_mode);
                                    RadioButton radioButton6 = (RadioButton) linearLayout45.findViewById(R.id.out_rButton);
                                    RadioButton radioButton7 = (RadioButton) linearLayout45.findViewById(R.id.in_rButton);
                                    segmentedGroup5.setLayerType(1, (Paint) null);
                                    segmentedGroup5.setTintColor(Color.parseColor("#e91e63"), -1);
                                    segmentedGroup5.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
                                        public void onCheckedChanged(RadioGroup radioGroup, int i) {
                                            optionExpand.this.getSelectedText().setBezierMaskIn(i == R.id.in_rButton);
                                        }
                                    });
                                    if (isBezierMaskIn2) {
                                        radioButton7.setChecked(true);
                                    } else {
                                        radioButton6.setChecked(true);
                                    }
                                    final LinearLayout linearLayout46 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout46.setOrientation(1);
                                    linearLayout46.setVisibility(isBezierMaskEnabled2 ? 0 : 8);
                                    option_toggle option_toggle32 = new option_toggle(optionexpand.v.getContext(), isBezierMaskEnabled2, new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            linearLayout46.setVisibility(z ? 0 : 8);
                                            optionExpand.this.getSelectedText().setBezierMaskEnabled(z);
                                        }
                                    });
                                    linearLayout46.addView(new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.mask_mode), false, 0, 0));
                                    linearLayout46.addView(linearLayout45);
                                    LinearLayout.LayoutParams layoutParams38 = new LinearLayout.LayoutParams(-1, commonFuncs.dpToPxInt(1));
                                    int dpToPixels4 = optionexpand.dpToPixels(15);
                                    layoutParams38.rightMargin = dpToPixels4;
                                    layoutParams38.leftMargin = dpToPixels4;
                                    int dpToPixels5 = optionexpand.dpToPixels(5);
                                    layoutParams38.bottomMargin = dpToPixels5;
                                    layoutParams38.topMargin = dpToPixels5;
                                    View view3 = new View(optionexpand.v.getContext());
                                    view3.setBackgroundColor(Color.parseColor("#d0d0d0"));
                                    linearLayout46.addView(view3, layoutParams38);
                                    linearLayout46.addView(bezierTools3);
                                    optionexpand.controlsLayout.addView(option_toggle32);
                                    optionexpand.controlsLayout.addView(linearLayout46);
                                    optionexpand.positiveAction = new Runnable() {
                                        public void run() {
                                            RectF boundsRect = optionExpand.this.getSelectedText().getBoundsRect();
                                            Bundle pathsToBundle = optionExpand.this.callback.bezierPanel.pathsToBundle(false);
                                            pathsToBundle.putStringArrayList(appStateConstants.BEZIER_CURVE_RECT, commonFuncs.rectFToArr(boundsRect));
                                            optionExpand.this.getSelectedText().setBezierMaskBundle(pathsToBundle);
                                        }
                                    };
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().bezierMaskEnabled = isBezierMaskEnabled2;
                                            optionExpand.this.getSelectedText().bezierMaskIn = isBezierMaskIn2;
                                            optionExpand.this.getSelectedText().setBezierMaskPath((ArrayList<Path>) null);
                                        }
                                    };
                                    return;
                                } else if (i6 == 10) {
                                    final int letterSpacing = optionexpand.getSelectedText().getLetterSpacing();
                                    final slider_ui slider_ui169 = new slider_ui(optionexpand.v.getContext(), -30, 100, letterSpacing);
                                    final option_label option_label116 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_spacing), true, letterSpacing, 3);
                                    boolean isSpaceWords = optionexpand.getSelectedText().isSpaceWords();
                                    LinearLayout linearLayout47 = new LinearLayout(optionexpand.v.getContext());
                                    View.inflate(optionexpand.v.getContext(), R.layout.spacing_type, linearLayout47);
                                    SegmentedGroup segmentedGroup6 = (SegmentedGroup) linearLayout47.findViewById(R.id.segmented_types_spacing);
                                    RadioButton radioButton8 = (RadioButton) linearLayout47.findViewById(R.id.words_rButton);
                                    if (isSpaceWords) {
                                        radioButton8.setChecked(true);
                                    }
                                    segmentedGroup6.setLayerType(1, (Paint) null);
                                    segmentedGroup6.setTintColor(Color.parseColor("#e91e63"), -1);
                                    segmentedGroup6.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
                                        public void onCheckedChanged(RadioGroup radioGroup, int i) {
                                            optionExpand.this.getSelectedText().freezeFullRedraw();
                                            optionExpand.this.getSelectedText().setSpaceWords(i == R.id.words_rButton);
                                            int letterSpacing = optionExpand.this.getSelectedText().getLetterSpacing();
                                            optionExpand.this.getSelectedText().setLetterSpacing(letterSpacing + 1);
                                            optionExpand.this.getSelectedText().setLetterSpacing(letterSpacing);
                                            optionExpand.this.getSelectedText().UnFreezeFullRedraw();
                                        }
                                    });
                                    slider_ui169.setStep(optionexpand.getSelectedText().getCurve() != 0 ? 10 : 1);
                                    slider_ui169.setNotifyButtonAsStopTrack(true);
                                    slider_ui169.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            option_label116.setValue(discreteSeekBar.getProgress());
                                            if (CustomTextView.useNewLetterSpacing()) {
                                                optionExpand.this.getSelectedText().setLetterSpacing(discreteSeekBar.getProgress());
                                            }
                                        }

                                        public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            optionExpand.this.getSelectedText().setLetterSpacing(discreteSeekBar.getProgress());
                                        }
                                    });
                                    LinearLayout.LayoutParams layoutParams39 = new LinearLayout.LayoutParams(-2, -2);
                                    layoutParams39.gravity = 1;
                                    optionexpand.controlsLayout.addView(linearLayout47, layoutParams39);
                                    optionexpand.controlsLayout.addView(option_label116);
                                    optionexpand.controlsLayout.addView(slider_ui169);
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setLetterSpacing(letterSpacing);
                                        }
                                    };
                                    optionexpand.resetAbility.setVisibility(0);
                                    optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            slider_ui169.setBarValue(0);
                                            optionExpand.this.getSelectedText().setLetterSpacing(0);
                                            option_label116.setValue(0);
                                        }
                                    });
                                    return;
                                } else if (i6 == 20) {
                                    final int lineSpacing = optionexpand.getSelectedText().getLineSpacing();
                                    final slider_ui slider_ui170 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(50), optionexpand.dpToPixels(50), lineSpacing);
                                    final option_label option_label117 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_line_spacing), true, lineSpacing, 3);
                                    slider_ui170.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().setLineSpacing(i);
                                            option_label117.setValue(i);
                                        }
                                    });
                                    optionexpand.controlsLayout.addView(option_label117);
                                    optionexpand.controlsLayout.addView(slider_ui170);
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setLineSpacing(lineSpacing);
                                        }
                                    };
                                    optionexpand.resetAbility.setVisibility(0);
                                    optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            slider_ui170.setBarValue(0);
                                        }
                                    });
                                    return;
                                } else if (i6 == 19) {
                                    final int curve = optionexpand.getSelectedText().getCurve();
                                    final option_label option_label118 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_bending), true, optionexpand.toPercent(curve, 180), 2);
                                    final slider_ui slider_ui171 = new slider_ui(optionexpand.v.getContext(), -20, 20, optionexpand.toPercent(curve, 180) / 5);
                                    slider_ui171.toggleBubble(false);
                                    slider_ui171.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            int i2 = i * 5;
                                            optionExpand.this.getSelectedText().setCurve(optionExpand.this.toNum(i2, 180));
                                            option_label118.setValue(i2);
                                        }
                                    });
                                    optionexpand.controlsLayout.addView(option_label118);
                                    optionexpand.controlsLayout.addView(slider_ui171);
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setCurve(curve);
                                        }
                                    };
                                    optionexpand.resetAbility.setVisibility(0);
                                    optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                                        public void onClick(View view) {
                                            slider_ui171.setBarValue(0);
                                        }
                                    });
                                    return;
                                } else if (i6 == 64) {
                                    final boolean isShadow_3d_enabled = optionexpand.getSelectedText().isShadow_3d_enabled();
                                    int shadow_3d_color = optionexpand.getSelectedText().getShadow_3d_color();
                                    int shadow_3d_transparency = optionexpand.getSelectedText().getShadow_3d_transparency();
                                    int shadow_3d_radius = optionexpand.getSelectedText().getShadow_3d_radius();
                                    int shadow_3d_expand = optionexpand.getSelectedText().getShadow_3d_expand();
                                    final LinearLayout linearLayout48 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout48.setVisibility(isShadow_3d_enabled ? 0 : 8);
                                    linearLayout48.setOrientation(1);
                                    int i121 = shadow_3d_color;
                                    unifiedColor_selector unifiedcolor_selector27 = new unifiedColor_selector(optionexpand.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, i121, (GradientMaker.GradientFill) null);
                                    final option_label option_label119 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_opacity), true, shadow_3d_transparency, 2);
                                    slider_ui slider_ui172 = new slider_ui(optionexpand.v.getContext(), 0, 100, shadow_3d_transparency);
                                    final option_label option_label120 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_blur_radius), true, shadow_3d_radius, 3);
                                    slider_ui slider_ui173 = new slider_ui(optionexpand.v.getContext(), 0, 25, shadow_3d_radius);
                                    final option_label option_label121 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_label_expand), true, shadow_3d_expand, 3);
                                    int i122 = shadow_3d_expand;
                                    slider_ui slider_ui174 = new slider_ui(optionexpand.v.getContext(), 0, 40, i122);
                                    option_toggle option_toggle33 = new option_toggle(optionexpand.v.getContext(), isShadow_3d_enabled, new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            linearLayout48.setVisibility(z ? 0 : 8);
                                            optionExpand.this.getSelectedText().setShadow_3d_enabled(z);
                                        }
                                    });
                                    slider_ui172.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().setShadow_3d_transparency(i);
                                            option_label119.setValue(i);
                                        }
                                    });
                                    slider_ui173.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().setShadow_3d_radius(i);
                                            option_label120.setValue(i);
                                        }
                                    });
                                    slider_ui174.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().setShadow_3d_expand(i);
                                            option_label121.setValue(i);
                                        }
                                    });
                                    unifiedcolor_selector27.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                        public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                            optionExpand.this.getSelectedText().setShadow_3d_color(i2);
                                        }
                                    });
                                    linearLayout48.addView(unifiedcolor_selector27);
                                    linearLayout48.addView(option_label119);
                                    linearLayout48.addView(slider_ui172);
                                    linearLayout48.addView(option_label120);
                                    linearLayout48.addView(slider_ui173);
                                    linearLayout48.addView(option_label121);
                                    linearLayout48.addView(slider_ui174);
                                    optionexpand.controlsLayout.addView(option_toggle33);
                                    optionexpand.controlsLayout.addView(linearLayout48, new LinearLayout.LayoutParams(-2, -2));
                                    final int i123 = i121;
                                    final int i124 = i122;
                                    final int i125 = shadow_3d_transparency;
                                    final int i126 = shadow_3d_radius;
                                    optionexpand.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setShadow_3d_enabled(isShadow_3d_enabled);
                                            optionExpand.this.getSelectedText().setShadow_3d_color(i123);
                                            optionExpand.this.getSelectedText().setShadow_3d_transparency(i125);
                                            optionExpand.this.getSelectedText().setShadow_3d_radius(i126);
                                            optionExpand.this.getSelectedText().setShadow_3d_expand(i124);
                                        }
                                    };
                                    return;
                                } else if (i6 == 12) {
                                    boolean outerShadowEnabled = optionexpand.getSelectedText().getOuterShadowEnabled();
                                    int outerShadowColor = optionexpand.getSelectedText().getOuterShadowColor();
                                    int alphaPercentFromColor = optionexpand.alphaPercentFromColor(outerShadowColor);
                                    int outer_shadow_radius = (int) optionexpand.getSelectedText().getOuter_shadow_radius();
                                    int outer_shadow_dx = optionexpand.getSelectedText().getOuter_shadow_dx();
                                    int outer_shadow_dy = optionexpand.getSelectedText().getOuter_shadow_dy();
                                    boolean outerGlowEnabled = optionexpand.getSelectedText().getOuterGlowEnabled();
                                    LinearLayout linearLayout49 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout49.setVisibility(outerShadowEnabled ? 0 : 8);
                                    linearLayout49.setOrientation(1);
                                    final unifiedColor_selector unifiedcolor_selector28 = new unifiedColor_selector(optionexpand.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, outerShadowColor, (GradientMaker.GradientFill) null);
                                    final option_label option_label122 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.controls_opacity), true, alphaPercentFromColor, 2);
                                    final slider_ui slider_ui175 = new slider_ui(optionexpand.v.getContext(), 0, 100, alphaPercentFromColor);
                                    int i127 = outer_shadow_radius;
                                    option_label option_label123 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_blur_radius), true, i127, 3);
                                    int i128 = i127;
                                    slider_ui slider_ui176 = new slider_ui(optionexpand.v.getContext(), 0, 50, i128);
                                    option_label option_label124 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.outer_glow), false, 0, 3);
                                    int i129 = outer_shadow_dx;
                                    option_label option_label125 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_x), true, i129, 3);
                                    int i130 = i129;
                                    LinearLayout linearLayout50 = linearLayout49;
                                    int i131 = outer_shadow_dy;
                                    slider_ui slider_ui177 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), i130);
                                    option_label option_label126 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_y), true, i131, 3);
                                    int i132 = i131;
                                    slider_ui slider_ui178 = slider_ui177;
                                    final slider_ui slider_ui179 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), i132);
                                    final option_toggle option_toggle34 = new option_toggle(optionexpand.v.getContext(), outerGlowEnabled, (CompoundButton.OnCheckedChangeListener) null);
                                    boolean z20 = outerGlowEnabled;
                                    final slider_ui slider_ui180 = slider_ui176;
                                    int i133 = i128;
                                    int i134 = i132;
                                    final LinearLayout linearLayout51 = linearLayout50;
                                    option_label option_label127 = option_label123;
                                    Context context5 = optionexpand.v.getContext();
                                    final slider_ui slider_ui181 = slider_ui178;
                                    AnonymousClass229 r17 = new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            linearLayout51.setVisibility(z ? 0 : 8);
                                            optionExpand.this.getSelectedText().setOuterShadow(z, option_toggle34.getState(), (float) slider_ui180.getBarValue(), slider_ui181.getBarValue(), slider_ui179.getBarValue(), optionExpand.this.getSelectedText().getOuterShadowColor());
                                        }
                                    };
                                    slider_ui slider_ui182 = slider_ui179;
                                    LinearLayout linearLayout52 = linearLayout51;
                                    option_toggle option_toggle35 = new option_toggle(context5, outerShadowEnabled, r17);
                                    final slider_ui slider_ui183 = slider_ui182;
                                    final option_toggle option_toggle36 = option_toggle35;
                                    option_toggle option_toggle37 = option_toggle34;
                                    final slider_ui slider_ui184 = slider_ui180;
                                    final slider_ui slider_ui185 = slider_ui178;
                                    slider_ui slider_ui186 = slider_ui184;
                                    option_toggle37.setOnCheckedChange(new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            optionExpand.this.getSelectedText().setOuterShadow(option_toggle36.getState(), z, (float) slider_ui184.getBarValue(), slider_ui185.getBarValue(), slider_ui183.getBarValue(), optionExpand.this.getSelectedText().getOuterShadowColor());
                                        }
                                    });
                                    slider_ui175.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            option_label122.setValue(i);
                                            if (z) {
                                                int currColor = unifiedcolor_selector28.getCurrColor();
                                                optionExpand.this.getSelectedText().setOuterShadowColor(Color.argb(optionExpand.this.toNum(i, 255), Color.red(currColor), Color.green(currColor), Color.blue(currColor)));
                                            }
                                        }
                                    });
                                    final slider_ui slider_ui187 = slider_ui183;
                                    final option_toggle option_toggle38 = option_toggle37;
                                    final slider_ui slider_ui188 = slider_ui185;
                                    LinearLayout linearLayout53 = linearLayout52;
                                    final option_label option_label128 = option_label127;
                                    slider_ui186.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().setOuterShadow(option_toggle36.getState(), option_toggle38.getState(), (float) i, slider_ui188.getBarValue(), slider_ui187.getBarValue(), optionExpand.this.getSelectedText().getOuterShadowColor());
                                            option_label128.setValue(i);
                                        }
                                    });
                                    slider_ui slider_ui189 = slider_ui188;
                                    final slider_ui slider_ui190 = slider_ui187;
                                    boolean z21 = outerShadowEnabled;
                                    final slider_ui slider_ui191 = slider_ui186;
                                    slider_ui slider_ui192 = slider_ui189;
                                    option_label option_label129 = option_label128;
                                    final option_label option_label130 = option_label125;
                                    slider_ui192.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            int i2 = i;
                                            optionExpand.this.getSelectedText().setOuterShadow(option_toggle36.getState(), option_toggle38.getState(), (float) slider_ui191.getBarValue(), i2, slider_ui190.getBarValue(), optionExpand.this.getSelectedText().getOuterShadowColor());
                                            option_label130.setValue(i2);
                                        }
                                    });
                                    int i135 = outerShadowColor;
                                    slider_ui slider_ui193 = slider_ui190;
                                    final slider_ui slider_ui194 = slider_ui192;
                                    option_label option_label131 = option_label125;
                                    int i136 = i135;
                                    final option_label option_label132 = option_label126;
                                    slider_ui193.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            int i2 = i;
                                            optionExpand.this.getSelectedText().setOuterShadow(option_toggle36.getState(), option_toggle38.getState(), (float) slider_ui191.getBarValue(), slider_ui194.getBarValue(), i2, optionExpand.this.getSelectedText().getOuterShadowColor());
                                            option_label132.setValue(i2);
                                        }
                                    });
                                    unifiedcolor_selector28.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                        public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                            slider_ui175.setBarValue(optionExpand.this.toPercent(Color.alpha(i2), 255));
                                            optionExpand.this.getSelectedText().setOuterShadowColor(i2);
                                        }
                                    });
                                    linearLayout53.addView(unifiedcolor_selector28);
                                    linearLayout53.addView(option_label122);
                                    linearLayout53.addView(slider_ui175);
                                    linearLayout53.addView(option_label129);
                                    linearLayout53.addView(slider_ui191);
                                    linearLayout53.addView(option_label124);
                                    linearLayout53.addView(option_toggle38);
                                    linearLayout53.addView(option_label131);
                                    linearLayout53.addView(slider_ui194);
                                    linearLayout53.addView(option_label132);
                                    linearLayout53.addView(slider_ui193);
                                    this.controlsLayout.addView(option_toggle36);
                                    this.controlsLayout.addView(linearLayout53, new LinearLayout.LayoutParams(-2, -2));
                                    final boolean z22 = z21;
                                    final int i137 = i130;
                                    final int i138 = i136;
                                    final int i139 = i133;
                                    final boolean z23 = z20;
                                    final int i140 = i134;
                                    this.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().setOuterShadow(z22, z23, (float) i139, i137, i140, i138);
                                        }
                                    };
                                    return;
                                } else if (i6 == 48) {
                                    int dpToPixels6 = optionexpand.dpToPixels(120);
                                    int sqrt2 = (int) (Math.sqrt(Math.pow((double) MainActivity.helperClass.getContainerHeight(), 2.0d) + Math.pow((double) MainActivity.helperClass.getContainerWidth(), 2.0d)) * 0.6000000238418579d);
                                    boolean isThreeDEnabled2 = optionexpand.getSelectedText().isThreeDEnabled();
                                    int threeDViewType2 = optionexpand.getSelectedText().getThreeDViewType();
                                    int threeDDepth2 = optionexpand.getSelectedText().getThreeDDepth();
                                    int threeDDepthFillType2 = optionexpand.getSelectedText().getThreeDDepthFillType();
                                    int threeDDepthColorFill2 = optionexpand.getSelectedText().getThreeDDepthColorFill();
                                    GradientMaker.GradientFill threeDDepthGradientFill2 = optionexpand.getSelectedText().getThreeDDepthGradientFill();
                                    boolean isThreeDDepthColorAutomatic2 = optionexpand.getSelectedText().isThreeDDepthColorAutomatic();
                                    int threeDDepthDarken2 = optionexpand.getSelectedText().getThreeDDepthDarken();
                                    boolean isThreeDStokeInclude2 = optionexpand.getSelectedText().isThreeDStokeInclude();
                                    int textRotationX3 = optionexpand.getSelectedText().getTextRotationX();
                                    int textRotationY3 = optionexpand.getSelectedText().getTextRotationY();
                                    int i141 = optionexpand.getSelectedText().angle;
                                    int threeDObliqueAngle2 = optionexpand.getSelectedText().getThreeDObliqueAngle();
                                    boolean isThreeDLightingEnabled2 = optionexpand.getSelectedText().isThreeDLightingEnabled();
                                    int embossLightAngle3 = optionexpand.getSelectedText().getEmbossLightAngle();
                                    int threeDLightingIntensity2 = optionexpand.getSelectedText().getThreeDLightingIntensity();
                                    int threeDLightingShadow2 = optionexpand.getSelectedText().getThreeDLightingShadow();
                                    int threeDLightingSpecularHardness2 = optionexpand.getSelectedText().getThreeDLightingSpecularHardness();
                                    final LinearLayout linearLayout54 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout54.setVisibility(isThreeDEnabled2 ? 0 : 8);
                                    linearLayout54.setOrientation(1);
                                    int i142 = sqrt2;
                                    int i143 = dpToPixels6;
                                    option_toggle option_toggle39 = new option_toggle(optionexpand.v.getContext(), isThreeDEnabled2, new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            linearLayout54.setVisibility(z ? 0 : 8);
                                            optionExpand.this.getSelectedText().set3dEnabled(z);
                                        }
                                    });
                                    LinearLayout linearLayout55 = new LinearLayout(optionexpand.v.getContext());
                                    int i144 = threeDDepthDarken2;
                                    View.inflate(optionexpand.v.getContext(), R.layout.type_preset, linearLayout55);
                                    SegmentedGroup segmentedGroup7 = (SegmentedGroup) linearLayout55.findViewById(R.id.segmented_types);
                                    LinearLayout linearLayout56 = linearLayout55;
                                    segmentedGroup7.setLayerType(1, (Paint) null);
                                    segmentedGroup7.setTintColor(Color.parseColor("#e91e63"), -1);
                                    RadioButton radioButton9 = (RadioButton) segmentedGroup7.findViewById(R.id.perspective_rButton);
                                    RadioButton radioButton10 = (RadioButton) segmentedGroup7.findViewById(R.id.oblique_rButton);
                                    boolean z24 = isThreeDEnabled2;
                                    int i145 = i141;
                                    option_label option_label133 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.depth1), true, optionexpand.toPercent(threeDDepth2, threeDDepthFillType2 == 3 ? i142 : i143), 3);
                                    LinearLayout linearLayout57 = linearLayout54;
                                    int i146 = threeDDepth2;
                                    slider_ui slider_ui195 = new slider_ui(optionexpand.v.getContext(), 1, 100, optionexpand.toPercent(threeDDepth2, threeDDepthFillType2 == 3 ? i142 : i143));
                                    option_label option_label134 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.depth_color), false, 0, 3);
                                    option_label option_label135 = option_label134;
                                    boolean z25 = isThreeDLightingEnabled2;
                                    option_toggle option_toggle40 = option_toggle39;
                                    LinearLayout linearLayout58 = linearLayout57;
                                    int i147 = threeDDepthFillType2;
                                    slider_ui slider_ui196 = slider_ui195;
                                    unifiedColor_selector unifiedcolor_selector29 = new unifiedColor_selector(optionexpand.v.getContext(), true, i147, threeDDepthColorFill2, threeDDepthGradientFill2);
                                    unifiedcolor_selector29.setIsAutomatic(isThreeDDepthColorAutomatic2);
                                    unifiedcolor_selector29.setShowAutomatic(true, isThreeDDepthColorAutomatic2);
                                    int i148 = i147;
                                    option_label option_label136 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.darken), true, i144, 2);
                                    int i149 = i144;
                                    int i150 = threeDDepthColorFill2;
                                    GradientMaker.GradientFill gradientFill8 = threeDDepthGradientFill2;
                                    slider_ui slider_ui197 = new slider_ui(optionexpand.v.getContext(), 0, 100, i149);
                                    option_label option_label137 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.extrude_stroke), false, 0, 3);
                                    int i151 = i149;
                                    option_toggle option_toggle41 = new option_toggle(optionexpand.v.getContext(), isThreeDStokeInclude2, new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            optionExpand.this.getSelectedText().set3dDepth(optionExpand.this.getSelectedText().getThreeDDepth(), optionExpand.this.getSelectedText().getThreeDDepthDarken(), optionExpand.this.getSelectedText().getThreeDQuality(), z);
                                        }
                                    });
                                    int i152 = textRotationX3;
                                    boolean z26 = isThreeDDepthColorAutomatic2;
                                    option_label option_label138 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.x_rot), true, i152, 1);
                                    int i153 = i152;
                                    boolean z27 = isThreeDStokeInclude2;
                                    option_toggle option_toggle42 = option_toggle41;
                                    option_label option_label139 = option_label137;
                                    slider_ui slider_ui198 = new slider_ui(optionexpand.v.getContext(), -80, 80, i153);
                                    int i154 = textRotationY3;
                                    option_label option_label140 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.y_rot), true, i154, 1);
                                    int i155 = i154;
                                    int i156 = i153;
                                    slider_ui slider_ui199 = slider_ui197;
                                    option_label option_label141 = option_label136;
                                    slider_ui slider_ui200 = new slider_ui(optionexpand.v.getContext(), -80, 80, i155);
                                    int i157 = i145;
                                    int i158 = i157;
                                    int i159 = i155;
                                    unifiedColor_selector unifiedcolor_selector30 = unifiedcolor_selector29;
                                    option_label option_label142 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.z_rot), true, i157, 1);
                                    slider_ui slider_ui201 = new slider_ui(optionexpand.v.getContext(), -180, 180, i158);
                                    int i160 = threeDObliqueAngle2;
                                    final option_label option_label143 = new option_label(optionexpand.v.getContext(), "oblique angle", true, i160, 1);
                                    int i161 = i160;
                                    final int i162 = i158;
                                    slider_ui slider_ui202 = slider_ui201;
                                    seekArc_ui seekarc_ui4 = new seekArc_ui(optionexpand.v.getContext(), i161, new SeekArc.OnSeekArcChangeListener() {
                                        public void onStartTrackingTouch(SeekArc seekArc) {
                                        }

                                        public void onStopTrackingTouch(SeekArc seekArc) {
                                        }

                                        public void onProgressChanged(SeekArc seekArc, int i, boolean z) {
                                            optionExpand.this.getSelectedText().set3dObliqueAngle(i);
                                            option_label143.setValue(i);
                                        }
                                    });
                                    seekarc_ui4.ignoreInterceptTouchFor(optionexpand.getScroller());
                                    final LinearLayout linearLayout59 = new LinearLayout(optionexpand.v.getContext());
                                    int i163 = i161;
                                    LinearLayout linearLayout60 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout59.setOrientation(1);
                                    linearLayout60.setOrientation(1);
                                    linearLayout59.addView(option_label138);
                                    linearLayout59.addView(slider_ui198);
                                    linearLayout59.addView(option_label140);
                                    linearLayout59.addView(slider_ui200);
                                    linearLayout60.addView(option_label143);
                                    linearLayout60.addView(seekarc_ui4);
                                    final LinearLayout linearLayout61 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout61.setOrientation(1);
                                    slider_ui slider_ui203 = slider_ui200;
                                    option_toggle option_toggle43 = new option_toggle(optionexpand.v.getContext(), z25, new CompoundButton.OnCheckedChangeListener() {
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                            linearLayout61.setVisibility(z ? 0 : 8);
                                            optionExpand.this.getSelectedText().set3dLighting(z, optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getThreeDLightingIntensity(), optionExpand.this.getSelectedText().getThreeDLightingShadow(), optionExpand.this.getSelectedText().getThreeDLightingSpecularHardness());
                                        }
                                    });
                                    int i164 = embossLightAngle3;
                                    option_label option_label144 = option_label138;
                                    final option_label option_label145 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_light_direction), true, i164, 1);
                                    int i165 = i164;
                                    boolean z28 = z25;
                                    option_toggle option_toggle44 = option_toggle43;
                                    seekArc_ui seekarc_ui5 = new seekArc_ui(optionexpand.v.getContext(), i165, new SeekArc.OnSeekArcChangeListener() {
                                        public void onStartTrackingTouch(SeekArc seekArc) {
                                        }

                                        public void onStopTrackingTouch(SeekArc seekArc) {
                                        }

                                        public void onProgressChanged(SeekArc seekArc, int i, boolean z) {
                                            int i2 = i;
                                            optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), i2, optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                            option_label145.setValue(i2);
                                        }
                                    });
                                    seekarc_ui5.ignoreInterceptTouchFor(optionexpand.getScroller());
                                    int i166 = threeDLightingIntensity2;
                                    int i167 = i165;
                                    final option_label option_label146 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_intensity), true, i166, 3);
                                    int i168 = i166;
                                    option_label option_label147 = option_label140;
                                    slider_ui slider_ui204 = slider_ui196;
                                    slider_ui slider_ui205 = slider_ui198;
                                    slider_ui slider_ui206 = new slider_ui(optionexpand.v.getContext(), 0, 100, i168);
                                    int i169 = threeDLightingShadow2;
                                    final option_label option_label148 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.shadow), true, i169, 3);
                                    int i170 = i169;
                                    int i171 = i168;
                                    SegmentedGroup segmentedGroup8 = segmentedGroup7;
                                    RadioButton radioButton11 = radioButton10;
                                    slider_ui slider_ui207 = new slider_ui(optionexpand.v.getContext(), 0, 100, i170);
                                    int i172 = threeDLightingSpecularHardness2;
                                    option_label option_label149 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_specular_hardness), true, i172, 3);
                                    int i173 = i172;
                                    int i174 = i170;
                                    LinearLayout linearLayout62 = linearLayout60;
                                    slider_ui slider_ui208 = new slider_ui(optionexpand.v.getContext(), 0, 100, i173);
                                    linearLayout61.addView(option_label145);
                                    linearLayout61.addView(seekarc_ui5);
                                    linearLayout61.addView(option_label146);
                                    linearLayout61.addView(slider_ui206);
                                    linearLayout61.addView(option_label148);
                                    linearLayout61.addView(slider_ui207);
                                    linearLayout61.addView(option_label149);
                                    linearLayout61.addView(slider_ui208);
                                    if (threeDViewType2 == 1) {
                                        radioButton9.setChecked(true);
                                        linearLayout59.setVisibility(0);
                                        linearLayout = linearLayout62;
                                        linearLayout.setVisibility(8);
                                    } else {
                                        linearLayout = linearLayout62;
                                        if (threeDViewType2 == 3) {
                                            radioButton11.setChecked(true);
                                            linearLayout59.setVisibility(8);
                                            linearLayout.setVisibility(0);
                                        }
                                    }
                                    segmentedGroup8.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
                                        public void onCheckedChanged(RadioGroup radioGroup, int i) {
                                            if (i == R.id.oblique_rButton) {
                                                optionExpand.this.getSelectedText().set3dViewType(3);
                                                linearLayout59.setVisibility(8);
                                                linearLayout.setVisibility(0);
                                            } else if (i == R.id.perspective_rButton) {
                                                optionExpand.this.getSelectedText().set3dViewType(1);
                                                linearLayout59.setVisibility(0);
                                                linearLayout.setVisibility(8);
                                            }
                                        }
                                    });
                                    LinearLayout linearLayout63 = linearLayout;
                                    LinearLayout linearLayout64 = linearLayout61;
                                    final option_label option_label150 = option_label144;
                                    final int i175 = i142;
                                    final int i176 = i148;
                                    final option_label option_label151 = option_label149;
                                    int i177 = i173;
                                    final int i178 = i143;
                                    slider_ui slider_ui209 = slider_ui208;
                                    int i179 = threeDViewType2;
                                    final option_label option_label152 = option_label133;
                                    slider_ui slider_ui210 = slider_ui204;
                                    slider_ui210.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().set3dDepth(optionExpand.this.toNum(i, i176 == 3 ? i175 : i178), optionExpand.this.getSelectedText().getThreeDDepthDarken(), optionExpand.this.getSelectedText().getThreeDQuality(), optionExpand.this.getSelectedText().isThreeDStokeInclude());
                                            option_label152.setValue(i);
                                        }
                                    });
                                    final unifiedColor_selector unifiedcolor_selector31 = unifiedcolor_selector30;
                                    unifiedcolor_selector31.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                        public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                            optionExpand.this.getSelectedText().set3dDepthColor(i, i2, gradientFill, unifiedcolor_selector31.isAutomatic());
                                        }
                                    });
                                    int i180 = i176;
                                    final option_label option_label153 = option_label141;
                                    LinearLayout linearLayout65 = linearLayout59;
                                    slider_ui slider_ui211 = slider_ui199;
                                    slider_ui211.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().set3dDepth(optionExpand.this.getSelectedText().getThreeDDepth(), i, optionExpand.this.getSelectedText().getThreeDQuality(), optionExpand.this.getSelectedText().isThreeDStokeInclude());
                                            option_label153.setValue(i);
                                        }
                                    });
                                    slider_ui205.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().rotate3d(i, optionExpand.this.getSelectedText().getTextRotationY());
                                            option_label150.setValue(i);
                                        }
                                    });
                                    final option_label option_label154 = option_label147;
                                    slider_ui203.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().rotate3d(optionExpand.this.getSelectedText().getTextRotationX(), i);
                                            option_label154.setValue(i);
                                        }
                                    });
                                    final option_label option_label155 = option_label142;
                                    slider_ui slider_ui212 = slider_ui202;
                                    slider_ui212.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            optionExpand.this.getSelectedText().rotateText(i);
                                            option_label155.setValue(i);
                                        }
                                    });
                                    slider_ui206.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            int i2 = i;
                                            optionExpand.this.getSelectedText().set3dLighting(optionExpand.this.getSelectedText().isThreeDLightingEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), i2, optionExpand.this.getSelectedText().getThreeDLightingShadow(), optionExpand.this.getSelectedText().getThreeDLightingSpecularHardness());
                                            option_label146.setValue(i2);
                                        }
                                    });
                                    slider_ui207.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            int i2 = i;
                                            optionExpand.this.getSelectedText().set3dLighting(optionExpand.this.getSelectedText().isThreeDLightingEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getThreeDLightingIntensity(), i2, optionExpand.this.getSelectedText().getThreeDLightingSpecularHardness());
                                            option_label148.setValue(i2);
                                        }
                                    });
                                    slider_ui209.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }

                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                            int i2 = i;
                                            optionExpand.this.getSelectedText().set3dLighting(optionExpand.this.getSelectedText().isThreeDLightingEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getThreeDLightingIntensity(), optionExpand.this.getSelectedText().getThreeDLightingShadow(), i2);
                                            option_label151.setValue(i2);
                                        }
                                    });
                                    LinearLayout linearLayout66 = linearLayout58;
                                    linearLayout66.addView(new option_label(this.v.getContext(), this.callback.getString(R.string.view_type), false, 0, 3));
                                    linearLayout66.addView(linearLayout56);
                                    linearLayout66.addView(new section_title(this.v.getContext(), this.callback.getString(R.string.depth)));
                                    linearLayout66.addView(option_label152);
                                    linearLayout66.addView(slider_ui210);
                                    linearLayout66.addView(option_label134);
                                    linearLayout66.addView(unifiedcolor_selector31);
                                    linearLayout66.addView(option_label153);
                                    linearLayout66.addView(slider_ui211);
                                    if (getSelectedText().getStrokeEnabled()) {
                                        linearLayout66.addView(option_label139);
                                        linearLayout66.addView(option_toggle42);
                                    }
                                    linearLayout66.addView(new section_title(this.v.getContext(), this.callback.getString(R.string.rotation_3d)));
                                    linearLayout66.addView(linearLayout65);
                                    linearLayout66.addView(linearLayout63);
                                    linearLayout66.addView(option_label155);
                                    linearLayout66.addView(slider_ui212);
                                    linearLayout66.addView(new section_title(this.v.getContext(), this.callback.getString(R.string.simulate_lighting)));
                                    linearLayout66.addView(option_toggle44);
                                    linearLayout66.addView(linearLayout64);
                                    this.controlsLayout.addView(option_toggle40);
                                    this.controlsLayout.addView(linearLayout66);
                                    final int i181 = i179;
                                    final boolean z29 = z26;
                                    final int i182 = i156;
                                    final int i183 = i177;
                                    final int i184 = i167;
                                    final boolean z30 = z24;
                                    final int i185 = i180;
                                    final int i186 = i174;
                                    final int i187 = i171;
                                    final int i188 = i146;
                                    final int i189 = i159;
                                    final int i190 = i150;
                                    final GradientMaker.GradientFill gradientFill9 = gradientFill8;
                                    final int i191 = i151;
                                    final boolean z31 = z27;
                                    final int i192 = i163;
                                    final boolean z32 = z28;
                                    this.cancelAction = new Runnable() {
                                        public void run() {
                                            optionExpand.this.getSelectedText().freezeFullRedraw();
                                            optionExpand.this.getSelectedText().set3dEnabled(z30);
                                            optionExpand.this.getSelectedText().set3dViewType(i181);
                                            optionExpand.this.getSelectedText().set3dDepth(i188, i191, optionExpand.this.getSelectedText().getThreeDQuality(), z31);
                                            optionExpand.this.getSelectedText().set3dDepthColor(i185, i190, gradientFill9, z29);
                                            optionExpand.this.getSelectedText().set3dLighting(z32, i184, i187, i186, i183);
                                            optionExpand.this.getSelectedText().set3dObliqueAngle(i192);
                                            optionExpand.this.getSelectedText().rotate3d(i182, i189);
                                            optionExpand.this.getSelectedText().UnFreezeFullRedraw();
                                            optionExpand.this.getSelectedText().rotateText(i162);
                                        }
                                    };
                                    return;
                                } else {
                                    int i193 = 8;
                                    if (i6 == 92) {
                                        final PointF pointF5 = new PointF(optionexpand.getSelectedText().perspectivePoint1.x, optionexpand.getSelectedText().perspectivePoint1.y);
                                        final PointF pointF6 = new PointF(optionexpand.getSelectedText().perspectivePoint2.x, optionexpand.getSelectedText().perspectivePoint2.y);
                                        final PointF pointF7 = new PointF(optionexpand.getSelectedText().perspectivePoint3.x, optionexpand.getSelectedText().perspectivePoint3.y);
                                        final PointF pointF8 = new PointF(optionexpand.getSelectedText().perspectivePoint4.x, optionexpand.getSelectedText().perspectivePoint4.y);
                                        final boolean isPerspectiveEnabled2 = optionexpand.getSelectedText().isPerspectiveEnabled();
                                        optionexpand.callback.perspectiveTool.setComponentReference(optionexpand.getSelectedText());
                                        optionexpand.callback.perspectiveTool.setVisibility(0);
                                        optionexpand.callback.perspectiveTool.setPerspectiveToolInterface(new optionExpand$$ExternalSyntheticLambda1(optionexpand));
                                        optionexpand.callback.perspectiveTool.setHandles(optionexpand.getSelectedText().perspectivePoint1, optionexpand.getSelectedText().perspectivePoint2, optionexpand.getSelectedText().perspectivePoint3, optionexpand.getSelectedText().perspectivePoint4, new RectF(optionexpand.getSelectedText().getX(), optionexpand.getSelectedText().getY(), optionexpand.getSelectedText().getX() + ((float) optionexpand.getSelectedText().textWidth), optionexpand.getSelectedText().getY() + ((float) optionexpand.getSelectedText().textHeight)));
                                        option_toggle option_toggle45 = new option_toggle(optionexpand.v.getContext(), isPerspectiveEnabled2, new CompoundButton.OnCheckedChangeListener() {
                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                optionExpand.this.getSelectedText().setPerspectiveEnabled(z);
                                            }
                                        });
                                        ImageButton imageButton45 = new ImageButton(optionexpand.v.getContext());
                                        imageButton45.setBackgroundDrawable(optionexpand.getResources().getDrawable(R.drawable.round_button_style));
                                        imageButton45.setColorFilter(appDefault.blueHighlightColor);
                                        imageButton45.setImageDrawable(optionexpand.getResources().getDrawable(R.drawable.controls_clear));
                                        imageButton45.setOnClickListener(new View.OnClickListener() {
                                            public void onClick(View view) {
                                                optionExpand.this.getSelectedText().restorePerspectivePoints();
                                                optionExpand.this.callback.perspectiveTool.setHandles(optionExpand.this.getSelectedText().perspectivePoint1, optionExpand.this.getSelectedText().perspectivePoint2, optionExpand.this.getSelectedText().perspectivePoint3, optionExpand.this.getSelectedText().perspectivePoint4);
                                            }
                                        });
                                        LinearLayout.LayoutParams layoutParams40 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                                        layoutParams40.gravity = 1;
                                        optionexpand.controlsLayout.addView(option_toggle45);
                                        optionexpand.controlsLayout.addView(imageButton45, layoutParams40);
                                        optionexpand.cancelAction = new Runnable() {
                                            public void run() {
                                                optionExpand.this.getSelectedText().setPerspectiveEnabled(isPerspectiveEnabled2);
                                                optionExpand.this.getSelectedText().setPerspectivePoints(pointF5, pointF6, pointF7, pointF8);
                                            }
                                        };
                                        return;
                                    } else if (i6 == 47) {
                                        boolean isEmbossEnabled2 = optionexpand.getSelectedText().isEmbossEnabled();
                                        Boolean valueOf2 = Boolean.valueOf(isEmbossEnabled2);
                                        int embossLightAngle4 = optionexpand.getSelectedText().getEmbossLightAngle();
                                        int embossIntensity2 = optionexpand.getSelectedText().getEmbossIntensity();
                                        int embossAmbient2 = optionexpand.getSelectedText().getEmbossAmbient();
                                        int embossHardness2 = optionexpand.getSelectedText().getEmbossHardness();
                                        int embossBevel2 = optionexpand.getSelectedText().getEmbossBevel();
                                        boolean isEmbossIncludeStroke = optionexpand.getSelectedText().isEmbossIncludeStroke();
                                        final LinearLayout linearLayout67 = new LinearLayout(optionexpand.v.getContext());
                                        valueOf2.getClass();
                                        if (isEmbossEnabled2) {
                                            i193 = 0;
                                        }
                                        linearLayout67.setVisibility(i193);
                                        linearLayout67.setOrientation(1);
                                        Context context6 = optionexpand.v.getContext();
                                        valueOf2.getClass();
                                        option_toggle option_toggle46 = new option_toggle(context6, isEmbossEnabled2, new CompoundButton.OnCheckedChangeListener() {
                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                linearLayout67.setVisibility(z ? 0 : 8);
                                                optionExpand.this.getSelectedText().setEmboss(z, optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                            }
                                        });
                                        final option_label option_label156 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_light_direction), true, embossLightAngle4, 1);
                                        seekArc_ui seekarc_ui6 = new seekArc_ui(optionexpand.v.getContext(), embossLightAngle4, new SeekArc.OnSeekArcChangeListener() {
                                            public void onStartTrackingTouch(SeekArc seekArc) {
                                            }

                                            public void onStopTrackingTouch(SeekArc seekArc) {
                                            }

                                            public void onProgressChanged(SeekArc seekArc, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), i2, optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                                option_label156.setValue(i2);
                                            }
                                        });
                                        seekarc_ui6.ignoreInterceptTouchFor(optionexpand.getScroller());
                                        LinearLayout linearLayout68 = linearLayout67;
                                        final option_label option_label157 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_intensity), true, embossIntensity2, 3);
                                        slider_ui slider_ui213 = new slider_ui(optionexpand.v.getContext(), 0, 100, embossIntensity2);
                                        final option_label option_label158 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_ambient_light), true, embossAmbient2, 3);
                                        Boolean bool3 = valueOf2;
                                        slider_ui slider_ui214 = new slider_ui(optionexpand.v.getContext(), 0, 100, embossAmbient2);
                                        final option_label option_label159 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_specular_hardness), true, embossHardness2, 3);
                                        int i194 = embossLightAngle4;
                                        int i195 = embossIntensity2;
                                        slider_ui slider_ui215 = new slider_ui(optionexpand.v.getContext(), 0, 100, embossHardness2);
                                        final option_label option_label160 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_bevel), true, embossBevel2, 3);
                                        int i196 = embossBevel2;
                                        option_toggle option_toggle47 = option_toggle46;
                                        boolean z33 = isEmbossIncludeStroke;
                                        slider_ui slider_ui216 = new slider_ui(optionexpand.v.getContext(), 1, 100, i196);
                                        slider_ui213.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), i2, optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                                option_label157.setValue(i2);
                                            }
                                        });
                                        slider_ui214.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getEmbossIntensity(), i2, optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                                option_label158.setValue(i2);
                                            }
                                        });
                                        slider_ui215.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), i2, optionExpand.this.getSelectedText().getEmbossBevel());
                                                option_label159.setValue(i2);
                                            }
                                        });
                                        slider_ui216.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                int i2 = i;
                                                optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), i2);
                                                option_label160.setValue(i2);
                                            }
                                        });
                                        linearLayout68.addView(option_label156);
                                        linearLayout68.addView(seekarc_ui6);
                                        linearLayout68.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.advanced)));
                                        linearLayout68.addView(option_label157);
                                        linearLayout68.addView(slider_ui213);
                                        linearLayout68.addView(option_label158);
                                        linearLayout68.addView(slider_ui214);
                                        linearLayout68.addView(option_label159);
                                        linearLayout68.addView(slider_ui215);
                                        linearLayout68.addView(option_label160);
                                        linearLayout68.addView(slider_ui216);
                                        if (optionexpand.getSelectedText().getStrokeEnabled()) {
                                            option_label option_label161 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.include_stroke), false, 0, 3);
                                            z = z33;
                                            option_toggle option_toggle48 = new option_toggle(optionexpand.v.getContext(), z, new CompoundButton.OnCheckedChangeListener() {
                                                public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                    optionExpand.this.getSelectedText().setEmbossIncludeStroke(z);
                                                }
                                            });
                                            linearLayout68.addView(option_label161);
                                            linearLayout68.addView(option_toggle48);
                                        } else {
                                            z = z33;
                                        }
                                        optionexpand.controlsLayout.addView(option_toggle47);
                                        optionexpand.controlsLayout.addView(linearLayout68, new LinearLayout.LayoutParams(-2, -2));
                                        final Boolean bool4 = bool3;
                                        final int i197 = i196;
                                        final int i198 = i194;
                                        final int i199 = embossAmbient2;
                                        final int i200 = embossHardness2;
                                        final boolean z34 = z;
                                        final int i201 = i195;
                                        optionexpand.cancelAction = new Runnable() {
                                            public void run() {
                                                optionExpand.this.getSelectedText().setEmboss(bool4.booleanValue(), i198, i201, i199, i200, i197);
                                                optionExpand.this.getSelectedText().setEmbossIncludeStroke(z34);
                                            }
                                        };
                                        return;
                                    } else if (i6 == 13) {
                                        boolean innerEnabled = optionexpand.getSelectedText().getInnerEnabled();
                                        int innerColor = optionexpand.getSelectedText().getInnerColor();
                                        int innerRadius = optionexpand.getSelectedText().getInnerRadius();
                                        int innerDx = optionexpand.getSelectedText().getInnerDx();
                                        int innerDy = optionexpand.getSelectedText().getInnerDy();
                                        final LinearLayout linearLayout69 = new LinearLayout(optionexpand.v.getContext());
                                        if (innerEnabled) {
                                            i193 = 0;
                                        }
                                        linearLayout69.setVisibility(i193);
                                        linearLayout69.setOrientation(1);
                                        int i202 = innerColor;
                                        final unifiedColor_selector unifiedcolor_selector32 = new unifiedColor_selector(optionexpand.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, i202, (GradientMaker.GradientFill) null);
                                        int i203 = i202;
                                        int i204 = innerRadius;
                                        option_label option_label162 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_blur_radius), true, i204, 3);
                                        int i205 = i204;
                                        final slider_ui slider_ui217 = new slider_ui(optionexpand.v.getContext(), 0, 25, i205);
                                        int i206 = innerDx;
                                        option_label option_label163 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_x), true, i206, 3);
                                        int i207 = i206;
                                        final slider_ui slider_ui218 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), i207);
                                        int i208 = innerDy;
                                        option_label option_label164 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_y), true, i208, 3);
                                        final slider_ui slider_ui219 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), i208);
                                        Context context7 = optionexpand.v.getContext();
                                        int i209 = i207;
                                        AnonymousClass264 r18 = new CompoundButton.OnCheckedChangeListener() {
                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                linearLayout69.setVisibility(z ? 0 : 8);
                                                optionExpand.this.getSelectedText().setInnerShadow(z, (float) slider_ui217.getBarValue(), (float) slider_ui218.getBarValue(), (float) slider_ui219.getBarValue(), unifiedcolor_selector32.getCurrColor());
                                            }
                                        };
                                        LinearLayout linearLayout70 = linearLayout69;
                                        slider_ui slider_ui220 = slider_ui219;
                                        final unifiedColor_selector unifiedcolor_selector33 = unifiedcolor_selector32;
                                        option_toggle option_toggle49 = new option_toggle(context7, innerEnabled, r18);
                                        slider_ui slider_ui221 = slider_ui217;
                                        final slider_ui slider_ui222 = slider_ui218;
                                        final slider_ui slider_ui223 = slider_ui220;
                                        final option_toggle option_toggle50 = option_toggle49;
                                        final option_label option_label165 = option_label162;
                                        slider_ui slider_ui224 = slider_ui221;
                                        AnonymousClass265 r19 = new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                optionExpand.this.getSelectedText().setInnerShadow(option_toggle50.getState(), (float) i, (float) slider_ui222.getBarValue(), (float) slider_ui223.getBarValue(), unifiedcolor_selector33.getCurrColor());
                                                option_label165.setValue(i);
                                            }
                                        };
                                        slider_ui slider_ui225 = slider_ui223;
                                        option_label option_label166 = option_label165;
                                        slider_ui slider_ui226 = slider_ui222;
                                        slider_ui224.setNotifyValueChange(r19);
                                        final slider_ui slider_ui227 = slider_ui225;
                                        slider_ui slider_ui228 = slider_ui224;
                                        slider_ui slider_ui229 = slider_ui222;
                                        final slider_ui slider_ui230 = slider_ui228;
                                        final option_label option_label167 = option_label163;
                                        slider_ui229.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                optionExpand.this.getSelectedText().setInnerShadow(option_toggle50.getState(), (float) slider_ui230.getBarValue(), (float) i, (float) slider_ui227.getBarValue(), unifiedcolor_selector33.getCurrColor());
                                                option_label167.setValue(i);
                                            }
                                        });
                                        slider_ui slider_ui231 = slider_ui229;
                                        slider_ui slider_ui232 = slider_ui227;
                                        final slider_ui slider_ui233 = slider_ui231;
                                        final option_label option_label168 = option_label164;
                                        AnonymousClass267 r110 = new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                optionExpand.this.getSelectedText().setInnerShadow(option_toggle50.getState(), (float) slider_ui230.getBarValue(), (float) slider_ui233.getBarValue(), (float) i, unifiedcolor_selector33.getCurrColor());
                                                option_label168.setValue(i);
                                            }
                                        };
                                        option_label option_label169 = option_label168;
                                        unifiedColor_selector unifiedcolor_selector34 = unifiedcolor_selector33;
                                        slider_ui232.setNotifyValueChange(r110);
                                        final slider_ui slider_ui234 = slider_ui232;
                                        unifiedcolor_selector34.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                            public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                                optionExpand.this.getSelectedText().setInnerShadow(option_toggle50.getState(), (float) slider_ui230.getBarValue(), (float) slider_ui233.getBarValue(), (float) slider_ui234.getBarValue(), i2);
                                            }
                                        });
                                        linearLayout70.addView(unifiedcolor_selector34);
                                        linearLayout70.addView(option_label166);
                                        linearLayout70.addView(slider_ui230);
                                        linearLayout70.addView(option_label163);
                                        linearLayout70.addView(slider_ui233);
                                        linearLayout70.addView(option_label169);
                                        linearLayout70.addView(slider_ui234);
                                        this.controlsLayout.addView(option_toggle50);
                                        this.controlsLayout.addView(linearLayout70, new LinearLayout.LayoutParams(-2, -2));
                                        final boolean z35 = innerEnabled;
                                        final int i210 = i209;
                                        final int i211 = i208;
                                        final int i212 = i203;
                                        final int i213 = i205;
                                        this.cancelAction = new Runnable() {
                                            public void run() {
                                                optionExpand.this.getSelectedText().setInnerShadow(z35, (float) i213, (float) i210, (float) i211, i212);
                                            }
                                        };
                                        return;
                                    } else if (i6 == 11) {
                                        final boolean strokeEnabled2 = optionexpand.getSelectedText().getStrokeEnabled();
                                        int strokeColor2 = optionexpand.getSelectedText().getStrokeColor();
                                        int strokeRadius2 = optionexpand.getSelectedText().getStrokeRadius();
                                        int strokeFillType = optionexpand.getSelectedText().getStrokeFillType();
                                        GradientMaker.GradientFill strokeGradient = optionexpand.getSelectedText().getStrokeGradient();
                                        final LinearLayout linearLayout71 = new LinearLayout(optionexpand.v.getContext());
                                        if (strokeEnabled2) {
                                            i193 = 0;
                                        }
                                        linearLayout71.setVisibility(i193);
                                        linearLayout71.setOrientation(1);
                                        int i214 = strokeFillType;
                                        GradientMaker.GradientFill gradientFill10 = strokeGradient;
                                        int i215 = strokeColor2;
                                        final unifiedColor_selector unifiedcolor_selector35 = new unifiedColor_selector(optionexpand.v.getContext(), true, i214, i215, gradientFill10);
                                        final int i216 = i214;
                                        final int i217 = i215;
                                        final option_label option_label170 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_stroke_width), true, strokeRadius2, 3);
                                        final slider_ui slider_ui235 = new slider_ui(optionexpand.v.getContext(), 0, optionexpand.dpToPixels(25), strokeRadius2);
                                        final option_toggle option_toggle51 = new option_toggle(optionexpand.v.getContext(), strokeEnabled2, new CompoundButton.OnCheckedChangeListener() {
                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                linearLayout71.setVisibility(z ? 0 : 8);
                                                optionExpand.this.getSelectedText().setStroke(z, (float) slider_ui235.getBarValue(), unifiedcolor_selector35.getFillType(), unifiedcolor_selector35.getCurrColor(), unifiedcolor_selector35.getCurrGradient());
                                            }
                                        });
                                        slider_ui235.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                optionExpand.this.getSelectedText().setStroke(option_toggle51.getState(), (float) i, unifiedcolor_selector35.getFillType(), unifiedcolor_selector35.getCurrColor(), unifiedcolor_selector35.getCurrGradient());
                                                option_label170.setValue(i);
                                            }
                                        });
                                        unifiedcolor_selector35.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
                                            public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                                                optionExpand.this.getSelectedText().setStroke(option_toggle51.getState(), (float) slider_ui235.getBarValue(), i, i2, gradientFill);
                                            }
                                        });
                                        linearLayout71.addView(unifiedcolor_selector35);
                                        linearLayout71.addView(option_label170);
                                        linearLayout71.addView(slider_ui235);
                                        optionexpand.controlsLayout.addView(option_toggle51);
                                        optionexpand.controlsLayout.addView(linearLayout71, new LinearLayout.LayoutParams(-2, -2));
                                        final GradientMaker.GradientFill gradientFill11 = gradientFill10;
                                        final int i218 = strokeRadius2;
                                        optionexpand.cancelAction = new Runnable() {
                                            public void run() {
                                                optionExpand.this.getSelectedText().setStroke(strokeEnabled2, (float) i218, i216, i217, gradientFill11);
                                            }
                                        };
                                        return;
                                    } else if (i6 == 15) {
                                        final int textRotationX4 = optionexpand.getSelectedText().getTextRotationX();
                                        final int textRotationY4 = optionexpand.getSelectedText().getTextRotationY();
                                        final slider_ui slider_ui236 = new slider_ui(optionexpand.v.getContext(), -180, 180, textRotationX4);
                                        final option_label option_label171 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_x_axis), true, textRotationX4, 1);
                                        final slider_ui slider_ui237 = new slider_ui(optionexpand.v.getContext(), -180, 180, textRotationY4);
                                        final option_label option_label172 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_y_axis), true, textRotationY4, 1);
                                        slider_ui236.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                optionExpand.this.getSelectedText().rotate3d(slider_ui236.getBarValue(), slider_ui237.getBarValue());
                                                option_label171.setValue(i);
                                            }
                                        });
                                        slider_ui237.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                optionExpand.this.getSelectedText().rotate3d(slider_ui236.getBarValue(), slider_ui237.getBarValue());
                                                option_label172.setValue(i);
                                            }
                                        });
                                        optionexpand.cancelAction = new Runnable() {
                                            public void run() {
                                                optionExpand.this.getSelectedText().rotate3d(textRotationX4, textRotationY4);
                                            }
                                        };
                                        optionexpand.resetAbility.setVisibility(0);
                                        optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() {
                                            public void onClick(View view) {
                                                slider_ui236.setBarValue(0);
                                                slider_ui237.setBarValue(0);
                                            }
                                        });
                                        optionexpand.controlsLayout.addView(option_label171);
                                        optionexpand.controlsLayout.addView(slider_ui236);
                                        optionexpand.controlsLayout.addView(option_label172);
                                        optionexpand.controlsLayout.addView(slider_ui237);
                                        return;
                                    } else if (i6 == 17) {
                                        final boolean z36 = optionexpand.getSelectedText().reflectionEnabled;
                                        final int i219 = optionexpand.getSelectedText().reflection_dy;
                                        final LinearLayout linearLayout72 = new LinearLayout(optionexpand.v.getContext());
                                        if (z36) {
                                            i193 = 0;
                                        }
                                        linearLayout72.setVisibility(i193);
                                        linearLayout72.setOrientation(1);
                                        final option_label option_label173 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_vertical), true, i219, 3);
                                        final slider_ui slider_ui238 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(30), optionexpand.dpToPixels(30), i219);
                                        final option_toggle option_toggle52 = new option_toggle(optionexpand.v.getContext(), z36, new CompoundButton.OnCheckedChangeListener() {
                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                                                linearLayout72.setVisibility(z ? 0 : 8);
                                                optionExpand.this.getSelectedText().setReflection(z, slider_ui238.getBarValue());
                                            }
                                        });
                                        slider_ui238.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
                                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                            }

                                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                            }

                                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                                                optionExpand.this.getSelectedText().setReflection(option_toggle52.getState(), i);
                                                option_label173.setValue(i);
                                            }
                                        });
                                        linearLayout72.addView(option_label173);
                                        linearLayout72.addView(slider_ui238);
                                        optionexpand.controlsLayout.addView(option_toggle52);
                                        optionexpand.controlsLayout.addView(linearLayout72, new LinearLayout.LayoutParams(-2, -2));
                                        optionexpand.cancelAction = new Runnable() {
                                            public void run() {
                                                optionExpand.this.getSelectedText().setReflection(z36, i219);
                                            }
                                        };
                                        return;
                                    } else {
                                        return;
                                    }
                                }
                            }
                        }
                        i5 = 10;
                        if (optionexpand.getSelectedText() != null) {
                        }
                    }
                    i6 = i;
                    i5 = 10;
                    if (optionexpand.getSelectedText() != null) {
                    }
                }
            }
            i6 = i4;
            i5 = 10;
            if (optionexpand.getSelectedText() != null) {
            }
        }
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$0$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m148x1f5e111(option_label option_label, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        this.callback.bg_layout.setHue(i);
        option_label.setValue(i);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$1$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m149x7f9ac70(option_label option_label, slider_ui slider_ui, BoundedShape.ShapeLabel shapeLabel) {
        this.callback.shapesCreatorTool.setShape(shapeLabel, false, true);
        option_label.setVisibility(shapeLabel == BoundedShape.ShapeLabel.rect ? 0 : 8);
        slider_ui.setVisibility(option_label.getVisibility());
        slider_ui.setBarValue(0);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$2$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m158xdfd77cf(option_label option_label, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        this.callback.shapesCreatorTool.setBorderRadius(i);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$3$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m159x1401432e(option_label option_label, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        this.callback.shapesCreatorTool.setOpacity(i);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$4$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m160x1a050e8d(int i, int i2, GradientMaker.GradientFill gradientFill) {
        if (i == unifiedColor_selector.TYPE_COLOR) {
            this.callback.shapesCreatorTool.setFillColor(i2);
        } else if (i == unifiedColor_selector.TYPE_GRADIENT) {
            this.callback.shapesCreatorTool.setFillGradient(gradientFill);
        }
        this.callback.updateBackground();
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$5$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m161x2008d9ec(option_label option_label, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        this.callback.shapesCreatorTool.setStroke_width(i);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$6$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m162x260ca54b(option_label option_label, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        this.callback.shapesCreatorTool.setStroke_alpha(i);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$7$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m163x2c1070aa(int i, int i2, GradientMaker.GradientFill gradientFill) {
        if (i == unifiedColor_selector.TYPE_COLOR) {
            this.callback.shapesCreatorTool.setStroke_colorFill(i2);
        } else if (i == unifiedColor_selector.TYPE_GRADIENT) {
            this.callback.shapesCreatorTool.setStroke_gradientFill(gradientFill);
        }
        this.callback.updateBackground();
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$8$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m164x32143c09(option_label option_label, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        this.callback.shapesCreatorTool.setStroke_blur(i);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$9$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m165x38180768(int i) {
        this.callback.shapesCreatorTool.setStrokeCap(i == 2 ? Paint.Cap.SQUARE : i == 1 ? Paint.Cap.BUTT : Paint.Cap.ROUND);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$11$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m150x179ff7c9(option_label option_label, slider_ui slider_ui, slider_ui slider_ui2, slider_ui slider_ui3, slider_ui slider_ui4, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        getSelectedShape().setEffects(slider_ui.getBarValue(), slider_ui2.getBarValue(), slider_ui3.getBarValue(), slider_ui4.getBarValue());
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$12$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m151x1da3c328(option_label option_label, slider_ui slider_ui, slider_ui slider_ui2, slider_ui slider_ui3, slider_ui slider_ui4, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        getSelectedShape().setEffects(slider_ui.getBarValue(), slider_ui2.getBarValue(), slider_ui3.getBarValue(), slider_ui4.getBarValue());
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$13$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m152x23a78e87(option_label option_label, slider_ui slider_ui, slider_ui slider_ui2, slider_ui slider_ui3, slider_ui slider_ui4, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        getSelectedShape().setEffects(slider_ui.getBarValue(), slider_ui2.getBarValue(), slider_ui3.getBarValue(), slider_ui4.getBarValue());
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$14$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m153x29ab59e6(option_label option_label, slider_ui slider_ui, slider_ui slider_ui2, slider_ui slider_ui3, slider_ui slider_ui4, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        getSelectedShape().setEffects(slider_ui.getBarValue(), slider_ui2.getBarValue(), slider_ui3.getBarValue(), slider_ui4.getBarValue());
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$15$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m154x2faf2545(int i, int i2, int i3, int i4) {
        getSelectedShape().setEffects(i, i2, i3, i4);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$16$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m155x35b2f0a4(option_label option_label, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_label.setValue(i);
        getSelectedShape().setShapeOpacity(i);
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$18$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m156x41ba8762(slider_ui slider_ui) {
        slider_ui.setBarValue((int) getSelectedText().getTextSize());
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$addControlsForMessage$19$com-imaginstudio-imagetools-pixellab-controls-optionExpand  reason: not valid java name */
    public /* synthetic */ void m157x47be52c1(PointF pointF, PointF pointF2, PointF pointF3, PointF pointF4) {
        getSelectedText().setPerspectivePoints(pointF, pointF2, pointF3, pointF4);
    }

    public ScrollView getScroller() {
        return (ScrollView) this.v.findViewById(R.id.scrollView);
    }

    private void setLParamMargin(LinearLayout.LayoutParams layoutParams, int i) {
        setLParamMarginHor(layoutParams, i);
        setLParamMarginVer(layoutParams, i);
    }

    private void setLParamMarginHor(LinearLayout.LayoutParams layoutParams, int i) {
        layoutParams.leftMargin = i;
        layoutParams.rightMargin = i;
    }

    private void setLParamMarginVer(LinearLayout.LayoutParams layoutParams, int i) {
        layoutParams.topMargin = i;
        layoutParams.bottomMargin = i;
    }

    private int alphaPercentFromColor(int i) {
        return toPercent(Color.alpha(i), 255);
    }

    /* access modifiers changed from: private */
    public TextComponent getSelectedText() {
        MainActivity mainActivity = this.callback;
        if (mainActivity == null || mainActivity.textContain == null) {
            return null;
        }
        return this.callback.textContain.getCurrentText();
    }

    /* access modifiers changed from: private */
    public ShapeComponent getSelectedShape() {
        MainActivity mainActivity = this.callback;
        if (mainActivity == null || mainActivity.textContain == null) {
            return null;
        }
        return this.callback.textContain.getCurrentShape();
    }

    private ShapeComponent createDummyShape() {
        return new ShapeComponent(this.v.getContext(), ShapeComponent.SHAPE_TYPE_STICKER, new ImageSource(), 2.0f, 2.0f, "dummyS");
    }

    private TextComponent createDummyText() {
        return new TextComponent(this.v.getContext(), ViewCompat.MEASURED_STATE_MASK, "dummyT");
    }

    /* access modifiers changed from: private */
    public textContainer getTextContainer() {
        return this.callback.textContain;
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    /* access modifiers changed from: package-private */
    public int colorToPercent(int i) {
        return (i * 100) / 255;
    }

    /* access modifiers changed from: package-private */
    public int percentToColor(int i) {
        return (i * 255) / 100;
    }

    public void onDestroyView() {
        super.onDestroyView();
        this.cancelled = true;
        MainActivity mainActivity = (MainActivity) getActivity();
        if (mainActivity != null) {
            mainActivity.doneEditing();
        }
        this.v = null;
    }

    public void onAttach(Context context) {
        MainActivity mainActivity = null;
        Object obj = context instanceof Activity ? (Activity) context : null;
        if (obj != null) {
            if (MainActivity.class.isAssignableFrom(obj.getClass())) {
                mainActivity = (MainActivity) obj;
            }
            this.callback = mainActivity;
        }
        super.onAttach(context);
    }

    public void onDetach() {
        super.onDetach();
    }

    /* access modifiers changed from: package-private */
    public void setResetAbility(View.OnClickListener onClickListener) {
        this.resetAbility.setVisibility(0);
        this.resetAbility.setOnClickListener(onClickListener);
    }
}
