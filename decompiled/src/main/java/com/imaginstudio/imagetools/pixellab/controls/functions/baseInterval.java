package com.imaginstudio.imagetools.pixellab.controls.functions;

import java.util.ArrayList;
import java.util.List;

public class baseInterval {
    int end;
    int start;

    public baseInterval(int i, int i2) {
        this.start = i;
        this.end = i2;
    }

    public int getLength() {
        return Math.max(getEnd() - getStart(), 0);
    }

    public boolean isInterval() {
        return this.start < this.end;
    }

    public boolean contains(baseInterval baseinterval) {
        return getStart() <= baseinterval.getStart() && getEnd() >= baseinterval.getEnd();
    }

    public boolean isNoOverlapInterval(int i, int i2) {
        return i2 < getStart() || i > getEnd();
    }

    public String describe() {
        return getStart() + "-->" + getEnd();
    }

    public List<baseInterval> removeInterval(baseInterval baseinterval) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(new baseInterval(getStart(), baseinterval.getStart()));
        arrayList.add(new baseInterval(baseinterval.getEnd(), getEnd()));
        return arrayList;
    }

    /* access modifiers changed from: package-private */
    public baseInterval intersect(baseInterval baseinterval, baseInterval baseinterval2) {
        return new baseInterval(Math.max(baseinterval.getStart(), baseinterval2.getStart()), Math.min(baseinterval.getEnd(), baseinterval2.getEnd()));
    }

    public int getEnd() {
        return this.end;
    }

    public void setEnd(int i) {
        this.end = i;
    }

    public int getStart() {
        return this.start;
    }

    public void setStart(int i) {
        this.start = i;
    }
}
