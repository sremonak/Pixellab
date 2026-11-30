package com.imaginstudio.imagetools.pixellab.controls;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_ui;
import com.imaginstudio.imagetools.pixellab.undo.History;

public class EffectsTab extends Fragment {
    View v;

    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.fragment_effects_tab, viewGroup, false);
        this.v = inflate;
        addClickListenersTo((ViewGroup) inflate.findViewById(R.id.effects_controls));
        return this.v;
    }

    /* access modifiers changed from: package-private */
    public void addClickListenersTo(ViewGroup viewGroup) {
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof option_ui) {
                final option_ui option_ui = (option_ui) childAt;
                option_ui.setActionEvent(new View.OnClickListener() {
                    public void onClick(View view) {
                        ((MainActivity) EffectsTab.this.getActivity()).doActionFor(option_ui.actionDo, History.ComponentType.bg);
                    }
                });
            }
        }
    }
}
