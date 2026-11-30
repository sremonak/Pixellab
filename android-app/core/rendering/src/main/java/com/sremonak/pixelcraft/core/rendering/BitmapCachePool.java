package com.sremonak.pixelcraft.core.rendering;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.LruCache;

import com.sremonak.pixelcraft.core.common.MemoryBudget;

import java.io.File;

/**
 * Memory-budgeted LruCache for rendered layer bitmaps and subsampled source photo proxies.
 */
public final class BitmapCachePool {

    private final LruCache<String, Bitmap> cache;

    public BitmapCachePool(Context context) {
        int maxBytes = MemoryBudget.getBitmapCacheMaxBytes(context);
        this.cache = new LruCache<String, Bitmap>(maxBytes) {
            @Override
            protected int sizeOf(String key, Bitmap value) {
                if (value == null || value.isRecycled()) return 1;
                return Math.max(1, value.getAllocationByteCount());
            }
        };
    }

    public synchronized Bitmap get(String key) {
        if (key == null) return null;
        Bitmap bm = cache.get(key);
        if (bm != null && bm.isRecycled()) {
            cache.remove(key);
            return null;
        }
        return bm;
    }

    public synchronized void put(String key, Bitmap bitmap) {
        if (key == null || bitmap == null || bitmap.isRecycled()) return;
        if (bitmap.getAllocationByteCount() < cache.maxSize() / 2) {
            cache.put(key, bitmap);
        }
    }

    public synchronized void trimHalf() {
        cache.trimToSize(cache.maxSize() / 2);
    }

    public synchronized void clearAll() {
        cache.evictAll();
    }

    public Bitmap decodeSampledFile(String filePath, int maxDim, boolean cacheResult) {
        if (filePath == null || filePath.isEmpty()) return null;
        File f = new File(filePath);
        if (!f.exists() || !f.isFile()) return null;

        String key = "src:" + filePath + ":" + f.lastModified() + ":" + maxDim;
        if (cacheResult) {
            Bitmap hit = get(key);
            if (hit != null) return hit;
        }

        BitmapFactory.Options bounds = new BitmapFactory.Options();
        bounds.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(filePath, bounds);
        if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return null;

        int sample = MemoryBudget.calculateInSampleSize(bounds.outWidth, bounds.outHeight, maxDim, maxDim);
        BitmapFactory.Options opts = new BitmapFactory.Options();
        opts.inSampleSize = sample;
        opts.inPreferredConfig = Bitmap.Config.ARGB_8888;
        Bitmap decoded = BitmapFactory.decodeFile(filePath, opts);
        if (decoded == null) return null;

        // Exact cap if still larger than maxDim * 1.35
        int w = decoded.getWidth();
        int h = decoded.getHeight();
        int longest = Math.max(w, h);
        if (maxDim > 0 && longest > maxDim * 1.25f) {
            float scale = maxDim / (float) longest;
            int nw = Math.max(2, Math.round(w * scale));
            int nh = Math.max(2, Math.round(h * scale));
            Bitmap scaled = Bitmap.createScaledBitmap(decoded, nw, nh, true);
            if (scaled != decoded) decoded.recycle();
            decoded = scaled;
        }

        if (cacheResult) {
            put(key, decoded);
        }
        return decoded;
    }
}
