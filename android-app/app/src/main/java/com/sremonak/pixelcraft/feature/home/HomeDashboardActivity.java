package com.sremonak.pixelcraft.feature.home;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.format.DateFormat;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.sremonak.pixelcraft.MainActivity;
import com.sremonak.pixelcraft.core.common.CubeLut;
import com.sremonak.pixelcraft.core.common.MemoryBudget;
import com.sremonak.pixelcraft.core.designsystem.GlassSurfaceLayout;
import com.sremonak.pixelcraft.core.designsystem.LiquidGlassTheme;
import com.sremonak.pixelcraft.core.designsystem.StudioIcons;
import com.sremonak.pixelcraft.core.document.ProjectDocument;
import com.sremonak.pixelcraft.core.rendering.FontVault;
import com.sremonak.pixelcraft.core.rendering.StudioRenderEngine;
import com.sremonak.pixelcraft.core.storage.ProjectRepository;

import java.io.File;
import java.util.Date;
import java.util.List;

/**
 * Liquid Glass Creative Studio Home Dashboard:
 * - Home (Hero card, Crash Recovery, Quick Launchers, Recent Projects, Featured Templates)
 * - Projects (Full .pxc / .pcs Browser with Thumbnails, Rename, Duplicate, SAF Export/Import, Delete)
 * - Templates (Categorized Editable Studio Templates including বাংলা Typography & 3D Luxury)
 * - Assets (Multilingual Font Manager + TTF/OTF Importer, Font Pairings, .cube LUT Vault)
 * - Settings (Liquid Glass Blur Tier, Proxy Cap, Autosave, Memory Diagnostics, Zero-Tracking Pledge)
 */
public class HomeDashboardActivity extends Activity {

    private static final int REQ_IMPORT_PROJECT_BUNDLE = 401;
    private static final int REQ_EXPORT_PROJECT_BUNDLE = 402;
    private static final int REQ_OPEN_PHOTO_QUICK = 403;
    private static final int REQ_IMPORT_FONT = 404;

    private ProjectRepository repository;
    private StudioRenderEngine previewEngine;

    private ScrollView contentScroll;
    private LinearLayout contentContainer;
    private LinearLayout bottomNavRow;

    private int activeTab = 0; // 0=Home, 1=Projects, 2=Templates, 3=Assets, 4=Settings
    private String selectedTemplateCategory = "All";
    private File pendingExportBundleFile = null;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        repository = new ProjectRepository(this);
        previewEngine = new StudioRenderEngine(this);

        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(LiquidGlassTheme.BG_DEEP_GRAPHITE);

