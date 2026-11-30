package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import android.os.Bundle;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;

public class CustomPath {
    private static final String ACTION_TYPE_CIRCLE = "c";
    private static final String ACTION_TYPE_FILL_TYPE = "f";
    private static final String ACTION_TYPE_LINETO = "l";
    private static final String ACTION_TYPE_OVAL = "o";
    private static final String ACTION_TYPE_QUADTO = "q";
    private static final String ACTION_TYPE_RECT = "r";
    public ArrayList<PathAction> actions = new ArrayList<>();
    Path cache = new Path();
    Path.Direction defaultDirection = Path.Direction.CW;
    int fillType = 0;
    OnPathChange listener;
    boolean syncFrozen = false;

    public interface OnPathChange {
        void countChanged(int i);
    }

    /* access modifiers changed from: package-private */
    public void freezeSync() {
        this.syncFrozen = true;
    }

    /* access modifiers changed from: package-private */
    public void unfreezeSync() {
        this.syncFrozen = false;
        syncPath(false);
    }

    public CustomPath() {
    }

    public void setOnPathChangeListener(OnPathChange onPathChange) {
        this.listener = onPathChange;
    }

    public void reset() {
        this.cache.reset();
        this.actions.clear();
        OnPathChange onPathChange = this.listener;
        if (onPathChange != null) {
            onPathChange.countChanged(0);
        }
    }

    private void syncPath(boolean z) {
        if (!this.syncFrozen) {
            if (this.listener != null && this.actions.size() < 3) {
                this.listener.countChanged(this.actions.size());
            }
            if (!z) {
                this.cache.reset();
            }
            if (this.fillType == 1) {
                this.cache.setFillType(Path.FillType.EVEN_ODD);
            }
            if (!z) {
                Iterator<PathAction> it = this.actions.iterator();
                while (it.hasNext()) {
                    addActionToPath(it.next());
                }
            } else if (!this.actions.isEmpty()) {
                ArrayList<PathAction> arrayList = this.actions;
                addActionToPath(arrayList.get(arrayList.size() - 1));
            }
        }
    }

    private void addActionToPath(PathAction pathAction) {
        if (pathAction instanceof ActionLineTo) {
            ActionLineTo actionLineTo = (ActionLineTo) pathAction;
            if (actionLineTo.isMoveTo) {
                this.cache.moveTo(actionLineTo.x, actionLineTo.y);
            } else {
                this.cache.lineTo(actionLineTo.x, actionLineTo.y);
            }
        } else if (pathAction instanceof ActionQuadTo) {
            ActionQuadTo actionQuadTo = (ActionQuadTo) pathAction;
            this.cache.quadTo(actionQuadTo.x1, actionQuadTo.y1, actionQuadTo.x2, actionQuadTo.y2);
        } else if (pathAction instanceof ActionCircle) {
            ActionCircle actionCircle = (ActionCircle) pathAction;
            this.cache.addCircle(actionCircle.x, actionCircle.y, actionCircle.rad, this.defaultDirection);
        } else if (pathAction instanceof ActionRect) {
            ActionRect actionRect = (ActionRect) pathAction;
            this.cache.addRect(actionRect.left, actionRect.top, actionRect.right, actionRect.bottom, actionRect.direction);
        } else if (pathAction instanceof ActionOval) {
            this.cache.addOval(((ActionOval) pathAction).rectF, this.defaultDirection);
        }
    }

    public void lineTo(float f, float f2, boolean z) {
        this.actions.add(new ActionLineTo(f, f2, z));
        syncPath(true);
    }

    public void quadTo(float f, float f2, float f3, float f4, boolean z) {
        this.actions.add(new ActionQuadTo(f, f2, f3, f4, z));
        syncPath(true);
    }

    public boolean isEmpty() {
        return this.actions.isEmpty();
    }

    public void addRect(RectF rectF) {
        addRect(rectF.left, rectF.top, rectF.right, rectF.bottom);
    }

    public void addRect(float f, float f2, float f3, float f4) {
        addRect(f, f2, f3, f4, this.defaultDirection);
    }

    public void addRect(float f, float f2, float f3, float f4, Path.Direction direction) {
        this.actions.add(new ActionRect(f, f2, f3, f4, direction));
        syncPath(true);
    }

    public void addCircle(float f, float f2, float f3) {
        this.actions.add(new ActionCircle(f, f2, f3));
        syncPath(true);
    }

    public void addOval(RectF rectF) {
        this.actions.add(new ActionOval(rectF));
        syncPath(true);
    }

    public Path getPath() {
        return this.cache;
    }

    public void set(CustomPath customPath) {
        this.fillType = customPath.fillType;
        this.actions = customPath.copyActions();
        syncPath(false);
    }

    private void setFillType(int i) {
        this.fillType = i;
        if (i == 1) {
            this.cache.setFillType(Path.FillType.EVEN_ODD);
        }
    }

