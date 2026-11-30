package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.util.TypedValue;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import com.imaginstudio.imagetools.pixellab.R;

public class presets_holder extends LinearLayout {
    LinearLayout.LayoutParams layoutParams;
    ProgressBar progress = ((ProgressBar) findViewById(R.id.loading_progress));
    LinearLayout space = ((LinearLayout) findViewById(R.id.addingSpace));

    public presets_holder(Context context) {
        super(context);
        inflate(getContext(), R.layout.presets_panel, this);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        this.layoutParams = layoutParams2;
        layoutParams2.rightMargin = dpToPixels(5);
        this.layoutParams.leftMargin = dpToPixels(5);
        this.layoutParams.topMargin = dpToPixels(2);
        this.layoutParams.gravity = 17;
        this.layoutParams.bottomMargin = dpToPixels(2);
    }

    public void addPreset(View view) {
        this.space.addView(view, this.layoutParams);
    }

    public void hideProgress() {
        this.progress.setVisibility(8);
    }

    public void removeAll() {
        this.space.removeAllViews();
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    public void startLoading() {
        this.progress.setVisibility(0);
    }
}
