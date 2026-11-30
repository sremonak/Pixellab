package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Paint;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import androidx.core.content.ContextCompat;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.FillInfo;
import com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier;
import com.imaginstudio.imagetools.pixellab.appDefault;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;
import com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector;
import com.imaginstudio.imagetools.pixellab.controls.functions.uniformScale;
import com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector;
import java.util.ArrayList;

public class BezierTools extends LinearLayout implements View.OnClickListener {
    SegmentedSelector bezierMode;
    SegmentedSelector capSelector;
    View closePathButton;
    colorButton currBezier;
    View divideButton;
    View fillOptions;
    unifiedColor_selector fill_color_selector;
    slider_ui fill_opacity;
    OnBezierToolsAction listener = null;
    boolean maskMode;
    ViewGroup navigationOptions;
    int oldScroll = 0;
    View openPathButton;
    ViewGroup primaryOptions;
    View removePButton;
    View rotButton;
    slider_ui rotSlider;
    LinearLayout rotateOptions;
    View scaleButton;
    LinearLayout scaleOptions;
    slider_ui scaleSlider;
    ViewGroup secondaryOptions;
    View strokeOptions;
    unifiedColor_selector stroke_color_selector;
    slider_ui stroke_opacity;
    slider_ui stroke_width;

    public interface OnBezierToolsAction {
        void addNew();

        void closeSelected();

        void commitTransform(boolean z);

        void copySelected();

        void divideNext();

        void openSelected();

        void removeSelectedBezier();

        void removeSelectedPoint();

        void rotateBezier(int i);

        void scaleBezier(int i);

        void selectNextBezier();

        void selectPrevBezier();

        void setCurrMode(BezierPanel.BezierMode bezierMode);

        void setFill(int i, int i2, GradientMaker.GradientFill gradientFill);

        void setFillOpacity(int i);

        void setStroke(int i, int i2, GradientMaker.GradientFill gradientFill);

        void setStrokeCap(Paint.Cap cap);

        void setStrokeOpacity(int i);

        void setStrokeWidth(int i);
    }

    public void updateFor(int i, ArrayList<customBezier> arrayList) {
        if (i >= 0) {
            int i2 = 1;
            if (i <= arrayList.size() - 1) {
                customBezier custombezier = arrayList.get(i);
                this.currBezier.setNumberToView(i + 1);
                int i3 = 8;
                this.openPathButton.setVisibility((custombezier.actions.count() <= 1 || !custombezier.closedContour || this.maskMode) ? 8 : 0);
                this.closePathButton.setVisibility((custombezier.actions.count() <= 1 || custombezier.closedContour || this.maskMode) ? 8 : 0);
                View view = this.fillOptions;
                if (custombezier.closedContour) {
                    i3 = 0;
                }
                view.setVisibility(i3);
                FillInfo fillOptions2 = custombezier.getFillOptions();
                if (this.fillOptions.getVisibility() == 0) {
                    unifiedColor_selector unifiedcolor_selector = this.fill_color_selector;
                    if (unifiedcolor_selector != null) {
                        unifiedcolor_selector.setParamsQuietly(fillOptions2.getFill_type(), fillOptions2.getFill_color(), fillOptions2.getFill_gradient());
                    }
                    slider_ui slider_ui = this.fill_opacity;
                    if (slider_ui != null) {
                        slider_ui.setBarValue((int) ((((float) custombezier.fillAlpha) / 255.0f) * 100.0f));
                    }
                }
                if (this.strokeOptions.getVisibility() == 0) {
                    unifiedColor_selector unifiedcolor_selector2 = this.stroke_color_selector;
                    if (unifiedcolor_selector2 != null) {
                        unifiedcolor_selector2.setParamsQuietly(fillOptions2.getStroke_type(), fillOptions2.getStroke_color(), fillOptions2.getStroke_gradient());
                    }
                    slider_ui slider_ui2 = this.stroke_opacity;
                    if (slider_ui2 != null) {
                        slider_ui2.setBarValue((int) ((((float) custombezier.strokeAlpha) / 255.0f) * 100.0f));
                    }
                    slider_ui slider_ui3 = this.stroke_width;
                    if (slider_ui3 != null) {
                        slider_ui3.setBarValue(custombezier.getFillOptions().getStroke_width());
                    }
                    if (this.capSelector != null) {
                        Paint.Cap stroke_cap = custombezier.getFillOptions().getStroke_cap();
                        SegmentedSelector segmentedSelector = this.capSelector;
                        if (stroke_cap == Paint.Cap.SQUARE) {
                            i2 = 2;
                        } else if (stroke_cap != Paint.Cap.BUTT) {
                            i2 = 0;
                        }
                        segmentedSelector.setSelected(i2);
                    }
                }
                slider_ui slider_ui4 = this.scaleSlider;
                if (slider_ui4 != null) {
                    slider_ui4.setBarValue(uniformScale.scaleBezierInverse(custombezier.getCurrScale()));
                }
                slider_ui slider_ui5 = this.rotSlider;
                if (slider_ui5 != null) {
                    slider_ui5.setBarValue(custombezier.getCurrRot());
                }
            }
        }
    }

