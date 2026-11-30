package com.imaginstudio.imagetools.pixellab.ImageInfo;

import android.os.Bundle;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;

public class ImageSource {
    boolean assetFolder = false;
    String path = null;
    SourceType sourceType = null;

    public enum SourceType {
        local_file,
        assets
    }

    /* JADX WARNING: Code restructure failed: missing block: B:2:0x0004, code lost:
        r0 = r1.path;
     */
    public boolean checkValid() {
        String str;
        return (this.sourceType == null || str == null || str.isEmpty()) ? false : true;
    }

    /* access modifiers changed from: package-private */
    public void set(SourceType sourceType2, String str, boolean z) {
        this.sourceType = sourceType2;
        this.path = str;
        this.assetFolder = z;
    }

    public ImageSource copy() {
        ImageSource imageSource = new ImageSource();
        imageSource.set(this.sourceType, this.path, this.assetFolder);
        return imageSource;
    }

    public String getPath() {
        return this.path;
    }

    public boolean isAssetFolder() {
        return this.assetFolder;
    }

    public ImageSource() {
    }

    public ImageSource(String str) {
        setLocalFilePath(str);
    }

    public ImageSource(String str, boolean z) {
        setAssetsPath(str, z);
    }

    public SourceType getSourceType() {
        return this.sourceType;
    }

    public void setAssetsPath(String str, boolean z) {
        this.assetFolder = z;
        this.sourceType = SourceType.assets;
        this.path = str;
    }

    public void setLocalFilePath(String str) {
        this.sourceType = SourceType.local_file;
        this.path = str;
    }

    public ImageSource(Bundle bundle) {
        if (bundle != null) {
            fromBundle(bundle);
        }
    }

    public Bundle toBundle() {
        Bundle bundle = new Bundle();
        bundle.putBoolean(appStateConstants.IMG_SRC_ASSET_FOLDER, this.assetFolder);
        SourceType sourceType2 = this.sourceType;
        if (sourceType2 != null) {
            bundle.putString(appStateConstants.IMG_SRC_SOURCE_TYPE, sourceType2.name());
        }
        if (this.path != null) {
            bundle.putString(appStateConstants.IMG_SRC_PATH, getPath());
        }
        return bundle;
    }

    private void fromBundle(Bundle bundle) {
        this.assetFolder = bundle.getBoolean(appStateConstants.IMG_SRC_ASSET_FOLDER);
        this.path = bundle.getString(appStateConstants.IMG_SRC_PATH);
        this.sourceType = bundle.getString(appStateConstants.IMG_SRC_SOURCE_TYPE) != null ? SourceType.valueOf(bundle.getString(appStateConstants.IMG_SRC_SOURCE_TYPE)) : null;
    }

    public boolean compare(ImageSource imageSource) {
        return checkValid() && imageSource.checkValid() && imageSource.sourceType == this.sourceType && commonFuncs.compareStrings(this.path, imageSource.path) && this.assetFolder == imageSource.assetFolder;
    }
}
