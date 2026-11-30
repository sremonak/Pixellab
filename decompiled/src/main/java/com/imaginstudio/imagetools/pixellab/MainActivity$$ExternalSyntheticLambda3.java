package com.imaginstudio.imagetools.pixellab;

import android.util.Log;
import com.google.android.ump.ConsentInformation;
import com.google.android.ump.FormError;

/* compiled from: D8$$SyntheticClass */
public final /* synthetic */ class MainActivity$$ExternalSyntheticLambda3 implements ConsentInformation.OnConsentInfoUpdateFailureListener {
    public final void onConsentInfoUpdateFailure(FormError formError) {
        Log.w("Test", String.format("%s: %s", new Object[]{Integer.valueOf(formError.getErrorCode()), formError.getMessage()}));
    }
}
