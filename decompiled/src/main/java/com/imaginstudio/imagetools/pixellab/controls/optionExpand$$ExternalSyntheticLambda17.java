package com.imaginstudio.imagetools.pixellab.controls;

import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_label;

/* compiled from: D8$$SyntheticClass */
public final /* synthetic */ class optionExpand$$ExternalSyntheticLambda17 implements DiscreteSeekBar.OnProgressChangeListener {
    public final /* synthetic */ optionExpand f$0;
    public final /* synthetic */ option_label f$1;

    public /* synthetic */ optionExpand$$ExternalSyntheticLambda17(optionExpand optionexpand, option_label option_label) {
        this.f$0 = optionexpand;
        this.f$1 = option_label;
    }

    public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        this.f$0.m155x35b2f0a4(this.f$1, discreteSeekBar, i, z);
    }

    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
    }

    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
    }
}
