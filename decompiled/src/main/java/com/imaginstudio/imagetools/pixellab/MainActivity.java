package com.imaginstudio.imagetools.pixellab;

import android.animation.Animator;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.AssetManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.RectF;
import android.media.MediaScannerConnection;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Parcel;
import android.provider.Settings;
import android.text.Html;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.AutoCompleteTextView;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.core.content.FileProvider;
import androidx.core.graphics.Insets;
import androidx.core.view.GravityCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.android.billingclient.api.AcknowledgePurchaseParams;
import com.android.billingclient.api.BillingClient;
import com.android.billingclient.api.BillingClientStateListener;
import com.android.billingclient.api.BillingFlowParams;
import com.android.billingclient.api.BillingResult;
import com.android.billingclient.api.PendingPurchasesParams;
import com.android.billingclient.api.ProductDetails;
import com.android.billingclient.api.ProductDetailsResponseListener;
import com.android.billingclient.api.Purchase;
import com.android.billingclient.api.PurchasesResponseListener;
import com.android.billingclient.api.PurchasesUpdatedListener;
import com.android.billingclient.api.QueryProductDetailsParams;
import com.android.billingclient.api.QueryProductDetailsResult;
import com.android.billingclient.api.QueryPurchasesParams;
import com.arasthel.asyncjob.AsyncJob;
import com.google.android.exoplayer2.C;
import com.google.android.gms.ads.AdRequest;
import com.google.android.gms.ads.LoadAdError;
import com.google.android.gms.ads.MobileAds;
import com.google.android.gms.ads.interstitial.InterstitialAd;
import com.google.android.gms.ads.interstitial.InterstitialAdLoadCallback;
import com.google.android.ump.ConsentInformation;
import com.google.android.ump.ConsentRequestParameters;
import com.google.android.ump.FormError;
import com.google.android.ump.UserMessagingPlatform;
import com.google.android.vending.licensing.AESObfuscator;
import com.google.android.vending.licensing.LicenseChecker;
import com.google.android.vending.licensing.LicenseCheckerCallback;
import com.google.android.vending.licensing.ServerManagedPolicy;
import com.gun0912.tedpermission.PermissionListener;
import com.gun0912.tedpermission.normal.TedPermission;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.GridPanel;
import com.imaginstudio.imagetools.pixellab.Image.BackgroundImageHolder;
import com.imaginstudio.imagetools.pixellab.Image.CropInfo;
import com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog;
import com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.ImageInfo.displayInfo;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BmpPathMasks;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ColorPickerTool;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.PerspectiveTool;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapesCreator;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.controls.ControlsHolder;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.controls.optionExpand;
import com.imaginstudio.imagetools.pixellab.controls.widgets.CustomTextMenu;
import com.imaginstudio.imagetools.pixellab.controls.widgets.EraseBitmapDialog;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_label;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui;
import com.imaginstudio.imagetools.pixellab.effects.noise_bg;
import com.imaginstudio.imagetools.pixellab.effects.stripes_bg;
import com.imaginstudio.imagetools.pixellab.effects.vignette_fg;
import com.imaginstudio.imagetools.pixellab.font.fontDialogFragment;
import com.imaginstudio.imagetools.pixellab.imageSizeDialog;
import com.imaginstudio.imagetools.pixellab.layers.LayersHolder;
import com.imaginstudio.imagetools.pixellab.projectsBrowser;
import com.imaginstudio.imagetools.pixellab.stylesBrowser;
import com.imaginstudio.imagetools.pixellab.textContainer;
import com.imaginstudio.imagetools.pixellab.textEditorDialog;
import com.imaginstudio.imagetools.pixellab.undo.History;
import com.imaginstudio.imagetools.pixellab.undo.HistoryType;
import com.imaginstudio.imagetools.pixellab.undo.UndoOperation;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.ref.WeakReference;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONException;
import org.json.JSONObject;

public class MainActivity extends AppCompatActivity implements LayersHolder.OnButtonsListener, History.OnHistoryListener, textContainer.OnSelectionChangedListener, GridPanel.OnGridUpdated {
    private static final String BASE64_PUBLIC_KEY = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAhhFt48jv897bNBrpZNrTWyO28s4XGWL+DRoKlpd7CfUu4r228P6d5RR8tyoU0PJqil2PjJS+5Sic/NOqFrfY2kby9D4gsKPxotNSQLVt1HVUQuMY1dfpbU3vUVwMsVHKmAJ+0tSDg0KBkEihD+kFoAC1iWhF0HMSWZXvJJhNuSCzuy6BzwnJNvTJPOqebSWqfTjGHCujxEncj2xazL5vYmlUllYzWKEDffuXeJtu9gT51QpM4QQuI1eW0KN5pmh0cXzlomb691Myue08XUCvmZ6qsbyMSK6HJoVpVUxXKFwpcCIXSYSEfkwioGTrMlysXavTu/3Xft2+hfcwkT5qYQIDAQAB";
    public static final int BROWSE_QUOTES = 12;
    private static final String EXITED_BY_USER = "exitedByUser";
    public static final int GET_IMAGE_BG_GALLERY = 13;
    public static final int GET_IMAGE_SHAPE_TEXTURE_GALLERY = 45;
    public static final int GET_IMAGE_TEXT_TEXTURE_GALLERY = 19;
    public static final int GET_IMPORT_SHAPE_GALLERY = 20;
    public static final int GET_IMPORT_SHAPE_GALLERY_EDIT = 21;
    public static final String PERSISTED_STATE = "persistedState";
    static final int REQUEST_IMAGE_CAPTURE = 16;
    private static final byte[] SALT = "vzK=L1M+{A[!AxH-Lt]0A_,BaJ}>tW>@oHOB`.^3EAG6_gr+ao?y;nQuIssh?-E".getBytes();
    private static final String USER_IN_EU = "1X1EQoF";
    private static final String USER_PREMIUM = "Ax3Rf3";
    public static displayInfo helperClass;
    private static Context smContext;
    CustomTextMenu addNewMenu = null;
    public ArrowPanel arrowPanel;
    /* access modifiers changed from: private */
    public Handler autoSaveHandler;
    /* access modifiers changed from: private */
    public long autoSaveInterval = 25000;
    Runnable autoSaveRunnable = new Runnable() {
        public void run() {
            int i = 1;
            try {
                if (MainActivity.this.history.hasHistory() && MainActivity.this.history.shouldAutoSave()) {
                    AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() {
                        public void doOnBackground() {
                            try {
                                MainActivity.this.autoSave();
                                MainActivity.this.history.autoSaveDone();
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        }
                    });
                    i = 2;
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                MainActivity.this.autoSaveHandler.postDelayed(MainActivity.this.autoSaveRunnable, MainActivity.this.autoSaveInterval * ((long) i));
            }
        }
    };
    public BezierPanel bezierPanel;
    public BackgroundImageHolder bg_layout;
    boolean billingClientConnected = false;
    public ColorPickerTool colorPickerTool;
    private ConsentInformation consentInformation;
    LinearLayout content;
    private int currentAction = 1000;
    /* access modifiers changed from: private */
    public String currentProjectDir = null;
    int displayHeight = 0;
    int displayWidth = 0;
    public DrawingPanel drawingPanel;
    View exitFScreen = null;
    private boolean exitedByUser = true;
    /* access modifiers changed from: private */
    public ControlsHolder fragmentTools;
    public GridPanel gridPanel;
    boolean hiddenNonModal = false;
    public History history = new History(this);
    Bundle instanceState = null;
    boolean isFullscreen = false;
    private final AtomicBoolean isMobileAdsInitializeCalled = new AtomicBoolean(false);
    private View.OnTouchListener layerHandleListener = new View.OnTouchListener() {
        float dX;
        float minX = -10.0f;
        float previousX;

        public boolean onTouch(View view, MotionEvent motionEvent) {
            float rawX = motionEvent.getRawX();
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.previousX = rawX;
                this.dX = 0.0f;
                this.minX = (MainActivity.this.layersLayoutWidth - ((float) MainActivity.this.layersHandle.getWidth())) * -1.0f;
                return true;
            } else if (actionMasked != 2) {
                return true;
            } else {
                this.dX = rawX - this.previousX;
                this.previousX = rawX;
                MainActivity.this.layersLayout.setX(Math.max(this.minX, Math.min(0.0f, MainActivity.this.layersLayout.getX() + this.dX)));
                if (MainActivity.this.layersLayout.getAlpha() == 1.0f || !MainActivity.this.minimizedLayersForAction) {
                    return true;
                }
                MainActivity.this.layersLayout.setAlpha(1.0f);
                return true;
            }
        }
    };
    ImageButton layersHandle;
    LayersHolder layersHolder;
    LinearLayout layersLayout;
    /* access modifiers changed from: private */
    public float layersLayoutWidth = 10.0f;
    boolean loadedContent = false;
    private BillingClient mBillingClient;
    /* access modifiers changed from: private */
    public LicenseChecker mChecker;
    /* access modifiers changed from: private */
    public Context mContext;
    File mCurrentPhotoFile;
    private List<WeakReference<Fragment>> mFragments = new ArrayList();
    InterstitialAd mInterstitialAd;
    private LicenseCheckerCallback mLicenseCheckerCallback;
    CustomTextMenu mainMenu = null;
    /* access modifiers changed from: private */
    public boolean minimizedLayersForAction;
    boolean openedQuotes = false;
    public PerspectiveTool perspectiveTool;
    /* access modifiers changed from: private */
    public ProductDetails premiumProductDetails;
    View previewContainer;
    RelativeLayout previewPanel;
    Runnable queryPurchasesRunnable = new MainActivity$$ExternalSyntheticLambda9(this);
    PopupWindow quickMultipleMenu = null;
    PopupWindow quickShapeMenu = null;
    PopupWindow quickTextMenu = null;
    public noise_bg quoteEffect;
    Resources rsc;
    CustomTextMenu saveMenu = null;
    public ShapesCreator shapesCreatorTool;
    public stripes_bg stripesEffect;
    public textContainer textContain;
    PopupWindow textStylesMenu = null;
    TinyDB tinydb;
    View toolsPanel = null;
    View topBar = null;
    public CurrImage usedImage = null;
    public vignette_fg vignetteEffect;
    FrameLayout workingArea;
    public ZoomButton zoomButton;
    public ZoomWidget zoomWidget;

    enum ResOp {
        persist,
        fixAbsolute
    }

    /* access modifiers changed from: package-private */
    public void donePressed() {
    }

    /* access modifiers changed from: package-private */
    public void fontApplied() {
    }

    public void objectTouch() {
    }

    public void onObjectZChanged(String str, int i) {
    }

    /* access modifiers changed from: protected */
    public void onDestroy() {
        super.onDestroy();
        this.mChecker.onDestroy();
        stopAutoSave();
    }

    public boolean isOptionExpandOpen() {
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        return (supportFragmentManager.getBackStackEntryCount() == 0 || supportFragmentManager.findFragmentByTag("option_expand") == null) ? false : true;
    }

    public void optionExpandCancelAction() {
        optionExpand optionexpand = (optionExpand) getSupportFragmentManager().findFragmentByTag("option_expand");
        if (optionexpand != null) {
            optionexpand.doCancelAction();
        }
    }

    public void undoAddLastHistory() {
        this.history.undoAddLastStep();
    }

