package com.sremonak.pixelcraft.core.designsystem;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.RenderEffect;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.view.MotionEvent;
import android.view.View;

import com.sremonak.pixelcraft.core.common.MemoryBudget;

public final class LiquidGlassTheme {

    // Core Studio Color Direction
    public static final int BG_DEEP_GRAPHITE     = 0xFF101114;
    public static final int BG_CANVAS_STAGE      = 0xFF0C0D10;
    public static final int SURFACE_CHARCOAL     = 0xFF1B1D22;
    public static final int SURFACE_GLASS_TINT   = 0xD81B1D22;
    public static final int SURFACE_GLASS_CARD   = 0xCC22252C;
    public static final int SURFACE_SOLID_ACCESS = 0xFF1F2229;

    public static final int GLASS_BORDER_BRIGHT  = 0x45FFFFFF;
    public static final int GLASS_BORDER_SUBTLE  = 0x1EFFFFFF;
    public static final int GLASS_SHEEN_TOP      = 0x18FFFFFF;

    public static final int TEXT_PRIMARY         = 0xFFF4F1EA;
    public static final int TEXT_SECONDARY       = 0xFF92959D;
    public static final int TEXT_MUTED           = 0xFF636770;

    // Signature Warm Gold Accent
    public static final int ACCENT_GOLD          = 0xFFD4AF37;
    public static final int ACCENT_GOLD_BRIGHT   = 0xFFE8C864;
    public static final int ACCENT_GOLD_DARK     = 0xFF9E7E1E;
    public static final int ACCENT_GOLD_GLOW     = 0x2ED4AF37;

    public static final int STATUS_SUCCESS       = 0xFF34D399;
    public static final int STATUS_WARNING       = 0xFFFBBF24;
    public static final int STATUS_DANGER        = 0xFFEF5350;

    // Blur & Visual Quality Modes
    public static final int MODE_ADAPTIVE        = 0;
    public static final int MODE_FULL_GLASS      = 1;
    public static final int MODE_TRANSLUCENT     = 2;
    public static final int MODE_HIGH_CONTRAST   = 3;

    private static final String PREFS_NAME = "pixelcraft_workspace_prefs";
    private static final String KEY_GLASS_MODE = "glass_quality_mode";
    private static final String KEY_AUTOSAVE_ENABLED = "autosave_enabled";
    private static final String KEY_GRID_DEFAULT = "grid_default";
    private static final String KEY_SNAP_DEFAULT = "snap_default";
    private static final String KEY_PROXY_TIER = "proxy_tier"; // 0=Auto, 1=960p, 2=1440p, 3=1920p

    private LiquidGlassTheme() {}

    public static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
    }

    public static int getGlassMode(Context context) {
        return prefs(context).getInt(KEY_GLASS_MODE, MODE_ADAPTIVE);
    }

    public static void setGlassMode(Context context, int mode) {
        prefs(context).edit().putInt(KEY_GLASS_MODE, mode).apply();
    }

    public static boolean isAutosaveEnabled(Context context) {
        return prefs(context).getBoolean(KEY_AUTOSAVE_ENABLED, true);
    }

    public static void setAutosaveEnabled(Context context, boolean enabled) {
        prefs(context).edit().putBoolean(KEY_AUTOSAVE_ENABLED, enabled).apply();
    }

    public static boolean isSnapDefault(Context context) {
        return prefs(context).getBoolean(KEY_SNAP_DEFAULT, true);
    }

    public static void setSnapDefault(Context context, boolean enabled) {
        prefs(context).edit().putBoolean(KEY_SNAP_DEFAULT, enabled).apply();
    }

    public static boolean isGridDefault(Context context) {
        return prefs(context).getBoolean(KEY_GRID_DEFAULT, false);
    }

    public static void setGridDefault(Context context, boolean enabled) {
        prefs(context).edit().putBoolean(KEY_GRID_DEFAULT, enabled).apply();
    }

    public static int getProxyTier(Context context) {
        return prefs(context).getInt(KEY_PROXY_TIER, 0);
    }

    public static void setProxyTier(Context context, int tier) {
        prefs(context).edit().putInt(KEY_PROXY_TIER, tier).apply();
    }

    public static int resolveEffectiveProxyDim(Context context) {
        int tier = getProxyTier(context);
        if (tier == 1) return 960;
        if (tier == 2) return 1440;
        if (tier == 3) return 1920;
        return MemoryBudget.getPreviewProxyMaxDim(context);
    }

    public static boolean isBlurEnabled(Context context) {
        int mode = getGlassMode(context);
        if (mode == MODE_HIGH_CONTRAST || mode == MODE_TRANSLUCENT) return false;
        if (mode == MODE_FULL_GLASS) return true;
        return !MemoryBudget.isLowRamDevice(context);
    }

    public static boolean isHighContrastSolid(Context context) {
        return getGlassMode(context) == MODE_HIGH_CONTRAST;
    }

    public static GradientDrawable createGlassPill(Context ctx, boolean active, float radiusDp) {
        GradientDrawable gd = new GradientDrawable();
        gd.setCornerRadius(dp(ctx, radiusDp));
        if (active) {
            gd.setColor(ACCENT_GOLD_GLOW);
            gd.setStroke(Math.max(1, dp(ctx, 1f)), ACCENT_GOLD);
        } else if (isHighContrastSolid(ctx)) {
            gd.setColor(SURFACE_SOLID_ACCESS);
            gd.setStroke(Math.max(1, dp(ctx, 1f)), 0x44FFFFFF);
        } else {
            gd.setColor(SURFACE_GLASS_CARD);
            gd.setStroke(Math.max(1, dp(ctx, 1f)), GLASS_BORDER_SUBTLE);
        }
        return gd;
    }

    public static GradientDrawable createGoldButton(Context ctx, float radiusDp) {
        GradientDrawable gd = new GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                new int[]{ACCENT_GOLD_BRIGHT, ACCENT_GOLD}
        );
        gd.setCornerRadius(dp(ctx, radiusDp));
        gd.setStroke(Math.max(1, dp(ctx, 1f)), 0x66FFFFFF);
        return gd;
    }

    public static void attachMicroScaleTouch(final View view) {
        view.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent event) {
                int a = event.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) {
                    v.animate().scaleX(0.95f).scaleY(0.95f).setDuration(90L).start();
                } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                    v.animate().scaleX(1f).scaleY(1f).setDuration(130L).start();
                }
                return false;
            }
        });
    }

    /**
     * Applies native hardware RenderEffect blur ONLY on API 31+ when supported and enabled.
     */
    public static void applyBackdropRenderEffectIfSupported(View targetBackdropView, boolean blurActive, float radiusPx) {
        if (targetBackdropView == null) return;
        if (Build.VERSION.SDK_INT >= 31) {
            Api31RenderEffectHolder.apply(targetBackdropView, blurActive, radiusPx);
        }
    }

    private static final class Api31RenderEffectHolder {
        static void apply(View v, boolean active, float radius) {
            if (Build.VERSION.SDK_INT >= 31) {
                if (active && radius > 0.5f) {
                    v.setRenderEffect(RenderEffect.createBlurEffect(radius, radius, Shader.TileMode.CLAMP));
                } else {
                    v.setRenderEffect(null);
                }
            }
        }
    }

    public static Typeface titleTypeface() {
        return Typeface.create("sans-serif-medium", Typeface.BOLD);
    }

    public static Typeface labelTypeface() {
        return Typeface.create("sans-serif-medium", Typeface.NORMAL);
    }

    public static int dp(Context ctx, float dp) {
        return Math.round(dp * ctx.getResources().getDisplayMetrics().density);
    }
}