    public void updateActionsVisibility(int i, boolean z, boolean z2, boolean z3) {
        int i2 = 0;
        this.divideButton.setVisibility((z3 || (z && !z2)) ? 8 : 0);
        this.rotButton.setVisibility(i > 1 ? 0 : 8);
        this.scaleButton.setVisibility(i > 1 ? 0 : 8);
        this.closePathButton.setVisibility((i <= 1 || z2 || this.maskMode) ? 8 : 0);
        View view = this.openPathButton;
        if (i <= 1 || !z2 || this.maskMode) {
            i2 = 8;
        }
        view.setVisibility(i2);
    }

    public void setMode(BezierPanel.BezierMode bezierMode2) {
        this.bezierMode.setSelected(bezierMode2 == BezierPanel.BezierMode.addP ? 0 : bezierMode2 == BezierPanel.BezierMode.dragP ? 1 : 2);
        OnBezierToolsAction onBezierToolsAction = this.listener;
        if (onBezierToolsAction != null) {
            onBezierToolsAction.setCurrMode(bezierMode2);
        }
    }

    public BezierTools(Context context, final OnBezierToolsAction onBezierToolsAction, boolean z) {
        super(context);
        this.maskMode = z;
        inflate(context, R.layout.bezier_tools, this);
        this.listener = onBezierToolsAction;
        colorButton colorbutton = new colorButton(context, 1, ContextCompat.getColor(context, R.color.blue_normal), (GradientMaker.GradientFill) null, false);
        this.currBezier = colorbutton;
        colorbutton.disableStroke();
        this.currBezier.toggleNumberView(true);
        ((ViewGroup) findViewById(R.id.bezier_cHolder)).addView(this.currBezier);
        ((ViewGroup) findViewById(R.id.mode_labelH)).addView(new option_label(context, getContext().getString(R.string.bezier_mode), false, 0, 3));
        ((ViewGroup) findViewById(R.id.actions_labelH)).addView(new option_label(context, getContext().getString(R.string.actions_option), false, 0, 3));
        SegmentedSelector segmentedSelector = (SegmentedSelector) findViewById(R.id.bezierModes);
        this.bezierMode = segmentedSelector;
        if (z) {
            segmentedSelector.addItems(R.drawable.drag, R.drawable.move24);
        } else {
            segmentedSelector.addItems(R.drawable.add_node, R.drawable.drag, R.drawable.move24);
        }
        this.bezierMode.setListener(new SegmentedSelector.OnSegmentedSelect() {
            public void selected(int i) {
                if (onBezierToolsAction == null) {
                    return;
                }
                if (!BezierTools.this.maskMode) {
                    onBezierToolsAction.setCurrMode(i == 2 ? BezierPanel.BezierMode.moveB : i == 0 ? BezierPanel.BezierMode.addP : BezierPanel.BezierMode.dragP);
                } else {
                    onBezierToolsAction.setCurrMode(i == 1 ? BezierPanel.BezierMode.moveB : BezierPanel.BezierMode.dragP);
                }
            }
        });
        if (!z) {
            addFillOptions((LinearLayout) findViewById(R.id.bezier_fillH));
            addStrokeOptions((LinearLayout) findViewById(R.id.bezier_strokeH));
        }
        this.openPathButton = findViewById(R.id.bezier_unclose);
        View findViewById = findViewById(R.id.bezier_close);
        this.closePathButton = findViewById;
        if (z) {
            findViewById.setVisibility(8);
        }
        this.fillOptions = findViewById(R.id.bezier_fillH);
        this.strokeOptions = findViewById(R.id.bezier_strokeH);
        this.navigationOptions = (ViewGroup) findViewById(R.id.bezier_navigationH);
        this.removePButton = findViewById(R.id.bezier_n_delete);
        this.divideButton = findViewById(R.id.bezier_divide);
        this.scaleButton = findViewById(R.id.bezier_scale);
        View findViewById2 = findViewById(R.id.bezier_rotate);
        this.rotButton = findViewById2;
        addButtonsListeners(this.navigationOptions, this.removePButton, this.divideButton, this.closePathButton, this.openPathButton, this.scaleButton, findViewById2);
        ImageButton imageButton = (ImageButton) findViewById(R.id.bezierActionOK);
        ImageButton imageButton2 = (ImageButton) findViewById(R.id.bezierActionCancel);
        imageButton.setColorFilter(appDefault.blueHighlightColor);
        imageButton2.setColorFilter(appDefault.blueHighlightColor);
        imageButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                BezierTools.this.primaryOptions.setVisibility(0);
                BezierTools.this.secondaryOptions.setVisibility(8);
                BezierTools.this.restoreScroll();
                OnBezierToolsAction onBezierToolsAction = onBezierToolsAction;
                if (onBezierToolsAction != null) {
                    onBezierToolsAction.commitTransform(true);
                }
            }
        });
        imageButton2.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                BezierTools.this.primaryOptions.setVisibility(0);
                BezierTools.this.secondaryOptions.setVisibility(8);
                BezierTools.this.restoreScroll();
                OnBezierToolsAction onBezierToolsAction = onBezierToolsAction;
                if (onBezierToolsAction != null) {
                    onBezierToolsAction.commitTransform(false);
                }
            }
        });
        this.primaryOptions = (ViewGroup) findViewById(R.id.bezierMainControls);
        this.secondaryOptions = (ViewGroup) findViewById(R.id.bezierSecondControls);
        this.rotateOptions = (LinearLayout) findViewById(R.id.bezierRotateControls);
        this.scaleOptions = (LinearLayout) findViewById(R.id.bezierScaleControls);
    }

    private void addButtonsListeners(ViewGroup viewGroup, View... viewArr) {
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            if (viewGroup.getChildAt(i) instanceof ImageButton) {
                viewGroup.getChildAt(i).setOnClickListener(this);
            }
        }
        for (View onClickListener : viewArr) {
            onClickListener.setOnClickListener(this);
        }
    }

    public void onClick(View view) {
        if (this.listener != null) {
            switch (view.getId()) {
                case R.id.bezier_add:
                    this.listener.addNew();
                    return;
                case R.id.bezier_close:
                    this.listener.closeSelected();
                    return;
                case R.id.bezier_divide:
                    this.listener.divideNext();
                    return;
                case R.id.bezier_duplicate:
                    this.listener.copySelected();
                    return;
                case R.id.bezier_n_delete:
                    this.listener.removeSelectedPoint();
                    return;
                case R.id.bezier_next:
                    this.listener.selectNextBezier();
                    return;
                case R.id.bezier_prev:
                    this.listener.selectPrevBezier();
                    return;
                case R.id.bezier_remove:
                    this.listener.removeSelectedBezier();
                    return;
                case R.id.bezier_rotate:
                    saveScroll();
                    this.scaleOptions.setVisibility(8);
                    this.rotateOptions.setVisibility(0);
                    this.primaryOptions.setVisibility(8);
                    this.secondaryOptions.setVisibility(0);
                    addRotOptions(this.rotateOptions);
                    return;
                case R.id.bezier_scale:
                    saveScroll();
                    this.scaleOptions.setVisibility(0);
                    this.rotateOptions.setVisibility(8);
                    this.primaryOptions.setVisibility(8);
                    this.secondaryOptions.setVisibility(0);
                    addScaleOptions(this.scaleOptions);
                    return;
                case R.id.bezier_unclose:
                    this.listener.openSelected();
                    return;
                default:
                    return;
            }
        }
    }

    /* JADX WARNING: Can't wrap try/catch for region: R(3:3|4|6) */
    /* JADX WARNING: Code restructure failed: missing block: B:4:?, code lost:
        r1.oldScroll = ((android.widget.ScrollView) getParent().getParent().getParent().getParent()).getScrollY();
     */
    /* JADX WARNING: Code restructure failed: missing block: B:6:?, code lost:
        return;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:7:?, code lost:
        return;
     */
    /* JADX WARNING: Failed to process nested try/catch */
    /* JADX WARNING: Missing exception handler attribute for start block: B:3:0x0015 */
    private void saveScroll() {
        this.oldScroll = ((ScrollView) getParent().getParent().getParent()).getScrollY();
    }

    /* access modifiers changed from: private */
    /* JADX WARNING: Can't wrap try/catch for region: R(5:0|1|2|3|(1:7)(2:8|9)) */
    /* JADX WARNING: Code restructure failed: missing block: B:4:0x0022, code lost:
        r0 = null;
     */
    /* JADX WARNING: Failed to process nested try/catch */
    /* JADX WARNING: Missing exception handler attribute for start block: B:2:0x000f */
    public void restoreScroll() {
        final ScrollView scrollView = (ScrollView) getParent().getParent().getParent();
        scrollView = (ScrollView) getParent().getParent().getParent().getParent();
        if (scrollView != null) {
            scrollView.post(new Runnable() {
                public void run() {
                    scrollView.smoothScrollTo(0, BezierTools.this.oldScroll);
                }
            });
        }
    }

    private void addFillOptions(LinearLayout linearLayout) {
        linearLayout.setVisibility(0);
        final option_label option_label = new option_label(getContext(), getContext().getString(R.string.controls_opacity), true, 0, 2);
        this.fill_opacity = new slider_ui(getContext(), 0, 100, 100);
        unifiedColor_selector unifiedcolor_selector = new unifiedColor_selector(getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
        this.fill_color_selector = unifiedcolor_selector;
        unifiedcolor_selector.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
            public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                if (i == unifiedColor_selector.TYPE_COLOR) {
                    BezierTools.this.fill_opacity.setBarValue((int) ((((float) Color.alpha(i2)) / 255.0f) * 100.0f));
                } else {
                    BezierTools.this.fill_opacity.setBarValue(100);
                }
                if (BezierTools.this.listener != null) {
                    BezierTools.this.listener.setFill(i, i2, gradientFill);
                }
            }
        });
        this.fill_opacity.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_label.setValue(i);
                if (z) {
                    BezierTools.this.listener.setFillOpacity((int) ((((float) i) / 100.0f) * 255.0f));
                }
            }
        });
        linearLayout.addView(option_label);
        linearLayout.addView(this.fill_opacity);
        linearLayout.addView(new option_label(getContext(), getContext().getString(R.string.fill_color), false, 0, 3));
        linearLayout.addView(this.fill_color_selector);
    }

    private void addScaleOptions(LinearLayout linearLayout) {
        slider_ui slider_ui = this.scaleSlider;
        if (slider_ui != null) {
            slider_ui.setBarValue(45);
            return;
        }
        linearLayout.removeAllViews();
        final option_label option_label = new option_label(getContext(), getContext().getString(R.string.action_resize), true, 100, 2);
        slider_ui slider_ui2 = new slider_ui(getContext(), 0, 95, 45);
        this.scaleSlider = slider_ui2;
        slider_ui2.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                int scaleBezier = uniformScale.scaleBezier(i);
                option_label.setValue(scaleBezier);
                if (BezierTools.this.listener != null && z) {
                    BezierTools.this.listener.scaleBezier(scaleBezier);
                }
            }
        });
        linearLayout.addView(option_label);
        linearLayout.addView(this.scaleSlider);
    }

    private void addRotOptions(LinearLayout linearLayout) {
        slider_ui slider_ui = this.rotSlider;
        if (slider_ui != null) {
            slider_ui.setBarValue(0);
            return;
        }
        linearLayout.removeAllViews();
        final option_label option_label = new option_label(getContext(), getContext().getString(R.string.controls_rotate), true, 0, 1);
        slider_ui slider_ui2 = new slider_ui(getContext(), -180, 180, 0);
        this.rotSlider = slider_ui2;
        slider_ui2.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_label.setValue(i);
                if (BezierTools.this.listener != null && z) {
                    BezierTools.this.listener.rotateBezier(i);
                }
            }
        });
        linearLayout.addView(option_label);
        linearLayout.addView(this.rotSlider);
    }

    private void addStrokeOptions(LinearLayout linearLayout) {
        linearLayout.setVisibility(0);
        final option_label option_label = new option_label(getContext(), getContext().getString(R.string.option_label_stroke_width), true, customBezier.defaultStrokeWidth, 3);
        this.stroke_width = new slider_ui(getContext(), 0, commonFuncs.dpToPxInt(20), customBezier.defaultStrokeWidth);
        final option_label option_label2 = new option_label(getContext(), getContext().getString(R.string.controls_opacity), true, 100, 2);
        this.stroke_opacity = new slider_ui(getContext(), 0, 100, 100);
        this.stroke_color_selector = new unifiedColor_selector(getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
        this.stroke_width.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_label.setValue(i);
                if (z && BezierTools.this.listener != null) {
                    BezierTools.this.listener.setStrokeWidth(i);
                }
            }
        });
        this.stroke_color_selector.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() {
            public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                if (i == unifiedColor_selector.TYPE_COLOR) {
                    BezierTools.this.stroke_opacity.setBarValue((int) ((((float) Color.alpha(i2)) / 255.0f) * 100.0f));
                } else {
                    BezierTools.this.stroke_opacity.setBarValue(100);
                }
                if (BezierTools.this.listener != null) {
                    BezierTools.this.listener.setStroke(i, i2, gradientFill);
                }
            }
        });
        this.stroke_opacity.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_label2.setValue(i);
                if (z && BezierTools.this.listener != null) {
                    BezierTools.this.listener.setStrokeOpacity((int) ((((float) i) / 100.0f) * 255.0f));
                }
            }
        });
        SegmentedSelector segmentedSelector = new SegmentedSelector(getContext());
        this.capSelector = segmentedSelector;
        segmentedSelector.addItems(R.drawable.round_cap24, R.drawable.butt_cap24, R.drawable.square_cap24);
        this.capSelector.setListener(new SegmentedSelector.OnSegmentedSelect() {
            public void selected(int i) {
                if (BezierTools.this.listener != null) {
                    BezierTools.this.listener.setStrokeCap(i == 2 ? Paint.Cap.SQUARE : i == 1 ? Paint.Cap.BUTT : Paint.Cap.ROUND);
                }
            }
        });
        linearLayout.addView(option_label);
        linearLayout.addView(this.stroke_width);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.gravity = 17;
        layoutParams.bottomMargin = commonFuncs.dpToPxInt(10);
        linearLayout.addView(this.capSelector, layoutParams);
        linearLayout.addView(option_label2);
        linearLayout.addView(this.stroke_opacity);
        linearLayout.addView(new option_label(getContext(), getContext().getString(R.string.stroke_fill_color), false, 0, 3));
        linearLayout.addView(this.stroke_color_selector);
    }
}
