package com.sremonak.pixelcraft.util;

import android.content.Context;
import android.graphics.Typeface;
import android.net.Uri;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class FontRepository {

    public static class FontEntry {
        public final String key;
        public final String title;
        public final boolean isCustom;

        public FontEntry(String key, String title, boolean isCustom) {
            this.key = key;
            this.title = title;
            this.isCustom = isCustom;
        }
    }

    private static final Map<String, Typeface> CACHE = new HashMap<>();

    public static List<FontEntry> getAvailableFonts(Context context) {
        List<FontEntry> entries = new ArrayList<>();
        entries.add(new FontEntry("asset:BebasNeue-Regular.ttf", "Bebas Neue (Poster)", false));
        entries.add(new FontEntry("asset:Anton-Regular.ttf", "Anton (Heavy Impact)", false));
        entries.add(new FontEntry("asset:Bangers-Regular.ttf", "Bangers (Comic/3D)", false));
        entries.add(new FontEntry("asset:Righteous-Regular.ttf", "Righteous (Sci-Fi)", false));
        entries.add(new FontEntry("asset:Lobster-Regular.ttf", "Lobster (Display Script)", false));
        entries.add(new FontEntry("asset:Pacifico-Regular.ttf", "Pacifico (Brush)", false));
        entries.add(new FontEntry("asset:HindSiliguri-Bold.ttf", "Hind Siliguri Bold (বাংলা / Bangla)", false));
        entries.add(new FontEntry("sys:sans-serif", "System Sans-Serif", false));
        entries.add(new FontEntry("sys:sans-serif-condensed", "System Condensed", false));
        entries.add(new FontEntry("sys:serif", "Classic Serif", false));
        entries.add(new FontEntry("sys:monospace", "Tech Monospace", false));
        entries.add(new FontEntry("sys:casual", "Casual Script", false));

        File customDir = new File(context.getFilesDir(), "custom_fonts");
        File[] files = customDir.listFiles();
        if (files != null) {
            for (File f : files) {
                String lower = f.getName().toLowerCase();
                if (f.isFile() && (lower.endsWith(".ttf") || lower.endsWith(".otf"))) {
                    String cleanTitle = f.getName();
                    int idx = cleanTitle.indexOf('_');
                    if (idx > 0 && idx + 1 < cleanTitle.length()) {
                        cleanTitle = cleanTitle.substring(idx + 1);
                    }
                    entries.add(new FontEntry("file:" + f.getAbsolutePath(), "★ " + cleanTitle, true));
                }
            }
        }
        return entries;
    }

    public static String importCustomFont(Context context, Uri uri) throws IOException {
        String path = StorageHelper.copyUriToInternal(context, uri, "custom_fonts", ".ttf");
        Typeface tf = Typeface.createFromFile(new File(path));
        if (tf == null) {
            new File(path).delete();
            throw new IOException("Invalid font file");
        }
        String key = "file:" + path;
        CACHE.put(key, tf);
        return key;
    }

    public static Typeface resolveTypeface(Context context, String fontKey, boolean bold, boolean italic) {
        int style = Typeface.NORMAL;
        if (bold && italic) style = Typeface.BOLD_ITALIC;
        else if (bold) style = Typeface.BOLD;
        else if (italic) style = Typeface.ITALIC;

        Typeface base = getBaseTypeface(context, fontKey);
        if (style == Typeface.NORMAL) {
            return base;
        }
        return Typeface.create(base, style);
    }

    private static Typeface getBaseTypeface(Context context, String fontKey) {
        if (fontKey == null || fontKey.isEmpty()) {
            return Typeface.DEFAULT;
        }
        Typeface cached = CACHE.get(fontKey);
        if (cached != null) {
            return cached;
        }
        try {
            Typeface loaded;
            if (fontKey.startsWith("asset:")) {
                String assetName = fontKey.substring("asset:".length());
                loaded = Typeface.createFromAsset(context.getAssets(), "fonts/" + assetName);
            } else if (fontKey.startsWith("file:")) {
                File f = new File(fontKey.substring("file:".length()));
                loaded = f.exists() ? Typeface.createFromFile(f) : Typeface.DEFAULT;
            } else if (fontKey.startsWith("sys:")) {
                loaded = Typeface.create(fontKey.substring("sys:".length()), Typeface.NORMAL);
            } else {
                loaded = Typeface.DEFAULT;
            }
            if (loaded != null) {
                CACHE.put(fontKey, loaded);
                return loaded;
            }
        } catch (Exception ignored) {
        }
        return Typeface.DEFAULT;
    }
}
