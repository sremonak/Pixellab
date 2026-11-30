package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.os.Bundle;
import java.util.ArrayList;
import java.util.List;

public class BmpPathMasks {
    private List<EraserMask> masks;

    public BmpPathMasks() {
        this.masks = new ArrayList();
    }

    public List<EraserMask> getMasks() {
        return this.masks;
    }

    public void add(EraserMask eraserMask) {
        this.masks.add(eraserMask);
    }

    public void remLast() {
        if (this.masks.size() > 0) {
            List<EraserMask> list = this.masks;
            list.remove(list.size() - 1);
        }
    }

    public void remAll() {
        this.masks.clear();
    }

    public EraserMask getLast() {
        List<EraserMask> list = this.masks;
        return list.get(list.size() - 1);
    }

    public BmpPathMasks copy() {
        BmpPathMasks bmpPathMasks = new BmpPathMasks();
        for (EraserMask next : this.masks) {
            EraserMask eraserMask = new EraserMask(next.getPath(), next.relativeArea);
            eraserMask.setStrokeFill(next.isStrokeFill());
            eraserMask.setStrokeWidth(next.getStrokeWidth());
            eraserMask.setBlur(next.blur);
            bmpPathMasks.masks.add(eraserMask);
        }
        return bmpPathMasks;
    }

    public boolean isEmpty() {
        return this.masks.isEmpty();
    }

    public int getCount() {
        return this.masks.size();
    }

    public BmpPathMasks(Bundle bundle) {
        ArrayList arrayList = new ArrayList();
        this.masks = arrayList;
        arrayList.clear();
        for (String bundle2 : bundle.keySet()) {
            this.masks.add(new EraserMask(bundle.getBundle(bundle2)));
        }
    }

    public Bundle toBundle() {
        Bundle bundle = new Bundle();
        int i = 0;
        for (EraserMask bundle2 : this.masks) {
            bundle.putBundle(Integer.toString(i), bundle2.toBundle());
            i++;
        }
        return bundle;
    }
}
