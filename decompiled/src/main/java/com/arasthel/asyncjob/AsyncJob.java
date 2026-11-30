package com.arasthel.asyncjob;

import android.os.Handler;
import android.os.Looper;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.FutureTask;

public class AsyncJob<JobResult> {
    private static Handler uiHandler = new Handler(Looper.getMainLooper());
    /* access modifiers changed from: private */
    public AsyncAction actionInBackground;
    /* access modifiers changed from: private */
    public AsyncResultAction actionOnMainThread;
    private FutureTask asyncFutureTask;
    private Thread asyncThread;
    private ExecutorService executorService;
    /* access modifiers changed from: private */
    public JobResult result;

    public interface AsyncAction<ActionResult> {
        ActionResult doAsync();
    }

    public interface AsyncResultAction<ActionResult> {
        void onResult(ActionResult actionresult);
    }

    public interface OnBackgroundJob {
        void doOnBackground();
    }

    public interface OnMainThreadJob {
        void doInUIThread();
    }

    public static void doOnMainThread(final OnMainThreadJob onMainThreadJob) {
        uiHandler.post(new Runnable() {
            public void run() {
                onMainThreadJob.doInUIThread();
            }
        });
    }

    public static void doInBackground(final OnBackgroundJob onBackgroundJob) {
        new Thread(new Runnable() {
            public void run() {
                onBackgroundJob.doOnBackground();
            }
        }).start();
    }

    public static FutureTask doInBackground(final OnBackgroundJob onBackgroundJob, ExecutorService executorService2) {
        return (FutureTask) executorService2.submit(new Runnable() {
            public void run() {
                onBackgroundJob.doOnBackground();
            }
        });
    }

    public void start() {
        if (this.actionInBackground != null) {
            AnonymousClass4 r0 = new Runnable() {
                public void run() {
                    AsyncJob asyncJob = AsyncJob.this;
                    Object unused = asyncJob.result = asyncJob.actionInBackground.doAsync();
                    AsyncJob.this.onResult();
                }
            };
            if (getExecutorService() != null) {
                this.asyncFutureTask = (FutureTask) getExecutorService().submit(r0);
                return;
            }
            Thread thread = new Thread(r0);
            this.asyncThread = thread;
            thread.start();
        }
    }

    public void cancel() {
        if (this.actionInBackground == null) {
            return;
        }
        if (this.executorService != null) {
            this.asyncFutureTask.cancel(true);
        } else {
            this.asyncThread.interrupt();
        }
    }

    /* access modifiers changed from: private */
    public void onResult() {
        if (this.actionOnMainThread != null) {
            uiHandler.post(new Runnable() {
                public void run() {
                    AsyncJob.this.actionOnMainThread.onResult(AsyncJob.this.result);
                }
            });
        }
    }

    public ExecutorService getExecutorService() {
        return this.executorService;
    }

    public void setExecutorService(ExecutorService executorService2) {
        this.executorService = executorService2;
    }

    public AsyncAction getActionInBackground() {
        return this.actionInBackground;
    }

    public void setActionInBackground(AsyncAction asyncAction) {
        this.actionInBackground = asyncAction;
    }

    public AsyncResultAction getActionOnResult() {
        return this.actionOnMainThread;
    }

    public void setActionOnResult(AsyncResultAction asyncResultAction) {
        this.actionOnMainThread = asyncResultAction;
    }

    public static class AsyncJobBuilder<JobResult> {
        private AsyncAction<JobResult> asyncAction;
        private AsyncResultAction asyncResultAction;
        private ExecutorService executor;

        public AsyncJobBuilder<JobResult> doInBackground(AsyncAction<JobResult> asyncAction2) {
            this.asyncAction = asyncAction2;
            return this;
        }

        public AsyncJobBuilder<JobResult> doWhenFinished(AsyncResultAction asyncResultAction2) {
            this.asyncResultAction = asyncResultAction2;
            return this;
        }

        public AsyncJobBuilder<JobResult> withExecutor(ExecutorService executorService) {
            this.executor = executorService;
            return this;
        }

        public AsyncJob<JobResult> create() {
            AsyncJob<JobResult> asyncJob = new AsyncJob<>();
            asyncJob.setActionInBackground(this.asyncAction);
            asyncJob.setActionOnResult(this.asyncResultAction);
            asyncJob.setExecutorService(this.executor);
            return asyncJob;
        }
    }
}
