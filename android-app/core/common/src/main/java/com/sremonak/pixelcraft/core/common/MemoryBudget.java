package com.sremonak.pixelcraft.core.common;

import android.app.ActivityManager;
import android.content.Context;

public final class MemoryBudget {

    private MemoryBudget() {}

    public static boolean isLowRamDevice(Context context) {
        if (context == null) return false;
        ActivityManager am = (ActivityManager) context.getSystemService(Context.ACTIVITY_SERVICE);
        return am != null && am.isLowRamDevice();
    }

    public static long getMaxHeapBytes() {
        return Runtime.getRuntime().maxMemory();
    }

    public static long getAvailableHeapBytes() {
        Runtime rt = Runtime.getRuntime();
        long used = rt.totalMemory() - rt.freeMemory();
        return Math.max(0L, rt.maxMemory() - used);
    }

    public static int getRecommendedCacheBytes(Context context) {
        long max = getMaxHeapBytes();
        int divisor = isLowRamDevice(context) ? 8 : 5;
        long bytes = Math.max(8L * 1024L * 1024L, Math.min(96L * 1024L * 1024L, max / divisor));
        return (int) bytes;
    }

    public static int getPreviewProxyMaxDim(Context context) {
        if (isLowRamDevice(context) || getMaxHeapBytes() <= 192L * 1024L * 1024L) {
            return 960;
        }
        if (getMaxHeapBytes() <= 384L * 1024L * 1024L) {
            return 1440;
        }
        return 1920;
    }

    /**
     * Checks whether allocating a full ARGB_8888 output bitmap + working buffer fits safely in heap.
     */
    public static boolean canAllocateFullFrameSafely(int width, int height) {
        long frameBytes = (long) width * (long) height * 4L;
        long needed = frameBytes * 2L + (16L * 1024L * 1024L);
        return getMaxHeapBytes() >= needed;
    }

    /**
     * Computes safe export dimensions capped to device memory ceiling if requested size exceeds safe heap.
     */
    public static int getBitmapCacheMaxBytes(Context context) {
        return getRecommendedCacheBytes(context);
    }

    public static int calculateInSampleSize(int rawW, int rawH, int reqW, int reqH) {
        int inSampleSize = 1;
        if (reqW > 0 && reqH > 0 && (rawH > reqH || rawW > reqW)) {
            final int halfH = rawH / 2;
            final int halfW = rawW / 2;
            while ((halfH / inSampleSize) >= reqH && (halfW / inSampleSize) >= reqW) {
                inSampleSize *= 2;
            }
        }
        return Math.max(1, inSampleSize);
    }

    public static int[] clampSafeExportDimensions(Context context, int targetW, int targetH) {
        return resolveSafeDimensions(targetW, targetH);
    }

    public static int[] resolveSafeDimensions(int targetW, int targetH) {
        int w = Math.max(64, Math.min(4096, targetW));
        int h = Math.max(64, Math.min(4096, targetH));
        while (!canAllocateFullFrameSafely(w, h) && (w > 1080 || h > 1080)) {
            w = Math.max(64, Math.round(w * 0.85f));
            h = Math.max(64, Math.round(h * 0.85f));
        }
        return new int[]{w, h};
    }
}
