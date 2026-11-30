package com.sremonak.pixelcraft.core.rendering;

import android.content.Context;
import android.graphics.Typeface;
import android.net.Uri;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Font Manager & Multilingual Pairing Catalog (including 3 bundled SIL OFL Bengali typefaces).
 */
public final class FontVault {

    public static class FontEntry {
        public final String key;
        public final String displayName;
        public final String scriptTag;
        public final String samplePreview;

        public FontEntry(String key, String displayName, String scriptTag, String samplePreview) {
            this.key = key;
            this.displayName = displayName;
            this.scriptTag = scriptTag;
            this.samplePreview = samplePreview;
        }
    }

    public static class FontPairing {
        public final String name;
        public final String headlineFontKey;
        public final String bodyFontKey;
        public final String sampleHeadline;
        public final String sampleSubhead;

        public FontPairing(String name, String headlineFontKey, String bodyFontKey, String sampleHeadline, String sampleSubhead) {
            this.name = name;
            this.headlineFontKey = headlineFontKey;
            this.bodyFontKey = bodyFontKey;
            this.sampleHeadline = sampleHeadline;
            this.sampleSubhead = sampleSubhead;
        }
    }

    private static final Map<String, Typeface> CACHE = new HashMap<>();

    private FontVault() {}

    public static List<FontEntry> listAvailableFonts(Context context) {
        List<FontEntry> list = new ArrayList<>();
        // Bundled Bengali OFL Fonts
        list.add(new FontEntry("asset:HindSiliguri-Bold.ttf", "Hind Siliguri Bold (বাংলা)", "BN", "সৃজনশীল বাংলা স্টুডিও"));
        list.add(new FontEntry("asset:Galada-Regular.ttf", "Galada Calligraphy (বাংলা)", "BN", "স্বপ্ন ও সৌন্দর্যের ছোঁয়া"));
        list.add(new FontEntry("asset:Atma-Bold.ttf", "Atma Display Bold (বাংলা)", "BN", "আনন্দ ও উৎসবের রঙ"));

        // Bundled Latin Display & Script OFL Fonts
        list.add(new FontEntry("asset:BebasNeue-Regular.ttf", "Bebas Neue Tall", "EN", "STUDIO HEADLINE"));
        list.add(new FontEntry("asset:Anton-Regular.ttf", "Anton Heavy Impact", "EN", "CINEMA POSTER"));
        list.add(new FontEntry("asset:Righteous-Regular.ttf", "Righteous Geometric", "EN", "LIQUID MODERN"));
        list.add(new FontEntry("asset:Bangers-Regular.ttf", "Bangers Dynamic", "EN", "ACTION THUMBNAIL!"));
        list.add(new FontEntry("asset:Lobster-Regular.ttf", "Lobster Vintage Script", "EN", "Artisan Crafted"));
        list.add(new FontEntry("asset:Pacifico-Regular.ttf", "Pacifico Brush Script", "EN", "Golden Signature"));

        // System Universal Fallback Fonts (Latin + Bengali + Arabic RTL)
        list.add(new FontEntry("sys:sans-bold", "System Sans Bold (Multilingual)", "ALL", "PixelCraft • বাংলা • العربية"));
        list.add(new FontEntry("sys:serif", "Editorial Serif", "ALL", "Timeless Chronicle"));
        list.add(new FontEntry("sys:monospace", "Tech Monospace", "ALL", "01 // STUDIO_SPEC"));

        // User-imported custom .ttf / .otf fonts
        File customDir = new File(context.getFilesDir(), "custom_fonts");
        if (customDir.exists()) {
            File[] files = customDir.listFiles();
            if (files != null) {
                for (File f : files) {
                    String n = f.getName().toLowerCase();
                    if (n.endsWith(".ttf") || n.endsWith(".otf")) {
                        list.add(new FontEntry("file:" + f.getAbsolutePath(),
                                "Custom: " + f.getName(), "USER", "AaBb অআইঈ 123"));
                    }
                }
            }
        }
        return list;
    }

