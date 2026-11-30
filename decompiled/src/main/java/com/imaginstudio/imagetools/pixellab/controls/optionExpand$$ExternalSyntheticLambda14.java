package com.imaginstudio.imagetools.pixellab.controls;

import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_label;
import com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui;

/* compiled from: D8$$SyntheticClass */
public final /* synthetic */ class optionExpand$$ExternalSyntheticLambda14 implements DiscreteSeekBar.OnProgressChangeListener {
    public final /* synthetic */ optionExpand f$0;
    public final /* synthetic */ option_label f$1;
    public final /* synthetic */ slider_ui f$2;
    public final /* synthetic */ slider_ui f$3;
    public final /* synthetic */ slider_ui f$4;
    public final /* synthetic */ slider_ui f$5;

    public /* synthetic */ optionExpand$$ExternalSyntheticLambda14(optionExpand optionexpand, option_label option_label, slider_ui slider_ui, slider_ui slider_ui2, slider_ui slider_ui3, slider_ui slider_ui4) {
        this.f$0 = optionexpand;
        this.f$1 = option_label;
        this.f$2 = slider_ui;
        this.f$3 = slider_ui2;
        this.f$4 = slider_ui3;
        this.f$5 = slider_ui4;
    }

    public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        this.f$0.m152x23a78e87(this.f$1, this.f$2, this.f$3, this.f$4, this.f$5, discreteSeekBar, i, z);
    }

    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
    }

    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
    }
}
