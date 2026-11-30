package com.imaginstudio.imagetools.pixellab;

import android.content.Intent;
import android.content.res.AssetManager;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.graphics.Insets;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import com.arasthel.asyncjob.AsyncJob;
import com.google.android.gms.ads.AdListener;
import com.google.android.gms.ads.AdRequest;
import com.google.android.gms.ads.AdView;
import com.imaginstudio.imagetools.pixellab.controls.widgets.quoteCard;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class quotes_browser extends AppCompatActivity {
    private static final String LANG_ENG = "en";
    private static final String LANG_FR = "fr";
    public static final String QUOTE_EXPORTED = "quoteExported";
    String currJob = null;
    LinearLayout.LayoutParams lpa;
    LinearLayout quotesHolder;
    ScrollView quotesHolderScroll;
    Spinner quotesLang;
    Spinner quotesSection;
    ArrayList<String> sectionSpinnerArray = null;
    String selectedLangDir = LANG_ENG;
    int selectedLangId = 0;
    ArrayList<String> spinnerArray = null;

    public boolean onCreateOptionsMenu(Menu menu) {
        return false;
    }

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        supportRequestWindowFeature(1);
        getWindow().setFlags(1024, 1024);
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_quotes_browser);
        ViewCompat.setOnApplyWindowInsetsListener(findViewById(16908290), new quotes_browser$$ExternalSyntheticLambda0());
        final LinearLayout linearLayout = (LinearLayout) findViewById(R.id.adContainer);
        linearLayout.setVisibility(8);
        if (!appDefault.isPremium) {
            AdView adView = (AdView) findViewById(R.id.adView);
            adView.loadAd(new AdRequest.Builder().build());
            adView.setAdListener(new AdListener() {
                public void onAdLoaded() {
                    super.onAdLoaded();
                    linearLayout.setVisibility(0);
                }
            });
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        this.lpa = layoutParams;
        layoutParams.bottomMargin = dpToPixels(10);
        this.lpa.topMargin = dpToPixels(10);
        this.lpa.leftMargin = dpToPixels(10);
        this.lpa.rightMargin = dpToPixels(10);
        this.quotesHolder = (LinearLayout) findViewById(R.id.quotesHolder);
        this.quotesHolderScroll = (ScrollView) findViewById(R.id.quotesScroll);
        this.quotesLang = (Spinner) findViewById(R.id.quote_lang);
        this.quotesSection = (Spinner) findViewById(R.id.quote_section);
        LoadLangs();
        this.quotesLang.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                quotes_browser quotes_browser = quotes_browser.this;
                quotes_browser.selectedLangDir = quotes_browser.spinnerArray.get(i);
                quotes_browser.this.selectedLangId = i;
                quotes_browser.this.LoadSections();
            }
        });
        this.quotesSection.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                quotes_browser.this.LoadQuotes();
            }
        });
    }

    static /* synthetic */ WindowInsetsCompat lambda$onCreate$0(View view, WindowInsetsCompat windowInsetsCompat) {
        Insets insets = windowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars() | WindowInsetsCompat.Type.displayCutout());
        view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
        return WindowInsetsCompat.CONSUMED;
    }

    /* access modifiers changed from: protected */
    public void onResume() {
        super.onResume();
    }

    /* access modifiers changed from: private */
    public void sendQuoteToMain(String str) {
        Intent intent = new Intent();
        intent.putExtra(QUOTE_EXPORTED, str);
        setResult(12, intent);
        finish();
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    /* access modifiers changed from: private */
    public void LoadQuotes() {
        final String str = "quotes/" + this.selectedLangDir + "/" + this.sectionSpinnerArray.get((int) this.quotesSection.getSelectedItemId());
        if (!str.equals(this.currJob)) {
            this.currJob = str;
            this.quotesHolder.removeAllViews();
            this.quotesHolderScroll.post(new Runnable() {
                public void run() {
                    quotes_browser.this.quotesHolderScroll.scrollTo(0, 0);
                }
            });
            AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() {
                public void doOnBackground() {
                    if (quotes_browser.this.currJob.equals(str) && quotes_browser.this.getApplicationContext() != null) {
                        AssetManager assets = quotes_browser.this.getAssets();
                        try {
                            if (quotes_browser.this.currJob.equals(str) && quotes_browser.this.getApplicationContext() != null) {
                                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(assets.open(str)));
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
                                            Toast.makeText(quotes_browser.this.getApplicationContext(), quotes_browser.this.getString(R.string.error_quotes_load), 0).show();
                                            return;
                                        }
                                    }
                                }
                                if (quotes_browser.this.currJob.equals(str) && quotes_browser.this.getApplicationContext() != null) {
                                    JSONArray jSONArray = new JSONObject(stringBuffer.toString()).getJSONArray("quotes");
                                    if (quotes_browser.this.currJob.equals(str) && quotes_browser.this.getApplicationContext() != null) {
                                        commonFuncs.shuffleJsonArray(jSONArray);
                                        for (int i = 0; i < jSONArray.length(); i++) {
                                            if (quotes_browser.this.currJob.equals(str) && quotes_browser.this.getApplicationContext() != null) {
                                                final String string = jSONArray.getString(i);
                                                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() {
                                                    public void doInUIThread() {
                                                        quotes_browser.this.quotesHolder.addView(new quoteCard(quotes_browser.this.getApplicationContext(), string, new View.OnClickListener() {
                                                            public void onClick(View view) {
                                                                quotes_browser.this.sendQuoteToMain(string);
                                                            }
                                                        }, new View.OnLongClickListener() {
                                                            public boolean onLongClick(View view) {
                                                                Intent intent = new Intent("android.intent.action.SEND");
                                                                intent.addFlags(524288);
                                                                intent.setType("text/*");
                                                                intent.putExtra("android.intent.extra.TEXT", string);
                                                                quotes_browser.this.startActivity(Intent.createChooser(intent, "Share the quote : "));
                                                                return true;
                                                            }
                                                        }), quotes_browser.this.lpa);
                                                    }
                                                });
                                            }
                                        }
                                    }
                                }
                            }
                        } catch (IOException e2) {
                            e2.printStackTrace();
                            Toast.makeText(quotes_browser.this.getApplicationContext(), quotes_browser.this.getString(R.string.error_quotes_load), 0).show();
                        }
                    }
                }
            });
        }
    }

    /* access modifiers changed from: private */
    public void LoadSections() {
        AssetManager assets = getAssets();
        try {
            this.sectionSpinnerArray = new ArrayList<>(Arrays.asList(assets.list("quotes/" + this.selectedLangDir)));
        } catch (IOException e) {
            e.printStackTrace();
        }
        ArrayList arrayList = new ArrayList();
        Iterator<String> it = this.sectionSpinnerArray.iterator();
        while (it.hasNext()) {
            String next = it.next();
            arrayList.add(next.substring(next.indexOf(".") + 1, next.length()));
        }
        ArrayAdapter arrayAdapter = new ArrayAdapter(this, 17367048, arrayList);
        arrayAdapter.setDropDownViewResource(17367049);
        this.quotesSection.setAdapter(arrayAdapter);
        LoadQuotes();
    }

    private void LoadLangs() {
        try {
            this.spinnerArray = new ArrayList<>(Arrays.asList(getAssets().list("quotes")));
        } catch (IOException e) {
            e.printStackTrace();
        }
        ArrayList arrayList = new ArrayList();
        Iterator<String> it = this.spinnerArray.iterator();
        while (it.hasNext()) {
            String next = it.next();
            int identifier = getResources().getIdentifier(next, "string", getPackageName());
            if (identifier != 0) {
                arrayList.add(getResources().getString(identifier));
            } else {
                arrayList.add(next);
            }
        }
        ArrayAdapter arrayAdapter = new ArrayAdapter(this, 17367048, arrayList);
        arrayAdapter.setDropDownViewResource(17367049);
        this.quotesLang.setAdapter(arrayAdapter);
        if (Locale.getDefault().getLanguage().equals(LANG_FR)) {
            this.selectedLangDir = LANG_FR;
        }
        int max = Math.max(0, this.spinnerArray.indexOf(this.selectedLangDir));
        this.selectedLangId = max;
        this.quotesLang.setSelection(max);
        LoadSections();
    }

    public boolean onOptionsItemSelected(MenuItem menuItem) {
        return super.onOptionsItemSelected(menuItem);
    }
}
