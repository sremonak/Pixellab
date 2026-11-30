package com.gun0912.tedpermission;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.provider.Settings;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;
import com.gun0912.tedpermission.provider.TedPermissionProvider;
import java.util.ArrayList;
import java.util.List;

public class TedPermissionUtil {
    private static final String PREFS_IS_FIRST_REQUEST = "IS_FIRST_REQUEST";
    private static final String PREFS_NAME_PERMISSION = "PREFS_NAME_PERMISSION";
    public static final int REQ_CODE_REQUEST_SETTING = 2000;
    private static final Context context = TedPermissionProvider.context;

    public static boolean isGranted(String... strArr) {
        for (String isDenied : strArr) {
            if (isDenied(isDenied)) {
                return false;
            }
        }
        return true;
    }

    public static boolean isDenied(String str) {
        return !isGranted(str);
    }

    private static boolean isGranted(String str) {
        if (str.equals("android.permission.SYSTEM_ALERT_WINDOW")) {
            return Settings.canDrawOverlays(context);
        }
        return ContextCompat.checkSelfPermission(context, str) == 0;
    }

    public static List<String> getDeniedPermissions(String... strArr) {
        ArrayList arrayList = new ArrayList();
        for (String str : strArr) {
            if (isDenied(str)) {
                arrayList.add(str);
            }
        }
        return arrayList;
    }

    public static boolean canRequestPermission(Activity activity, String... strArr) {
        if (isFirstRequest(strArr)) {
            return true;
        }
        for (String str : strArr) {
            boolean shouldShowRequestPermissionRationale = ActivityCompat.shouldShowRequestPermissionRationale(activity, str);
            if (isDenied(str) && !shouldShowRequestPermissionRationale) {
                return false;
            }
        }
        return true;
    }

    private static boolean isFirstRequest(String[] strArr) {
        for (String isFirstRequest : strArr) {
            if (!isFirstRequest(isFirstRequest)) {
                return false;
            }
        }
        return true;
    }

    private static boolean isFirstRequest(String str) {
        return getSharedPreferences().getBoolean(getPrefsNamePermission(str), true);
    }

    private static String getPrefsNamePermission(String str) {
        return "IS_FIRST_REQUEST_" + str;
    }

    private static SharedPreferences getSharedPreferences() {
        return context.getSharedPreferences(PREFS_NAME_PERMISSION, 0);
    }

    public static void startSettingActivityForResult(Activity activity) {
        startSettingActivityForResult(activity, 2000);
    }

    public static void startSettingActivityForResult(Activity activity, int i) {
        activity.startActivityForResult(getSettingIntent(), i);
    }

    public static Intent getSettingIntent() {
        Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
        return intent.setData(Uri.parse("package:" + context.getPackageName()));
    }

    public static void startSettingActivityForResult(Fragment fragment) {
        startSettingActivityForResult(fragment, 2000);
    }

    public static void startSettingActivityForResult(Fragment fragment, int i) {
        fragment.startActivityForResult(getSettingIntent(), i);
    }

    static void setFirstRequest(String[] strArr) {
        for (String firstRequest : strArr) {
            setFirstRequest(firstRequest);
        }
    }

    private static void setFirstRequest(String str) {
        getSharedPreferences().edit().putBoolean(getPrefsNamePermission(str), false).apply();
    }
}
