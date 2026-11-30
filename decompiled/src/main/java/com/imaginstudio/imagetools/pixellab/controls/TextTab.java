package com.imaginstudio.imagetools.pixellab.controls;

import android.graphics.Rect;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_ui;
import com.imaginstudio.imagetools.pixellab.undo.History;

public class TextTab extends Fragment {
    View v;

    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    public Rect getTextStylesButtonRegion() {
        View findViewById = this.v.findViewById(R.id.ui_text_styles);
        if (findViewById == null) {
            return null;
        }
        int[] iArr = {0, 0};
        findViewById.getLocationInWindow(iArr);
        Rect rect = new Rect(0, 0, findViewById.getWidth(), findViewById.getHeight());
        rect.offset(iArr[0], iArr[1]);
        return rect;
    }

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        boolean z = false;
        View inflate = layoutInflater.inflate(R.layout.fragment_text_tab, viewGroup, false);
        this.v = inflate;
        addClickListenersTo((ViewGroup) inflate.findViewById(R.id.text_unselected));
        addClickListenersTo((ViewGroup) this.v.findViewById(R.id.text_selected));
        if (((MainActivity) getActivity()).textContain.curr_id != -1) {
            z = true;
        }
        togglePanels(z);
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
                        ((MainActivity) TextTab.this.getActivity()).doActionFor(option_ui.actionDo, History.ComponentType.text);
                    }
                });
            }
        }
    }

    public void togglePanels(boolean z) {
        View view = this.v;
        if (view != null) {
            ViewGroup viewGroup = (ViewGroup) view.findViewById(R.id.text_unselected);
            ViewGroup viewGroup2 = (ViewGroup) this.v.findViewById(R.id.text_selected);
            int i = 0;
            viewGroup.setVisibility(!z ? 0 : 8);
            if (!z) {
                i = 8;
            }
            viewGroup2.setVisibility(i);
        }
    }
}