    public static FontPairing[] getCuratedPairings() {
        return new FontPairing[]{
                new FontPairing("Luxury Gold Editorial", "asset:Anton-Regular.ttf", "asset:BebasNeue-Regular.ttf",
                        "ATELIER STUDIO", "CRAFTED DIGITAL DESIGN"),
                new FontPairing("বাংলা ম্যাগাজিন জুটি (Bangla Editorial)", "asset:HindSiliguri-Bold.ttf", "asset:Atma-Bold.ttf",
                        "সৃজনশীল শিল্পকলা", "নতুন প্রজন্মের ডিজাইন স্টুডিও"),
                new FontPairing("বাংলা ক্যালিগ্রাফি জুটি (Bangla Script)", "asset:Galada-Regular.ttf", "asset:HindSiliguri-Bold.ttf",
                        "বাংলার রূপ ও ছন্দ", "উৎসব ও সংস্কৃতির অনন্য আয়োজন"),
                new FontPairing("Modern Tech + Script", "asset:Righteous-Regular.ttf", "asset:Pacifico-Regular.ttf",
                        "FUTURE VISION", "Handcrafted Edition"),
                new FontPairing("Creator Thumbnail", "asset:Bangers-Regular.ttf", "asset:BebasNeue-Regular.ttf",
                        "ULTIMATE UPGRADE!", "4K PRO WORKFLOW")
        };
    }

    public static synchronized Typeface resolve(Context context, String fontKey, boolean bold, boolean italic) {
        int style = Typeface.NORMAL;
        if (bold && italic) style = Typeface.BOLD_ITALIC;
        else if (bold) style = Typeface.BOLD;
        else if (italic) style = Typeface.ITALIC;

        String cacheKey = (fontKey == null ? "" : fontKey) + "|" + style;
        Typeface hit = CACHE.get(cacheKey);
        if (hit != null) return hit;

        Typeface base = Typeface.DEFAULT;
        try {
            if (fontKey != null && fontKey.startsWith("asset:")) {
                String assetName = fontKey.substring("asset:".length());
                base = Typeface.createFromAsset(context.getAssets(), "fonts/" + assetName);
            } else if (fontKey != null && fontKey.startsWith("file:")) {
                File f = new File(fontKey.substring("file:".length()));
                if (f.exists()) base = Typeface.createFromFile(f);
            } else if ("sys:serif".equals(fontKey)) {
                base = Typeface.SERIF;
            } else if ("sys:monospace".equals(fontKey)) {
                base = Typeface.MONOSPACE;
            } else {
                base = Typeface.create("sans-serif", Typeface.BOLD);
            }
        } catch (Exception ignored) {
            base = Typeface.DEFAULT;
        }

        Typeface styled = Typeface.create(base, style);
        CACHE.put(cacheKey, styled);
        return styled;
    }

    public static String importFontUri(Context context, Uri uri, String fallbackName) {
        try {
            File dir = new File(context.getFilesDir(), "custom_fonts");
            if (!dir.exists()) dir.mkdirs();
            String safeName = (fallbackName != null ? fallbackName : "font_" + System.currentTimeMillis())
                    .replaceAll("[^a-zA-Z0-9._-]", "_");
            if (!safeName.toLowerCase().endsWith(".ttf") && !safeName.toLowerCase().endsWith(".otf")) {
                safeName += ".ttf";
            }
            File out = new File(dir, safeName);
            try (InputStream in = context.getContentResolver().openInputStream(uri);
                 FileOutputStream fos = new FileOutputStream(out)) {
                if (in == null) return null;
                byte[] buf = new byte[8192];
                int n;
                while ((n = in.read(buf)) > 0) fos.write(buf, 0, n);
            }
            Typeface test = Typeface.createFromFile(out);
            if (test == null) {
                out.delete();
                return null;
            }
            return "file:" + out.getAbsolutePath();
        } catch (Exception e) {
            return null;
        }
    }
}
