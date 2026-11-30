package com.imaginstudio.imagetools.pixellab.controls;

import com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_label;
import com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui;

/* compiled from: D8$$SyntheticClass */
public final /* synthetic */ class optionExpand$$ExternalSyntheticLambda2 implements ShapeChoiceId.shapeChangeEvent {
    public final /* synthetic */ optionExpand f$0;
    public final /* synthetic */ option_label f$1;
    public final /* synthetic */ slider_ui f$2;

    public /* synthetic */ optionExpand$$ExternalSyntheticLambda2(optionExpand optionexpand, option_label option_label, slider_ui slider_ui) {
        this.f$0 = optionexpand;
        this.f$1 = option_label;
        this.f$2 = slider_ui;
    }

    public final void onShapeChanged(BoundedShape.ShapeLabel shapeLabel) {
        this.f$0.m149x7f9ac70(this.f$1, this.f$2, shapeLabel);
    }
}