    public PointF getLastPoint() {
        PointF pointF = new PointF();
        if (this.actions.size() > 0) {
            ArrayList<PathAction> arrayList = this.actions;
            if (arrayList.get(arrayList.size() - 1) instanceof ActionLineTo) {
                ArrayList<PathAction> arrayList2 = this.actions;
                ActionLineTo actionLineTo = (ActionLineTo) arrayList2.get(arrayList2.size() - 1);
                pointF.set(actionLineTo.x, actionLineTo.y);
                return pointF;
            }
            ArrayList<PathAction> arrayList3 = this.actions;
            if (arrayList3.get(arrayList3.size() - 1) instanceof ActionQuadTo) {
                ArrayList<PathAction> arrayList4 = this.actions;
                ActionQuadTo actionQuadTo = (ActionQuadTo) arrayList4.get(arrayList4.size() - 1);
                pointF.set(actionQuadTo.x2, actionQuadTo.y2);
            }
        }
        return pointF;
    }

    public void removeLast() {
        if (this.actions.size() >= 1) {
            ArrayList<PathAction> arrayList = this.actions;
            PathAction pathAction = arrayList.get(arrayList.size() - 1);
            if (!(pathAction instanceof ActionQuadTo) || ((ActionQuadTo) pathAction).first) {
                ArrayList<PathAction> arrayList2 = this.actions;
                arrayList2.remove(arrayList2.size() - 1);
                syncPath(false);
                return;
            }
            ArrayList<PathAction> arrayList3 = this.actions;
            arrayList3.remove(arrayList3.size() - 1);
            removeLast();
        }
    }

    public CustomPath getInverted(RectF rectF, int i) {
        CustomPath customPath = new CustomPath();
        customPath.setFillType(1);
        customPath.actions = copyActions();
        customPath.syncPath(false);
        float f = (float) i;
        customPath.addRect(rectF.left - f, rectF.top - f, rectF.right + f, rectF.bottom + f, Path.Direction.CCW);
        return customPath;
    }

