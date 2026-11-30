package com.imaginstudio.imagetools.pixellab.undo;

import android.os.Bundle;
import android.widget.Toast;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.undo.History;

public class UndoOperation {
    private UndoOperation() {
    }

    public static void undo(MainActivity mainActivity) {
        HistoryType historyType;
        if (!mainActivity.history.hasHistory()) {
            Toast.makeText(mainActivity.getApplicationContext(), "No undo left", 0).show();
            return;
        }
        boolean z = mainActivity.history.getLast().getBoolean(History.HISTORY_KEEP_GOING);
        try {
            if (!mainActivity.isOptionExpandOpen()) {
                if (!z) {
                    forgetUnnecessaryHistory(mainActivity.history);
                    forgetDuplicateHistory(mainActivity.history);
                }
                Bundle last = mainActivity.history.getLast();
                if (!(last == null || (historyType = (HistoryType) last.getSerializable(History.HISTORY_TYPE)) == null)) {
                    String string = last.getString(History.HISTORY_REFERENCE);
                    Bundle bundle = last.getBundle(History.HISTORY_DATA);
                    if (getComponentType(historyType) == History.ComponentType.bg) {
                        mainActivity.recreatePreviewBg(bundle);
                        mainActivity.updateBackground(true);
                    } else if (getComponentType(historyType) == History.ComponentType.text) {
                        TextComponent textByRef = mainActivity.textContain.getTextByRef(string);
                        if (historyType == HistoryType.text_create) {
                            if (textByRef != null) {
                                mainActivity.textContain.undoCreateText(string);
                            }
                        } else if (historyType == HistoryType.text_delete) {
                            if (bundle != null) {
                                mainActivity.textContain.undoDeleteText(bundle, last.getInt(History.HISTORY_LAYOUT_ID), string);
                            }
                        } else if (!(historyType != HistoryType.text_action || bundle == null || textByRef == null)) {
                            textByRef.applyBundle(bundle, false);
                        }
                    } else if (getComponentType(historyType) == History.ComponentType.shape) {
                        ShapeComponent shapeByRef = mainActivity.textContain.getShapeByRef(string);
                        if (historyType == HistoryType.shape_create) {
                            if (shapeByRef != null) {
                                mainActivity.textContain.undoCreateShape(string);
                            }
                        } else if (historyType == HistoryType.shape_delete) {
                            if (bundle != null) {
                                mainActivity.textContain.undoDeleteShape(bundle, last.getInt(History.HISTORY_LAYOUT_ID), string);
                            }
                        } else if (!(historyType != HistoryType.shape_action || shapeByRef == null || bundle == null)) {
                            shapeByRef.applyBundle(bundle, false);
                        }
                    }
                }
                mainActivity.history.undoneLast();
                if (z) {
                    undo(mainActivity);
                }
            } else if (mainActivity.drawingPanel.isDrawing()) {
                mainActivity.drawingPanel.undo();
            } else {
                mainActivity.optionExpandCancelAction();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private static void forgetDuplicateHistory(History history) {
        if (history.getCount() >= 2) {
            while (history.getCount() > 1) {
                Bundle last = history.getLast();
                HistoryType historyType = (HistoryType) last.getSerializable(History.HISTORY_TYPE);
                if (historyType == null) {
                    return;
                }
                if (historyType == HistoryType.text_action || historyType == HistoryType.shape_action) {
                    Bundle beforeLast = history.getBeforeLast();
                    if (((HistoryType) beforeLast.getSerializable(History.HISTORY_TYPE)) == historyType && commonFuncs.equalBundles(last, beforeLast)) {
                        history.undoneLast();
                    } else {
                        return;
                    }
                } else {
                    return;
                }
            }
        }
    }

    private static void forgetUnnecessaryHistory(History history) {
        if (history.getCount() >= 2) {
            boolean z = false;
            int i = 0;
            while (!z && i <= 10 && history.getCount() > 1) {
                i++;
                Bundle last = history.getLast();
                String string = last.getString(History.HISTORY_REFERENCE);
                HistoryType historyType = (HistoryType) last.getSerializable(History.HISTORY_TYPE);
                if (string != null && historyType != null && last.getBoolean(History.HISTORY_GEOMETRY_ONLY) && (historyType == HistoryType.shape_action || historyType == HistoryType.text_action)) {
                    Bundle beforeLast = history.getBeforeLast();
                    if (beforeLast.getBoolean(History.HISTORY_GEOMETRY_ONLY)) {
                        String string2 = beforeLast.getString(History.HISTORY_REFERENCE);
                        HistoryType historyType2 = (HistoryType) beforeLast.getSerializable(History.HISTORY_TYPE);
                        if (string.equals(string2) && historyType.equals(historyType2)) {
                            history.undoneLast();
                            z = false;
                        }
                    }
                }
                z = true;
            }
        }
    }

    /* renamed from: com.imaginstudio.imagetools.pixellab.undo.UndoOperation$1  reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType;

        /* JADX WARNING: Can't wrap try/catch for region: R(14:0|1|2|3|4|5|6|7|8|9|10|11|12|(3:13|14|16)) */
        /* JADX WARNING: Can't wrap try/catch for region: R(16:0|1|2|3|4|5|6|7|8|9|10|11|12|13|14|16) */
        /* JADX WARNING: Failed to process nested try/catch */
        /* JADX WARNING: Missing exception handler attribute for start block: B:11:0x003e */
        /* JADX WARNING: Missing exception handler attribute for start block: B:13:0x0049 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:3:0x0012 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:5:0x001d */
        /* JADX WARNING: Missing exception handler attribute for start block: B:7:0x0028 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:9:0x0033 */
        static {
            int[] iArr = new int[HistoryType.values().length];
            $SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType = iArr;
            iArr[HistoryType.text_action.ordinal()] = 1;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType[HistoryType.text_create.ordinal()] = 2;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType[HistoryType.text_delete.ordinal()] = 3;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType[HistoryType.shape_action.ordinal()] = 4;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType[HistoryType.shape_create.ordinal()] = 5;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType[HistoryType.shape_delete.ordinal()] = 6;
            try {
                $SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType[HistoryType.bg_action.ordinal()] = 7;
            } catch (NoSuchFieldError unused) {
            }
        }
    }

    private static History.ComponentType getComponentType(HistoryType historyType) {
        History.ComponentType componentType = History.ComponentType.unspecified;
        switch (AnonymousClass1.$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType[historyType.ordinal()]) {
            case 1:
            case 2:
            case 3:
                return History.ComponentType.text;
            case 4:
            case 5:
            case 6:
                return History.ComponentType.shape;
            case 7:
                return History.ComponentType.bg;
            default:
                return componentType;
        }
    }
}