        // Subtle ambient studio glow backdrop
        View ambientGlow = new View(this);
        GradientDrawable glowDrawable = new GradientDrawable(
                GradientDrawable.Orientation.TL_BR,
                new int[]{0xFF1A1D25, LiquidGlassTheme.BG_DEEP_GRAPHITE, 0xFF171510}
        );
        ambientGlow.setBackground(glowDrawable);
        root.addView(ambientGlow, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        contentScroll = new ScrollView(this);
        contentScroll.setFillViewport(true);
        contentContainer = new LinearLayout(this);
        contentContainer.setOrientation(LinearLayout.VERTICAL);
        int sidePad = dp(18);
        contentContainer.setPadding(sidePad, dp(22), sidePad, dp(110));
        contentScroll.addView(contentContainer);
        root.addView(contentScroll, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // Floating Liquid Glass Bottom Navigation Capsule
        GlassSurfaceLayout navGlass = new GlassSurfaceLayout(this, 28f, true);
        navGlass.setBackdropSourceView(contentScroll);
        FrameLayout.LayoutParams navLp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(66), Gravity.BOTTOM);
        navLp.setMargins(dp(16), 0, dp(16), dp(14));

        bottomNavRow = new LinearLayout(this);
        bottomNavRow.setOrientation(LinearLayout.HORIZONTAL);
        bottomNavRow.setGravity(Gravity.CENTER);
        bottomNavRow.setPadding(dp(8), dp(6), dp(8), dp(6));
        navGlass.addView(bottomNavRow, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        root.addView(navGlass, navLp);
        setContentView(root);

        rebuildBottomNav();
        renderActiveTab();
    }

    @Override
    protected void onResume() {
        super.onResume();
        renderActiveTab();
    }

    private void rebuildBottomNav() {
        bottomNavRow.removeAllViews();
        String[] labels = new String[]{"Home", "Projects", "Templates", "Assets", "Settings"};
        int[] icons = new int[]{
                StudioIcons.IC_HOME, StudioIcons.IC_PROJECTS,
                StudioIcons.IC_TEMPLATES, StudioIcons.IC_ASSETS, StudioIcons.IC_SETTINGS
        };

        for (int i = 0; i < labels.length; i++) {
            final int tabIdx = i;
            boolean selected = (activeTab == i);
            LinearLayout item = new LinearLayout(this);
            item.setOrientation(LinearLayout.VERTICAL);
            item.setGravity(Gravity.CENTER);
            if (selected) {
                item.setBackground(LiquidGlassTheme.createGlassPill(this, true, 20f));
            }
            int tint = selected ? LiquidGlassTheme.ACCENT_GOLD_BRIGHT : LiquidGlassTheme.TEXT_SECONDARY;

            ImageView iv = new ImageView(this);
            iv.setImageDrawable(StudioIcons.create(this, icons[i], tint, 20f));
            item.addView(iv, new LinearLayout.LayoutParams(dp(22), dp(22)));

            TextView tv = new TextView(this);
            tv.setText(labels[i]);
            tv.setTextSize(10.5f);
            tv.setTextColor(selected ? LiquidGlassTheme.TEXT_PRIMARY : LiquidGlassTheme.TEXT_SECONDARY);
            tv.setTypeface(selected ? LiquidGlassTheme.titleTypeface() : LiquidGlassTheme.labelTypeface());
            item.addView(tv);

            LiquidGlassTheme.attachMicroScaleTouch(item);
            item.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    activeTab = tabIdx;
                    rebuildBottomNav();
                    renderActiveTab();
                    contentScroll.smoothScrollTo(0, 0);
                }
            });
            bottomNavRow.addView(item, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        }
    }

    private void renderActiveTab() {
        contentContainer.removeAllViews();
        switch (activeTab) {
            case 0: buildHomeTab(); break;
            case 1: buildProjectsTab(); break;
            case 2: buildTemplatesTab(); break;
            case 3: buildAssetsTab(); break;
            case 4: buildSettingsTab(); break;
        }
    }

    // =========================================================================
    // TAB 0: HOME DASHBOARD
    // =========================================================================

    private void buildHomeTab() {
        // Brand Header
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);

        LinearLayout titleCol = new LinearLayout(this);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        TextView brand = new TextView(this);
        brand.setText("PixelCraft Studio");
        brand.setTextSize(24f);
        brand.setTypeface(LiquidGlassTheme.titleTypeface());
        brand.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        titleCol.addView(brand);

        TextView sub = new TextView(this);
        sub.setText("v2.0 Pro Creative Suite • 100% Free • Offline");
        sub.setTextSize(12f);
        sub.setTextColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);
        titleCol.addView(sub);
        header.addView(titleCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Button newBtn = new Button(this);
        newBtn.setText("+ Create");
        newBtn.setAllCaps(false);
        newBtn.setTextSize(13f);
        newBtn.setTypeface(LiquidGlassTheme.titleTypeface());
        newBtn.setTextColor(LiquidGlassTheme.BG_DEEP_GRAPHITE);
        newBtn.setBackground(LiquidGlassTheme.createGoldButton(this, 16f));
        newBtn.setPadding(dp(18), 0, dp(18), 0);
        LiquidGlassTheme.attachMicroScaleTouch(newBtn);
        newBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { showNewCanvasPresetDialog(); }
        });
        header.addView(newBtn, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(42)));
        contentContainer.addView(header);

        // Crash Recovery Card (if unsaved session exists!)
        if (repository.hasCrashRecovery()) {
            GlassSurfaceLayout recCard = new GlassSurfaceLayout(this, 18f, true);
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rlp.topMargin = dp(16);
            recCard.setLayoutParams(rlp);
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(16), dp(14), dp(16), dp(14));

            LinearLayout info = new LinearLayout(this);
            info.setOrientation(LinearLayout.VERTICAL);
            TextView rt = new TextView(this);
            rt.setText("Unsaved Session Available");
            rt.setTextColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);
            rt.setTypeface(LiquidGlassTheme.titleTypeface());
            rt.setTextSize(14f);
            info.addView(rt);
            TextView rs = new TextView(this);
            rs.setText("Resume your automatic crash-recovery snapshot right where you left off.");
            rs.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
            rs.setTextSize(11.5f);
            info.addView(rs);
            row.addView(info, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            Button resumeBtn = makeGlassActionBtn("Resume", true);
            resumeBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    Intent i = new Intent(HomeDashboardActivity.this, MainActivity.class);
                    i.putExtra(MainActivity.EXTRA_RESTORE_AUTOSAVE, true);
                    startActivity(i);
                }
            });
            Button discardBtn = makeGlassActionBtn("Dismiss", false);
            discardBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    repository.clearCrashRecovery();
                    renderActiveTab();
                }
            });
            row.addView(discardBtn);
            row.addView(resumeBtn);
            recCard.addView(row);
            contentContainer.addView(recCard);
        }

        // Quick Studio Launchers Card
        addSectionHeader("Quick Start Studios", null, null);
        HorizontalScrollView qScroll = new HorizontalScrollView(this);
        qScroll.setHorizontalScrollBarEnabled(false);
        LinearLayout qRow = new LinearLayout(this);
        qRow.setOrientation(LinearLayout.HORIZONTAL);

        qRow.addView(buildQuickCard("Blank Studio", "Custom / 4K Canvas", StudioIcons.IC_ADD, new View.OnClickListener() {
            @Override public void onClick(View v) { showNewCanvasPresetDialog(); }
        }));
        qRow.addView(buildQuickCard("Photo & Grade", "RAW-style Curves & LUT", StudioIcons.IC_PHOTO_SLIDERS, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Intent pick = new Intent(Intent.ACTION_GET_CONTENT);
                pick.setType("image/*");
                startActivityForResult(Intent.createChooser(pick, "Open Photo in Studio"), REQ_OPEN_PHOTO_QUICK);
            }
        }));
        qRow.addView(buildQuickCard("বাংলা টাইপোগ্রাফি", "যুক্তাক্ষর ও গোল্ড ৩ডি", StudioIcons.IC_TEXT, new View.OnClickListener() {
            @Override public void onClick(View v) { launchEditorWithTemplate(1); }
        }));
        qRow.addView(buildQuickCard("3D Material Lab", "Gold, Chrome & Glass", StudioIcons.IC_CUBE_3D, new View.OnClickListener() {
            @Override public void onClick(View v) { launchEditorWithTemplate(0); }
        }));
        qRow.addView(buildQuickCard("Import .pxc", "Open Project Bundle", StudioIcons.IC_PROJECTS, new View.OnClickListener() {
            @Override public void onClick(View v) { triggerImportBundle(); }
        }));
        qScroll.addView(qRow);
        contentContainer.addView(qScroll);

        // Recent Projects Section
        List<ProjectRepository.ProjectSummary> projects = repository.listSavedProjects();
        addSectionHeader("Recent Projects (" + projects.size() + ")", "View All", new View.OnClickListener() {
            @Override public void onClick(View v) { activeTab = 1; rebuildBottomNav(); renderActiveTab(); }
        });
        if (projects.isEmpty()) {
            GlassSurfaceLayout empty = new GlassSurfaceLayout(this, 16f, false);
            TextView et = new TextView(this);
            et.setText("No saved projects yet. Start a canvas or pick a studio template below — your non-destructive .pxc projects appear here with instant thumbnails.");
            et.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
            et.setTextSize(12.5f);
            et.setPadding(dp(16), dp(16), dp(16), dp(16));
            empty.addView(et);
            contentContainer.addView(empty);
        } else {
            HorizontalScrollView pScroll = new HorizontalScrollView(this);
            pScroll.setHorizontalScrollBarEnabled(false);
            LinearLayout pRow = new LinearLayout(this);
            int limit = Math.min(6, projects.size());
            for (int i = 0; i < limit; i++) {
                pRow.addView(buildCompactProjectCard(projects.get(i)));
            }
            pScroll.addView(pRow);
            contentContainer.addView(pScroll);
        }

        // Featured Studio Templates
        addSectionHeader("Featured Studio Templates", "Explore All", new View.OnClickListener() {
            @Override public void onClick(View v) { activeTab = 2; rebuildBottomNav(); renderActiveTab(); }
        });
        ProjectDocument.StudioTemplate[] templates = ProjectDocument.getTemplateCatalog();
        for (int i = 0; i < Math.min(5, templates.length); i++) {
            contentContainer.addView(buildTemplateRowCard(templates[i]));
        }
    }

    // =========================================================================
    // TAB 1: PROJECTS BROWSER (.pxc & legacy .pcs)
    // =========================================================================

    private void buildProjectsTab() {
        LinearLayout top = new LinearLayout(this);
        top.setGravity(Gravity.CENTER_VERTICAL);
        TextView h = new TextView(this);
        h.setText("Studio Projects");
        h.setTextSize(22f);
        h.setTypeface(LiquidGlassTheme.titleTypeface());
        h.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        top.addView(h, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Button impBtn = makeGlassActionBtn("Import .pxc", false);
        impBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { triggerImportBundle(); }
        });
        Button newBtn = makeGlassActionBtn("+ New", true);
        newBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { showNewCanvasPresetDialog(); }
        });
        top.addView(impBtn);
        top.addView(newBtn);
        contentContainer.addView(top);

        List<ProjectRepository.ProjectSummary> list = repository.listSavedProjects();
        if (list.isEmpty()) {
            TextView tv = new TextView(this);
            tv.setText("You have no saved projects yet. Tap '+ New' or 'Import .pxc' to begin.");
            tv.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
            tv.setPadding(0, dp(28), 0, 0);
            contentContainer.addView(tv);
            return;
        }

        for (final ProjectRepository.ProjectSummary s : list) {
            GlassSurfaceLayout card = new GlassSurfaceLayout(this, 16f, false);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            clp.topMargin = dp(12);
            card.setLayoutParams(clp);

            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(12), dp(12), dp(12), dp(12));

            ImageView thumb = new ImageView(this);
            thumb.setScaleType(ImageView.ScaleType.CENTER_CROP);
            thumb.setBackground(LiquidGlassTheme.createGlassPill(this, false, 10f));
            if (s.thumbnailFile != null && s.thumbnailFile.exists()) {
                Bitmap bm = BitmapFactory.decodeFile(s.thumbnailFile.getAbsolutePath());
                if (bm != null) thumb.setImageBitmap(bm);
            }
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(dp(64), dp(64));
            tlp.rightMargin = dp(12);
            row.addView(thumb, tlp);

            LinearLayout meta = new LinearLayout(this);
            meta.setOrientation(LinearLayout.VERTICAL);
            TextView title = new TextView(this);
            title.setText(s.title);
            title.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
            title.setTypeface(LiquidGlassTheme.titleTypeface());
            title.setTextSize(15f);
            meta.addView(title);

            String dateStr = DateFormat.format("MMM d, yyyy • HH:mm", new Date(s.updatedAtMs)).toString();
            TextView sub = new TextView(this);
            sub.setText(s.canvasWidth + "×" + s.canvasHeight + " • " + s.layerCount + " layers\n" + dateStr);
            sub.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
            sub.setTextSize(11.5f);
            meta.addView(sub);
            row.addView(meta, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            Button openBtn = makeGlassActionBtn("Open", true);
            openBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openSavedProject(s.file);
                }
            });
            Button menuBtn = makeGlassActionBtn("Manage", false);
            menuBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showProjectManageMenu(s);
                }
            });
            row.addView(menuBtn);
            row.addView(openBtn);
            card.addView(row);
            contentContainer.addView(card);
        }
    }

    // =========================================================================
    // TAB 2: TEMPLATES CATALOG
    // =========================================================================

    private void buildTemplatesTab() {
        TextView h = new TextView(this);
        h.setText("Editable Studio Templates");
        h.setTextSize(22f);
        h.setTypeface(LiquidGlassTheme.titleTypeface());
        h.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        contentContainer.addView(h);

        String[] cats = new String[]{"All", "বাংলা (Bengali)", "3D & Luxury", "Liquid Glass", "Social & Video", "Poster & Art", "Logo & Vector"};
        HorizontalScrollView catScroll = new HorizontalScrollView(this);
        catScroll.setHorizontalScrollBarEnabled(false);
        catScroll.setPadding(0, dp(12), 0, dp(8));
        LinearLayout catRow = new LinearLayout(this);
        for (final String c : cats) {
            boolean active = c.equals(selectedTemplateCategory);
            Button pill = makeGlassActionBtn(c, active);
            pill.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    selectedTemplateCategory = c;
                    renderActiveTab();
                }
            });
            catRow.addView(pill);
        }
        catScroll.addView(catRow);
        contentContainer.addView(catScroll);

        for (ProjectDocument.StudioTemplate t : ProjectDocument.getTemplateCatalog()) {
            if (!"All".equals(selectedTemplateCategory) && !t.category.equals(selectedTemplateCategory)) {
                continue;
            }
            contentContainer.addView(buildTemplateRowCard(t));
        }
    }

    // =========================================================================
    // TAB 3: ASSETS, BENGALI FONTS & LUT VAULT
    // =========================================================================

    private void buildAssetsTab() {
        LinearLayout top = new LinearLayout(this);
        top.setGravity(Gravity.CENTER_VERTICAL);
        TextView h = new TextView(this);
        h.setText("Fonts, Pairings & LUT Vault");
        h.setTextSize(22f);
        h.setTypeface(LiquidGlassTheme.titleTypeface());
        h.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        top.addView(h, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Button addFont = makeGlassActionBtn("+ Import TTF/OTF", true);
        addFont.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Intent i = new Intent(Intent.ACTION_GET_CONTENT);
                i.setType("*/*");
                startActivityForResult(Intent.createChooser(i, "Select .ttf or .otf Font"), REQ_IMPORT_FONT);
            }
        });
        top.addView(addFont);
        contentContainer.addView(top);

        addSectionHeader("Bundled SIL OFL & Custom Fonts", null, null);
        List<FontVault.FontEntry> fonts = FontVault.listAvailableFonts(this);
        for (FontVault.FontEntry fe : fonts) {
            GlassSurfaceLayout card = new GlassSurfaceLayout(this, 14f, false);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = dp(8);
            card.setLayoutParams(lp);
            LinearLayout col = new LinearLayout(this);
            col.setOrientation(LinearLayout.VERTICAL);
            col.setPadding(dp(14), dp(12), dp(14), dp(12));

            TextView name = new TextView(this);
            name.setText(fe.displayName + "  [" + fe.scriptTag + "]");
            name.setTextColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);
            name.setTextSize(11.5f);
            col.addView(name);

            TextView sample = new TextView(this);
            sample.setText(fe.samplePreview);
            sample.setTextSize(20f);
            sample.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
            Typeface tf = FontVault.resolve(this, fe.key, false, false);
            sample.setTypeface(tf);
            col.addView(sample);

            card.addView(col);
            contentContainer.addView(card);
        }

        addSectionHeader("Built-In 3D Cinema LUTs (.cube Engine)", null, null);
        for (int i = 1; i < CubeLut.BUILTIN_LUT_NAMES.length; i++) {
            GlassSurfaceLayout lc = new GlassSurfaceLayout(this, 12f, false);
            LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            llp.topMargin = dp(6);
            lc.setLayoutParams(llp);
            TextView tv = new TextView(this);
            tv.setText("LUT 0" + i + " • " + CubeLut.BUILTIN_LUT_NAMES[i] + "  (17³ Trilinear)");
            tv.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
            tv.setTextSize(13f);
            tv.setPadding(dp(14), dp(12), dp(14), dp(12));
            lc.addView(tv);
            contentContainer.addView(lc);
        }
    }

    // =========================================================================
    // TAB 4: SETTINGS, LIQUID GLASS TIER & MEMORY DIAGNOSTICS
    // =========================================================================

    private void buildSettingsTab() {
        TextView h = new TextView(this);
        h.setText("Workspace & Compatibility");
        h.setTextSize(22f);
        h.setTypeface(LiquidGlassTheme.titleTypeface());
        h.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        contentContainer.addView(h);

        // 1. Liquid Glass Quality & Blur Tier
        addSectionHeader("Liquid Glass Visual Mode", null, null);
        final String[] glassModes = new String[]{
                "Auto Adaptive (Recommended)",
                "Full Frosted Blur",
                "Translucent Specular Lite",
                "High-Contrast Solid (No Blur / Accessible)"
        };
        int curMode = LiquidGlassTheme.getGlassMode(this);
        for (int i = 0; i < glassModes.length; i++) {
            final int mIdx = i;
            Button b = makeFullWidthToggleRow(glassModes[i], curMode == i);
            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    LiquidGlassTheme.setGlassMode(HomeDashboardActivity.this, mIdx);
                    rebuildBottomNav();
                    renderActiveTab();
                }
            });
            contentContainer.addView(b);
        }

        // 2. Preview Proxy Tier
        addSectionHeader("Interactive Preview Proxy Cap", null, null);
        final String[] proxyLabels = new String[]{
                "Auto Memory Tier (" + MemoryBudget.getPreviewProxyMaxDim(this) + "px)",
                "960p Eco (Low-RAM Safe)",
                "1440p Balanced Studio",
                "1920p Ultra Crisp"
        };
        int curProxy = LiquidGlassTheme.getProxyTier(this);
        for (int i = 0; i < proxyLabels.length; i++) {
            final int pIdx = i;
            Button b = makeFullWidthToggleRow(proxyLabels[i], curProxy == i);
            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    LiquidGlassTheme.setProxyTier(HomeDashboardActivity.this, pIdx);
                    renderActiveTab();
                }
            });
            contentContainer.addView(b);
        }

        // 3. Workflow Preferences
        addSectionHeader("Editor Defaults", null, null);
        final boolean auto = LiquidGlassTheme.isAutosaveEnabled(this);
        Button autoBtn = makeFullWidthToggleRow("Background Autosave & Crash Recovery: " + (auto ? "ON" : "OFF"), auto);
        autoBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LiquidGlassTheme.setAutosaveEnabled(HomeDashboardActivity.this, !auto);
                renderActiveTab();
            }
        });
        contentContainer.addView(autoBtn);

        final boolean snap = LiquidGlassTheme.isSnapDefault(this);
        Button snapBtn = makeFullWidthToggleRow("Smart Magnetic Snap Guides: " + (snap ? "ON" : "OFF"), snap);
        snapBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                LiquidGlassTheme.setSnapDefault(HomeDashboardActivity.this, !snap);
                renderActiveTab();
            }
        });
        contentContainer.addView(snapBtn);

        // 4. Device Compatibility & Memory Diagnostics
        addSectionHeader("Device & Memory Diagnostics", null, null);
        GlassSurfaceLayout diag = new GlassSurfaceLayout(this, 16f, false);
        LinearLayout dCol = new LinearLayout(this);
        dCol.setOrientation(LinearLayout.VERTICAL);
        dCol.setPadding(dp(16), dp(14), dp(16), dp(14));

        long maxMb = MemoryBudget.getMaxHeapBytes() / (1024L * 1024L);
        long freeMb = MemoryBudget.getAvailableHeapBytes() / (1024L * 1024L);
        int[] max4k = MemoryBudget.resolveSafeDimensions(3840, 2160);

        TextView dText = new TextView(this);
        dText.setText("Android SDK: API " + Build.VERSION.SDK_INT + " (" + Build.MODEL + ")\n"
                + "Max JVM/ART Heap: " + maxMb + " MB  (Available: " + freeMb + " MB)\n"
                + "Low-RAM Tier: " + (MemoryBudget.isLowRamDevice(this) ? "Yes (Eco Protected)" : "Standard / Pro") + "\n"
                + "Max Safe UHD Export: " + max4k[0] + "×" + max4k[1] + "\n"
                + "Privacy Audit: Zero Ads • Zero Analytics • Zero Internet Permission");
        dText.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        dText.setTextSize(12.5f);
        dCol.addView(dText);
        diag.addView(dCol);
        contentContainer.addView(diag);
    }

    // =========================================================================
    // Dialogs, Helpers & Intent Dispatch
    // =========================================================================

    private void showNewCanvasPresetDialog() {
        final String[] presets = new String[]{
                "1280 × 1280  (1:1 Studio Square)",
                "1920 × 1080  (16:9 YouTube / HD)",
                "1080 × 1920  (9:16 Story / Reel)",
                "1080 × 1350  (4:5 Editorial Portrait)",
                "2560 × 1440  (2K QHD Poster)",
                "3840 × 2160  (4K UHD Master)"
        };
        final int[][] dims = new int[][]{
                {1280, 1280}, {1920, 1080}, {1080, 1920},
                {1080, 1350}, {2560, 1440}, {3840, 2160}
        };
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Create New Studio Canvas")
                .setItems(presets, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        Intent i = new Intent(HomeDashboardActivity.this, MainActivity.class);
                        i.putExtra(MainActivity.EXTRA_NEW_WIDTH, dims[which][0]);
                        i.putExtra(MainActivity.EXTRA_NEW_HEIGHT, dims[which][1]);
                        startActivity(i);
                    }
                })
                .show();
    }

    private void launchEditorWithTemplate(int templateId) {
        Intent i = new Intent(this, MainActivity.class);
        i.putExtra(MainActivity.EXTRA_TEMPLATE_ID, templateId);
        startActivity(i);
    }

    private void openSavedProject(File file) {
        Intent i = new Intent(this, MainActivity.class);
        i.putExtra(MainActivity.EXTRA_PROJECT_PATH, file.getAbsolutePath());
        startActivity(i);
    }

    private void triggerImportBundle() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        startActivityForResult(Intent.createChooser(i, "Import .pxc or .pcs Project"), REQ_IMPORT_PROJECT_BUNDLE);
    }

    private void showProjectManageMenu(final ProjectRepository.ProjectSummary summary) {
        String[] actions = new String[]{
                "Rename Project",
                "Duplicate Project",
                "Export Portable .pxc Bundle",
                "Delete Project"
        };
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle(summary.title)
                .setItems(actions, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        if (which == 0) {
                            final EditText input = new EditText(HomeDashboardActivity.this);
                            input.setText(summary.title);
                            new AlertDialog.Builder(HomeDashboardActivity.this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                                    .setTitle("Rename Project")
                                    .setView(input)
                                    .setPositiveButton("Save", new DialogInterface.OnClickListener() {
                                        @Override
                                        public void onClick(DialogInterface di, int w) {
                                            try {
                                                String nt = input.getText().toString().trim();
                                                if (!nt.isEmpty()) {
                                                    repository.renameProject(summary, nt, previewEngine);
                                                    renderActiveTab();
                                                }
                                            } catch (Exception e) {
                                                Toast.makeText(HomeDashboardActivity.this, "Rename failed", Toast.LENGTH_SHORT).show();
                                            }
                                        }
                                    })
                                    .setNegativeButton("Cancel", null)
                                    .show();
                        } else if (which == 1) {
                            try {
                                repository.duplicateProject(summary, previewEngine);
                                renderActiveTab();
                                Toast.makeText(HomeDashboardActivity.this, "Project duplicated", Toast.LENGTH_SHORT).show();
                            } catch (Exception e) {
                                Toast.makeText(HomeDashboardActivity.this, "Duplicate failed", Toast.LENGTH_SHORT).show();
                            }
                        } else if (which == 2) {
                            pendingExportBundleFile = summary.file;
                            Intent exp = new Intent(Intent.ACTION_CREATE_DOCUMENT);
                            exp.addCategory(Intent.CATEGORY_OPENABLE);
                            exp.setType("application/octet-stream");
                            exp.putExtra(Intent.EXTRA_TITLE, summary.title.replaceAll("[^a-zA-Z0-9._-]", "_") + ".pxc");
                            startActivityForResult(exp, REQ_EXPORT_PROJECT_BUNDLE);
                        } else if (which == 3) {
                            repository.deleteProject(summary);
                            renderActiveTab();
                        }
                    }
                })
                .show();
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData();

        if (requestCode == REQ_IMPORT_PROJECT_BUNDLE) {
            try {
                ProjectDocument imported = repository.importBundleFromSafUri(uri, previewEngine);
                Toast.makeText(this, "Imported: " + imported.projectTitle, Toast.LENGTH_SHORT).show();
                renderActiveTab();
            } catch (Exception e) {
                Toast.makeText(this, "Import error: " + e.getMessage(), Toast.LENGTH_LONG).show();
            }
        } else if (requestCode == REQ_EXPORT_PROJECT_BUNDLE && pendingExportBundleFile != null) {
            try {
                repository.exportBundleToSafUri(pendingExportBundleFile, uri);
                Toast.makeText(this, "Exported portable .pxc bundle!", Toast.LENGTH_SHORT).show();
            } catch (Exception e) {
                Toast.makeText(this, "Bundle export error: " + e.getMessage(), Toast.LENGTH_LONG).show();
            }
        } else if (requestCode == REQ_OPEN_PHOTO_QUICK) {
            Intent i = new Intent(this, MainActivity.class);
            i.setAction(Intent.ACTION_EDIT);
            i.setData(uri);
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            startActivity(i);
        } else if (requestCode == REQ_IMPORT_FONT) {
            String key = FontVault.importFontUri(this, uri, uri.getLastPathSegment());
            if (key != null) {
                Toast.makeText(this, "Custom font added to Studio Vault!", Toast.LENGTH_SHORT).show();
                renderActiveTab();
            } else {
                Toast.makeText(this, "Invalid .ttf / .otf font file", Toast.LENGTH_SHORT).show();
            }
        }
    }

    // =========================================================================
    // UI Component Builders
    // =========================================================================

    private void addSectionHeader(String title, String actionLabel, View.OnClickListener onAction) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, dp(20), 0, dp(8));

        TextView tv = new TextView(this);
        tv.setText(title);
        tv.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        tv.setTypeface(LiquidGlassTheme.titleTypeface());
        tv.setTextSize(15.5f);
        row.addView(tv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        if (actionLabel != null && onAction != null) {
            TextView act = new TextView(this);
            act.setText(actionLabel + " →");
            act.setTextColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);
            act.setTextSize(12.5f);
            act.setOnClickListener(onAction);
            row.addView(act);
        }
        contentContainer.addView(row);
    }

    private View buildQuickCard(String title, String subtitle, int iconId, View.OnClickListener click) {
        GlassSurfaceLayout card = new GlassSurfaceLayout(this, 18f, false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(148), dp(112));
        lp.rightMargin = dp(10);
        card.setLayoutParams(lp);

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(14), dp(14), dp(14), dp(14));

        ImageView ic = new ImageView(this);
        ic.setImageDrawable(StudioIcons.create(this, iconId, LiquidGlassTheme.ACCENT_GOLD_BRIGHT, 22f));
        col.addView(ic, new LinearLayout.LayoutParams(dp(26), dp(26)));

        View spacer = new View(this);
        col.addView(spacer, new LinearLayout.LayoutParams(1, 0, 1f));

        TextView tt = new TextView(this);
        tt.setText(title);
        tt.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        tt.setTypeface(LiquidGlassTheme.titleTypeface());
        tt.setTextSize(13.5f);
        col.addView(tt);

        TextView st = new TextView(this);
        st.setText(subtitle);
        st.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        st.setTextSize(10.5f);
        col.addView(st);

        card.addView(col);
        LiquidGlassTheme.attachMicroScaleTouch(card);
        card.setOnClickListener(click);
        return card;
    }

    private View buildCompactProjectCard(final ProjectRepository.ProjectSummary s) {
        GlassSurfaceLayout card = new GlassSurfaceLayout(this, 16f, false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(156), ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.rightMargin = dp(10);
        card.setLayoutParams(lp);

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(10), dp(10), dp(10), dp(12));

        ImageView iv = new ImageView(this);
        iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
        iv.setBackground(LiquidGlassTheme.createGlassPill(this, false, 10f));
        if (s.thumbnailFile != null && s.thumbnailFile.exists()) {
            Bitmap bm = BitmapFactory.decodeFile(s.thumbnailFile.getAbsolutePath());
            if (bm != null) iv.setImageBitmap(bm);
        }
        col.addView(iv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(104)));

        TextView t = new TextView(this);
        t.setText(s.title);
        t.setSingleLine(true);
        t.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        t.setTypeface(LiquidGlassTheme.titleTypeface());
        t.setTextSize(13f);
        t.setPadding(0, dp(8), 0, 0);
        col.addView(t);

        TextView meta = new TextView(this);
        meta.setText(s.canvasWidth + "×" + s.canvasHeight + " • " + s.layerCount + "L");
        meta.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        meta.setTextSize(10.5f);
        col.addView(meta);

        card.addView(col);
        LiquidGlassTheme.attachMicroScaleTouch(card);
        card.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { openSavedProject(s.file); }
        });
        return card;
    }

    private View buildTemplateRowCard(final ProjectDocument.StudioTemplate t) {
        GlassSurfaceLayout card = new GlassSurfaceLayout(this, 16f, false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(10);
        card.setLayoutParams(lp);

        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(14), dp(14), dp(14), dp(14));

        View dot = new View(this);
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.OVAL);
        gd.setColor(t.badgeColor);
        dot.setBackground(gd);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(dp(14), dp(14));
        dlp.rightMargin = dp(12);
        row.addView(dot, dlp);

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        TextView cat = new TextView(this);
        cat.setText(t.category.toUpperCase());
        cat.setTextColor(LiquidGlassTheme.ACCENT_GOLD_BRIGHT);
        cat.setTextSize(10f);
        col.addView(cat);

        TextView tt = new TextView(this);
        tt.setText(t.title);
        tt.setTextColor(LiquidGlassTheme.TEXT_PRIMARY);
        tt.setTypeface(LiquidGlassTheme.titleTypeface());
        tt.setTextSize(15f);
        col.addView(tt);

        TextView st = new TextView(this);
        st.setText(t.subtitle);
        st.setTextColor(LiquidGlassTheme.TEXT_SECONDARY);
        st.setTextSize(11.5f);
        col.addView(st);
        row.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Button useBtn = makeGlassActionBtn("Open", true);
        useBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { launchEditorWithTemplate(t.id); }
        });
        row.addView(useBtn);
        card.addView(row);
        return card;
    }

    private Button makeGlassActionBtn(String text, boolean goldActive) {
        Button b = new Button(this);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(12f);
        b.setTextColor(goldActive ? LiquidGlassTheme.ACCENT_GOLD_BRIGHT : LiquidGlassTheme.TEXT_PRIMARY);
        b.setBackground(LiquidGlassTheme.createGlassPill(this, goldActive, 12f));
        b.setPadding(dp(12), 0, dp(12), 0);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(36));
        lp.leftMargin = dp(6);
        b.setLayoutParams(lp);
        LiquidGlassTheme.attachMicroScaleTouch(b);
        return b;
    }

    private Button makeFullWidthToggleRow(String text, boolean active) {
        Button b = new Button(this);
        b.setText((active ? "●  " : "○  ") + text);
        b.setAllCaps(false);
        b.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        b.setTextSize(13f);
        b.setTextColor(active ? LiquidGlassTheme.ACCENT_GOLD_BRIGHT : LiquidGlassTheme.TEXT_PRIMARY);
        b.setBackground(LiquidGlassTheme.createGlassPill(this, active, 14f));
        b.setPadding(dp(16), 0, dp(16), 0);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(46));
        lp.topMargin = dp(6);
        b.setLayoutParams(lp);
        return b;
    }

    private int dp(float val) {
        return LiquidGlassTheme.dp(this, val);
    }
}
