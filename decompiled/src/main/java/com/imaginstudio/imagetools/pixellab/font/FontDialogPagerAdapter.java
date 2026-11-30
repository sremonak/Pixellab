package com.imaginstudio.imagetools.pixellab.font;

import android.content.Context;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentPagerAdapter;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector;

public class FontDialogPagerAdapter extends FragmentPagerAdapter {
    private Context context;
    private final textSelector refToText;

    public int getCount() {
        return 3;
    }

    FontDialogPagerAdapter(FragmentManager fragmentManager, Context context2, textSelector textselector) {
        super(fragmentManager);
        this.context = context2;
        this.refToText = textselector;
    }

    public Fragment getItem(int i) {
        return fontFragment.newInstance(i, this.refToText);
    }

    public CharSequence getPageTitle(int i) {
        if (i == 0) {
            return this.context.getString(R.string.title_section1);
        }
        if (i == 1) {
            return this.context.getString(R.string.title_section3);
        }
        if (i != 2) {
            return "null";
        }
        return this.context.getString(R.string.recent);
    }
}