    public void onBackPressed() {
        if (getSupportFragmentManager().getBackStackEntryCount() == 0) {
            new AlertDialog.Builder(this).setMessage(R.string.exit_confirm).setTitle(R.string.confirm_operation).setNegativeButton(17039369, (DialogInterface.OnClickListener) null).setPositiveButton(17039379, new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.this.tinydb.putBoolean(MainActivity.EXITED_BY_USER, true);
                    MainActivity.super.onBackPressed();
                }
            }).show();
        } else if (this.currentAction < 0) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this);
            builder.setTitle(getString(R.string.operation_confirmation));
            builder.setMessage(R.string.confirm_stop_op);
            builder.setPositiveButton(getApplicationContext().getString(17039379), new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.super.onBackPressed();
                }
            });
            builder.setNegativeButton(getApplicationContext().getString(17039369), (DialogInterface.OnClickListener) null);
            builder.show();
        } else {
            super.onBackPressed();
        }
    }

    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i != 82) {
            return super.onKeyDown(i, keyEvent);
        }
        View findViewById = findViewById(R.id.action_menu);
        if (findViewById == null || this.hiddenNonModal) {
            return true;
        }
        findViewById.performClick();
        return true;
    }

    /* access modifiers changed from: package-private */
    public void checkPermissionsAndDo(final Runnable runnable) {
        if (Build.VERSION.SDK_INT < 33) {
            AnonymousClass4 r0 = new PermissionListener() {
                public void onPermissionGranted() {
                    Runnable runnable = runnable;
                    if (runnable != null) {
                        runnable.run();
                    }
                }

                public void onPermissionDenied(List<String> list) {
                    Toast.makeText(MainActivity.this, R.string.permission_denied, 0).show();
                }
            };
            try {
                new TedPermission();
                ((TedPermission.Builder) ((TedPermission.Builder) ((TedPermission.Builder) TedPermission.create().setPermissionListener(r0)).setDeniedMessage((int) R.string.denied_message)).setPermissions("android.permission.WRITE_EXTERNAL_STORAGE")).check();
            } catch (Error | Exception unused) {
            }
        } else if (runnable != null) {
            runnable.run();
        }
    }

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        try {
            supportRequestWindowFeature(1);
            getWindow().setFlags(1024, 1024);
        } catch (Exception unused) {
        }
        this.mContext = this;
        Bundle state = getState(bundle);
        Log.d("Test", "mylog context.getFilesDir(): " + getApplicationContext().getFilesDir());
        deleteAppFiles();
        super.onCreate(state);
        if (state != null) {
            this.mCurrentPhotoFile = (File) state.getSerializable("currPath");
        }
        TinyDB tinyDB = new TinyDB(getApplicationContext());
        this.tinydb = tinyDB;
        this.exitedByUser = tinyDB.getBoolean(EXITED_BY_USER, true);
        if (state != null && !state.getBoolean(appStateConstants.INVALID_BUNDLE)) {
            this.instanceState = state;
        } else if (this.exitedByUser) {
            AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() {
                public void doOnBackground() {
                    MainActivity.trimCache();
                }
            });
        }
        this.rsc = getResources();
        setContentView((int) R.layout.activity_main);
        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.content), new MainActivity$$ExternalSyntheticLambda1());
        ConsentRequestParameters build = new ConsentRequestParameters.Builder().setTagForUnderAgeOfConsent(false).build();
        ConsentInformation consentInformation2 = UserMessagingPlatform.getConsentInformation(this);
        this.consentInformation = consentInformation2;
        consentInformation2.requestConsentInfoUpdate(this, build, new MainActivity$$ExternalSyntheticLambda2(this), new MainActivity$$ExternalSyntheticLambda3());
        if (this.consentInformation.canRequestAds()) {
            initializeMobileAdsSdk();
        }
        requestNewInterstitial();
        this.toolsPanel = findViewById(R.id.toolsPanel);
        this.topBar = findViewById(R.id.main_topBar);
        View findViewById = findViewById(R.id.exit_fscreen);
        this.exitFScreen = findViewById;
        findViewById.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                MainActivity.this.toggleFullscreen();
            }
        });
        ImageButton imageButton = (ImageButton) findViewById(R.id.quick_delete_action);
        ImageButton imageButton2 = (ImageButton) findViewById(R.id.quick_edit_action);
        imageButton.setColorFilter(ContextCompat.getColor(getApplicationContext(), R.color.actionbar_color));
        imageButton2.setColorFilter(ContextCompat.getColor(getApplicationContext(), R.color.actionbar_color));
        imageButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                MainActivity.this.deleteCurrObject();
            }
        });
        loadQuickMenus();
        imageButton2.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                History.ComponentType currentSelectedType = MainActivity.this.textContain.getCurrentSelectedType();
                if (currentSelectedType != null) {
                    if (currentSelectedType == History.ComponentType.text && MainActivity.this.quickTextMenu != null) {
                        MainActivity.this.quickTextMenu.showAsDropDown(view);
                    } else if (currentSelectedType == History.ComponentType.shape && MainActivity.this.quickShapeMenu != null) {
                        MainActivity.this.quickShapeMenu.showAsDropDown(view);
                    }
                }
            }
        });
        this.content = (LinearLayout) findViewById(R.id.content);
        this.workingArea = (FrameLayout) findViewById(R.id.workingArea);
        this.previewPanel = (RelativeLayout) findViewById(R.id.previewPanel);
        this.previewContainer = findViewById(R.id.preview);
        this.bg_layout = (BackgroundImageHolder) findViewById(R.id.bg_holder);
        CurrImage currImage = new CurrImage(1, 1, -1);
        this.usedImage = currImage;
        this.bg_layout.setUsedImage(currImage);
        this.textContain = new textContainer(getApplicationContext());
        ZoomWidget zoomWidget2 = (ZoomWidget) findViewById(R.id.zoom_widget);
        this.zoomWidget = zoomWidget2;
        if (zoomWidget2 != null) {
            zoomWidget2.setChild(this.workingArea);
        }
        updateUndoButtonEnabled(false);
        ZoomButton zoomButton2 = (ZoomButton) findViewById(R.id.zoom_button);
        this.zoomButton = zoomButton2;
        this.zoomWidget.setNotifyOnChange(zoomButton2);
        this.zoomButton.setZoomListener(new ZoomButton.OnZoomEvent() {
            public void zoomToggle(boolean z) {
                MainActivity.this.zoomWidget.toggleZoom(z);
            }

            public void zoomReset() {
                MainActivity.this.zoomWidget.resetZoom(false);
            }
        });
        displayInfo displayinfo = new displayInfo(this.workingArea, this.zoomWidget);
        helperClass = displayinfo;
        displayinfo.setLayerHolderScroll((ScrollView) findViewById(R.id.layers_holder_scroll));
        helperClass.setTextContain(this.textContain);
        helperClass.setBgLayout(this.bg_layout);
        LayersHolder layersHolder2 = (LayersHolder) findViewById(R.id.layers_holder);
        this.layersHolder = layersHolder2;
        layersHolder2.setButtonsListener(this);
        this.textContain.setLayersListener(this.layersHolder);
        this.layersLayout = (LinearLayout) findViewById(R.id.layers_layout);
        ImageButton imageButton3 = (ImageButton) findViewById(R.id.layers_layout_handle);
        this.layersHandle = imageButton3;
        if (imageButton3 != null) {
            imageButton3.setOnTouchListener(this.layerHandleListener);
        }
        this.layersLayoutWidth = getResources().getDimension(R.dimen.layers_layout_width);
        BezierPanel bezierPanel2 = new BezierPanel(getApplicationContext());
        this.bezierPanel = bezierPanel2;
        this.zoomWidget.addListener(bezierPanel2);
        this.arrowPanel = new ArrowPanel(getApplicationContext());
        GridPanel gridPanel2 = new GridPanel(getApplicationContext());
        this.gridPanel = gridPanel2;
        gridPanel2.setControlsListener(this);
        this.gridPanel.setVisibility(8);
        helperClass.setGridPanel(this.gridPanel);
        this.drawingPanel = new DrawingPanel(getApplicationContext(), ViewCompat.MEASURED_STATE_MASK, 10);
        this.perspectiveTool = new PerspectiveTool(getApplicationContext());
        this.colorPickerTool = new ColorPickerTool(getApplicationContext());
        this.shapesCreatorTool = new ShapesCreator(getApplicationContext());
        this.bezierPanel.setVisibility(8);
        this.arrowPanel.setVisibility(8);
        this.drawingPanel.setVisibility(8);
        this.shapesCreatorTool.setVisibility(8);
        this.perspectiveTool.disable();
        this.colorPickerTool.disable();
        this.workingArea.addView(this.textContain, new FrameLayout.LayoutParams(-1, -1));
        this.workingArea.addView(this.bezierPanel);
        this.workingArea.addView(this.arrowPanel);
        this.workingArea.addView(this.drawingPanel);
        this.workingArea.addView(this.shapesCreatorTool);
        this.workingArea.addView(this.perspectiveTool);
        this.workingArea.addView(this.colorPickerTool);
        vignette_fg vignette_fg = new vignette_fg(getApplicationContext());
        this.vignetteEffect = vignette_fg;
        vignette_fg.setVisibility(8);
        this.quoteEffect = (noise_bg) findViewById(R.id.noise);
        this.stripesEffect = (stripes_bg) findViewById(R.id.stripes);
        this.autoSaveHandler = new Handler();
        this.workingArea.addView(this.vignetteEffect, new FrameLayout.LayoutParams(-1, -1));
        this.workingArea.addView(this.gridPanel);
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        FragmentTransaction beginTransaction = supportFragmentManager.beginTransaction();
        this.fragmentTools = new ControlsHolder();
        Bundle bundle2 = new Bundle(1);
        if (state != null) {
            bundle2.putInt("currTab", state.getInt("currTab"));
        }
        this.fragmentTools.setArguments(bundle2);
        ControlsHolder controlsHolder = (ControlsHolder) supportFragmentManager.findFragmentByTag("fragment_tools");
        optionExpand optionexpand = (optionExpand) supportFragmentManager.findFragmentByTag("option_expand");
        if (controlsHolder != null) {
            beginTransaction.remove(controlsHolder);
        }
        if (optionexpand != null) {
            beginTransaction.remove(optionexpand);
        }
        beginTransaction.add((int) R.id.toolsPanel, (Fragment) this.fragmentTools, "fragment_tools");
        try {
            beginTransaction.commitAllowingStateLoss();
        } catch (Exception e) {
            e.printStackTrace();
        }
        this.usedImage.setChangeListener(new CurrImage.OnChangeListener() {
            public void typeChanged(int i) {
                MainActivity.this.fragmentTools.informBgTypeChanged(i == 4);
            }
        });
        this.textContain.setSelectionListener(this);
        this.content.post(new Runnable() {
            public void run() {
                if (MainActivity.this.instanceState == null) {
                    Intent intent = MainActivity.this.getIntent();
                    String action = intent.getAction();
                    String type = intent.getType();
                    if (("android.intent.action.SEND".equals(action) || "android.intent.action.EDIT".equals(action) || "android.intent.action.VIEW".equals(action)) && type != null && type.startsWith("image/")) {
                        MainActivity.this.applyBlankPreset();
                        MainActivity.this.handleImageReceiveFromOtherApp(intent, action);
                    } else {
                        MainActivity.this.applyDefaultPreset();
                    }
                } else {
                    MainActivity mainActivity = MainActivity.this;
                    mainActivity.setScreenContent(mainActivity.instanceState);
                    MainActivity.this.updateBackground(false);
                    MainActivity.this.history.fromBundle(MainActivity.this.instanceState.getBundle(appStateConstants.HISTORY_UNDO));
                }
                MainActivity.this.workingArea.post(new Runnable() {
                    public void run() {
                        MainActivity.this.doneLoadingContent();
                    }
                });
            }
        });
        checkPermissionsAndDo(new MainActivity$$ExternalSyntheticLambda4(this));
        if (this.tinydb.getBoolean(USER_PREMIUM, false)) {
            makePremium(true);
        }
        initBilling();
        String string = Settings.Secure.getString(getContentResolver(), "android_id");
        this.mLicenseCheckerCallback = new MyLicenseCheckerCallback();
        LicenseChecker licenseChecker = new LicenseChecker(this, new ServerManagedPolicy(this, new AESObfuscator(SALT, getPackageName(), string)), BASE64_PUBLIC_KEY);
        this.mChecker = licenseChecker;
        licenseChecker.checkAccess(this.mLicenseCheckerCallback);
        this.mContext = this;
        smContext = this;
    }

    static /* synthetic */ WindowInsetsCompat lambda$onCreate$0(View view, WindowInsetsCompat windowInsetsCompat) {
        Insets insets = windowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars() | WindowInsetsCompat.Type.displayCutout());
        view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
        return WindowInsetsCompat.CONSUMED;
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$onCreate$2$com-imaginstudio-imagetools-pixellab-MainActivity  reason: not valid java name */
    public /* synthetic */ void m146x89764b7f() {
        UserMessagingPlatform.loadAndShowConsentFormIfRequired(this, new MainActivity$$ExternalSyntheticLambda8(this));
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$onCreate$1$com-imaginstudio-imagetools-pixellab-MainActivity  reason: not valid java name */
    public /* synthetic */ void m145x45eb2dbe(FormError formError) {
        if (formError != null) {
            Log.w("Test", String.format("%s: %s", new Object[]{Integer.valueOf(formError.getErrorCode()), formError.getMessage()}));
        }
        if (this.consentInformation.canRequestAds()) {
            initializeMobileAdsSdk();
        }
    }

    private void initializeMobileAdsSdk() {
        if (!this.isMobileAdsInitializeCalled.getAndSet(true)) {
            MobileAds.initialize(this);
            Log.d("Test", "mylog MobileAds.initialize");
        }
    }

    /* access modifiers changed from: package-private */
    public void makePremium(boolean z) {
        appDefault.isPremium = z;
        this.mainMenu.toggleProItems(!z);
    }

    /* access modifiers changed from: private */
    public void setPremiumState(boolean z) {
        makePremium(z);
        this.tinydb.putBoolean(USER_PREMIUM, z);
    }

    /* access modifiers changed from: package-private */
    public boolean handlePurchases(List<Purchase> list) {
        boolean z = false;
        for (Purchase next : list) {
            if (next.getPurchaseState() == 1 && next.getProducts().contains(getString(R.string.purchase_sku))) {
                setPremiumState(true);
                if (!next.isAcknowledged()) {
                    this.mBillingClient.acknowledgePurchase(AcknowledgePurchaseParams.newBuilder().setPurchaseToken(next.getPurchaseToken()).build(), new MainActivity$$ExternalSyntheticLambda6());
                }
                z = true;
            }
        }
        return z;
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$new$5$com-imaginstudio-imagetools-pixellab-MainActivity  reason: not valid java name */
    public /* synthetic */ void m144lambda$new$5$comimaginstudioimagetoolspixellabMainActivity() {
        this.mBillingClient.queryPurchasesAsync(QueryPurchasesParams.newBuilder().setProductType("inapp").build(), new PurchasesResponseListener() {
            public void onQueryPurchasesResponse(BillingResult billingResult, List<Purchase> list) {
                if (billingResult.getResponseCode() != 0) {
                    Log.w("PixelLabBilling", "queryPurchases result=" + billingResult.getResponseCode());
                } else if (!MainActivity.this.handlePurchases(list)) {
                    MainActivity.this.setPremiumState(false);
                }
            }
        });
    }

    private void initBilling() {
        this.mBillingClient = BillingClient.newBuilder(this).setListener(new PurchasesUpdatedListener() {
            public void onPurchasesUpdated(BillingResult billingResult, List<Purchase> list) {
                if (billingResult.getResponseCode() == 0 && list != null) {
                    MainActivity.this.handlePurchases(list);
                } else if (billingResult.getResponseCode() == 7) {
                    MainActivity mainActivity = MainActivity.this;
                    mainActivity.startBillingConnection(mainActivity.queryPurchasesRunnable, false);
                } else {
                    billingResult.getResponseCode();
                }
            }
        }).enablePendingPurchases(PendingPurchasesParams.newBuilder().enableOneTimeProducts().build()).build();
        startBillingConnection(this.queryPurchasesRunnable, false);
    }

    private void print(String str) {
        Toast.makeText(getApplicationContext(), str, 0).show();
    }

    /* access modifiers changed from: private */
    public void startBillingConnection(final Runnable runnable, final boolean z) {
        if (!this.billingClientConnected || !this.mBillingClient.isReady()) {
            this.mBillingClient.startConnection(new BillingClientStateListener() {
                public void onBillingServiceDisconnected() {
                    if (z) {
                        Toast.makeText(MainActivity.this.getApplicationContext(), "Error contacting Google Play", 0).show();
                    }
                    MainActivity.this.billingClientConnected = false;
                }

                public void onBillingSetupFinished(BillingResult billingResult) {
                    if (billingResult.getResponseCode() == 0) {
                        MainActivity.this.billingClientConnected = true;
                        MainActivity.this.queryProductDetails((Runnable) null);
                        Runnable runnable = runnable;
                        if (runnable != null) {
                            runnable.run();
                        }
                    }
                }
            });
        } else if (runnable != null) {
            runnable.run();
        }
    }

    /* access modifiers changed from: private */
    public void queryProductDetails(final Runnable runnable) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(QueryProductDetailsParams.Product.newBuilder().setProductId(getString(R.string.purchase_sku)).setProductType("inapp").build());
        this.mBillingClient.queryProductDetailsAsync(QueryProductDetailsParams.newBuilder().setProductList(arrayList).build(), new ProductDetailsResponseListener() {
            public void onProductDetailsResponse(BillingResult billingResult, QueryProductDetailsResult queryProductDetailsResult) {
                List<ProductDetails> productDetailsList = queryProductDetailsResult.getProductDetailsList();
                if (billingResult.getResponseCode() != 0 || productDetailsList.isEmpty()) {
                    ProductDetails unused = MainActivity.this.premiumProductDetails = null;
                    return;
                }
                ProductDetails unused2 = MainActivity.this.premiumProductDetails = productDetailsList.get(0);
                Runnable runnable = runnable;
                if (runnable != null) {
                    runnable.run();
                }
            }
        });
    }

    /* access modifiers changed from: private */
    public void launchPremiumBillingFlow() {
        if (this.billingClientConnected && this.premiumProductDetails != null) {
            this.mBillingClient.launchBillingFlow(this, BillingFlowParams.newBuilder().setProductDetailsParamsList(Collections.singletonList(BillingFlowParams.ProductDetailsParams.newBuilder().setProductDetails(this.premiumProductDetails).build())).build());
        }
    }

    public void unlockPremium() {
        if (!this.billingClientConnected || this.premiumProductDetails == null) {
            startBillingConnection(new MainActivity$$ExternalSyntheticLambda0(this), true);
        } else {
            launchPremiumBillingFlow();
        }
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$unlockPremium$6$com-imaginstudio-imagetools-pixellab-MainActivity  reason: not valid java name */
    public /* synthetic */ void m147x4f1777e1() {
        queryProductDetails(new MainActivity$$ExternalSyntheticLambda5(this));
    }

    /* access modifiers changed from: protected */
    public void onResume() {
        super.onResume();
        startAutoSave();
        startBillingConnection(this.queryPurchasesRunnable, false);
    }

    /* access modifiers changed from: private */
    public void doneLoadingContent() {
        this.instanceState = null;
        this.loadedContent = true;
        this.tinydb.putBoolean(EXITED_BY_USER, false);
    }

    private void toggleQuickActions(boolean z) {
        View findViewById = findViewById(R.id.quick_tools_text);
        View findViewById2 = findViewById(R.id.quick_tools_actions);
        View findViewById3 = findViewById(R.id.quick_edit_action);
        View findViewById4 = findViewById(R.id.quick_delete_action);
        if (z && findViewById != null && findViewById2 != null && findViewById3 != null && findViewById4 != null) {
            findViewById.animate().alpha(0.0f).scaleY(0.5f).setDuration(250).start();
            findViewById2.animate().alpha(1.0f).scaleY(1.0f).setDuration(150).start();
            findViewById3.setEnabled(true);
            findViewById4.setEnabled(true);
        } else if (findViewById != null && findViewById2 != null && findViewById3 != null && findViewById4 != null) {
            findViewById2.animate().alpha(0.0f).scaleY(0.5f).setDuration(250).start();
            findViewById.animate().alpha(1.0f).scaleY(1.0f).setDuration(150).start();
            findViewById3.setEnabled(false);
            findViewById4.setEnabled(false);
        }
    }

    private void startAutoSave() {
        stopAutoSave();
        this.autoSaveHandler.postDelayed(this.autoSaveRunnable, this.autoSaveInterval);
    }

    private void stopAutoSave() {
        this.autoSaveHandler.removeCallbacks(this.autoSaveRunnable);
    }

    private String arrayToStr(String[] strArr) {
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < strArr.length) {
            StringBuilder sb2 = new StringBuilder();
            sb2.append(strArr[i]);
            sb2.append(i < strArr.length + -1 ? "-" : "");
            sb.append(sb2.toString());
            i++;
        }
        return sb.toString();
    }

    /* access modifiers changed from: private */
    public void autoSave() {
        String l = Long.toString(System.currentTimeMillis() / 1000);
        File file = new File(getApplicationContext().getFilesDir() + "/autosave");
        File file2 = new File(getApplicationContext().getFilesDir() + "/autosave/" + l);
        String[] list = file.list(new FilenameFilter() {
            public boolean accept(File file, String str) {
                return file.isDirectory() && !str.equals(".nomedia");
            }
        });
        int length = list != null ? list.length - 10 : 0;
        if (length > 0) {
            Arrays.sort(list);
            for (int i = 0; i < length; i++) {
                deleteDir(new File(file, list[i]));
            }
        }
        File file3 = new File(getApplicationContext().getFilesDir() + "/autosave/" + l + "/data.plab");
        try {
            Bundle bundle = new Bundle();
            putStateInBundle(bundle);
            putUiStateInBundle(bundle);
            file2.mkdirs();
            commonFuncs.putNoMediaHere(new File(getApplicationContext().getFilesDir() + "/autosave"));
            JSONObject convertToJSON = BundleJSONConverter.convertToJSON(bundle);
            if (convertToJSON != null) {
                String jSONObject = convertToJSON.toString();
                BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file3));
                bufferedWriter.write(jSONObject);
                bufferedWriter.close();
            }
            commonFuncs.putEmptyFileHere(file2, "valid");
        } catch (Exception unused) {
            deleteDir(file2);
        }
    }

    private void requestNewInterstitial() {
        InterstitialAd.load(this, getString(R.string.share_interstitial_id), new AdRequest.Builder().build(), new InterstitialAdLoadCallback() {
            public void onAdLoaded(InterstitialAd interstitialAd) {
                MainActivity.this.mInterstitialAd = interstitialAd;
            }

            public void onAdFailedToLoad(LoadAdError loadAdError) {
                MainActivity.this.mInterstitialAd = null;
            }
        });
    }

    /* access modifiers changed from: private */
    public void handleImageReceiveFromOtherApp(Intent intent, String str) {
        Uri uri;
        if ("android.intent.action.EDIT".equals(str) || "android.intent.action.VIEW".equals(str)) {
            uri = intent.getData();
        } else {
            uri = "android.intent.action.SEND".equals(str) ? (Uri) intent.getParcelableExtra("android.intent.extra.STREAM") : null;
        }
        try {
            final String saveUriToFile = saveUriToFile(uri);
            ImageSource imageSource = new ImageSource();
            imageSource.setLocalFilePath(saveUriToFile);
            try {
                ImageCropperDialog imageCropperDialog = new ImageCropperDialog(this, imageSource, (RectF) null, 0, false, false, false, false, true);
                if (this.usedImage.forcedDims) {
                    imageCropperDialog.setAspectAndLock(this.usedImage.getWidth(), this.usedImage.getHeight());
                }
                imageCropperDialog.setCropListener(new ImageCropperDialog.OnCropEventListener() {
                    public void cropDone(RectF rectF, int i, boolean z, boolean z2, boolean z3, int[] iArr) {
                        MainActivity.this.usedImage.setFlipH(z2);
                        MainActivity.this.usedImage.setFlipV(z3);
                        MainActivity.this.usedImage.setCircular(z);
                        MainActivity.this.usedImage.setAsBitmap(MainActivity.this.getApplicationContext(), saveUriToFile, rectF, i);
                        if (iArr != null) {
                            MainActivity.this.usedImage.setForcedDims(iArr[0], iArr[1], true, MainActivity.this.getApplicationContext());
                        }
                        MainActivity.this.updateBackground(true);
                    }
                });
                imageCropperDialog.show();
            } catch (Throwable unused) {
                Toast.makeText(getApplicationContext(), getString(R.string.error_load_image), 0).show();
            }
        } catch (Throwable unused2) {
            Toast.makeText(getApplicationContext(), getString(R.string.error_load_image), 0).show();
        }
    }

    /* access modifiers changed from: private */
    public void applyBlankPreset() {
        loadPresetFromAsset("presets/z.blank");
    }

    /* access modifiers changed from: private */
    public void applyDefaultPreset() {
        loadPresetFromAsset("presets/1.default");
        if (!this.exitedByUser) {
            final String str = getApplicationContext().getFilesDir() + "/autosave";
            final String[] availableAutosaves = getAvailableAutosaves();
            if (availableAutosaves != null && availableAutosaves.length > 0) {
                AlertDialog.Builder builder = new AlertDialog.Builder(this);
                builder.setTitle(getString(R.string.confirm_operation));
                builder.setMessage(R.string.recover_autosave_prompt);
                builder.setNegativeButton(17039369, (DialogInterface.OnClickListener) null);
                builder.setPositiveButton(17039379, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        try {
                            MainActivity mainActivity = MainActivity.this;
                            mainActivity.loadPresetFromFile(str + File.separator + availableAutosaves[0], false);
                        } catch (Exception unused) {
                        }
                    }
                });
                builder.show();
            }
        }
    }

    /* access modifiers changed from: package-private */
    public String[] getAvailableAutosaves() {
        String[] strArr;
        final String str = getApplicationContext().getFilesDir() + "/autosave";
        try {
            strArr = new File(str).list(new FilenameFilter() {
                public boolean accept(File file, String str) {
                    if (!file.isDirectory()) {
                        return false;
                    }
                    StringBuilder sb = new StringBuilder();
                    sb.append(str);
                    sb.append(File.separator);
                    sb.append(str);
                    return new File(sb.toString(), "valid").exists();
                }
            });
        } catch (Exception unused) {
            strArr = null;
        }
        if (strArr != null && strArr.length > 0) {
            Arrays.sort(strArr, Collections.reverseOrder());
        }
        return strArr;
    }

    /* access modifiers changed from: private */
    public void deleteCurrObject() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(getString(R.string.operation_confirmation));
        builder.setMessage(getString(R.string.confirmation_delete));
        builder.setPositiveButton(getApplicationContext().getString(17039379), new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.removeObject();
            }
        });
        builder.setNegativeButton(getApplicationContext().getString(17039369), (DialogInterface.OnClickListener) null);
        builder.show();
    }

    private void recycleFragments() {
        FragmentTransaction beginTransaction = getSupportFragmentManager().beginTransaction();
        for (WeakReference<Fragment> weakReference : this.mFragments) {
            Fragment fragment = (Fragment) weakReference.get();
            if (fragment != null) {
                beginTransaction.remove(fragment);
            }
        }
        try {
            beginTransaction.commitAllowingStateLoss();
        } catch (Exception unused) {
        }
        this.mFragments.clear();
    }

    public void onSaveInstanceState(Bundle bundle) {
        Bundle bundle2 = Build.VERSION.SDK_INT >= 24 ? new Bundle() : bundle;
        Bundle bundle3 = this.instanceState;
        if (bundle3 != null) {
            bundle2.putAll(bundle3);
        } else if (this.loadedContent) {
            putStateInBundle(bundle2);
            putUiStateInBundle(bundle2);
            bundle2.putSerializable("currPath", this.mCurrentPhotoFile);
            bundle2.putBundle(appStateConstants.HISTORY_UNDO, this.history.saveToBundle());
        } else {
            bundle2.putBoolean(appStateConstants.INVALID_BUNDLE, true);
        }
        saveState(bundle2, bundle);
        super.onSaveInstanceState(bundle);
    }

    private Bundle getState(Bundle bundle) {
        String string;
        if (bundle == null || (string = bundle.getString(PERSISTED_STATE)) == null) {
            Log.d("PixelLabState", "getState: no previous state");
            return bundle;
        }
        Bundle bundle2 = null;
        try {
            Parcel obtain = Parcel.obtain();
            FileInputStream openFileInput = openFileInput(string);
            int available = openFileInput.available();
            byte[] bArr = new byte[available];
            openFileInput.read(bArr);
            openFileInput.close();
            obtain.unmarshall(bArr, 0, available);
            obtain.setDataPosition(0);
            bundle2 = obtain.readBundle();
            obtain.recycle();
            Log.d("PixelLabState", "getState: converted " + string + " to bundle");
            return bundle2;
        } catch (Exception e) {
            e.printStackTrace();
            Log.d("PixelLabState", "getState: file " + string + " not found, returning null bundle");
            return bundle2;
        }
    }

    private void saveState(Bundle bundle, Bundle bundle2) {
        if (bundle == bundle2) {
            Log.d("PixelLabState", "saveState: saving state as is");
            return;
        }
        deleteAppFiles();
        String randomString = commonFuncs.getRandomString(6);
        Parcel obtain = Parcel.obtain();
        obtain.writeBundle(bundle);
        try {
            FileOutputStream openFileOutput = openFileOutput(randomString, 0);
            openFileOutput.write(obtain.marshall());
            openFileOutput.flush();
            openFileOutput.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        obtain.recycle();
        bundle2.putString(PERSISTED_STATE, randomString);
        Log.d("PixelLabState", "saveState: saved state as " + randomString);
    }

    /* access modifiers changed from: protected */
    public void onPause() {
        super.onPause();
        stopAutoSave();
    }

    /* access modifiers changed from: protected */
    public void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
    }

    private void putUiStateInBundle(Bundle bundle) {
        bundle.putInt(appStateConstants.BG_TYPE, this.usedImage.getType());
        bundle.putInt(appStateConstants.BG_WIDTH, this.usedImage.getWidth());
        bundle.putInt(appStateConstants.BG_HEIGHT, this.usedImage.getHeight());
        bundle.putInt(appStateConstants.BG_COLOR, this.usedImage.getCurrColor());
        bundle.putInt(appStateConstants.BG_ACTUAL_WIDTH, this.usedImage.getActualWidth());
        bundle.putInt(appStateConstants.BG_ACTUAL_HEIGHT, this.usedImage.getActualHeight());
        bundle.putBoolean(appStateConstants.BG_PHOTO_FORCED_DIM, this.usedImage.forcedDims);
        bundle.putBundle(appStateConstants.BG_PHOTO_CROP, CropInfo.makeBundle(this.usedImage.getBitmapPortion(), this.usedImage.getRotation(), this.usedImage.isCircular(), this.usedImage.isFlipH(), this.usedImage.isFlipV()));
        bundle.putBundle(appStateConstants.BG_PHOTO_SRC, this.usedImage.getImageSource().toBundle());
        boolean z = true;
        bundle.putBoolean(appStateConstants.BG_PHOTO_V2, true);
        bundle.putString(appStateConstants.BG_GRADIENT_V2, this.usedImage.getCurrGradient().convertToStringV2());
        bundle.putInt(appStateConstants.BG_ROTATION, this.usedImage.getRotation());
        int i = 0;
        bundle.putBoolean(appStateConstants.EFFECT_VIGNETTE_ENABLED, this.vignetteEffect.getVisibility() == 0);
        bundle.putInt(appStateConstants.EFFECT_VIGNETTE_COLOR, this.vignetteEffect.getVignetteColor());
        bundle.putInt(appStateConstants.EFFECT_VIGNETTE_ALPHA, this.vignetteEffect.getVignetteColorAlpha());
        bundle.putBoolean(appStateConstants.EFFECT_NOISE_ENABLED, this.quoteEffect.getVisibility() == 0);
        bundle.putInt(appStateConstants.EFFECT_NOISE_VAL2, this.quoteEffect.getNumberToRepeat());
        bundle.putInt(appStateConstants.EFFECT_NOISE_ALPHA, this.quoteEffect.getEffectAlpha());
        if (this.stripesEffect.getVisibility() != 0) {
            z = false;
        }
        bundle.putBoolean(appStateConstants.EFFECT_STRIPES_ENABLED, z);
        bundle.putInt(appStateConstants.EFFECT_STRIPES_ALPHA, this.stripesEffect.getEffectAlpha());
        bundle.putInt(appStateConstants.EFFECT_STRIPES_VAL2, this.stripesEffect.getNumberToRepeat());
        bundle.putInt(appStateConstants.EFFECT_BRIGHTNESS_VAL, this.bg_layout.getBrightness());
        bundle.putInt(appStateConstants.EFFECT_CONTRAST_VAL, this.bg_layout.getContrast());
        bundle.putInt(appStateConstants.EFFECT_HUE_VAL, this.bg_layout.getHue());
        bundle.putInt(appStateConstants.EFFECT_SATURATION_VAL, this.bg_layout.getSaturation());
        ControlsHolder controlsHolder = (ControlsHolder) getSupportFragmentManager().findFragmentByTag("fragment_tools");
        if (controlsHolder != null) {
            i = controlsHolder.getTab();
        }
        bundle.putInt("currTab", i);
    }

    public void putStateInBundle(Bundle bundle) {
        this.textContain.bundleObjects(bundle);
        bundle.putString(appStateConstants.OBJECTS_SELECTED_REFERENCE, this.textContain.getSelectedReference());
    }

    private File createImageFile() throws IOException {
        String format = new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date());
        File file = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES), "CAMERA_" + format + ".jpg");
        this.mCurrentPhotoFile = file;
        return file;
    }

    public void doActionFor(int i) {
        doActionFor(i, History.ComponentType.unspecified);
    }

    public void doActionFor(int i, History.ComponentType componentType) {
        doActionFor(i, componentType, (ArrayList<String>) null);
    }

    /* JADX WARNING: Removed duplicated region for block: B:173:0x0336  */
    /* JADX WARNING: Removed duplicated region for block: B:248:0x0469  */
    /* JADX WARNING: Removed duplicated region for block: B:250:? A[RETURN, SYNTHETIC] */
    /* JADX WARNING: Removed duplicated region for block: B:96:0x01dc  */
    public void doActionFor(int i, History.ComponentType componentType, ArrayList<String> arrayList) {
        int i2;
        int i3;
        int i4;
        int i5 = i;
        History.ComponentType componentType2 = componentType;
        ArrayList<String> arrayList2 = arrayList;
        this.currentAction = i5;
        if (componentType2 == History.ComponentType.bg) {
            saveCurrBgState();
        }
        if (i5 == 77) {
            openAutoSaveDialog();
        } else if (i5 == 75) {
            showProjectBrowser(false);
        } else if (i5 == 76) {
            checkPermissionsAndDo(new Runnable() {
                public void run() {
                    MainActivity.this.promptSaveProject();
                }
            });
        }
        if (componentType2 == History.ComponentType.multiple) {
            if (i5 == 71) {
                this.textContain.hideLockObjects(arrayList2, false);
            } else if (i5 == 72) {
                this.textContain.hideLockObjects(arrayList2, true);
            } else {
                expandOptionFor(i, componentType, arrayList);
            }
            findViewById(R.id.layers_layout_selection).performClick();
        }
        if (i5 == 1) {
            this.textContain.addNewText(this.bg_layout.getContrastColor());
        } else if (i5 == 40 || i5 == 41 || i5 == 42 || i5 == 53 || i5 == 54 || i5 == 55 || i5 == 56) {
            i2 = 13;
            i3 = 21;
            expandOptionFor(i, componentType, arrayList);
            if (this.textContain.curr_id_shape != -1) {
                if (i5 == 38 || i5 == 25 || i5 == 46 || i5 == 63 || i5 == 61 || i5 == 27 || i5 == 62 || i5 == 35 || i5 == 52 || i5 == 85 || i5 == 36 || i5 == 57 || i5 == 91 || i5 == 59 || i5 == 37 || i5 == -83 || (i5 == 22 && this.textContain.shapes.get(Integer.valueOf(this.textContain.curr_id_shape)).getShapeType() == ShapeComponent.SHAPE_TYPE_STICKER)) {
                    expandOptionFor(i, componentType, arrayList);
                } else if (i5 == 51) {
                    expandOptionFor(i, componentType, arrayList);
                } else if (i5 == 22 && this.textContain.shapes.get(Integer.valueOf(this.textContain.curr_id_shape)).getShapeType() == ShapeComponent.SHAPE_TYPE_GALLERY) {
                    pickGalleryImage(i3);
                } else if (i5 == -88 && this.textContain.shapes.get(Integer.valueOf(this.textContain.curr_id_shape)).getShapeType() == ShapeComponent.SHAPE_TYPE_BEZIER) {
                    this.bezierPanel.prepareEdit(this.textContain.getCurrentShape());
                    expandOptionFor(-82, componentType2, arrayList2);
                } else if (i5 == -90 && this.textContain.getCurrentShape().getShapeType() == ShapeComponent.SHAPE_TYPE_ARROW) {
                    this.arrowPanel.prepareEdit(this.textContain.getCurrentShape());
                    expandOptionFor(-84, componentType2, arrayList2);
                } else if (i5 == -89 && this.textContain.getCurrentShape().getShapeType() == ShapeComponent.SHAPE_TYPE_SHAPE) {
                    this.shapesCreatorTool.prepareEdit(this.textContain.getCurrentShape());
                    expandOptionFor(-60, componentType2, arrayList2);
                } else if (i5 == 67) {
                    showCropForCurrentShape();
                } else if (i5 == 23) {
                    removeObject();
                } else if (i5 == 24) {
                    this.textContain.copyCurrentShape();
                } else if (i5 == 28) {
                    this.textContain.moveCurrShapeToFront();
                } else if (i5 == 45) {
                    this.textContain.moveCurrShapeToBack();
                } else if (i5 == 81) {
                    new EraseBitmapDialog(this, this.textContain.getCurrentShape().getBmpPathMasks(), this.textContain.getCurrentShape().getCurrBitmap(), new EraseBitmapDialog.EraseBitmapInterface() {
                        public void OnDoneErase(BmpPathMasks bmpPathMasks) {
                            if (MainActivity.this.textContain.getCurrentShape() != null) {
                                MainActivity mainActivity = MainActivity.this;
                                mainActivity.saveCurrShapeState(mainActivity.textContain.getCurrentShape());
                                MainActivity.this.textContain.getCurrentShape().setBmpPathMasks(bmpPathMasks);
                            }
                        }
                    }).show();
                }
            }
            if (this.textContain.curr_id != -1) {
                if (i5 == 3) {
                    new textEditorDialog(this, this.textContain.texts.get(Integer.valueOf(this.textContain.curr_id)).returnText(), new textEditorDialog.onTextChangedListener() {
                        public void onTextDone(String str) {
                            MainActivity.this.doneEditing();
                            MainActivity mainActivity = MainActivity.this;
                            mainActivity.saveCurrTextState(mainActivity.textContain.getCurrentText());
                            MainActivity.this.textContain.editCurrentText(str);
                        }
                    }).show();
                } else if (i5 == 0) {
                    removeObject();
                } else if (i5 == 8) {
                    fontDialogFragment fontdialogfragment = new fontDialogFragment();
                    fontdialogfragment.setInitParams(this.textContain.texts.get(Integer.valueOf(this.textContain.curr_id)).returnText(), this.textContain.texts.get(Integer.valueOf(this.textContain.curr_id)).getFonts().copy());
                    fontdialogfragment.setInterface(new fontDialogFragment.fontDialogInterface() {
                        public void onOkButton(spansIntervals spansintervals) {
                            if (MainActivity.this.textContain.curr_id != -1) {
                                MainActivity mainActivity = MainActivity.this;
                                mainActivity.saveCurrTextState(mainActivity.textContain.getCurrentText());
                                MainActivity.this.textContain.texts.get(Integer.valueOf(MainActivity.this.textContain.curr_id)).setTextFont(spansintervals);
                                MainActivity.this.fontApplied();
                            }
                        }
                    });
                    fontdialogfragment.show(getSupportFragmentManager(), "item_font_dialog");
                } else if (i5 == 14) {
                    this.textContain.copyCurrentText();
                } else if (i5 == 26) {
                    this.textContain.moveCurrTextToFront();
                } else if (i5 == 44) {
                    this.textContain.moveCurrTextToBack();
                } else if (i5 == 5 || i5 == 6 || i5 == 4 || i5 == 49 || i5 == 50 || i5 == 7 || i5 == 9 || i5 == 10 || i5 == 20 || i5 == 11 || i5 == 12 || i5 == i2 || i5 == 47 || i5 == 92 || i5 == 48 || i5 == 64 || i5 == 15 || i5 == -16 || i5 == 17 || i5 == 18 || i5 == 19 || i5 == 86 || i5 == 36 || i5 == 37) {
                    expandOptionFor(i, componentType, arrayList);
                } else if (i5 == 78) {
                    if (this.quickShapeMenu != null) {
                        int[] menuOffsetForLocation = getMenuOffsetForLocation(this.textStylesMenu, getTextStylesButtonRegion());
                        this.textStylesMenu.showAtLocation(this.workingArea, 0, menuOffsetForLocation[0], menuOffsetForLocation[1]);
                    }
                } else if (i5 == 80) {
                    saveCurrentTextAsStyle();
                } else if (i5 == 79) {
                    new stylesBrowser(this, new stylesBrowser.stylePickEvent() {
                        public void loadStyle(String str, boolean z) {
                            MainActivity.this.applyStyle(str, z);
                        }

                        public void removeStyle(String str) {
                            MainActivity.this.removePreset(str);
                        }
                    }).show();
                }
            }
            if (i5 < 0) {
                toggleNonModalControls(false);
                return;
            }
            return;
        } else if (i5 == 39) {
            this.usedImage.rotate90();
            updateBackground(true);
        } else {
            if (i5 == 66) {
                ImageSource imageSource = this.usedImage.getImageSource();
                RectF bitmapPortion = this.usedImage.getBitmapPortion(true);
                int rotation = this.usedImage.getRotation();
                i2 = 13;
                ImageCropperDialog imageCropperDialog = new ImageCropperDialog(this, imageSource, bitmapPortion, rotation, this.usedImage.isCircular(), true, this.usedImage.isFlipH(), this.usedImage.isFlipV(), false);
                if (this.usedImage.forcedDims) {
                    imageCropperDialog.lockAspect(true);
                }
                imageCropperDialog.setCropListener(new ImageCropperDialog.OnCropEventListener() {
                    public void cropDone(RectF rectF, int i, boolean z, boolean z2, boolean z3, int[] iArr) {
                        MainActivity.this.usedImage.setFlipH(z2);
                        MainActivity.this.usedImage.setFlipV(z3);
                        MainActivity.this.usedImage.setCircular(z);
                        MainActivity.this.usedImage.updateBitmapPortion(rectF, i, MainActivity.this.getApplicationContext());
                        MainActivity.this.updateBackground(true);
                    }
                });
                imageCropperDialog.show();
            } else {
                i2 = 13;
                if (i5 == 33 || i5 == 43) {
                    i3 = 21;
                    expandOptionFor(i, componentType, arrayList);
                    if (this.textContain.curr_id_shape != -1) {
                    }
                    if (this.textContain.curr_id != -1) {
                    }
                    if (i5 < 0) {
                    }
                } else if (i5 == 58) {
                    this.usedImage.setAsColor(0);
                    updateBackground();
                } else if (i5 == 31) {
                    pickGalleryImage(13);
                } else if (i5 == 65) {
                    int actualWidth = this.usedImage.getActualWidth();
                    int actualHeight = this.usedImage.getActualHeight();
                    if (!this.usedImage.forcedDims) {
                        int width = this.usedImage.getWidth();
                        int height = this.usedImage.getHeight();
                        i4 = (int) (((float) (appDefault.DIM_PRESET_DEFAULT * width)) / ((float) Math.max(width, height)));
                        actualHeight = (int) (((float) (appDefault.DIM_PRESET_DEFAULT * height)) / ((float) Math.max(width, height)));
                    } else {
                        i4 = actualWidth;
                    }
                    new imageSizeDialog(this, helperClass.getUsedBitmapBg() != null, i4, actualHeight, new imageSizeDialog.imageSizeListener() {
                        public void onSizePicked(int i, int i2, boolean z) {
                            MainActivity.this.usedImage.setForcedDims(i, i2, z, MainActivity.this.getApplicationContext());
                            MainActivity.this.updateBackground(true);
                        }
                    }).show();
                } else if (i5 == 32) {
                    checkPermissionsAndDo(new Runnable() {
                        public void run() {
                            MainActivity.this.takeCameraImage();
                        }
                    });
                } else if (i5 == 2) {
                    startActivityForResult(new Intent(this, quotes_browser.class), 12);
                    quoteOpened();
                } else {
                    i3 = 21;
                    if (i5 == 21) {
                        ImageSource imageSource2 = new ImageSource();
                        imageSource2.setAssetsPath("misc/empty", true);
                        this.textContain.addNewShape(ShapeComponent.SHAPE_TYPE_STICKER, imageSource2, true, 0.0f, 0.0f, (float) dpToPixels(60), (float) dpToPixels(60));
                        expandOptionFor(i, componentType, arrayList);
                    } else if (i5 == 29) {
                        pickGalleryImage(20);
                    } else if (i5 == -30 || i5 == -82 || i5 == -84 || i5 == -60) {
                        expandOptionFor(i, componentType, arrayList);
                    }
                    if (this.textContain.curr_id_shape != -1) {
                    }
                    if (this.textContain.curr_id != -1) {
                    }
                    if (i5 < 0) {
                    }
                }
            }
            i3 = 21;
            if (this.textContain.curr_id_shape != -1) {
            }
            if (this.textContain.curr_id != -1) {
            }
            if (i5 < 0) {
            }
        }
        i2 = 13;
        i3 = 21;
        if (this.textContain.curr_id_shape != -1) {
        }
        if (this.textContain.curr_id != -1) {
        }
        if (i5 < 0) {
        }
    }

    /* access modifiers changed from: private */
    public void takeCameraImage() {
        File file;
        Intent intent = new Intent("android.media.action.IMAGE_CAPTURE");
        if (intent.resolveActivity(getPackageManager()) != null) {
            try {
                file = createImageFile();
            } catch (IOException unused) {
                file = null;
            }
            if (file != null) {
                Uri uriForFile = FileProvider.getUriForFile(this, "com.imaginstudio.imagetools.pixellab.fileprovider", file);
                intent.addFlags(524288);
                intent.putExtra("output", uriForFile);
                intent.addFlags(1);
                startActivityForResult(intent, 16);
                return;
            }
            msg(getString(R.string.error_get_image));
            return;
        }
        msg(getString(R.string.error_get_camera));
    }

    /* access modifiers changed from: private */
    public void promptSaveProject() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        View inflate = getLayoutInflater().inflate(R.layout.preset_name_prompt, (ViewGroup) null);
        final AutoCompleteTextView autoCompleteTextView = (AutoCompleteTextView) inflate.findViewById(R.id.nameField);
        String[] list = new File(getApplicationContext().getFilesDir() + "/presets/").list(new FilenameFilter() {
            public boolean accept(File file, String str) {
                return !str.equals(".nomedia");
            }
        });
        if (list != null && list.length > 0) {
            autoCompleteTextView.setAdapter(new ArrayAdapter(this, 17367043, list));
        }
        builder.setView(inflate);
        builder.setPositiveButton(getString(17039370), new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                String obj = autoCompleteTextView.getText().toString();
                if (obj.isEmpty() || obj.equals("autosave")) {
                    MainActivity mainActivity = MainActivity.this;
                    Toast.makeText(mainActivity, mainActivity.getString(R.string.invalid_name), 0).show();
                    return;
                }
                MainActivity.this.saveCurrentAsPreset(obj);
            }
        });
        builder.setNegativeButton(getString(17039360), (DialogInterface.OnClickListener) null);
        builder.show();
    }

    /* access modifiers changed from: package-private */
    public void saveCurrentTextAsStyle() {
        final TextComponent currentText = this.textContain.getCurrentText();
        if (currentText != null) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this);
            builder.setTitle(R.string.confirm_operation);
            builder.setMessage(R.string.save_text_style);
            builder.setNegativeButton(17039360, (DialogInterface.OnClickListener) null);
            builder.setPositiveButton(17039379, new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface dialogInterface, int i) {
                    String l = Long.toString(System.currentTimeMillis() / 1000);
                    final File file = new File(MainActivity.this.getApplicationContext().getFilesDir() + "/textstyles/" + l);
                    final File file2 = new File(file, "data.plab");
                    new File(MainActivity.this.getApplicationContext().getFilesDir() + "/textstyles/" + l + "/res");
                    file2.delete();
                    final Bundle saveToBundle = currentText.saveToBundle();
                    final ProgressDialog progressDialog = new ProgressDialog(MainActivity.this);
                    progressDialog.setMessage(MainActivity.this.getString(R.string.pending_saving));
                    progressDialog.show();
                    AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() {
                        public void doOnBackground() {
                            final boolean z;
                            try {
                                MainActivity.this.doOpOnBundleRes(saveToBundle, file.getAbsolutePath(), ResOp.persist);
                                file.mkdirs();
                                commonFuncs.putNoMediaHere(new File(MainActivity.this.getApplicationContext().getFilesDir() + "/textstyles"));
                                JSONObject convertToJSON = BundleJSONConverter.convertToJSON(saveToBundle);
                                if (convertToJSON != null) {
                                    String jSONObject = convertToJSON.toString();
                                    BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file2));
                                    bufferedWriter.write(jSONObject);
                                    bufferedWriter.close();
                                }
                                z = true;
                            } catch (Exception unused) {
                                z = false;
                            }
                            AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                public void doInUIThread() {
                                    try {
                                        TextComponent.renderPreview(currentText.saveToBundle(), MainActivity.this, commonFuncs.dpToPxInt(25)).compress(Bitmap.CompressFormat.PNG, 100, new FileOutputStream(new File(file, "thumb")));
                                    } catch (Exception e) {
                                        e.printStackTrace();
                                    }
                                }
                            });
                            if (!z) {
                                MainActivity.deleteDir(file);
                            }
                            AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                public void doInUIThread() {
                                    if (MainActivity.this.getApplicationContext() != null) {
                                        if (!z) {
                                            MainActivity.this.msg((int) R.string.error_saving);
                                        } else {
                                            MainActivity.this.msg((int) R.string.info_saving_done);
                                        }
                                        if (progressDialog != null && progressDialog.isShowing()) {
                                            try {
                                                progressDialog.dismiss();
                                            } catch (Exception unused) {
                                            }
                                        }
                                    }
                                }
                            });
                        }
                    });
                }
            });
            builder.show();
        }
    }

    /* access modifiers changed from: package-private */
    public Rect getTextStylesButtonRegion() {
        ControlsHolder controlsHolder = (ControlsHolder) getSupportFragmentManager().findFragmentByTag("fragment_tools");
        if (controlsHolder != null) {
            return controlsHolder.getTextStylesButtonRegion();
        }
        return null;
    }

    public void doneEditing() {
        if (this.textContain.getSelectedComponent() != null) {
            this.textContain.getSelectedComponent().clearListeners();
        }
        this.bezierPanel.setVisibility(8);
        this.bezierPanel.clearMe();
        this.arrowPanel.setVisibility(8);
        this.arrowPanel.clearMe();
        this.drawingPanel.setVisibility(8);
        this.drawingPanel.clearMe();
        this.shapesCreatorTool.setVisibility(8);
        this.shapesCreatorTool.clearMe();
        this.perspectiveTool.disable();
        this.colorPickerTool.disable();
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        FragmentTransaction beginTransaction = supportFragmentManager.beginTransaction();
        try {
            supportFragmentManager.popBackStackImmediate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        ControlsHolder controlsHolder = (ControlsHolder) supportFragmentManager.findFragmentByTag("fragment_tools");
        if (controlsHolder != null) {
            beginTransaction.show(controlsHolder);
        }
        optionExpand optionexpand = (optionExpand) supportFragmentManager.findFragmentByTag("option_expand");
        if (optionexpand != null) {
            beginTransaction.remove(optionexpand);
        }
        try {
            beginTransaction.commitAllowingStateLoss();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        recycleFragments();
        if (this.minimizedLayersForAction) {
            maximizeLayers();
        }
        if (this.hiddenNonModal) {
            toggleNonModalControls(true);
        }
    }

    /* access modifiers changed from: package-private */
    public void showInterstitial() {
        if (this.mInterstitialAd != null && !appDefault.isPremium) {
            this.mInterstitialAd.show(this);
        }
    }

    /* access modifiers changed from: package-private */
    public void quoteOpened() {
        if (this.openedQuotes) {
            showInterstitial();
        }
        this.openedQuotes = !this.openedQuotes;
    }

    private void expandOptionFor(int i, History.ComponentType componentType, ArrayList<String> arrayList) {
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        FragmentTransaction beginTransaction = supportFragmentManager.beginTransaction();
        beginTransaction.setCustomAnimations(R.anim.enter, R.anim.exit, R.anim.popenter, R.anim.popexit);
        if (((optionExpand) supportFragmentManager.findFragmentByTag("option_expand")) != null) {
            doneEditing();
        }
        ControlsHolder controlsHolder = (ControlsHolder) supportFragmentManager.findFragmentByTag("fragment_tools");
        if (controlsHolder != null) {
            beginTransaction.hide(controlsHolder);
        }
        optionExpand newInstance = optionExpand.newInstance(i, componentType, arrayList);
        this.mFragments.add(new WeakReference(newInstance));
        beginTransaction.add((int) R.id.toolsPanel, (Fragment) newInstance, "option_expand");
        beginTransaction.addToBackStack((String) null);
        try {
            beginTransaction.commitAllowingStateLoss();
        } catch (Exception e) {
            e.printStackTrace();
        }
        minimizeLayers();
    }

    public void startActivityForResult(Intent intent, int i) {
        intent.putExtra("requestCode", i);
        super.startActivityForResult(intent, i);
    }

    /* access modifiers changed from: package-private */
    public void doPickGalleryImage(int i) {
        Intent intent = new Intent();
        intent.setType("image/*");
        intent.setAction("android.intent.action.GET_CONTENT");
        Log.d("Test", "mylog doPickGalleryImage");
        startActivityForResult(Intent.createChooser(intent, "Select Picture"), i);
    }

    /* access modifiers changed from: package-private */
    public void pickGalleryImage(final int i) {
        checkPermissionsAndDo(new Runnable() {
            public void run() {
                MainActivity.this.doPickGalleryImage(i);
            }
        });
    }

    /* access modifiers changed from: package-private */
    public void activityResultLogic(int i, int i2, Intent intent) {
        final Intent intent2;
        int i3 = i;
        if (i2 != 12) {
            intent2 = intent;
        } else {
            intent2 = intent;
            final AnonymousClass35 r2 = new Runnable() {
                public void run() {
                    if (MainActivity.this.textContain.curr_id != -1) {
                        final TextComponent textComponent = MainActivity.this.textContain.texts.get(Integer.valueOf(MainActivity.this.textContain.curr_id));
                        MainActivity.this.saveCurrTextState(textComponent);
                        textComponent.setText(intent2.getExtras().getString(quotes_browser.QUOTE_EXPORTED), false);
                        textComponent.setMax((float) ((int) (((float) MainActivity.helperClass.getContainerWidth()) * 0.75f)));
                        textComponent.setTextAlign(17);
                        textComponent.post(new Runnable() {
                            public void run() {
                                textComponent.setX((((float) MainActivity.helperClass.getContainerWidth()) / 2.0f) - (((float) textComponent.textWidth) / 2.0f));
                                textComponent.setY((((float) MainActivity.helperClass.getContainerHeight()) / 2.0f) - (((float) textComponent.textHeight) / 2.0f));
                            }
                        });
                    }
                }
            };
            if (this.textContain.curr_id != -1) {
                AlertDialog.Builder builder = new AlertDialog.Builder(this);
                builder.setTitle(getString(R.string.add_quote_title));
                builder.setMessage(getString(R.string.question_use_text));
                builder.setPositiveButton(17039379, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        r2.run();
                    }
                });
                builder.setNegativeButton(getString(R.string.create_new), new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        MainActivity.this.doActionFor(1);
                        r2.run();
                    }
                });
                builder.show();
            } else {
                doActionFor(1);
                r2.run();
            }
        }
        if (i3 == 13) {
            final String saveUriToFile = saveUriToFile(intent2.getData());
            Log.d("Test", "mylog data.getData() " + intent2.getData());
            Log.d("Test", "mylog selectedBGImagePath " + saveUriToFile);
            ImageSource imageSource = new ImageSource();
            imageSource.setLocalFilePath(saveUriToFile);
            ImageCropperDialog imageCropperDialog = new ImageCropperDialog(this, imageSource, (RectF) null, 0, false, false, false, false, true);
            if (this.usedImage.forcedDims) {
                imageCropperDialog.setAspectAndLock(this.usedImage.getWidth(), this.usedImage.getHeight());
            }
            imageCropperDialog.setCropListener(new ImageCropperDialog.OnCropEventListener() {
                public void cropDone(RectF rectF, int i, boolean z, boolean z2, boolean z3, int[] iArr) {
                    MainActivity.this.usedImage.setCircular(z);
                    MainActivity.this.usedImage.setFlipH(z2);
                    MainActivity.this.usedImage.setFlipV(z3);
                    MainActivity.this.usedImage.setAsBitmap(MainActivity.this.getApplicationContext(), saveUriToFile, rectF, i);
                    if (iArr != null) {
                        MainActivity.this.usedImage.setForcedDims(iArr[0], iArr[1], true, MainActivity.this.getApplicationContext());
                    }
                    MainActivity.this.updateBackground(true);
                }
            });
            imageCropperDialog.show();
        } else if (i3 != 16) {
            if (i3 != 45) {
                switch (i3) {
                    case 19:
                        break;
                    case 20:
                        String saveUriToFile2 = saveUriToFile(intent2.getData());
                        ImageSource imageSource2 = new ImageSource();
                        imageSource2.setLocalFilePath(saveUriToFile2);
                        int[] dimensionsFromPath = commonFuncs.getDimensionsFromPath(saveUriToFile2);
                        float max = (float) ((int) (((float) Math.max(helperClass.getContainerWidth(), helperClass.getContainerHeight())) * 0.75f));
                        float min = Math.min(max / ((float) dimensionsFromPath[0]), max / ((float) dimensionsFromPath[1]));
                        this.textContain.addNewShape(ShapeComponent.SHAPE_TYPE_GALLERY, imageSource2, true, 0.0f, 0.0f, (float) ((int) (((float) dimensionsFromPath[0]) * min)), (float) ((int) (((float) dimensionsFromPath[1]) * min)));
                        showCropForCurrentShape();
                        return;
                    case 21:
                        String saveUriToFile3 = saveUriToFile(intent2.getData());
                        ImageSource imageSource3 = new ImageSource();
                        imageSource3.setLocalFilePath(saveUriToFile(intent2.getData()));
                        try {
                            int[] dimensionsFromPath2 = commonFuncs.getDimensionsFromPath(saveUriToFile3);
                            float max2 = (float) ((int) (((float) Math.max(helperClass.getContainerWidth(), helperClass.getContainerHeight())) * 0.75f));
                            float min2 = Math.min(max2 / ((float) dimensionsFromPath2[0]), max2 / ((float) dimensionsFromPath2[1]));
                            saveCurrShapeState(this.textContain.getCurrentShape());
                            this.textContain.editCurrShape(ShapeComponent.SHAPE_TYPE_GALLERY, imageSource3, true, (int) (((float) dimensionsFromPath2[0]) * min2), (int) (((float) dimensionsFromPath2[1]) * min2));
                            showCropForCurrentShape();
                            return;
                        } catch (Exception unused) {
                            return;
                        }
                    default:
                        super.onActivityResult(i, i2, intent);
                        return;
                }
            }
            final boolean z = i3 == 19;
            final String saveUriToFile4 = saveUriToFile(intent2.getData());
            ImageCropperDialog imageCropperDialog2 = new ImageCropperDialog(this, new ImageSource(saveUriToFile4), new RectF(0.0f, 0.0f, 100.0f, 100.0f), 0, false, true, false, false, false);
            imageCropperDialog2.setCircularSupported(false);
            imageCropperDialog2.setCropListener(new ImageCropperDialog.OnCropEventListener() {
                public void cropDone(RectF rectF, int i, boolean z, boolean z2, boolean z3, int[] iArr) {
                    if (!z) {
                        RectF rectF2 = rectF;
                        int i2 = i;
                        boolean z4 = z2;
                        boolean z5 = z3;
                        if (MainActivity.this.textContain.curr_id_shape != -1) {
                            MainActivity mainActivity = MainActivity.this;
                            mainActivity.saveCurrShapeState(mainActivity.textContain.getCurrentShape());
                            MainActivity.this.textContain.shapes.get(Integer.valueOf(MainActivity.this.textContain.curr_id_shape)).setNewTextureSrc(new ImageSource(saveUriToFile4), i2, rectF2, z4, z5);
                            MainActivity.this.doActionFor(85);
                        }
                    } else if (MainActivity.this.textContain.curr_id != -1) {
                        MainActivity mainActivity2 = MainActivity.this;
                        mainActivity2.saveCurrTextState(mainActivity2.textContain.getCurrentText());
                        MainActivity.this.textContain.texts.get(Integer.valueOf(MainActivity.this.textContain.curr_id)).setNewTextureSrc(new ImageSource(saveUriToFile4), i, rectF, z2, z3);
                        MainActivity.this.doActionFor(49);
                    }
                }
            });
            imageCropperDialog2.show();
        } else {
            final String path = this.mCurrentPhotoFile.getPath();
            ImageSource imageSource4 = new ImageSource();
            imageSource4.setLocalFilePath(path);
            ImageCropperDialog imageCropperDialog3 = new ImageCropperDialog(this, imageSource4, (RectF) null, 0, false, false, false, false, true);
            if (this.usedImage.forcedDims) {
                imageCropperDialog3.setAspectAndLock(this.usedImage.getWidth(), this.usedImage.getHeight());
            }
            imageCropperDialog3.setCropListener(new ImageCropperDialog.OnCropEventListener() {
                public void cropDone(RectF rectF, int i, boolean z, boolean z2, boolean z3, int[] iArr) {
                    MainActivity.this.usedImage.setCircular(z);
                    MainActivity.this.usedImage.setFlipH(z2);
                    MainActivity.this.usedImage.setFlipV(z3);
                    MainActivity.this.usedImage.setAsBitmap(MainActivity.this.getApplicationContext(), path, rectF, i);
                    if (iArr != null) {
                        MainActivity.this.usedImage.setForcedDims(iArr[0], iArr[1], true, MainActivity.this.getApplicationContext());
                    }
                    MainActivity.this.updateBackground(true);
                }
            });
            imageCropperDialog3.show();
        }
    }

    private void showCropForCurrentShape() {
        if (this.textContain.curr_id_shape != -1) {
            final int i = this.textContain.curr_id_shape;
            ShapeComponent shapeComponent = this.textContain.shapes.get(Integer.valueOf(i));
            ImageCropperDialog imageCropperDialog = new ImageCropperDialog(this, shapeComponent.getImageSource(), shapeComponent.getBitmapPortion(true), shapeComponent.getBitmapInRotation(), shapeComponent.isBitmapCircularCrop(), true, shapeComponent.isFlipHor(), shapeComponent.isFlipVer(), false);
            imageCropperDialog.setCropListener(new ImageCropperDialog.OnCropEventListener() {
                public void cropDone(RectF rectF, int i, boolean z, boolean z2, boolean z3, int[] iArr) {
                    ShapeComponent shapeComponent = MainActivity.this.textContain.shapes.get(Integer.valueOf(i));
                    if (shapeComponent != null) {
                        RectF rectF2 = rectF;
                        int i2 = i;
                        boolean z4 = z;
                        boolean z5 = z2;
                        boolean z6 = z3;
                        if (!shapeComponent.compareCrop(rectF2, i2, z4, z5, z6)) {
                            MainActivity.this.saveCurrShapeState(shapeComponent);
                            shapeComponent.setCrop(rectF2, i2, z4, z5, z6);
                        }
                    }
                }
            });
            imageCropperDialog.show();
            return;
        }
    }

    public void saveCurrShapeState(ShapeComponent shapeComponent) {
        if (shapeComponent != null) {
            this.history.addAction(shapeComponent.saveToBundle(), HistoryType.shape_action, shapeComponent.reference);
        }
    }

    /* access modifiers changed from: package-private */
    public void saveCurrTextState(TextComponent textComponent) {
        if (textComponent != null) {
            this.history.addAction(textComponent.saveToBundle(), HistoryType.text_action, textComponent.reference);
        }
    }

    public void saveCurrBgState() {
        Bundle bundle = new Bundle();
        putUiStateInBundle(bundle);
        this.history.addAction(bundle, HistoryType.bg_action, "");
    }

    public void saveStatesForReferences(ArrayList<String> arrayList) {
        this.history.startGrouping();
        Iterator<String> it = arrayList.iterator();
        while (it.hasNext()) {
            View objectByRef = this.textContain.getObjectByRef(it.next());
            if (objectByRef instanceof TextComponent) {
                TextComponent textComponent = (TextComponent) objectByRef;
                this.history.addAction(textComponent.saveToBundle(), HistoryType.text_action, textComponent.reference);
            } else if (objectByRef instanceof ShapeComponent) {
                ShapeComponent shapeComponent = (ShapeComponent) objectByRef;
                this.history.addAction(shapeComponent.saveToBundle(), HistoryType.shape_action, shapeComponent.reference);
            }
        }
        this.history.endGrouping();
    }

    /* access modifiers changed from: protected */
    public void onActivityResult(final int i, final int i2, final Intent intent) {
        Log.d("Test", "mylog onActivityResult resultCode " + i2);
        Log.d("Test", "mylog onActivityResult requestCode " + i);
        super.onActivityResult(i, i2, intent);
        if (i2 == 0) {
            return;
        }
        if (intent != null || (this.mCurrentPhotoFile != null && i == 16)) {
            this.textContain.post(new Runnable() {
                public void run() {
                    MainActivity.this.activityResultLogic(i, i2, intent);
                }
            });
        }
    }

    /* JADX DEBUG: Multi-variable search result rejected for TypeSearchVarInfo{r4v12, resolved type: java.io.BufferedOutputStream} */
    /* JADX WARNING: type inference failed for: r4v1, types: [java.io.BufferedOutputStream] */
    /* JADX WARNING: type inference failed for: r4v2 */
    /* JADX WARNING: type inference failed for: r4v5 */
    /* access modifiers changed from: package-private */
    /* JADX WARNING: Multi-variable type inference failed */
    /* JADX WARNING: Removed duplicated region for block: B:48:0x00a8 A[SYNTHETIC, Splitter:B:48:0x00a8] */
    /* JADX WARNING: Removed duplicated region for block: B:51:0x00ad A[Catch:{ IOException -> 0x0061 }] */
    /* JADX WARNING: Removed duplicated region for block: B:53:0x00b2 A[Catch:{ IOException -> 0x0061 }] */
    /* JADX WARNING: Removed duplicated region for block: B:55:0x00b8  */
    /* JADX WARNING: Removed duplicated region for block: B:59:0x00c1 A[SYNTHETIC, Splitter:B:59:0x00c1] */
    /* JADX WARNING: Removed duplicated region for block: B:64:0x00c9 A[Catch:{ IOException -> 0x00c5 }] */
    /* JADX WARNING: Removed duplicated region for block: B:66:0x00ce A[Catch:{ IOException -> 0x00c5 }] */
    /* JADX WARNING: Removed duplicated region for block: B:71:? A[RETURN, SYNTHETIC] */
    public String saveUriToFile(Uri uri) {
        InputStream inputStream;
        BufferedOutputStream bufferedOutputStream;
        BufferedOutputStream bufferedOutputStream2;
        BufferedInputStream bufferedInputStream;
        BufferedInputStream bufferedInputStream2;
        BufferedOutputStream bufferedOutputStream3;
        BufferedOutputStream bufferedOutputStream4;
        Context applicationContext = getApplicationContext();
        File cacheFile = commonFuncs.getCacheFile(commonFuncs.generateName("imported"), applicationContext);
        Log.d("Test", "mylog destinationFile " + cacheFile);
        BufferedInputStream bufferedInputStream3 = null;
        try {
            inputStream = applicationContext.getContentResolver().openInputStream(uri);
            if (inputStream != null) {
                try {
                    bufferedInputStream2 = new BufferedInputStream(inputStream);
                } catch (Exception e) {
                    e = e;
                    bufferedInputStream = null;
                } catch (Throwable th) {
                    th = th;
                    bufferedOutputStream = null;
                    if (bufferedInputStream3 != null) {
                    }
                    if (bufferedOutputStream != null) {
                    }
                    if (inputStream != null) {
                    }
                    throw th;
                }
            } else {
                bufferedInputStream2 = null;
            }
            try {
                bufferedOutputStream4 = new BufferedOutputStream(new FileOutputStream(cacheFile, false));
            } catch (Exception e2) {
                Exception exc = e2;
                bufferedInputStream = bufferedInputStream2;
                e = exc;
                bufferedOutputStream2 = 0;
                try {
                    e.printStackTrace();
                    Log.d("Test", "mylog saveUriToFile exception " + e.getMessage());
                    if (bufferedInputStream != null) {
                        bufferedInputStream.close();
                    }
                    if (bufferedOutputStream2 != 0) {
                        bufferedOutputStream2.close();
                    }
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    cacheFile = null;
                    if (cacheFile != null) {
                    }
                } catch (Throwable th2) {
                    th = th2;
                    bufferedInputStream3 = bufferedInputStream;
                    bufferedOutputStream = bufferedOutputStream2;
                    if (bufferedInputStream3 != null) {
                    }
                    if (bufferedOutputStream != null) {
                    }
                    if (inputStream != null) {
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
                bufferedOutputStream3 = null;
                bufferedInputStream3 = bufferedInputStream2;
                th = th;
                bufferedOutputStream = bufferedOutputStream3;
                if (bufferedInputStream3 != null) {
                    try {
                        bufferedInputStream3.close();
                    } catch (IOException e3) {
                        e3.printStackTrace();
                        throw th;
                    }
                }
                if (bufferedOutputStream != null) {
                    bufferedOutputStream.close();
                }
                if (inputStream != null) {
                    inputStream.close();
                }
                throw th;
            }
            try {
                byte[] bArr = new byte[1024];
                if (bufferedInputStream2 != null) {
                    bufferedInputStream2.read(bArr);
                    do {
                        bufferedOutputStream4.write(bArr);
                    } while (bufferedInputStream2.read(bArr) != -1);
                } else {
                    cacheFile = null;
                }
                if (bufferedInputStream2 != null) {
                    try {
                        bufferedInputStream2.close();
                    } catch (IOException e4) {
                        e4.printStackTrace();
                        cacheFile = null;
                        if (cacheFile != null) {
                        }
                    }
                }
                bufferedOutputStream4.close();
                if (inputStream != null) {
                    inputStream.close();
                }
            } catch (Exception e5) {
                Exception exc2 = e5;
                bufferedInputStream = bufferedInputStream2;
                e = exc2;
                bufferedOutputStream2 = bufferedOutputStream4;
                e.printStackTrace();
                Log.d("Test", "mylog saveUriToFile exception " + e.getMessage());
                if (bufferedInputStream != null) {
                }
                if (bufferedOutputStream2 != 0) {
                }
                if (inputStream != null) {
                }
                cacheFile = null;
                if (cacheFile != null) {
                }
            } catch (Throwable th4) {
                th = th4;
                bufferedOutputStream3 = bufferedOutputStream4;
                bufferedInputStream3 = bufferedInputStream2;
                th = th;
                bufferedOutputStream = bufferedOutputStream3;
                if (bufferedInputStream3 != null) {
                }
                if (bufferedOutputStream != null) {
                }
                if (inputStream != null) {
                }
                throw th;
            }
        } catch (Exception e6) {
            e = e6;
            inputStream = null;
            bufferedInputStream = null;
            bufferedOutputStream2 = bufferedInputStream;
            e.printStackTrace();
            Log.d("Test", "mylog saveUriToFile exception " + e.getMessage());
            if (bufferedInputStream != null) {
            }
            if (bufferedOutputStream2 != 0) {
            }
            if (inputStream != null) {
            }
            cacheFile = null;
            if (cacheFile != null) {
            }
        } catch (Throwable th5) {
            th = th5;
            inputStream = null;
            bufferedOutputStream = null;
            if (bufferedInputStream3 != null) {
            }
            if (bufferedOutputStream != null) {
            }
            if (inputStream != null) {
            }
            throw th;
        }
        if (cacheFile != null) {
            return cacheFile.getPath();
        }
        return null;
    }

    public static void trimCache() {
        try {
            Environment.getExternalStorageDirectory().getAbsolutePath();
            final String str = smContext.getFilesDir() + "/presets";
            final String str2 = smContext.getFilesDir() + "/textstyles";
            File file = new File(smContext.getFilesDir() + "/.cache");
            File file2 = new File(str);
            File file3 = new File(str2);
            File file4 = new File(smContext.getFilesDir() + "/autosave");
            String[] list = file2.list(new FilenameFilter() {
                public boolean accept(File file, String str) {
                    return new File(str + File.separator + str, "deleted").exists();
                }
            });
            if (list != null) {
                for (String str3 : list) {
                    deleteDir(new File(str + File.separator + str3));
                }
            }
            String[] list2 = file3.list(new FilenameFilter() {
                public boolean accept(File file, String str) {
                    return new File(str2 + File.separator + str, "deleted").exists();
                }
            });
            if (list2 != null) {
                for (String str4 : list2) {
                    deleteDir(new File(str2 + File.separator + str4));
                }
            }
            deleteDir(file);
            deleteDir(file4);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void gridOptionsClick(View view) {
        switch (view.getId()) {
            case R.id.grid_add_h:
                this.gridPanel.addHorizontal();
                return;
            case R.id.grid_add_v:
                this.gridPanel.addVertical();
                return;
            case R.id.grid_pos:
                askPositionGrid();
                return;
            case R.id.grid_rem:
                this.gridPanel.remMarker();
                return;
            case R.id.grid_reset:
                askResetGrid();
                return;
            case R.id.grid_settings:
                GridPanel gridPanel2 = this.gridPanel;
                gridPanel2.toggleSelection(!gridPanel2.selectionEnabled);
                return;
            case R.id.grid_snap:
                GridPanel gridPanel3 = this.gridPanel;
                gridPanel3.setSnap(!gridPanel3.snapEnabled);
                return;
            default:
                return;
        }
    }

    private void askResetGrid() {
        final LinearLayout linearLayout = (LinearLayout) LayoutInflater.from(getApplicationContext()).inflate(R.layout.grid_reset, (ViewGroup) null);
        new AlertDialog.Builder(this).setView(linearLayout).setPositiveButton(17039370, new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.gridPanel.startNewFromDialog(((EditText) linearLayout.findViewById(R.id.guide_new_h)).getText().toString(), ((EditText) linearLayout.findViewById(R.id.guide_new_v)).getText().toString());
            }
        }).setNegativeButton(17039360, (DialogInterface.OnClickListener) null).show();
    }

    private void askPositionGrid() {
        LinearLayout linearLayout = new LinearLayout(getApplicationContext());
        linearLayout.setBackgroundResource(R.drawable.rounded_gray_bg);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(GravityCompat.START);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        int dpToPixels = dpToPixels(5);
        layoutParams.topMargin = dpToPixels;
        layoutParams.bottomMargin = dpToPixels;
        int dpToPixels2 = dpToPixels(16);
        layoutParams.rightMargin = dpToPixels2;
        layoutParams.leftMargin = dpToPixels2;
        int currentMarkerPosition = (int) (this.gridPanel.getCurrentMarkerPosition() * 100.0f);
        final option_label option_label = new option_label(getApplicationContext(), getString(R.string.controls_position), true, currentMarkerPosition, 2);
        final slider_ui slider_ui = new slider_ui(getApplicationContext(), 0, 100, currentMarkerPosition);
        option_label.setPadding(0, dpToPixels(10), 0, 0);
        linearLayout.addView(option_label, layoutParams);
        linearLayout.addView(slider_ui, layoutParams);
        slider_ui.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_label.setValue(i);
            }
        });
        new AlertDialog.Builder(this).setView(linearLayout).setPositiveButton(17039370, new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.gridPanel.setCurrentMarkerPosition(((float) slider_ui.getBarValue()) / 100.0f);
            }
        }).setNegativeButton(17039360, (DialogInterface.OnClickListener) null).show();
    }

    public void gridSelectionToggled(boolean z) {
        findViewById(R.id.grid_setting_holder).setVisibility(z ? 0 : 8);
        findViewById(R.id.grid_settings).setSelected(z);
    }

    public void gridSnapToggled(boolean z) {
        findViewById(R.id.grid_snap).setSelected(z);
    }

    public void gridToggled(boolean z) {
        findViewById(R.id.action_grid).setSelected(z);
        findViewById(R.id.grid_float_panel).setVisibility(z ? 0 : 8);
    }

    private String getDate(long j) {
        return DateFormat.getDateTimeInstance(2, 2, Locale.getDefault()).format(new Date(j));
    }

    /* access modifiers changed from: package-private */
    public void openAutoSaveDialog() {
        final String str = getApplicationContext().getFilesDir() + "/autosave";
        final String[] list = new File(str).list(new FilenameFilter() {
            public boolean accept(File file, String str) {
                if (!file.isDirectory()) {
                    return false;
                }
                StringBuilder sb = new StringBuilder();
                sb.append(str);
                sb.append(File.separator);
                sb.append(str);
                return new File(sb.toString(), "valid").exists();
            }
        });
        if (list == null || list.length == 0) {
            msg(getString(R.string.no_autosave));
            return;
        }
        Arrays.sort(list, Collections.reverseOrder());
        String[] strArr = new String[list.length];
        for (int i = 0; i < list.length; i++) {
            strArr[i] = getDate(Long.parseLong(list[i]) * 1000);
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(R.string.available_autosaves);
        builder.setItems(strArr, new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface dialogInterface, final int i) {
                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
                builder.setTitle(R.string.confirm_operation);
                builder.setMessage(R.string.confirm_recover);
                builder.setPositiveButton(17039379, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        MainActivity mainActivity = MainActivity.this;
                        mainActivity.loadPresetFromFile(str + File.separator + list[i], false);
                    }
                });
                builder.setNegativeButton(17039369, (DialogInterface.OnClickListener) null);
                builder.show();
            }
        });
        builder.create().show();
    }

    public void deleteAppFiles() {
        Log.d("PixelLabState", "deleteAppFiles");
        for (String deleteFile : fileList()) {
            deleteFile(deleteFile);
        }
    }

    public static boolean deleteDir(File file) {
        if (file != null && file.exists() && file.isDirectory()) {
            String[] list = file.list();
            for (String file2 : list) {
                if (!deleteDir(new File(file, file2))) {
                    return false;
                }
            }
        }
        if (file != null) {
            return file.delete();
        }
        return false;
    }

    public void updateBackground() {
        this.bg_layout.invalidate();
        this.previewContainer.setBackgroundColor(Color.parseColor(this.bg_layout.contrastColorIsDark() ? "#212121" : "#fafafa"));
    }

    public void setRenderMode(boolean z, float f) {
        this.bg_layout.setRenderMode(z, f);
        this.textContain.setRenderMode(z, f);
        cleanMemory();
    }

    public void cleanMemory() {
        Runtime.getRuntime().gc();
        System.gc();
    }

    public void updateBackground(boolean z) {
        if (z) {
            this.textContain.willResize = true;
            setScreenContent((Bundle) null);
        }
        updateBackground();
    }

    public void recreatePreviewBg(Bundle bundle) {
        GradientMaker.GradientFill gradientFill;
        Bundle bundle2 = bundle;
        if (bundle2 != null) {
            int i = bundle2.getInt(appStateConstants.BG_TYPE, 1);
            int i2 = bundle2.getInt(appStateConstants.BG_WIDTH, 1);
            int i3 = bundle2.getInt(appStateConstants.BG_HEIGHT, 1);
            int i4 = bundle2.getInt(appStateConstants.BG_COLOR, -1);
            String string = bundle2.getString(appStateConstants.BG_GRADIENT_V2);
            if (string == null) {
                gradientFill = new GradientMaker.GradientFill(bundle2.getInt(appStateConstants.BG_GRADIENT_TYPE, 1), bundle2.getInt(appStateConstants.BG_GRADIENT_START, -3355444), bundle2.getInt(appStateConstants.BG_GRADIENT_END, -12303292));
            } else {
                gradientFill = new GradientMaker.GradientFill(string);
            }
            int i5 = bundle2.getInt(appStateConstants.BG_ROTATION, 0);
            if (!bundle2.getBoolean(appStateConstants.BG_PHOTO_V2)) {
                this.usedImage.setOptions(bundle2.getString(appStateConstants.BG_PHOTO_PATH), i4, gradientFill, i, i2, i3, i5);
            } else {
                ImageSource imageSource = new ImageSource(bundle2.getBundle(appStateConstants.BG_PHOTO_SRC));
                CropInfo cropInfo = new CropInfo(bundle2.getBundle(appStateConstants.BG_PHOTO_CROP));
                this.usedImage.setOptions(imageSource, i4, gradientFill, i, i2, i3, bundle2.getInt(appStateConstants.BG_ACTUAL_WIDTH), bundle2.getInt(appStateConstants.BG_ACTUAL_HEIGHT), bundle2.getBoolean(appStateConstants.BG_PHOTO_FORCED_DIM), i5, cropInfo.getPortion(), cropInfo.isCircular(), cropInfo.isFlipH(), cropInfo.isFlipV());
            }
            this.vignetteEffect.setVignetteColor(bundle2.getInt(appStateConstants.EFFECT_VIGNETTE_COLOR, ViewCompat.MEASURED_STATE_MASK));
            this.vignetteEffect.setVignetteAlpha(bundle2.getInt(appStateConstants.EFFECT_VIGNETTE_ALPHA, 170));
            this.quoteEffect.setNumberToRepeat(bundle2.getInt(appStateConstants.EFFECT_NOISE_VAL2, 7));
            this.quoteEffect.setEffectAlpha(bundle2.getInt(appStateConstants.EFFECT_NOISE_ALPHA, 50));
            this.stripesEffect.setEffectAlpha(bundle2.getInt(appStateConstants.EFFECT_STRIPES_ALPHA, 90));
            this.stripesEffect.setNumberToRepeat(bundle2.getInt(appStateConstants.EFFECT_STRIPES_VAL2, 10));
            boolean z = bundle2.getBoolean(appStateConstants.EFFECT_VIGNETTE_ENABLED, false);
            boolean z2 = bundle2.getBoolean(appStateConstants.EFFECT_NOISE_ENABLED, false);
            boolean z3 = bundle2.getBoolean(appStateConstants.EFFECT_STRIPES_ENABLED, false);
            int i6 = 8;
            this.vignetteEffect.setVisibility(z ? 0 : 8);
            this.quoteEffect.setVisibility(z2 ? 0 : 8);
            stripes_bg stripes_bg = this.stripesEffect;
            if (z3) {
                i6 = 0;
            }
            stripes_bg.setVisibility(i6);
            this.bg_layout.setEffectsNoUpdate(bundle2.getInt(appStateConstants.EFFECT_BRIGHTNESS_VAL, 0), bundle2.getInt(appStateConstants.EFFECT_CONTRAST_VAL, 0), bundle2.getInt(appStateConstants.EFFECT_SATURATION_VAL, 0), bundle2.getInt(appStateConstants.EFFECT_HUE_VAL, 0));
        }
    }

    public void setScreenContent(final Bundle bundle) {
        this.currentProjectDir = bundle == null ? null : bundle.getString("projectDir");
        recreatePreviewBg(bundle);
        RelativeLayout relativeLayout = this.previewPanel;
        float f = 1.0f;
        float height = relativeLayout != null ? (float) relativeLayout.getHeight() : 1.0f;
        RelativeLayout relativeLayout2 = this.previewPanel;
        if (relativeLayout2 != null) {
            f = (float) relativeLayout2.getWidth();
        }
        float min = Math.min(f / ((float) this.usedImage.getWidth()), height / ((float) this.usedImage.getHeight()));
        float height2 = ((float) this.usedImage.getHeight()) * min;
        float width = min * ((float) this.usedImage.getWidth());
        int i = (int) height2;
        this.workingArea.getLayoutParams().height = i;
        int i2 = (int) width;
        this.workingArea.getLayoutParams().width = i2;
        this.displayHeight = i;
        this.displayWidth = i2;
        this.workingArea.requestLayout();
        this.workingArea.post(new Runnable() {
            public void run() {
                Bundle bundle = bundle;
                if (bundle != null) {
                    MainActivity.this.recreatePreview(bundle);
                }
            }
        });
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    public void recreatePreview(Bundle bundle) {
        this.textContain.recreateObjects(bundle.getBundle(appStateConstants.OBJECTS_BUNDLE), bundle.getStringArrayList(appStateConstants.OBJECTS_IDS));
        String string = bundle.getString(appStateConstants.OBJECTS_SELECTED_REFERENCE);
        if (string == null) {
            int i = bundle.getInt(appStateConstants.SHAPES_SELECTED_ID);
            int i2 = bundle.getInt(appStateConstants.TEXTS_SELECTED_ID);
            if (i == 0 && i2 == 0) {
                this.textContain.selectShapeId(-1);
                this.textContain.selectTextId(-1);
            } else {
                this.textContain.selectShapeId(i);
                this.textContain.selectTextId(i2);
            }
        } else if (!string.equals("0")) {
            this.textContain.selectByReference(string);
        } else {
            this.textContain.selectShapeId(-1);
            this.textContain.selectTextId(-1);
        }
        toggleQuickActions((this.textContain.curr_id == -1 && this.textContain.curr_id_shape == -1) ? false : true);
    }

    public void msg(String str) {
        Toast.makeText(getApplicationContext(), str, 0).show();
    }

    public void msg(int i) {
        Toast.makeText(getApplicationContext(), i, 0).show();
    }

    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.menu_main, menu);
        return true;
    }

    /* access modifiers changed from: package-private */
    public void minimizeLayers() {
        if (this.layersLayout.getVisibility() == 0) {
            this.layersLayout.animate().x((this.layersLayoutWidth - ((float) this.layersHandle.getWidth())) * -1.0f).setDuration(200).alpha(0.5f).setListener((Animator.AnimatorListener) null).start();
            this.minimizedLayersForAction = true;
        }
    }

    /* access modifiers changed from: package-private */
    public void maximizeLayers() {
        this.minimizedLayersForAction = false;
        if (this.layersLayout.getVisibility() == 0) {
            this.layersLayout.animate().x(0.0f).alpha(1.0f).setDuration(200).setListener((Animator.AnimatorListener) null).start();
        }
    }

    /* access modifiers changed from: package-private */
    public void hideLayers() {
        this.layersLayout.animate().x(this.layersLayoutWidth * -1.0f).setDuration(200).alpha(0.0f).setListener(new Animator.AnimatorListener() {
            public void onAnimationCancel(Animator animator) {
            }

            public void onAnimationRepeat(Animator animator) {
            }

            public void onAnimationStart(Animator animator) {
            }

            public void onAnimationEnd(Animator animator) {
                MainActivity.this.layersLayout.setVisibility(4);
                MainActivity.this.layersHolder.disable();
            }
        }).start();
    }

    /* access modifiers changed from: package-private */
    public void enableLayers(boolean z) {
        findViewById(R.id.action_layers).setSelected(z);
        findViewById(R.id.layers_layout_delete).setVisibility(8);
        findViewById(R.id.layers_layout_edit).setVisibility(8);
        findViewById(R.id.layers_layout_merge).setVisibility(8);
        ((ImageButton) findViewById(R.id.layers_layout_selection)).setImageResource(R.drawable.layers_select_start);
        if (z) {
            this.layersLayout.setX(this.layersLayoutWidth * -1.0f);
            this.layersLayout.setAlpha(0.0f);
            this.layersLayout.setVisibility(0);
            this.layersHolder.enable();
            maximizeLayers();
            return;
        }
        hideLayers();
    }

    /* access modifiers changed from: package-private */
    public void toggleLayers() {
        if (this.layersLayout.getVisibility() != 0) {
            enableLayers(true);
        } else {
            enableLayers(false);
        }
    }

    /* access modifiers changed from: private */
    public void aboutDialog() {
        View inflate = getLayoutInflater().inflate(R.layout.about_dialog, (ViewGroup) null);
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setView(inflate);
        builder.setPositiveButton(17039370, (DialogInterface.OnClickListener) null);
        TextView textView = (TextView) inflate.findViewById(R.id.CreditText);
        textView.setPadding(dpToPixels(5), dpToPixels(5), dpToPixels(5), 0);
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(getAssets().open("misc/credit"), C.UTF8_NAME));
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                sb.append(readLine);
            }
            bufferedReader.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
        String sb2 = sb.toString();
        if (!sb2.isEmpty()) {
            textView.setText(Html.fromHtml(sb2));
            textView.setVisibility(0);
        }
        builder.show();
    }

    /* access modifiers changed from: private */
    public void removeObject() {
        this.textContain.removeCurrentObject();
    }

    /* access modifiers changed from: private */
    public boolean isNetworkAvailable() {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) getSystemService("connectivity")).getActiveNetworkInfo();
        return activeNetworkInfo != null && activeNetworkInfo.isConnected();
    }

    public void exportImage(int i, int i2, Bitmap.CompressFormat compressFormat, export_image_dialog export_image_dialog, boolean z, String str) {
        Bitmap bitmap;
        int containerWidth = helperClass.getContainerWidth();
        int containerHeight = helperClass.getContainerHeight();
        Bitmap.Config config = Bitmap.Config.ARGB_8888;
        float f = (float) containerWidth;
        float f2 = (float) containerHeight;
        float max = Math.max(1.0f, Math.max(((float) i) / f, ((float) i2) / f2));
        this.workingArea.setVisibility(4);
        setRenderMode(true, max);
        try {
            bitmap = Bitmap.createBitmap((int) (f * max), (int) (f2 * max), config);
        } catch (Throwable unused) {
            bitmap = null;
        }
        if (bitmap == null) {
            new AlertDialog.Builder(this).setMessage(getString(R.string.error_render_size)).setPositiveButton(17039370, (DialogInterface.OnClickListener) null).show();
            setRenderMode(false, 1.0f);
            this.workingArea.setVisibility(0);
            updateBackground();
            this.textContain.redrawAll();
            return;
        }
        Canvas canvas = new Canvas(bitmap);
        canvas.scale(max, max);
        Canvas canvas2 = canvas;
        final ProgressDialog progressDialog = new ProgressDialog(this);
        progressDialog.setMessage(getString(R.string.image_render));
        progressDialog.setCancelable(false);
        progressDialog.show();
        final Canvas canvas3 = canvas2;
        final Bitmap bitmap2 = bitmap;
        final int i3 = i;
        final int i4 = i2;
        final Bitmap.CompressFormat compressFormat2 = compressFormat;
        final export_image_dialog export_image_dialog2 = export_image_dialog;
        final boolean z2 = z;
        final String str2 = str;
        AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() {
            public void doOnBackground() {
                final boolean z;
                try {
                    MainActivity.this.bg_layout.draw(canvas3);
                    if (MainActivity.this.quoteEffect.getVisibility() == 0) {
                        MainActivity.this.quoteEffect.draw(canvas3);
                    }
                    if (MainActivity.this.stripesEffect.getVisibility() == 0) {
                        MainActivity.this.stripesEffect.draw(canvas3);
                    }
                    MainActivity.this.textContain.draw(canvas3);
                    if (MainActivity.this.vignetteEffect.getVisibility() == 0) {
                        MainActivity.this.vignetteEffect.draw(canvas3);
                    }
                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                        public void doInUIThread() {
                            MainActivity.this.setProgressMessage(progressDialog, MainActivity.this.getString(R.string.background_saving_image));
                        }
                    });
                    final File whereToSave = getWhereToSave();
                    try {
                        saveBitmapToStorage(bitmap2, whereToSave);
                        z = true;
                    } catch (Throwable th) {
                        Log.d("Test", "mylog saving exception: " + th.getMessage());
                        z = false;
                    }
                    Log.d("Test", "mylog savingDone: " + z);
                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                        public void doInUIThread() {
                            AnonymousClass52.this.doAfterDone();
                            if (z) {
                                MainActivity.this.dismissExportDialog(export_image_dialog2);
                                MainActivity.this.msg(MainActivity.this.getString(R.string.image_saved));
                                try {
                                    AnonymousClass52.this.putInGalleryAndShare(whereToSave);
                                } catch (Exception e) {
                                    MainActivity.this.msg("An error has occurred while sharing the image!");
                                    Log.d("test", "mylog errors saving image: " + e.getMessage());
                                } catch (Error unused) {
                                }
                                MainActivity.this.showInterstitial();
                                return;
                            }
                            MainActivity.this.msg(MainActivity.this.getString(R.string.error_save_image));
                        }
                    });
                } catch (Throwable unused) {
                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                        public void doInUIThread() {
                            MainActivity.this.msg(MainActivity.this.getString(R.string.rendering_problem_dims));
                            AnonymousClass52.this.doAfterDone();
                        }
                    });
                }
            }

            /* access modifiers changed from: private */
            public void doAfterDone() {
                MainActivity.this.dismissProgressDialog(progressDialog);
                MainActivity.this.setRenderMode(false, 1.0f);
                MainActivity.this.workingArea.setVisibility(0);
                MainActivity.this.updateBackground();
                MainActivity.this.textContain.redrawAll();
            }

            /* access modifiers changed from: private */
            public void putInGalleryAndShare(File file) {
                String concat = "image/".concat(compressFormat2 == Bitmap.CompressFormat.PNG ? "png" : "jpg");
                Log.d("test", "mylog putInGalleryAndShare point 1");
                MediaScannerConnection.scanFile(MainActivity.this, new String[]{file.getPath()}, new String[]{concat}, (MediaScannerConnection.OnScanCompletedListener) null);
                Log.d("test", "mylog putInGalleryAndShare point 2");
                Uri uriForFile = FileProvider.getUriForFile(MainActivity.this, "com.imaginstudio.imagetools.pixellab.fileprovider", file);
                Log.d("test", "mylog putInGalleryAndShare point 3");
                Log.d("test", "mylog putInGalleryAndShare uri: " + uriForFile);
                boolean z = z2;
                if (z && str2 == null) {
                    Intent intent = new Intent("android.intent.action.SEND");
                    intent.addFlags(524288);
                    intent.setType(concat);
                    intent.putExtra("android.intent.extra.STREAM", uriForFile);
                    intent.addFlags(1);
                    MainActivity mainActivity = MainActivity.this;
                    mainActivity.startActivity(Intent.createChooser(intent, mainActivity.getString(R.string.image_share)));
                } else if (z) {
                    Intent intent2 = new Intent("android.intent.action.SEND");
                    intent2.setType(concat);
                    intent2.putExtra("android.intent.extra.TEXT", "made using PixelLab");
                    intent2.putExtra("android.intent.extra.STREAM", uriForFile);
                    intent2.setPackage(str2);
                    intent2.addFlags(1);
                    try {
                        MainActivity.this.startActivity(intent2);
                    } catch (ActivityNotFoundException unused) {
                        MainActivity mainActivity2 = MainActivity.this;
                        mainActivity2.msg(mainActivity2.getString(R.string.error_load_app));
                    }
                }
            }

            private File getWhereToSave() {
                StringBuilder sb = new StringBuilder();
                sb.append(new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date()));
                sb.append(compressFormat2 == Bitmap.CompressFormat.PNG ? ".png" : ".jpg");
                String sb2 = sb.toString();
                File file = new File(Environment.getExternalStorageDirectory() + File.separator + "Documents/pixelLab");
                file.mkdirs();
                return new File(file, sb2);
            }

            private void saveBitmapToStorage(Bitmap bitmap, File file) throws Throwable {
                Log.d("test", "mylog saveBitmapToStorage whereToSave: " + file);
                try {
                    Bitmap.createScaledBitmap(bitmap, i3, i4, true).compress(compressFormat2, 100, new FileOutputStream(file));
                } catch (Throwable th) {
                    bitmap.compress(compressFormat2, 100, new FileOutputStream(file));
                    Log.d("test", "mylog errors saveBitmapToStorage: " + th.getMessage());
                }
            }
        });
    }

    /* access modifiers changed from: private */
    public void dismissExportDialog(export_image_dialog export_image_dialog) {
        if (export_image_dialog != null && export_image_dialog.isShowing()) {
            try {
                export_image_dialog.dismiss();
            } catch (Exception unused) {
            }
        }
    }

    /* access modifiers changed from: private */
    public void setProgressMessage(ProgressDialog progressDialog, String str) {
        if (progressDialog != null) {
            try {
                progressDialog.setMessage(str);
            } catch (Exception unused) {
            }
        }
    }

    /* access modifiers changed from: private */
    public void dismissProgressDialog(ProgressDialog progressDialog) {
        if (progressDialog != null) {
            try {
                progressDialog.dismiss();
            } catch (Exception unused) {
            }
        }
    }

    public void presetsChanged() {
        ControlsHolder controlsHolder = (ControlsHolder) getSupportFragmentManager().findFragmentByTag("fragment_tools");
        if (controlsHolder != null) {
            controlsHolder.informPresetsChanged();
        }
    }

    public void loadPresetFromAsset(final String str) {
        final AnonymousClass53 r0 = new Runnable() {
            public void run() {
                AssetManager assets = MainActivity.this.getAssets();
                JSONObject jSONObject = null;
                try {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(assets.open(str + "/data.plab")));
                    StringBuffer stringBuffer = new StringBuffer();
                    char[] cArr = new char[1024];
                    while (true) {
                        int read = bufferedReader.read(cArr);
                        if (read > 0) {
                            stringBuffer.append(cArr, 0, read);
                        } else {
                            try {
                                break;
                            } catch (JSONException e) {
                                e.printStackTrace();
                            }
                        }
                    }
                    jSONObject = new JSONObject(stringBuffer.toString());
                } catch (IOException e2) {
                    e2.printStackTrace();
                }
                try {
                    Bundle convertToBundle = BundleJSONConverter.convertToBundle(jSONObject);
                    if (convertToBundle != null) {
                        MainActivity.this.layersHolder.disable();
                        MainActivity.this.enableLayers(false);
                        MainActivity.this.textContain.resetAll();
                        MainActivity.this.clearHistory();
                        MainActivity.this.setScreenContent(convertToBundle);
                        MainActivity.this.updateBackground(false);
                        if (MainActivity.this.zoomWidget != null) {
                            MainActivity.this.zoomWidget.resetZoom(true);
                        }
                    }
                } catch (JSONException e3) {
                    e3.printStackTrace();
                }
            }
        };
        if (doneSomething()) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this);
            builder.setTitle(getString(R.string.operation_confirmation));
            builder.setMessage(getString(R.string.confirmation_apply_preset));
            builder.setPositiveButton(getApplicationContext().getString(17039379), new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface dialogInterface, int i) {
                    r0.run();
                }
            });
            builder.setNegativeButton(getApplicationContext().getString(17039369), (DialogInterface.OnClickListener) null);
            builder.show();
            return;
        }
        r0.run();
    }

    /* access modifiers changed from: private */
    public void clearHistory() {
        if (this.history.clearHistory() > 20) {
            showInterstitial();
        }
    }

    public void pickNewTexture(boolean z) {
        pickGalleryImage(z ? 45 : 19);
    }

    /* access modifiers changed from: package-private */
    public Bundle assetJsonToBundle(String str) {
        JSONObject jSONObject;
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(getAssets().open(str)));
            StringBuffer stringBuffer = new StringBuffer();
            char[] cArr = new char[1024];
            while (true) {
                int read = bufferedReader.read(cArr);
                if (read > 0) {
                    stringBuffer.append(cArr, 0, read);
                } else {
                    try {
                        break;
                    } catch (JSONException e) {
                        e.printStackTrace();
                        jSONObject = null;
                        return BundleJSONConverter.convertToBundle(jSONObject);
                    }
                }
            }
            jSONObject = new JSONObject(stringBuffer.toString());
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        try {
            return BundleJSONConverter.convertToBundle(jSONObject);
        } catch (Exception unused) {
            return null;
        }
    }

    /* access modifiers changed from: package-private */
    public Bundle fileJsonToBundle(String str) {
        try {
            return fileJsonToBundle(new FileInputStream(str));
        } catch (FileNotFoundException unused) {
            return null;
        }
    }

    /* access modifiers changed from: package-private */
    public Bundle fileJsonToBundle(FileInputStream fileInputStream) {
        JSONObject jSONObject;
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(fileInputStream));
            StringBuffer stringBuffer = new StringBuffer();
            char[] cArr = new char[1024];
            while (true) {
                int read = bufferedReader.read(cArr);
                if (read > 0) {
                    stringBuffer.append(cArr, 0, read);
                } else {
                    try {
                        break;
                    } catch (JSONException e) {
                        e.printStackTrace();
                        jSONObject = null;
                        return BundleJSONConverter.convertToBundle(jSONObject);
                    }
                }
            }
            jSONObject = new JSONObject(stringBuffer.toString());
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        try {
            return BundleJSONConverter.convertToBundle(jSONObject);
        } catch (Exception unused) {
            return null;
        }
    }

    public void applyStyle(String str, boolean z) {
        Bundle bundle;
        TextComponent currentText = this.textContain.getCurrentText();
        if (currentText != null) {
            if (z) {
                bundle = assetJsonToBundle(str + "/data.plab");
            } else {
                bundle = doOpOnBundleRes(fileJsonToBundle(str + "/data.plab"), str, ResOp.fixAbsolute);
            }
            if (bundle != null) {
                saveCurrTextState(currentText);
                currentText.applyBundle(bundle, false, true);
            }
        }
    }

    public void loadPresetFromFile(final String str, boolean z) {
        final AnonymousClass55 r0 = new Runnable() {
            public void run() {
                MainActivity mainActivity = MainActivity.this;
                Bundle doOpOnBundleRes = mainActivity.doOpOnBundleRes(mainActivity.fileJsonToBundle(str + "/data.plab"), str, ResOp.fixAbsolute);
                if (doOpOnBundleRes != null) {
                    MainActivity.this.layersHolder.disable();
                    MainActivity.this.enableLayers(false);
                    MainActivity.this.textContain.resetAll();
                    MainActivity.this.clearHistory();
                    if (!str.contains("/autosave/")) {
                        doOpOnBundleRes.putString("projectDir", str);
                    }
                    MainActivity.this.setScreenContent(doOpOnBundleRes);
                    MainActivity.this.updateBackground(false);
                    if (MainActivity.this.zoomWidget != null) {
                        MainActivity.this.zoomWidget.resetZoom(true);
                    }
                }
            }
        };
        if (!doneSomething() || !z) {
            r0.run();
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(getString(R.string.operation_confirmation));
        builder.setMessage(getString(R.string.confirmation_apply_preset));
        builder.setPositiveButton(getApplicationContext().getString(17039379), new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                r0.run();
            }
        });
        builder.setNegativeButton(getApplicationContext().getString(17039369), (DialogInterface.OnClickListener) null);
        builder.show();
    }

    private boolean doneSomething() {
        return this.history.hasHistory();
    }

    /* access modifiers changed from: private */
    public void saveCurrentAsPresetOverwrite(String str) {
        final File file = new File(getApplicationContext().getFilesDir() + "/presets/" + str);
        new File(file, "data.plab").delete();
        final Bundle bundle = new Bundle();
        putStateInBundle(bundle);
        putUiStateInBundle(bundle);
        final ProgressDialog progressDialog = new ProgressDialog(this);
        progressDialog.setMessage(getString(R.string.pending_saving));
        progressDialog.show();
        final String str2 = str;
        AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() {
            public void doOnBackground() {
                final boolean z;
                try {
                    MainActivity.this.saveJson(bundle, str2);
                    z = true;
                } catch (Exception unused) {
                    z = false;
                }
                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                    public void doInUIThread() {
                        MainActivity.this.textContain.invalidate();
                        try {
                            MainActivity.this.saveAPreview().compress(Bitmap.CompressFormat.JPEG, 100, new FileOutputStream(new File(new File(MainActivity.this.getApplicationContext().getFilesDir() + "/presets/" + str2), "thumb")));
                        } catch (FileNotFoundException e) {
                            e.printStackTrace();
                        }
                    }
                });
                if (!z) {
                    MainActivity.deleteDir(file);
                }
                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                    public void doInUIThread() {
                        if (MainActivity.this.getApplicationContext() != null) {
                            if (!z) {
                                Toast.makeText(MainActivity.this.getApplicationContext(), MainActivity.this.getString(R.string.error_saving), 0).show();
                            } else {
                                Toast.makeText(MainActivity.this.getApplicationContext(), MainActivity.this.getString(R.string.info_saving_done), 0).show();
                            }
                            MainActivity.this.presetsChanged();
                            MainActivity.this.workingArea.post(new Runnable() {
                                public void run() {
                                    MainActivity.this.textContain.redrawAll();
                                }
                            });
                            if (progressDialog != null && progressDialog.isShowing()) {
                                try {
                                    progressDialog.dismiss();
                                } catch (Exception unused) {
                                }
                            }
                            MainActivity.this.showInterstitial();
                        }
                    }
                });
            }
        });
    }

    public void saveCurrentAsPreset(final String str) {
        if (new File(getApplicationContext().getFilesDir() + "/presets/" + str).exists()) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this);
            builder.setTitle(R.string.confirm_operation);
            builder.setMessage(R.string.project_exists);
            builder.setNegativeButton(17039360, (DialogInterface.OnClickListener) null);
            builder.setPositiveButton(17039370, new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.this.saveCurrentAsPresetOverwrite(str);
                }
            });
            builder.show();
            return;
        }
        saveCurrentAsPresetOverwrite(str);
    }

    public void saveJson(Bundle bundle, String str) throws Exception {
        File file = new File(getApplicationContext().getFilesDir() + "/presets/" + str);
        File file2 = new File(getApplicationContext().getFilesDir() + "/presets/" + str + "/data.plab");
        new File(getApplicationContext().getFilesDir() + "/presets/" + str + "/res");
        file.mkdirs();
        StringBuilder sb = new StringBuilder();
        sb.append(getApplicationContext().getFilesDir());
        sb.append("/presets");
        commonFuncs.putNoMediaHere(new File(sb.toString()));
        JSONObject convertToJSON = BundleJSONConverter.convertToJSON(doOpOnBundleRes(bundle, file.getAbsolutePath(), ResOp.persist));
        if (convertToJSON != null) {
            String jSONObject = convertToJSON.toString();
            try {
                BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file2));
                bufferedWriter.write(jSONObject);
                bufferedWriter.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    /* access modifiers changed from: package-private */
    public Bundle doOpOnBundleRes(Bundle bundle, String str, ResOp resOp) {
        String string;
        String str2;
        if (bundle == null) {
            return null;
        }
        if (!str.contains("/autosave/")) {
            for (String str3 : bundle.keySet()) {
                if (bundle.get(str3) instanceof Bundle) {
                    doOpOnBundleRes(bundle.getBundle(str3), str, resOp);
                } else if ((str3.equals(appStateConstants.IMG_SRC_PATH) || str3.equals(appStateConstants.TEXTS_SPANS_INTERVALS_FONT)) && (string = bundle.getString(str3)) != null && !string.isEmpty()) {
                    String str4 = File.separator + "res" + File.separator;
                    if ((str3.equals(appStateConstants.IMG_SRC_PATH) && ((resOp == ResOp.persist && ImageSource.SourceType.local_file.name().equals(bundle.getString(appStateConstants.IMG_SRC_SOURCE_TYPE))) || (resOp == ResOp.fixAbsolute && string.contains(str4)))) || (str3.equals(appStateConstants.TEXTS_SPANS_INTERVALS_FONT) && ((resOp == ResOp.fixAbsolute && string.contains(str4)) || (resOp == ResOp.persist && !string.startsWith("fonts"))))) {
                        File file = new File(string);
                        try {
                            if (resOp == ResOp.persist) {
                                str2 = copyDirectory(file, new File(str + str4, commonFuncs.generateName(""))).getAbsolutePath();
                            } else {
                                str2 = str + str4 + file.getName();
                            }
                            bundle.putString(str3, str2);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                }
            }
        }
        return bundle;
    }

    public File copyDirectory(File file, File file2) throws IOException {
        if (!file.isDirectory()) {
            File parentFile = file2.getParentFile();
            if (parentFile == null || parentFile.exists() || parentFile.mkdirs()) {
                FileInputStream fileInputStream = new FileInputStream(file);
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                byte[] bArr = new byte[1024];
                while (true) {
                    int read = fileInputStream.read(bArr);
                    if (read > 0) {
                        fileOutputStream.write(bArr, 0, read);
                    } else {
                        fileInputStream.close();
                        fileOutputStream.close();
                        return file2;
                    }
                }
            } else {
                throw new IOException("Cannot create dir " + parentFile.getAbsolutePath());
            }
        } else if (file2.exists() || file2.mkdirs()) {
            String[] list = file.list();
            for (int i = 0; i < list.length; i++) {
                copyDirectory(new File(file, list[i]), new File(file2, list[i]));
            }
            return file2;
        } else {
            throw new IOException("Cannot create dir " + file2.getAbsolutePath());
        }
    }

    public Bitmap saveAPreview() {
        if (!helperClass.safetyCheck()) {
            return Bitmap.createBitmap(1, 1, Bitmap.Config.RGB_565);
        }
        Bitmap createBitmap = Bitmap.createBitmap(helperClass.getContainerWidth(), helperClass.getContainerHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas();
        canvas.setBitmap(createBitmap);
        this.workingArea.draw(canvas);
        float min = Math.min(256.0f / ((float) createBitmap.getWidth()), 256.0f / ((float) createBitmap.getHeight()));
        return Bitmap.createScaledBitmap(createBitmap, (int) (((float) createBitmap.getWidth()) * min), (int) (min * ((float) createBitmap.getHeight())), true);
    }

    /* access modifiers changed from: package-private */
    public void showProjectBrowser(final boolean z) {
        new projectsBrowser(this, z, getSupportFragmentManager(), new projectsBrowser.projectPickEvent() {
            public void loadProject(String str) {
                MainActivity.this.loadPresetFromFile(str, true);
                if (z) {
                    MainActivity.this.presetsChanged();
                }
            }

            public void removeProject(String str) {
                MainActivity.this.removePreset(str);
                MainActivity.this.presetsChanged();
            }
        }).show();
    }

    public void removePreset(String str) {
        commonFuncs.putEmptyFileHere(new File(str), "deleted");
    }

    public String getDeviceName() {
        String str = Build.MANUFACTURER;
        String str2 = Build.MODEL;
        return str + " | " + str2 + " |  , Android " + Build.VERSION.CODENAME + Build.VERSION.SDK_INT + ", Screen : " + Resources.getSystem().getDisplayMetrics().widthPixels + "x" + Resources.getSystem().getDisplayMetrics().heightPixels;
    }

    private String capitalize(String str) {
        if (str == null || str.length() == 0) {
            return "";
        }
        char charAt = str.charAt(0);
        if (Character.isUpperCase(charAt)) {
            return str;
        }
        return Character.toUpperCase(charAt) + str.substring(1);
    }

    public void onStart() {
        super.onStart();
        startAutoSave();
    }

    public void onStop() {
        super.onStop();
        stopAutoSave();
    }

    public void setBgFillOptions(int i, int i2, GradientMaker.GradientFill gradientFill) {
        this.usedImage.setFillOptionsNoUpdate(i, i2, gradientFill);
        updateBackground();
    }

    public void setUsedImage(CurrImage currImage) {
        currImage.shouldUnloadBitmap = true;
        this.usedImage = currImage;
        this.bg_layout.setUsedImage(currImage);
    }

    /* access modifiers changed from: package-private */
    public void loadQuickMenus() {
        createMainMenu();
        createAddNewMenu();
        createSaveMenu();
        ViewGroup viewGroup = (ViewGroup) getLayoutInflater().inflate(R.layout.quick_edit_text, (ViewGroup) null);
        addClickListenersTo(viewGroup, History.ComponentType.text);
        PopupWindow popupWindow = new PopupWindow(this);
        this.quickTextMenu = popupWindow;
        popupWindow.setContentView(viewGroup);
        this.quickTextMenu.setWidth(-2);
        this.quickTextMenu.setHeight(-2);
        this.quickTextMenu.setBackgroundDrawable(ContextCompat.getDrawable(getApplicationContext(), R.drawable.quick_edit_bg));
        this.quickTextMenu.setFocusable(true);
        ViewGroup viewGroup2 = (ViewGroup) getLayoutInflater().inflate(R.layout.quick_edit_shape, (ViewGroup) null);
        addClickListenersTo(viewGroup2, History.ComponentType.shape);
        PopupWindow popupWindow2 = new PopupWindow(this);
        this.quickShapeMenu = popupWindow2;
        popupWindow2.setContentView(viewGroup2);
        this.quickShapeMenu.setWidth(-2);
        this.quickShapeMenu.setHeight(-2);
        this.quickShapeMenu.setBackgroundDrawable(ContextCompat.getDrawable(getApplicationContext(), R.drawable.quick_edit_bg));
        this.quickShapeMenu.setFocusable(true);
        ViewGroup viewGroup3 = (ViewGroup) getLayoutInflater().inflate(R.layout.quick_edit_multiple, (ViewGroup) null);
        addClickListenersTo(viewGroup3, History.ComponentType.multiple);
        PopupWindow popupWindow3 = new PopupWindow(this);
        this.quickMultipleMenu = popupWindow3;
        popupWindow3.setContentView(viewGroup3);
        this.quickMultipleMenu.setWidth(-2);
        this.quickMultipleMenu.setHeight(-2);
        this.quickMultipleMenu.setBackgroundDrawable(ContextCompat.getDrawable(getApplicationContext(), R.drawable.quick_edit_bg));
        this.quickMultipleMenu.setFocusable(true);
        ViewGroup viewGroup4 = (ViewGroup) getLayoutInflater().inflate(R.layout.text_style_popup, (ViewGroup) null);
        addClickListenersTo(viewGroup4, History.ComponentType.text);
        PopupWindow popupWindow4 = new PopupWindow(this);
        this.textStylesMenu = popupWindow4;
        popupWindow4.setContentView(viewGroup4);
        this.textStylesMenu.setWidth(-2);
        this.textStylesMenu.setHeight(-2);
        this.textStylesMenu.setBackgroundDrawable(ContextCompat.getDrawable(getApplicationContext(), R.drawable.quick_edit_bg));
        this.textStylesMenu.setFocusable(true);
    }

    /* access modifiers changed from: package-private */
    public void createSaveMenu() {
        CustomTextMenu customTextMenu = new CustomTextMenu(this);
        this.saveMenu = customTextMenu;
        customTextMenu.addItem(R.string.save_changes, new Runnable() {
            public void run() {
                if (MainActivity.this.currentProjectDir != null && !MainActivity.this.currentProjectDir.isEmpty()) {
                    MainActivity mainActivity = MainActivity.this;
                    mainActivity.saveCurrentAsPresetOverwrite(mainActivity.currentProjectDir.substring(MainActivity.this.currentProjectDir.lastIndexOf("/") + 1));
                }
            }
        });
        this.saveMenu.addItem(R.string.action_save_project, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(76);
            }
        });
        this.saveMenu.addItem(R.string.save_image, new Runnable() {
            public void run() {
                MainActivity.this.showExportDialog();
            }
        });
        this.saveMenu.done();
        this.saveMenu.hideFirstItem(true);
    }

    /* access modifiers changed from: package-private */
    public void createAddNewMenu() {
        CustomTextMenu customTextMenu = new CustomTextMenu(this);
        this.addNewMenu = customTextMenu;
        customTextMenu.addItem(R.string.action_addText, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(1);
            }
        });
        this.addNewMenu.addItem(R.string.action_addText_date, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(1);
                MainActivity.this.textContain.texts.get(Integer.valueOf(MainActivity.this.textContain.curr_id)).setText(android.text.format.DateFormat.getDateFormat(MainActivity.this.getApplicationContext()).format(new Date()), true);
            }
        });
        this.addNewMenu.addItem(R.string.action_addSticker, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(21);
            }
        });
        this.addNewMenu.addItem(R.string.sticker_shapes, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(-60);
            }
        });
        this.addNewMenu.addItem(R.string.action_addGallery, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(29);
            }
        });
        this.addNewMenu.addItem(R.string.action_addDraw, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(-30);
            }
        });
        this.addNewMenu.done();
    }

    /* access modifiers changed from: package-private */
    public void createMainMenu() {
        CustomTextMenu customTextMenu = new CustomTextMenu(this);
        this.mainMenu = customTextMenu;
        customTextMenu.addItem(R.string.action_setBg_gallery, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(31);
            }
        });
        this.mainMenu.addItem(R.string.fullscreen_set, new Runnable() {
            public void run() {
                MainActivity.this.toggleFullscreen();
            }
        });
        this.mainMenu.addItem(R.string.action_setBg_camera, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(32);
            }
        });
        this.mainMenu.addItem(R.string.action_export_image, new Runnable() {
            public void run() {
                MainActivity.this.showExportDialog();
            }
        });
        this.mainMenu.addItem(R.string.image_size, new Runnable() {
            public void run() {
                MainActivity.this.doActionFor(65);
            }
        });
        this.mainMenu.addItem(R.string.action_feedback, new Runnable() {
            public void run() {
                if (MainActivity.this.isNetworkAvailable()) {
                    MainActivity mainActivity = MainActivity.this;
                    new ContactDialog(mainActivity, mainActivity.getDeviceName()).show();
                    return;
                }
                MainActivity mainActivity2 = MainActivity.this;
                mainActivity2.msg(mainActivity2.getString(R.string.error_no_internet));
            }
        });
        this.mainMenu.addItem(R.string.action_tutorials, new Runnable() {
            public void run() {
                try {
                    MainActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(MainActivity.this.getString(R.string.youtube_tutorials))));
                } catch (Exception unused) {
                }
            }
        });
        Log.d("test", "mylog mainMenu.addItem");
        this.mainMenu.addItem(R.string.action_remove_ads, new MainActivity$$ExternalSyntheticLambda7(this), true);
        this.mainMenu.addItem(R.string.open_autosave, new Runnable() {
            public void run() {
                MainActivity.this.openAutoSaveDialog();
            }
        });
        this.mainMenu.addItem(R.string.open_plp, new Runnable() {
            public void run() {
                MainActivity.this.showProjectBrowser(true);
            }
        });
        this.mainMenu.addItem(R.string.action_about, new Runnable() {
            public void run() {
                MainActivity.this.aboutDialog();
            }
        });
        this.mainMenu.addItem(R.string.action_exit, new Runnable() {
            public void run() {
                new AlertDialog.Builder(MainActivity.this).setMessage(R.string.exit_confirm).setTitle(R.string.confirm_operation).setNegativeButton(17039369, (DialogInterface.OnClickListener) null).setPositiveButton(17039379, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        MainActivity.this.tinydb.putBoolean(MainActivity.EXITED_BY_USER, true);
                        MainActivity.this.finish();
                    }
                }).show();
            }
        });
        this.mainMenu.done();
    }

    /* access modifiers changed from: private */
    public void toggleFullscreen() {
        if (this.isFullscreen) {
            this.exitFScreen.animate().alpha(0.0f).setListener((Animator.AnimatorListener) null);
            this.exitFScreen.setVisibility(8);
            this.zoomWidget.resetZoom(false);
            this.topBar.setVisibility(0);
            this.topBar.animate().y(0.0f).alpha(1.0f).setListener((Animator.AnimatorListener) null);
            this.toolsPanel.setVisibility(0);
            this.toolsPanel.animate().alpha(1.0f).setListener((Animator.AnimatorListener) null);
        } else {
            this.topBar.animate().y((float) (this.topBar.getHeight() * -1)).alpha(0.0f).setDuration(150).setListener((Animator.AnimatorListener) null);
            this.exitFScreen.setAlpha(0.0f);
            this.exitFScreen.setVisibility(0);
            this.toolsPanel.animate().alpha(0.0f).setListener((Animator.AnimatorListener) null);
            this.topBar.setVisibility(8);
            this.toolsPanel.setVisibility(8);
            this.zoomWidget.setZoomLevel(Math.min(((float) this.content.getWidth()) / ((float) this.workingArea.getWidth()), ((float) this.content.getHeight()) / ((float) this.workingArea.getHeight())));
            this.exitFScreen.animate().alpha(1.0f).setListener((Animator.AnimatorListener) null);
        }
        this.isFullscreen = !this.isFullscreen;
    }

    /* access modifiers changed from: package-private */
    public void toggleNonModalControls(boolean z) {
        toggleNonModalControls_r(z, this.topBar);
        this.hiddenNonModal = !z;
    }

    /* access modifiers changed from: package-private */
    public void toggleNonModalControls_r(boolean z, View view) {
        if (view != null) {
            int i = 8;
            if (view instanceof ViewGroup) {
                if (view.getId() == R.id.top_Bar_social) {
                    if (z) {
                        i = 0;
                    }
                    view.setVisibility(i);
                } else if (view.getId() != R.id.zoom_button) {
                    ViewGroup viewGroup = (ViewGroup) view;
                    for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                        toggleNonModalControls_r(z, viewGroup.getChildAt(i2));
                    }
                }
            } else if (view.getId() != R.id.action_grid) {
                if (z) {
                    i = 0;
                }
                view.setVisibility(i);
            }
        }
    }

    /* access modifiers changed from: package-private */
    public void addClickListenersTo(ViewGroup viewGroup, final History.ComponentType componentType) {
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof option_ui) {
                final option_ui option_ui = (option_ui) childAt;
                option_ui.setActionEvent(new View.OnClickListener() {
                    public void onClick(View view) {
                        if (MainActivity.this.quickTextMenu != null && MainActivity.this.quickTextMenu.isShowing()) {
                            MainActivity.this.quickTextMenu.dismiss();
                        }
                        if (MainActivity.this.quickShapeMenu != null && MainActivity.this.quickShapeMenu.isShowing()) {
                            MainActivity.this.quickShapeMenu.dismiss();
                        }
                        if (MainActivity.this.quickMultipleMenu != null && MainActivity.this.quickMultipleMenu.isShowing()) {
                            MainActivity.this.quickMultipleMenu.dismiss();
                        }
                        if (MainActivity.this.textStylesMenu != null && MainActivity.this.textStylesMenu.isShowing()) {
                            MainActivity.this.textStylesMenu.dismiss();
                        }
                        MainActivity.this.doActionFor(option_ui.actionDo, componentType, componentType == History.ComponentType.multiple ? MainActivity.this.layersHolder.getSelectedReferences() : null);
                    }
                });
            }
        }
    }

    /* access modifiers changed from: package-private */
    public int getHeightFromMenu(PopupWindow popupWindow) {
        popupWindow.getContentView().measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
        return popupWindow.getContentView().getMeasuredHeight();
    }

    /* access modifiers changed from: package-private */
    public int[] getMenuOffsetForLocation(PopupWindow popupWindow, Rect rect) {
        if (rect == null) {
            rect = new Rect();
        }
        int[] iArr = {rect.left, 0};
        int heightFromMenu = getHeightFromMenu(popupWindow);
        DisplayMetrics displayMetrics = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
        if (rect.bottom + heightFromMenu <= displayMetrics.heightPixels) {
            iArr[1] = rect.bottom;
            return iArr;
        }
        iArr[1] = rect.top - heightFromMenu;
        return iArr;
    }

    public void clickedQuickEditLayers(View view, History.ComponentType componentType, Rect rect) {
        PopupWindow popupWindow;
        PopupWindow popupWindow2;
        if (componentType == History.ComponentType.text && (popupWindow2 = this.quickTextMenu) != null) {
            int[] menuOffsetForLocation = getMenuOffsetForLocation(popupWindow2, rect);
            this.quickTextMenu.showAtLocation(view, 0, menuOffsetForLocation[0], menuOffsetForLocation[1]);
        }
        if (componentType == History.ComponentType.shape && (popupWindow = this.quickShapeMenu) != null) {
            int[] menuOffsetForLocation2 = getMenuOffsetForLocation(popupWindow, rect);
            this.quickShapeMenu.showAtLocation(view, 0, menuOffsetForLocation2[0], menuOffsetForLocation2[1]);
        }
    }

    public void layersSelectClick(View view) {
        if (view.getId() == R.id.layers_layout_selection) {
            this.layersHolder.toggleSelectionMode();
            if (this.layersHolder.isSelectionMode()) {
                findViewById(R.id.layers_layout_delete).setVisibility(0);
                findViewById(R.id.layers_layout_edit).setVisibility(0);
                findViewById(R.id.layers_layout_merge).setVisibility(0);
                ((ImageButton) findViewById(R.id.layers_layout_selection)).setImageResource(R.drawable.layers_select_done);
                return;
            }
            findViewById(R.id.layers_layout_delete).setVisibility(8);
            findViewById(R.id.layers_layout_edit).setVisibility(8);
            findViewById(R.id.layers_layout_merge).setVisibility(8);
            ((ImageButton) findViewById(R.id.layers_layout_selection)).setImageResource(R.drawable.layers_select_start);
            return;
        }
        final ArrayList<String> selectedReferences = this.layersHolder.getSelectedReferences();
        if (selectedReferences.size() > 0) {
            switch (view.getId()) {
                case R.id.layers_layout_delete:
                    this.history.startGrouping();
                    this.textContain.removeObjectsByReferences(selectedReferences);
                    this.history.endGrouping();
                    return;
                case R.id.layers_layout_edit:
                    int[] iArr = {0, 0};
                    view.getLocationInWindow(iArr);
                    PopupWindow popupWindow = this.quickMultipleMenu;
                    popupWindow.showAtLocation(view, 0, iArr[0], iArr[1] - getHeightFromMenu(popupWindow));
                    return;
                case R.id.layers_layout_merge:
                    if (selectedReferences.size() > 1) {
                        AlertDialog.Builder builder = new AlertDialog.Builder(this);
                        builder.setTitle(getString(R.string.confirm_operation));
                        builder.setMessage(getString(R.string.merge_layers));
                        builder.setNegativeButton(17039360, (DialogInterface.OnClickListener) null);
                        builder.setPositiveButton(17039379, new DialogInterface.OnClickListener() {
                            public void onClick(DialogInterface dialogInterface, int i) {
                                MainActivity.this.history.startGrouping();
                                MainActivity.this.textContain.mergeObjects(selectedReferences);
                                MainActivity.this.history.endGrouping();
                            }
                        });
                        builder.show();
                        return;
                    }
                    msg(getString(R.string.merge_one_object));
                    return;
                default:
                    return;
            }
        } else {
            Toast.makeText(getApplicationContext(), R.string.no_selection, 0).show();
        }
    }

    /* access modifiers changed from: package-private */
    public void showExportDialog() {
        final export_image_dialog export_image_dialog = new export_image_dialog(this, this.usedImage.getWidth(), this.usedImage.getHeight(), this.usedImage.forcedDims, this.usedImage.getActualWidth(), this.usedImage.getActualHeight(), this.bg_layout.hasTransparency());
        export_image_dialog.setOnGalleryButtonClicked(new View.OnClickListener() {
            public void onClick(View view) {
                MainActivity.this.exportImage(commonFuncs.strToInt(export_image_dialog.widthVal.getText().toString(), 1), commonFuncs.strToInt(export_image_dialog.heightVal.getText().toString(), 1), export_image_dialog.getSelectedFormat(), export_image_dialog, false, (String) null);
            }
        });
        export_image_dialog.setOnShareButtonClicked(new View.OnClickListener() {
            public void onClick(View view) {
                MainActivity.this.exportImage(commonFuncs.strToInt(export_image_dialog.widthVal.getText().toString(), 1), commonFuncs.strToInt(export_image_dialog.heightVal.getText().toString(), 1), export_image_dialog.getSelectedFormat(), export_image_dialog, true, (String) null);
            }
        });
        export_image_dialog.setOnSocialMediaShare(new View.OnClickListener() {
            public void onClick(View view) {
                String str;
                switch (view.getId()) {
                    case R.id.share_dropbox:
                        str = appDefault.packageName_dropbox;
                        break;
                    case R.id.share_facebook:
                        str = appDefault.packageName_facebook;
                        break;
                    case R.id.share_gplus:
                        str = appDefault.packageName_gplus;
                        break;
                    case R.id.share_istagram:
                        str = appDefault.packageName_instagram;
                        break;
                    case R.id.share_tumblr:
                        str = appDefault.packageName_tumblr;
                        break;
                    case R.id.share_twitter:
                        str = appDefault.packageName_twitter;
                        break;
                    case R.id.share_whatsapp:
                        str = appDefault.packageName_whatsapp;
                        break;
                    default:
                        str = "";
                        break;
                }
                String str2 = str;
                try {
                    MainActivity.this.getPackageManager().getApplicationInfo(str2, 0);
                    MainActivity.this.exportImage(commonFuncs.strToInt(export_image_dialog.widthVal.getText().toString(), 1), commonFuncs.strToInt(export_image_dialog.heightVal.getText().toString(), 1), export_image_dialog.getSelectedFormat(), export_image_dialog, true, str2);
                } catch (PackageManager.NameNotFoundException unused) {
                    AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
                    builder.setTitle(MainActivity.this.getString(R.string.error_no_app));
                    builder.setMessage(MainActivity.this.getString(R.string.share_alternative));
                    builder.setPositiveButton(MainActivity.this.getString(R.string.error_save_to_gallery), new DialogInterface.OnClickListener() {
                        public void onClick(DialogInterface dialogInterface, int i) {
                            export_image_dialog.gallerySaveButton.performClick();
                        }
                    });
                    builder.setNegativeButton(MainActivity.this.getApplicationContext().getString(17039360), (DialogInterface.OnClickListener) null);
                    builder.show();
                }
            }
        });
        export_image_dialog.show();
    }

    public void actionButtonClicked(View view) {
        switch (view.getId()) {
            case R.id.action_add:
                this.addNewMenu.showAsDropDown(view);
                return;
            case R.id.action_grid:
                this.gridPanel.toggle();
                return;
            case R.id.action_layers:
                toggleLayers();
                return;
            case R.id.action_menu:
                this.mainMenu.showAsDropDown(view);
                return;
            case R.id.action_quotes:
                startActivityForResult(new Intent(this, quotes_browser.class), 12);
                quoteOpened();
                return;
            case R.id.action_save:
                this.saveMenu.hideFirstItem(!doneSomething() || this.currentProjectDir == null);
                this.saveMenu.showAsDropDown(view);
                return;
            case R.id.action_share:
                showExportDialog();
                return;
            case R.id.action_undo:
                UndoOperation.undo(this);
                return;
            default:
                return;
        }
    }

    /* access modifiers changed from: package-private */
    public void updateUndoButtonEnabled(Boolean bool) {
        View findViewById = findViewById(R.id.action_undo);
        if (bool.booleanValue()) {
            findViewById.setEnabled(true);
            findViewById.animate().alpha(1.0f).setDuration(100).setListener((Animator.AnimatorListener) null).start();
            return;
        }
        findViewById.setEnabled(false);
        findViewById.animate().alpha(0.5f).setDuration(100).setListener((Animator.AnimatorListener) null).start();
    }

    public void countChange(int i) {
        updateUndoButtonEnabled(Boolean.valueOf(i > 0));
    }

    public boolean hasBitmapBg() {
        return this.usedImage.getType() == 4;
    }

    public void onTextSelectionChanged(boolean z) {
        this.fragmentTools.informTextSelectionChanged(z);
        doneEditing();
        toggleQuickActions(z);
    }

    public void onShapeSelectionChanged(boolean z, int i) {
        this.fragmentTools.informShapeSelectionChanged(z, i);
        doneEditing();
        toggleQuickActions(z);
    }

    public void onShapeCreate(String str) {
        this.history.addObjectCreation(str, History.ComponentType.shape);
    }

    public void onShapeDelete(Bundle bundle, int i, String str) {
        this.history.addObjectDeletion(bundle, i, str, History.ComponentType.shape);
    }

    public void onTextCreate(String str) {
        this.history.addObjectCreation(str, History.ComponentType.text);
    }

    public void onTextGeometryChanged(Bundle bundle, String str) {
        this.history.addAction(bundle, HistoryType.text_action, str);
    }

    public void onTextDelete(Bundle bundle, int i, String str) {
        this.history.addObjectDeletion(bundle, i, str, History.ComponentType.text);
    }

    public void onTextDoubleTap() {
        doActionFor(3);
    }

    public void onShapeGeometryChanged(Bundle bundle, String str) {
        this.history.addAction(bundle, HistoryType.shape_action, str);
    }

    private class MyLicenseCheckerCallback implements LicenseCheckerCallback {
        public void allow(int i) {
        }

        public void applicationError(int i) {
        }

        private MyLicenseCheckerCallback() {
        }

        public void dontAllow(int i) {
            if (i != 291) {
                MainActivity.this.mChecker.followLastLicensingUrl(MainActivity.this.mContext);
                MainActivity.this.finish();
            }
        }
    }
}
