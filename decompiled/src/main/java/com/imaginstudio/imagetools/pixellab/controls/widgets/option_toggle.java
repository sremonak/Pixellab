package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.SwitchCompat;
import com.imaginstudio.imagetools.pixellab.R;

public class option_toggle extends LinearLayout {
    SwitchCompat handle = ((SwitchCompat) findViewById(R.id.toggle_handle));
    TextView toggleLabel = ((TextView) findViewById(R.id.toggle_action_label));

    public option_toggle(Context context, boolean z, CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        super(context);
        inflate(getContext(), R.layout.option_toggle, this);
        this.handle.setChecked(z);
        if (onCheckedChangeListener != null) {
            this.handle.setOnCheckedChangeListener(onCheckedChangeListener);
        }
    }

    public void setOnCheckedChange(CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        this.handle.setOnCheckedChangeListener(onCheckedChangeListener);
    }

    public void toggle(boolean z) {
        this.handle.setChecked(z);
    }

    public boolean getState() {
        return this.handle.isChecked();
    }

    public void setToggleLabel(String str) {
        this.toggleLabel.setText(str);
    }
}
