package com.imaginstudio.imagetools.pixellab;

import android.util.Log;
import com.android.billingclient.api.AcknowledgePurchaseResponseListener;
import com.android.billingclient.api.BillingResult;

/* compiled from: D8$$SyntheticClass */
public final /* synthetic */ class MainActivity$$ExternalSyntheticLambda6 implements AcknowledgePurchaseResponseListener {
    public final void onAcknowledgePurchaseResponse(BillingResult billingResult) {
        Log.d("PixelLabBilling", "acknowledgePurchase result=" + billingResult.getResponseCode());
    }
}
