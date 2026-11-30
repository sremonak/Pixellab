package com.imaginstudio.imagetools.pixellab.controls.filePicker;

import android.graphics.drawable.Drawable;
import java.io.File;

class Item extends File implements Comparable<File> {
    private boolean checkable;
    private Drawable icon;

    Item(String str, Drawable drawable, boolean z) {
        super(str);
        this.icon = drawable;
        this.checkable = z;
    }

    public Drawable getIcon() {
        return this.icon;
    }

    public int compareTo(File file) {
        if (!isDirectory() || !file.isFile()) {
            return (!isFile() || !file.isDirectory()) ? 0 : 1;
        }
        return -1;
    }

    public boolean isCheckable() {
        return this.checkable;
    }
}
