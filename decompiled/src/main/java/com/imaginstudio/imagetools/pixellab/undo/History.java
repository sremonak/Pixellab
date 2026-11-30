package com.imaginstudio.imagetools.pixellab.undo;

import android.os.Bundle;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import java.util.ArrayList;
import java.util.List;

public class History {
    public static final String HISTORY_DATA = "histData";
    public static final String HISTORY_GEOMETRY_ONLY = "histGeo";
    public static final String HISTORY_KEEP_GOING = "histKeepGoing";
    public static final String HISTORY_LAYOUT_ID = "histLayId";
    private static final int HISTORY_LIMIT = 150;
    public static final String HISTORY_REFERENCE = "histRef";
    public static final String HISTORY_TYPE = "histType";
    private String currentHash = null;
    private boolean groupingOn = false;
    private List<Bundle> history = new ArrayList();
    private String lastSavedHash = null;
    private OnHistoryListener listener;

    public enum ComponentType {
        text,
        shape,
        multiple,
        bg,
        unspecified
    }

    public interface OnHistoryListener {
        void countChange(int i);
    }

    public Bundle getLast() {
        if (this.history.size() <= 0) {
            return null;
        }
        List<Bundle> list = this.history;
        return list.get(list.size() - 1);
    }

    public Bundle getBeforeLast() {
        if (this.history.size() <= 1) {
            return null;
        }
        List<Bundle> list = this.history;
        return list.get(list.size() - 2);
    }

    public void undoneLast() {
        if (this.history.size() > 0) {
            List<Bundle> list = this.history;
            list.remove(list.size() - 1);
            countChanged();
        }
    }

    public History(OnHistoryListener onHistoryListener) {
        this.listener = onHistoryListener;
    }

    public boolean hasHistory() {
        return this.history.size() > 0;
    }

    public int getCount() {
        return this.history.size();
    }

    public void startGrouping() {
        this.groupingOn = true;
        Bundle bundle = new Bundle(1);
        bundle.putBoolean(HISTORY_KEEP_GOING, false);
        this.history.add(bundle);
    }

    public void endGrouping() {
        this.groupingOn = false;
    }

    /* JADX WARNING: Code restructure failed: missing block: B:2:0x0004, code lost:
        r1 = r2.currentHash;
     */
    public boolean shouldAutoSave() {
        String str;
        String str2 = this.lastSavedHash;
        return str2 == null || str == null || !str.equals(str2);
    }

    public void autoSaveDone() {
        this.lastSavedHash = this.currentHash;
    }

    public void addAction(Bundle bundle, HistoryType historyType, String str) {
        addStep(createAction(bundle, historyType, str));
    }

    private static Bundle createAction(Bundle bundle, HistoryType historyType, String str) {
        Bundle bundle2 = new Bundle();
        bundle2.putBundle(HISTORY_DATA, bundle);
        if (bundle.getBoolean(appStateConstants.OBJECT_GEOMETRY_ONLY)) {
            bundle2.putBoolean(HISTORY_GEOMETRY_ONLY, true);
        }
        bundle2.putSerializable(HISTORY_TYPE, historyType);
        bundle2.putString(HISTORY_REFERENCE, str);
        return bundle2;
    }

    public void addObjectCreation(String str, ComponentType componentType) {
        if (componentType == ComponentType.text || componentType == ComponentType.shape) {
            Bundle bundle = new Bundle();
            bundle.putString(HISTORY_REFERENCE, str);
            bundle.putSerializable(HISTORY_TYPE, componentType == ComponentType.text ? HistoryType.text_create : HistoryType.shape_create);
            addStep(bundle);
        }
    }

    public void addObjectDeletion(Bundle bundle, int i, String str, ComponentType componentType) {
        if (componentType == ComponentType.text || componentType == ComponentType.shape) {
            Bundle bundle2 = new Bundle();
            bundle2.putString(HISTORY_REFERENCE, str);
            bundle2.putBundle(HISTORY_DATA, bundle);
            bundle2.putSerializable(HISTORY_TYPE, componentType == ComponentType.text ? HistoryType.text_delete : HistoryType.shape_delete);
            bundle2.putInt(HISTORY_LAYOUT_ID, i);
            addStep(bundle2);
        }
    }

    private void addStep(Bundle bundle) {
        if (this.groupingOn) {
            bundle.putBoolean(HISTORY_KEEP_GOING, true);
        }
        this.history.add(bundle);
        if (this.history.size() > HISTORY_LIMIT) {
            this.history.remove(0);
        }
        countChanged();
    }

    public void undoAddLastStep() {
        for (int size = this.history.size() - 1; size >= 0; size--) {
            HistoryType historyType = (HistoryType) this.history.get(size).getSerializable(HISTORY_TYPE);
            if (historyType == HistoryType.text_action || historyType == HistoryType.shape_action || historyType == HistoryType.bg_action) {
                this.history.remove(size);
                countChanged();
                return;
            }
        }
    }

    private void countChanged() {
        OnHistoryListener onHistoryListener = this.listener;
        if (onHistoryListener != null) {
            onHistoryListener.countChange(this.history.size());
        }
        this.currentHash = this.history.size() + commonFuncs.getRandomString(3);
    }

    public int clearHistory() {
        int size = this.history.size();
        this.history.clear();
        countChanged();
        return size;
    }

    public void fromBundle(Bundle bundle) {
        if (bundle != null) {
            this.history.clear();
            try {
                for (String str : bundle.keySet()) {
                    this.history.add(Integer.valueOf(str).intValue(), bundle.getBundle(str));
                    countChanged();
                }
            } catch (Exception unused) {
                clearHistory();
            }
        }
    }

    public Bundle saveToBundle() {
        Bundle bundle = new Bundle();
        int i = 0;
        while (i < this.history.size()) {
            try {
                bundle.putBundle(String.valueOf(i), this.history.get(i));
                i++;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return bundle;
    }
}
