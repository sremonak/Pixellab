package com.imaginstudio.imagetools.pixellab.controls;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_ui;
import com.imaginstudio.imagetools.pixellab.undo.History;

public class ShapesTab extends Fragment {
    View v;

    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.fragment_shapes_tab, viewGroup, false);
        this.v = inflate;
        addClickListenersTo((ViewGroup) inflate.findViewById(R.id.shape_unselected));
        addClickListenersTo((ViewGroup) this.v.findViewById(R.id.shape_selected));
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
                        ((MainActivity) ShapesTab.this.getActivity()).doActionFor(option_ui.actionDo, History.ComponentType.shape);
                    }
                });
            }
        }
    }

    public void togglePanels(boolean z, int i) {
        View view = this.v;
        if (view != null) {
            View findViewById = view.findViewById(R.id.shape_unselected);
            View findViewById2 = this.v.findViewById(R.id.shape_selected);
            int i2 = 8;
            this.v.findViewById(R.id.ui_shape_reselect).setVisibility((i == ShapeComponent.SHAPE_TYPE_GALLERY || i == ShapeComponent.SHAPE_TYPE_STICKER) ? 0 : 8);
            this.v.findViewById(R.id.ui_shape_edit_bezier).setVisibility(i == ShapeComponent.SHAPE_TYPE_BEZIER ? 0 : 8);
            this.v.findViewById(R.id.ui_shape_edit_shape).setVisibility(i == ShapeComponent.SHAPE_TYPE_SHAPE ? 0 : 8);
            this.v.findViewById(R.id.ui_shape_edit_arrow).setVisibility(i == ShapeComponent.SHAPE_TYPE_ARROW ? 0 : 8);
            findViewById.setVisibility(!z ? 0 : 8);
            if (z) {
                i2 = 0;
            }
            findViewById2.setVisibility(i2);
        }
    }
}
