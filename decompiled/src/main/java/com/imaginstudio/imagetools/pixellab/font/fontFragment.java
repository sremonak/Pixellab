package com.imaginstudio.imagetools.pixellab.font;

import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ListAdapter;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.imaginstudio.imagetools.pixellab.PinnedSectionListView;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.TinyDB;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector;
import com.imaginstudio.imagetools.pixellab.font.fontListAdapter;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Iterator;

public class fontFragment extends Fragment implements fontListAdapter.AdapterCallback, Serializable {
    public static final transient String ARG_SECTION_NUMBER = "section_number";
    public static final transient String LAST_USED_FONT = "last_fonts";
    public static final transient String LAST_USED_USER_FONT = "last_userFonts";
    public static final transient int SECTION_FONTS = 0;
    public static final transient int SECTION_RECENT = 2;
    public static final transient int SECTION_USER_FONTS = 1;
    public static final transient String USER_FONT_DIRS = "userFontDirs";
    private transient View addFontsButton;
    private transient View changeDirsButton;
    /* access modifiers changed from: private */
    public transient View clearSearch;
    private transient boolean fontListInvalidated;
    transient fontListAdapter listAdapter;
    transient PinnedSectionListView listView;
    private transient textSelector referenceToText;
    transient View rootView;
    /* access modifiers changed from: private */
    public transient EditText searchBar;
    transient TextView warningFonts;
    transient TextView warningUserFonts;

    public void onSaveInstanceState(Bundle bundle) {
    }

