package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.appDefault;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;

public class slider_ui extends LinearLayout {
    ImageButton minus;
    ImageButton plus;
    DiscreteSeekBar seekBar;
    /* access modifiers changed from: private */
    public int step = 1;

    public slider_ui(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    /* access modifiers changed from: package-private */
    public void toggleStepControls(boolean z) {
        int i = 0;
        this.plus.setVisibility(z ? 0 : 8);
        ImageButton imageButton = this.minus;
        if (!z) {
            i = 8;
        }
        imageButton.setVisibility(i);
    }

    public slider_ui(Context context, int i, int i2, int i3) {
        super(context);
        init();
        this.seekBar.setMax(i2);
        this.seekBar.setMin(i);
        this.seekBar.setProgress(i3);
    }

    public int getMax() {
        return this.seekBar.getMax();
    }

    public int getMin() {
        return this.seekBar.getMin();
    }

    private void init() {
        inflate(getContext(), R.layout.slider_ui, this);
        this.plus = (ImageButton) findViewById(R.id.value_plus);
        this.minus = (ImageButton) findViewById(R.id.value_minus);
        this.seekBar = (DiscreteSeekBar) findViewById(R.id.seekbar_value);
        this.plus.setColorFilter(appDefault.blueHighlightColor);
        this.minus.setColorFilter(appDefault.blueHighlightColor);
        this.plus.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                slider_ui.this.seekBar.setProgressAsIfTheUserHadDoneSo(slider_ui.this.seekBar.getProgress() + slider_ui.this.step);
            }
        });
        this.minus.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                slider_ui.this.seekBar.setProgressAsIfTheUserHadDoneSo(slider_ui.this.seekBar.getProgress() - slider_ui.this.step);
            }
        });
        toggleBubble(false);
    }

    public void toggleBubble(Boolean bool) {
        this.seekBar.setBubbleEnabled(bool.booleanValue());
    }

    public void setBarValue(int i) {
        this.seekBar.setProgress(i);
    }

    public void setValueFromUser(int i) {
        this.seekBar.setProgressAsIfTheUserHadDoneSo(i);
    }

    public void setBarMax(int i) {
        this.seekBar.setMax(i);
    }

    public void setBarMin(int i) {
        this.seekBar.setMax(i);
    }

    public void setNotifyValueChange(DiscreteSeekBar.OnProgressChangeListener onProgressChangeListener) {
        this.seekBar.setOnProgressChangeListener(onProgressChangeListener);
    }

    public void setNotifyButtonAsStopTrack(boolean z) {
        this.seekBar.setNotifyButtonAsStopTrack(z);
    }

    public void setStep(int i) {
        this.step = i;
    }

    public int getBarValue() {
        return this.seekBar.getProgress();
    }
}
