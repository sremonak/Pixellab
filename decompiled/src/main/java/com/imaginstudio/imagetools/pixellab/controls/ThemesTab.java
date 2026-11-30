package com.imaginstudio.imagetools.pixellab.controls;

import android.app.Activity;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Bundle;
import android.os.Environment;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.fragment.app.Fragment;
import com.arasthel.asyncjob.AsyncJob;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class ThemesTab extends Fragment {
    /* access modifiers changed from: private */
    public MainActivity callback;
    boolean cancelled = false;
    private LinearLayout.LayoutParams layoutParams;
    View v;

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.cancelled = false;
        View inflate = layoutInflater.inflate(R.layout.fragment_themes_tab, viewGroup, false);
        this.v = inflate;
        final option_ui option_ui = (option_ui) inflate.findViewById(R.id.browse_projects);
        option_ui.setActionEvent(new View.OnClickListener() {
            public void onClick(View view) {
                ((MainActivity) ThemesTab.this.getActivity()).doActionFor(option_ui.actionDo);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        this.layoutParams = layoutParams2;
        layoutParams2.rightMargin = dpToPixels(5);
        this.layoutParams.leftMargin = dpToPixels(5);
        this.layoutParams.topMargin = dpToPixels(5);
        this.layoutParams.bottomMargin = dpToPixels(5);
        updateAssetPresets((LinearLayout) this.v.findViewById(R.id.assetPresets), this.layoutParams);
        updateCustomProjectsVisibility();
        return this.v;
    }

    private void updateAssetPresets(final LinearLayout linearLayout, final LinearLayout.LayoutParams layoutParams2) {
        linearLayout.removeAllViews();
        final AssetManager assets = this.v.getContext().getAssets();
        AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() {
            public void doOnBackground() {
                try {
                    for (final String str : assets.list("presets")) {
                        final preset_ui preset_ui = new preset_ui(ThemesTab.this.v.getContext());
                        try {
                            final Bitmap decodeStream = BitmapFactory.decodeStream(assets.open("presets/" + str + "/thumb"));
                            AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                public void doInUIThread() {
                                    preset_ui.setContent(decodeStream, new View.OnClickListener() {
                                        public void onClick(View view) {
                                            MainActivity access$000 = ThemesTab.this.callback;
                                            access$000.loadPresetFromAsset("presets/" + str);
                                        }
                                    });
                                    linearLayout.addView(preset_ui, layoutParams2);
                                }
                            });
                        } catch (IOException unused) {
                        }
                    }
                } catch (Exception unused2) {
                }
            }
        });
    }

    private List<File> getDirLists(File file) {
        ArrayList arrayList = new ArrayList();
        File[] listFiles = file.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                if (file2.isDirectory()) {
                    arrayList.add(file2);
                }
            }
        }
        return arrayList;
    }

    private boolean getDirIsEmpty(File file) {
        File[] listFiles = file.listFiles();
        if (listFiles == null || listFiles.length <= 0) {
            return true;
        }
        for (File isDirectory : listFiles) {
            if (isDirectory.isDirectory()) {
                return false;
            }
        }
        return true;
    }

    private boolean getPresetsIsEmpty(File file) {
        File[] listFiles = file.listFiles();
        if (listFiles == null || listFiles.length <= 0) {
            return true;
        }
        for (File file2 : listFiles) {
            if (file2.isDirectory() && !new File(file2, "deleted").exists() && new File(file2, "data.plab").exists()) {
                return false;
            }
        }
        return true;
    }

    public void onDestroyView() {
        super.onDestroyView();
        this.v = null;
        this.cancelled = true;
    }

    public void onAttach(Activity activity) {
        this.callback = MainActivity.class.isAssignableFrom(activity.getClass()) ? (MainActivity) activity : null;
        super.onAttach(activity);
    }

    public void onDetach() {
        this.callback = null;
        super.onDetach();
    }

    public void updateCustomProjectsVisibility() {
        try {
            File file = new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/presets");
            if (getPresetsIsEmpty(new File(this.v.getContext().getFilesDir() + "/presets/"))) {
                if (getPresetsIsEmpty(file)) {
                    this.v.findViewById(R.id.browse_projects).setVisibility(8);
                    this.v.findViewById(R.id.presets_separator).setVisibility(8);
                    return;
                }
            }
            this.v.findViewById(R.id.browse_projects).setVisibility(0);
            this.v.findViewById(R.id.presets_separator).setVisibility(0);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
