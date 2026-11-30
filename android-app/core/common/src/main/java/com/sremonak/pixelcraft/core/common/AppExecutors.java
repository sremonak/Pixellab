package com.sremonak.pixelcraft.core.common;

import android.os.Handler;
import android.os.Looper;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class AppExecutors {
    private static final int CPU_COUNT = Math.max(2, Runtime.getRuntime().availableProcessors());
    private static final ExecutorService COMPUTE_POOL = Executors.newFixedThreadPool(Math.min(4, CPU_COUNT));
    private static final ExecutorService IO_POOL = Executors.newSingleThreadExecutor();
    private static final Handler MAIN_HANDLER = new Handler(Looper.getMainLooper());

    private AppExecutors() {}

    public static ExecutorService compute() {
        return COMPUTE_POOL;
    }

    public static ExecutorService io() {
        return IO_POOL;
    }

    public static void runOnMain(Runnable task) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            task.run();
        } else {
            MAIN_HANDLER.post(task);
        }
    }
}