    private ArrayList<PathAction> copyActions() {
        ArrayList<PathAction> arrayList = new ArrayList<>(this.actions.size());
        Iterator<PathAction> it = this.actions.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().copy());
        }
        return arrayList;
    }

    abstract class PathAction {
        /* access modifiers changed from: package-private */
        public abstract void addToArrayList(ArrayList<String> arrayList);

        /* access modifiers changed from: package-private */
        public abstract PathAction copy();

        PathAction() {
        }
    }

    class ActionLineTo extends PathAction {
        public boolean isMoveTo;
        public float x;
        public float y;

        public ActionLineTo(float f, float f2, boolean z) {
            super();
            this.x = f;
            this.y = f2;
            this.isMoveTo = z;
        }

        /* access modifiers changed from: package-private */
        public PathAction copy() {
            return new ActionLineTo(this.x, this.y, this.isMoveTo);
        }

        /* access modifiers changed from: package-private */
        public void addToArrayList(ArrayList<String> arrayList) {
            arrayList.addAll(Arrays.asList(new String[]{CustomPath.ACTION_TYPE_LINETO, commonFuncs.boolToString(this.isMoveTo), String.valueOf(this.x), String.valueOf(this.y)}));
        }
    }

    class ActionQuadTo extends PathAction {
        public boolean first;
        public float x1;
        public float x2;
        public float y1;
        public float y2;

        public ActionQuadTo(float f, float f2, float f3, float f4, boolean z) {
            super();
            this.x1 = f;
            this.y1 = f2;
            this.x2 = f3;
            this.y2 = f4;
            this.first = z;
        }

        /* access modifiers changed from: package-private */
        public PathAction copy() {
            return new ActionQuadTo(this.x1, this.y1, this.x2, this.y2, this.first);
        }

        /* access modifiers changed from: package-private */
        public void addToArrayList(ArrayList<String> arrayList) {
            arrayList.addAll(Arrays.asList(new String[]{CustomPath.ACTION_TYPE_QUADTO, commonFuncs.boolToString(this.first), String.valueOf(this.x1), String.valueOf(this.y1), String.valueOf(this.x2), String.valueOf(this.y2)}));
        }
    }

    class ActionCircle extends PathAction {
        public float rad;
        public float x;
        public float y;

        public ActionCircle(float f, float f2, float f3) {
            super();
            this.x = f;
            this.y = f2;
            this.rad = f3;
        }

        /* access modifiers changed from: package-private */
        public PathAction copy() {
            return new ActionCircle(this.x, this.y, this.rad);
        }

        /* access modifiers changed from: package-private */
        public void addToArrayList(ArrayList<String> arrayList) {
            arrayList.addAll(Arrays.asList(new String[]{CustomPath.ACTION_TYPE_CIRCLE, String.valueOf(this.x), String.valueOf(this.y), String.valueOf(this.rad)}));
        }
    }

    class ActionOval extends PathAction {
        public RectF rectF;

        public ActionOval(RectF rectF2) {
            super();
            this.rectF = rectF2;
        }

        /* access modifiers changed from: package-private */
        public PathAction copy() {
            return new ActionOval(new RectF(this.rectF.left, this.rectF.top, this.rectF.right, this.rectF.bottom));
        }

        /* access modifiers changed from: package-private */
        public void addToArrayList(ArrayList<String> arrayList) {
            arrayList.addAll(Arrays.asList(new String[]{CustomPath.ACTION_TYPE_OVAL, String.valueOf(this.rectF.left), String.valueOf(this.rectF.top), String.valueOf(this.rectF.right), String.valueOf(this.rectF.bottom)}));
        }
    }

    class ActionRect extends PathAction {
        public float bottom;
        public Path.Direction direction;
        public float left;
        public float right;
        public float top;

        public ActionRect(float f, float f2, float f3, float f4, Path.Direction direction2) {
            super();
            this.left = f;
            this.top = f2;
            this.right = f3;
            this.bottom = f4;
            this.direction = direction2;
        }

        /* access modifiers changed from: package-private */
        public PathAction copy() {
            return new ActionRect(this.left, this.top, this.right, this.bottom, this.direction);
        }

        /* access modifiers changed from: package-private */
        public void addToArrayList(ArrayList<String> arrayList) {
            arrayList.addAll(Arrays.asList(new String[]{CustomPath.ACTION_TYPE_RECT, commonFuncs.directionToString(this.direction), String.valueOf(this.left), String.valueOf(this.top), String.valueOf(this.right), String.valueOf(this.bottom)}));
        }
    }

    public Bundle toBundle() {
        Bundle bundle = new Bundle(this.actions.size());
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(Arrays.asList(new String[]{ACTION_TYPE_FILL_TYPE, String.valueOf(this.fillType)}));
        Iterator<PathAction> it = this.actions.iterator();
        while (it.hasNext()) {
            it.next().addToArrayList(arrayList);
        }
        bundle.putStringArrayList(appStateConstants.CUSTOM_PATH_DATA, arrayList);
        return bundle;
    }

    /* JADX WARNING: Code restructure failed: missing block: B:27:0x00f0, code lost:
        r8 = r8 + 6;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:32:0x01a7, code lost:
        r8 = r8 + 4;
     */
    private void applyArrayData(ArrayList<String> arrayList) {
        int i = 0;
        while (i < arrayList.size()) {
            String str = arrayList.get(i);
            str.hashCode();
            char c = 65535;
            switch (str.hashCode()) {
                case 99:
                    if (str.equals(ACTION_TYPE_CIRCLE)) {
                        c = 0;
                        break;
                    }
                    break;
                case 102:
                    if (str.equals(ACTION_TYPE_FILL_TYPE)) {
                        c = 1;
                        break;
                    }
                    break;
                case 108:
                    if (str.equals(ACTION_TYPE_LINETO)) {
                        c = 2;
                        break;
                    }
                    break;
                case 111:
                    if (str.equals(ACTION_TYPE_OVAL)) {
                        c = 3;
                        break;
                    }
                    break;
                case 113:
                    if (str.equals(ACTION_TYPE_QUADTO)) {
                        c = 4;
                        break;
                    }
                    break;
                case 114:
                    if (str.equals(ACTION_TYPE_RECT)) {
                        c = 5;
                        break;
                    }
                    break;
            }
            switch (c) {
                case 0:
                    this.actions.add(new ActionCircle(Float.parseFloat(arrayList.get(i + 1)), Float.parseFloat(arrayList.get(i + 2)), Float.parseFloat(arrayList.get(i + 3))));
                    break;
                case 1:
                    setFillType(Integer.parseInt(arrayList.get(i + 1)));
                    i += 2;
                    break;
                case 2:
                    this.actions.add(new ActionLineTo(Float.parseFloat(arrayList.get(i + 2)), Float.parseFloat(arrayList.get(i + 3)), commonFuncs.stringToBool(arrayList.get(i + 1))));
                    break;
                case 3:
                    this.actions.add(new ActionOval(new RectF(Float.parseFloat(arrayList.get(i + 1)), Float.parseFloat(arrayList.get(i + 2)), Float.parseFloat(arrayList.get(i + 3)), Float.parseFloat(arrayList.get(i + 4)))));
                    i += 5;
                    break;
                case 4:
                    this.actions.add(new ActionQuadTo(Float.parseFloat(arrayList.get(i + 2)), Float.parseFloat(arrayList.get(i + 3)), Float.parseFloat(arrayList.get(i + 4)), Float.parseFloat(arrayList.get(i + 5)), commonFuncs.stringToBool(arrayList.get(i + 1))));
                    break;
                case 5:
                    this.actions.add(new ActionRect(Float.parseFloat(arrayList.get(i + 2)), Float.parseFloat(arrayList.get(i + 3)), Float.parseFloat(arrayList.get(i + 4)), Float.parseFloat(arrayList.get(i + 5)), commonFuncs.stringToDirection(arrayList.get(i + 1))));
                    break;
                default:
                    i++;
                    break;
            }
        }
    }

    public CustomPath(Bundle bundle) {
        if (bundle != null) {
            freezeSync();
            ArrayList<String> stringArrayList = bundle.getStringArrayList(appStateConstants.CUSTOM_PATH_DATA);
            if (stringArrayList != null) {
                try {
                    applyArrayData(stringArrayList);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            unfreezeSync();
        }
    }
}
