package com.imaginstudio.imagetools.pixellab.font;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ScrollView;
import androidx.fragment.app.DialogFragment;
import androidx.viewpager.widget.ViewPager;
import com.imaginstudio.imagetools.pixellab.GoogleTabStrip.SlidingTabLayout;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector;

public class fontDialogFragment extends DialogFragment {
    fontDialogInterface fo = null;
    private spansIntervals previewFonts;
    private String previewText;
    private SlidingTabLayout titleStrip;
    private View view;
    private ViewPager viewPager;

    public interface fontDialogInterface {
        void onOkButton(spansIntervals spansintervals);
    }

    public void onSaveInstanceState(Bundle bundle) {
    }

    public void setInitParams(String str, spansIntervals spansintervals) {
        this.previewText = str;
        this.previewFonts = spansintervals;
    }

    public void onStart() {
        super.onStart();
        try {
            getDialog().getWindow().setLayout(-1, -1);
            getDialog().getWindow().setFlags(1024, 1024);
        } catch (Exception unused) {
        }
    }

    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    public void setInterface(fontDialogInterface fontdialoginterface) {
        this.fo = fontdialoginterface;
    }

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.view = layoutInflater.inflate(R.layout.font_dialog, viewGroup);
        getDialog().requestWindowFeature(1);
        getDialog().getWindow().setFlags(1024, 1024);
        ((textSelector) this.view.findViewById(R.id.textFont)).setParentTouchInterceptor((ScrollView) this.view.findViewById(R.id.textFontScroll));
        ((Button) this.view.findViewById(R.id.font_dialog_ok)).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                if (fontDialogFragment.this.fo != null) {
                    fontDialogFragment.this.fo.onOkButton(fontDialogFragment.this.getResultingFonts());
                }
                fontDialogFragment.this.dismiss();
            }
        });
        ((Button) this.view.findViewById(R.id.font_dialog_cancel)).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                fontDialogFragment.this.dismiss();
            }
        });
        return this.view;
    }

    /* access modifiers changed from: private */
    public spansIntervals getResultingFonts() {
        return ((textSelector) this.view.findViewById(R.id.textFont)).getFontsIds();
    }

    public void onDestroyView() {
        super.onDestroyView();
    }

    public void onViewCreated(View view2, Bundle bundle) {
        super.onViewCreated(view2, bundle);
    }

    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        if (this.previewFonts == null || this.previewText == null) {
            dismiss();
        }
        this.viewPager = (ViewPager) this.view.findViewById(R.id.fonts_pager);
        this.titleStrip = (SlidingTabLayout) this.view.findViewById(R.id.fonts_titleStrip);
        ((textSelector) this.view.findViewById(R.id.textFont)).setFonts(this.previewFonts);
        ((textSelector) this.view.findViewById(R.id.textFont)).updateText(this.previewText);
        this.viewPager.setAdapter(new FontDialogPagerAdapter(getChildFragmentManager(), getActivity().getApplicationContext(), (textSelector) this.view.findViewById(R.id.textFont)));
        this.titleStrip.setDistributeEvenly(true);
        this.titleStrip.setViewPager(this.viewPager);
    }
}
