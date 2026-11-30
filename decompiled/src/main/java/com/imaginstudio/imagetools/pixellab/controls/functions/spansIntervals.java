package com.imaginstudio.imagetools.pixellab.controls.functions;

import androidx.core.view.ViewCompat;
import java.util.ArrayList;
import java.util.List;

public class spansIntervals {
    List<interval> intervals = new ArrayList();
    List<interval> tmpIntervals = new ArrayList();

    public void clear() {
        this.intervals.clear();
    }

    public interval getLastAttr() {
        if (this.intervals.size() <= 0) {
            return null;
        }
        List<interval> list = this.intervals;
        return list.get(list.size() - 1);
    }

    public int getLastColor() {
        return getLastAttr() != null ? getLastAttr().getColor() : ViewCompat.MEASURED_STATE_MASK;
    }

    public void addInterval(interval interval) {
        if (interval.getBase().isInterval()) {
            for (interval next : this.intervals) {
                if (!interval.getBase().contains(next.getBase())) {
                    this.tmpIntervals.add(next);
                }
            }
            this.intervals = new ArrayList(this.tmpIntervals);
            this.tmpIntervals.clear();
            this.intervals.add(interval);
        }
    }

    public void addIntervalNoCheck(interval interval) {
        this.intervals.add(interval);
    }

    public void updateEnds(int i, int i2) {
        for (interval next : this.intervals) {
            if (next.getBase().getEnd() == i) {
                next.getBase().setEnd(i2);
            }
        }
    }

    public void removeInterval(int i, int i2) {
        for (interval next : this.intervals) {
            if (next.getBase().isNoOverlapInterval(i, i2)) {
                this.tmpIntervals.add(next);
            } else {
                for (baseInterval next2 : next.getBase().removeInterval(new baseInterval(i, i2))) {
                    if (next2.isInterval()) {
                        this.tmpIntervals.add(new interval(next2.getStart(), next2.getEnd()));
                    }
                }
            }
        }
        this.intervals = new ArrayList(this.tmpIntervals);
        this.tmpIntervals.clear();
    }

    public List<interval> getIntervals() {
        return this.intervals;
    }

    public void setIntervals(List<interval> list) {
        this.intervals = list;
    }

    public boolean isCoverAll(int i) {
        if (this.intervals.size() <= 0) {
            return false;
        }
        List<interval> list = this.intervals;
        if (list.get(list.size() - 1).getBase() == null) {
            return false;
        }
        List<interval> list2 = this.intervals;
        if (list2.get(list2.size() - 1).getBase().getLength() == i) {
            return true;
        }
        return false;
    }

    public spansIntervals copy() {
        ArrayList arrayList = new ArrayList();
        for (interval copy : this.intervals) {
            arrayList.add(copy.copy());
        }
        spansIntervals spansintervals = new spansIntervals();
        spansintervals.setIntervals(arrayList);
        return spansintervals;
    }
}
