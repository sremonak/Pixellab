package com.imaginstudio.imagetools.pixellab.controls;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.LinearLayout;
import com.imaginstudio.imagetools.pixellab.R;

public class TopBar extends LinearLayout {
    /* access modifiers changed from: package-private */
    public void init() {
        inflate(getContext(), R.layout.top_bar, this);
    }

    public TopBar(Context context) {
        super(context);
        init();
    }

    public TopBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }
}
