package com.imaginstudio.imagetools.pixellab.font;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.AssetManager;
import android.graphics.Typeface;
import android.os.Environment;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.Filterable;
import android.widget.ImageButton;
import android.widget.TextView;
import android.widget.Toast;
import com.imaginstudio.imagetools.pixellab.PinnedSectionListView;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.TinyDB;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Iterator;

class fontListAdapter extends ArrayAdapter<fontItem> implements PinnedSectionListView.PinnedSectionListAdapter, Filterable {
    /* access modifiers changed from: private */
    public int adapter_section;
    OnContentChangeListener changeListener;
    boolean hasActualItems = false;
    /* access modifiers changed from: private */
    public AdapterCallback mAdapterCallback;

    interface AdapterCallback {
        void onFontClicked(String str);
    }

    public interface OnContentChangeListener {
        void contentInvalidated();
    }

    public int getViewTypeCount() {
        return 2;
    }

    public boolean isItemViewTypePinned(int i) {
        return i == 1;
    }

    /* access modifiers changed from: protected */
    public void onSectionAdded(fontItem fontitem, int i) {
    }

    /* access modifiers changed from: protected */
    public void prepareSections(int i) {
    }

    public void clear() {
        super.clear();
        this.hasActualItems = false;
    }

    public fontListAdapter(Context context, int i, AdapterCallback adapterCallback, OnContentChangeListener onContentChangeListener) {
        super(context, i);
        this.mAdapterCallback = adapterCallback;
        this.changeListener = onContentChangeListener;
    }