    public static fontFragment newInstance(int i, textSelector textselector) {
        fontFragment fontfragment = new fontFragment();
        fontfragment.setReferenceToText(textselector);
        Bundle bundle = new Bundle();
        bundle.putInt(ARG_SECTION_NUMBER, i);
        fontfragment.setArguments(bundle);
        return fontfragment;
    }

    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        super.onCreateView(layoutInflater, viewGroup, bundle);
        View inflate = layoutInflater.inflate(R.layout.fragment_font_select, viewGroup, false);
        this.rootView = inflate;
        this.listView = (PinnedSectionListView) inflate.findViewById(R.id.font_listView);
        this.warningUserFonts = (TextView) this.rootView.findViewById(R.id.textview_warning_no_user_fonts);
        this.warningFonts = (TextView) this.rootView.findViewById(R.id.textview_warning_no_fonts);
        this.searchBar = (EditText) this.rootView.findViewById(R.id.searchFontsText);
        this.changeDirsButton = this.rootView.findViewById(R.id.changeFontDirs);
        View findViewById = this.rootView.findViewById(R.id.addFonts);
        this.addFontsButton = findViewById;
        findViewById.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                Log.d("Test", "mylog FileChooserDialog here");
                Intent intent = new Intent();
                intent.setAction("android.intent.action.OPEN_DOCUMENT");
                intent.addCategory("android.intent.category.OPENABLE");
                intent.setType("*/*");
                intent.putExtra("android.intent.extra.MIME_TYPES", new String[]{"font/*", "application/x-font-ttf", "application/x-font-otf"});
                intent.putExtra("android.intent.extra.ALLOW_MULTIPLE", true);
                fontFragment.this.startActivityForResult(intent, 444);
            }
        });
        this.changeDirsButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                new FileChooserDialog(fontFragment.this.getActivity(), FileChooserDialog.ChooserType.DIRECTORY_CHOOSER, (String) null, fontFragment.this.getString(R.string.add_directory), (String) null, new String[]{"ttf", "otf"}, R.drawable.file_picker_font, R.drawable.file_picker_folder, new FileChooserDialog.ChooserListener() {
                    public void onFileSelected(File file) {
                    }

                    public void onSelectFiles(String str, ArrayList<File> arrayList) {
                        if (!str.equals(fontFragment.this.getContext().getFilesDir() + "/fonts")) {
                            TinyDB tinyDB = new TinyDB(fontFragment.this.getContext());
                            ArrayList<String> list = tinyDB.getList(fontFragment.USER_FONT_DIRS);
                            list.remove(str);
                            list.add(0, str);
                            tinyDB.putList(fontFragment.USER_FONT_DIRS, list, true);
                            fontFragment.this.reloadFonts();
                        }
                    }
                }).show();
            }
        });
        View findViewById2 = this.rootView.findViewById(R.id.clearSearchFont);
        this.clearSearch = findViewById2;
        findViewById2.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                fontFragment.this.searchBar.getText().clear();
                fontFragment.hideKeyboardFrom(fontFragment.this.getActivity(), fontFragment.this.searchBar);
            }
        });
        this.searchBar.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                fontFragment.this.listAdapter.getFilter().filter(charSequence);
            }

            public void afterTextChanged(Editable editable) {
                if (editable.length() > 0) {
                    fontFragment.this.clearSearch.setVisibility(0);
                } else {
                    fontFragment.this.clearSearch.setVisibility(8);
                }
            }
        });
        this.rootView.findViewById(R.id.custom_fonts_options).setVisibility(getArguments().getInt(ARG_SECTION_NUMBER, 0) == 1 ? 0 : 8);
        fontListAdapter fontlistadapter = new fontListAdapter(getActivity(), 0, this, new fontListAdapter.OnContentChangeListener() {
            public void contentInvalidated() {
                fontFragment.this.reloadFonts();
            }
        });
        this.listAdapter = fontlistadapter;
        this.listView.setAdapter((ListAdapter) fontlistadapter);
        return this.rootView;
    }

    public void onActivityResult(int i, int i2, Intent intent) {
        Log.d("Test", "mylog fontFragment onActivityResult requestCode " + i);
        if (intent != null && i == 444) {
            Log.d("Test", "mylog fontFragment onActivityResult data " + intent);
            ClipData clipData = intent.getClipData();
            if (intent.getData() == null) {
                for (int i3 = 0; i3 < clipData.getItemCount(); i3++) {
                    Uri uri = clipData.getItemAt(i3).getUri();
                    String fileName = getFileName(uri);
                    if (fileName != null && (fileName.endsWith("ttf") || fileName.endsWith("otf"))) {
                        copyFontToStorage(fileName, uri);
                    }
                }
                return;
            }
            Uri data = intent.getData();
            String fileName2 = getFileName(data);
            if (fileName2 == null) {
                return;
            }
            if (fileName2.endsWith("ttf") || fileName2.endsWith("otf")) {
                copyFontToStorage(fileName2, data);
            }
        }
    }

    public String getFileName(Uri uri) {
        Uri uri2;
        Throwable th;
        int columnIndex;
        String string;
        if ("content".equals(uri.getScheme())) {
            uri2 = uri;
            Cursor query = getContext().getContentResolver().query(uri2, (String[]) null, (String) null, (String[]) null, (String) null);
            if (query != null) {
                try {
                    if (query.moveToFirst() && (columnIndex = query.getColumnIndex("_display_name")) >= 0 && (string = query.getString(columnIndex)) != null) {
                        if (query != null) {
                            query.close();
                        }
                        return string;
                    }
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            if (query != null) {
                query.close();
            }
        } else {
            uri2 = uri;
        }
        String path = uri2.getPath();
        if (path == null) {
            return null;
        }
        return new File(path).getName();
        throw th;
    }

    private void copyFontsToStorage(ArrayList<File> arrayList) {
        String str = getContext().getFilesDir() + "/fonts";
        Iterator<File> it = arrayList.iterator();
        while (it.hasNext()) {
            File next = it.next();
            try {
                commonFuncs.copyDirectory(next, new File(str, next.getName()));
            } catch (Exception e) {
                e.printStackTrace();
                Log.d("test", "mylog copyFontsToStorage Exception: " + e.getMessage());
            }
        }
        reloadFonts();
    }

    private void copyFontToStorage(String str, Uri uri) {
        try {
            File file = new File(getContext().getFilesDir() + "/fonts", new File(str).getName());
            File parentFile = file.getParentFile();
            if (parentFile != null && !parentFile.exists()) {
                if (!parentFile.mkdirs()) {
                    throw new IOException("Cannot create dir " + parentFile.getAbsolutePath());
                }
            }
            InputStream openInputStream = getContext().getContentResolver().openInputStream(uri);
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            byte[] bArr = new byte[1024];
            while (true) {
                int read = openInputStream.read(bArr);
                if (read > 0) {
                    fileOutputStream.write(bArr, 0, read);
                } else {
                    openInputStream.close();
                    fileOutputStream.close();
                    return;
                }
            }
        } catch (Exception e) {
            Log.d("test", "mylog copyFontToStorage Exception: " + e.getMessage());
        }
    }

    public static void hideKeyboardFrom(Context context, View view) {
        ((InputMethodManager) context.getSystemService("input_method")).hideSoftInputFromWindow(view.getWindowToken(), 0);
    }

    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        reloadFonts();
    }

    /* access modifiers changed from: package-private */
    public void reloadFonts() {
        this.listAdapter.clear();
        int i = getArguments().getInt(ARG_SECTION_NUMBER);
        if (i == 0) {
            this.listAdapter.generateContentFor(0);
            if (this.listAdapter.isEmpty() || !this.listAdapter.hasActualItems) {
                this.warningFonts.setVisibility(0);
            } else {
                this.warningFonts.setVisibility(8);
            }
        } else if (i == 1) {
            this.listAdapter.generateContentFor(1);
            if (this.listAdapter.isEmpty() || !this.listAdapter.hasActualItems) {
                fontListAdapter.getDirsImportFonts(getActivity());
                this.warningUserFonts.setVisibility(0);
                return;
            }
            this.warningUserFonts.setVisibility(8);
        } else if (i == 2) {
            this.listAdapter.generateContentFor(2);
        }
    }

    public void onPause() {
        super.onPause();
        this.fontListInvalidated = true;
    }

    public void onResume() {
        super.onResume();
        if (getArguments().getInt(ARG_SECTION_NUMBER) == 1 && this.fontListInvalidated) {
            reloadFonts();
            this.fontListInvalidated = false;
        }
    }

    public void onFontClicked(String str) {
        this.referenceToText.setFontToSelected(str);
    }

    public void setReferenceToText(textSelector textselector) {
        this.referenceToText = textselector;
    }
}