    /* JADX WARNING: Can't wrap try/catch for region: R(8:18|19|20|21|22|23|(1:26)|27) */
    /* JADX WARNING: Failed to process nested try/catch */
    /* JADX WARNING: Missing exception handler attribute for start block: B:21:0x0087 */
    public View getView(int i, View view, ViewGroup viewGroup) {
        final fontItem fontitem = (fontItem) getItem(i);
        if (view == null) {
            if (fontitem.type == 1) {
                view = LayoutInflater.from(getContext()).inflate(R.layout.font_item_section, viewGroup, false);
            } else if (fontitem.type == 0) {
                view = LayoutInflater.from(getContext()).inflate(R.layout.font_item, viewGroup, false);
            }
        }
        if (fontitem.type == 1) {
            ((TextView) view.findViewById(R.id.section_title)).setText(fontitem.category_name);
            View findViewById = view.findViewById(R.id.deleteSection);
            if (fontitem.deletable) {
                findViewById.setVisibility(0);
                findViewById.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View view) {
                        fontListAdapter.this.removeSection(fontitem);
                    }
                });
                return view;
            }
            findViewById.setVisibility(8);
            return view;
        }
        if (fontitem.type == 0) {
            TextView textView = (TextView) view.findViewById(R.id.tvName);
            textView.setSingleLine(true);
            textView.setText(fontitem.font_name);
            textView.setTypeface(Typeface.createFromAsset(getContext().getAssets(), fontitem.font_path));
            textView.setTypeface(Typeface.createFromFile(fontitem.font_path));
            if (fontitem.deletable) {
                ImageButton imageButton = (ImageButton) view.findViewById(R.id.delete_item);
                imageButton.setVisibility(0);
                imageButton.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View view) {
                        AlertDialog.Builder builder = new AlertDialog.Builder(fontListAdapter.this.getContext());
                        builder.setTitle(fontListAdapter.this.getContext().getString(R.string.operation_confirmation));
                        builder.setMessage(R.string.question_delete_font);
                        builder.setPositiveButton(R.string.delete_font, new DialogInterface.OnClickListener() {
                            public void onClick(DialogInterface dialogInterface, int i) {
                                boolean delete = new File(fontitem.font_path).delete();
                                Boolean.valueOf(delete).getClass();
                                if (delete) {
                                    Toast.makeText(fontListAdapter.this.getContext(), R.string.font_deleted, 0).show();
                                    fontListAdapter.this.remove(fontitem);
                                    fontListAdapter.this.notifyDataSetChanged();
                                    return;
                                }
                                Toast.makeText(fontListAdapter.this.getContext(), R.string.font_delete_fail, 0).show();
                            }
                        });
                        builder.setNegativeButton(17039360, (DialogInterface.OnClickListener) null);
                        builder.show();
                    }
                });
            }
            view.setOnClickListener(new View.OnClickListener() {
                public void onClick(View view) {
                    if (fontListAdapter.this.adapter_section == 0 || fontListAdapter.this.adapter_section == 1) {
                        TinyDB tinyDB = new TinyDB(fontListAdapter.this.getContext());
                        int access$100 = fontListAdapter.this.adapter_section;
                        String str = fontFragment.LAST_USED_FONT;
                        ArrayList<String> list = tinyDB.getList(access$100 == 0 ? str : fontFragment.LAST_USED_USER_FONT);
                        list.remove(fontitem.font_path);
                        list.add(0, fontitem.font_path);
                        while (list.size() > 10) {
                            list.remove(list.size() - 1);
                        }
                        if (fontListAdapter.this.adapter_section != 0) {
                            str = fontFragment.LAST_USED_USER_FONT;
                        }
                        tinyDB.putList(str, list);
                    }
                    if (fontListAdapter.this.mAdapterCallback != null) {
                        fontListAdapter.this.mAdapterCallback.onFontClicked(fontitem.font_path);
                    }
                }
            });
        }
        return view;
    }

    /* access modifiers changed from: private */
    public void removeSection(final fontItem fontitem) {
        AlertDialog.Builder builder = new AlertDialog.Builder(getContext());
        builder.setMessage(getContext().getString(R.string.confirm_removal) + fontitem.category_name).setTitle(R.string.confirm_operation).setNegativeButton(17039360, (DialogInterface.OnClickListener) null).setPositiveButton(17039379, new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface dialogInterface, int i) {
                TinyDB tinyDB = new TinyDB(fontListAdapter.this.getContext());
                ArrayList<String> list = tinyDB.getList(fontFragment.USER_FONT_DIRS);
                list.remove(fontitem.category_name);
                tinyDB.putList(fontFragment.USER_FONT_DIRS, list, true);
                fontListAdapter.this.changeListener.contentInvalidated();
            }
        }).show();
    }

    static void putDefaultCustomFontDirs(Context context) {
        TinyDB tinyDB = new TinyDB(context);
        ArrayList arrayList = new ArrayList();
        arrayList.add(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getAbsolutePath());
        arrayList.add(context.getFilesDir() + "/fonts");
        tinyDB.putList(fontFragment.USER_FONT_DIRS, arrayList, true);
    }

    static ArrayList<String> getDirsImportFonts(Context context) {
        TinyDB tinyDB = new TinyDB(context);
        ArrayList<String> list = tinyDB.getList(fontFragment.USER_FONT_DIRS);
        Log.d("Test", "mylog getDirsImportFonts dirsImport " + list);
        if (list.size() != 0) {
            return list;
        }
        putDefaultCustomFontDirs(context);
        return tinyDB.getList(fontFragment.USER_FONT_DIRS);
    }

    /* access modifiers changed from: package-private */
    public void generateContentFor(int i) {
        int i2;
        boolean z;
        String str;
        int i3 = i;
        if (i3 == 1) {
            this.adapter_section = 1;
            Iterator<String> it = getDirsImportFonts(getContext()).iterator();
            while (it.hasNext()) {
                String next = it.next();
                File file = new File(next);
                if (!file.exists()) {
                    file.mkdirs();
                }
                File[] listFiles = file.listFiles();
                fontItem fontitem = new fontItem(1, next, (String) null, (String) null, true);
                fontitem.listPosition = 0;
                fontitem.sectionPosition = 0;
                if (listFiles != null) {
                    boolean z2 = false;
                    int i4 = 1;
                    for (File file2 : listFiles) {
                        String fileExtension = commonFuncs.getFileExtension(file2);
                        String fileNameNoExtension = commonFuncs.getFileNameNoExtension(file2);
                        if (fileNameNoExtension.length() > 0 && fileExtension.length() > 0 && (fileExtension.equals("ttf") || fileExtension.equals("otf"))) {
                            fontItem fontitem2 = new fontItem(0, (String) null, fileNameNoExtension, file2.getPath(), true);
                            fontitem2.sectionPosition = 0;
                            fontitem2.listPosition = i4;
                            i4++;
                            if (!z2) {
                                add(fontitem);
                                z2 = true;
                            }
                            add(fontitem2);
                            this.hasActualItems = true;
                        }
                    }
                }
            }
        } else if (i3 == 0) {
            this.adapter_section = 0;
            AssetManager assets = getContext().getAssets();
            try {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(assets.open("fonts/list")));
                String[] strArr = null;
                while (true) {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    strArr = readLine.split(";");
                }
                bufferedReader.close();
                if (strArr != null) {
                    int length = strArr.length;
                    int i5 = 0;
                    int i6 = 0;
                    int i7 = 0;
                    while (i7 < length) {
                        String str2 = strArr[i7];
                        String str3 = "fonts/" + str2;
                        String[] list = assets.list(str3);
                        fontItem fontitem3 = new fontItem(1, str2, (String) null, (String) null, false);
                        int i8 = i5 + 1;
                        fontitem3.listPosition = i5;
                        fontitem3.sectionPosition = i6;
                        add(fontitem3);
                        int length2 = list.length;
                        AssetManager assetManager = assets;
                        int i9 = i8;
                        int i10 = 0;
                        while (i10 < length2) {
                            int i11 = i10;
                            String str4 = list[i11];
                            int i12 = length2;
                            String[] strArr2 = list;
                            String substring = str4.substring(0, str4.lastIndexOf("."));
                            if (substring.startsWith("{")) {
                                if (substring.contains("{a}-")) {
                                    substring = getContext().getString(R.string.sample_arabic);
                                } else if (substring.contains("{t}-")) {
                                    substring = getContext().getString(R.string.sample_tamil);
                                } else if (substring.contains("{u}-")) {
                                    substring = getContext().getString(R.string.sample_urdu);
                                }
                            }
                            fontItem fontitem4 = new fontItem(0, (String) null, substring, str3 + "/" + str4, false);
                            fontitem4.sectionPosition = i6;
                            int i13 = i9 + 1;
                            fontitem4.listPosition = i9;
                            add(fontitem4);
                            this.hasActualItems = true;
                            i10 = i11 + 1;
                            i9 = i13;
                            length2 = i12;
                            list = strArr2;
                        }
                        i6++;
                        i7++;
                        assets = assetManager;
                        i5 = i9;
                    }
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
        } else if (i3 == 2) {
            this.adapter_section = 2;
            TinyDB tinyDB = new TinyDB(getContext());
            ArrayList<String> list2 = tinyDB.getList(fontFragment.LAST_USED_FONT);
            ArrayList<String> list3 = tinyDB.getList(fontFragment.LAST_USED_USER_FONT);
            if (!list2.isEmpty()) {
                Iterator<String> it2 = list2.iterator();
                int i14 = 0;
                while (it2.hasNext()) {
                    String next2 = it2.next();
                    String substring2 = next2.substring(next2.lastIndexOf("/") + 1, next2.lastIndexOf("."));
                    if (substring2.startsWith("{")) {
                        if (substring2.contains("{a}-")) {
                            str = getContext().getString(R.string.sample_arabic);
                        } else if (substring2.contains("{t}-")) {
                            str = getContext().getString(R.string.sample_tamil);
                        } else if (substring2.contains("{u}-")) {
                            substring2 = getContext().getString(R.string.sample_urdu);
                            str = substring2;
                            fontItem fontitem5 = new fontItem(0, (String) null, str, next2, false);
                            fontitem5.sectionPosition = 0;
                            fontitem5.listPosition = i14;
                            add(fontitem5);
                            this.hasActualItems = true;
                            i14++;
                        }
                        fontItem fontitem52 = new fontItem(0, (String) null, str, next2, false);
                        fontitem52.sectionPosition = 0;
                        fontitem52.listPosition = i14;
                        add(fontitem52);
                        this.hasActualItems = true;
                        i14++;
                    }
                    str = substring2;
                    fontItem fontitem522 = new fontItem(0, (String) null, str, next2, false);
                    fontitem522.sectionPosition = 0;
                    fontitem522.listPosition = i14;
                    add(fontitem522);
                    this.hasActualItems = true;
                    i14++;
                }
                i2 = i14;
            } else {
                i2 = 0;
            }
            if (!list3.isEmpty()) {
                fontItem fontitem6 = new fontItem(1, getContext().getString(R.string.title_section3), (String) null, (String) null, false);
                fontitem6.listPosition = i2;
                z = true;
                fontitem6.sectionPosition = 1;
                add(fontitem6);
                i2++;
            } else {
                z = true;
            }
            Iterator<String> it3 = list3.iterator();
            while (it3.hasNext()) {
                String next3 = it3.next();
                fontItem fontitem7 = new fontItem(0, (String) null, next3.substring(next3.lastIndexOf("/") + (z ? 1 : 0), next3.lastIndexOf(".")), next3, false);
                fontitem7.sectionPosition = z;
                fontitem7.listPosition = i2;
                add(fontitem7);
                this.hasActualItems = z;
                i2++;
            }
        }
    }

    public int getItemViewType(int i) {
        return ((fontItem) getItem(i)).type;
    }
}
