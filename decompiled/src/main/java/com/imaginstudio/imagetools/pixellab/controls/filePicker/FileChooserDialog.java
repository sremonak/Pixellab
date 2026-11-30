package com.imaginstudio.imagetools.pixellab.controls.filePicker;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Environment;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.core.content.ContextCompat;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder;
import java.io.File;
import java.io.FileFilter;
import java.util.ArrayList;
import java.util.Collections;

public class FileChooserDialog extends AlertDialog implements ItemHolder.OnItemClickListener, View.OnClickListener {
    private ImageButton btnPrevDir;
    Button btnSelectDir;
    ArrayList<File> checkedItems = new ArrayList<>();
    private ChooserListener chooserListener;
    private ChooserType chooserType;
    private String currentDirPath;
    private int directoryIconId = R.drawable.file_picker_folder;
    private String doneText;
    private Drawable drawableDir;
    private Drawable drawableFile;
    /* access modifiers changed from: private */
    public String[] fileFormats;
    private int fileIconId = R.drawable.file_picker_file;
    private String initDir;
    private ItemsAdapter itemsAdapter;
    private RecyclerView rvItems;
    private String title;
    private TextView tvCurrentDir;
    private TextView tvSelectedCount;

    public interface ChooserListener {
        void onFileSelected(File file);

        void onSelectFiles(String str, ArrayList<File> arrayList);
    }

    public enum ChooserType {
        FILES_CHOOSER,
        DIRECTORY_CHOOSER,
        FILE_CHOOSER
    }

    public FileChooserDialog(Context context, ChooserType chooserType2, String str, String str2, String str3, String[] strArr, int i, int i2, ChooserListener chooserListener2) {
        super(context);
        this.chooserType = chooserType2;
        this.title = str;
        this.fileFormats = strArr;
        this.fileIconId = i;
        this.directoryIconId = i2;
        this.initDir = str3;
        this.doneText = str2;
        this.chooserListener = chooserListener2;
    }

    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        try {
            requestWindowFeature(1);
        } catch (Exception unused) {
        }
        View inflate = LayoutInflater.from(getContext()).inflate(R.layout.filepicker_fragment, (ViewGroup) null);
        setContentView(inflate);
        findViews(inflate);
        setListeners();
        String str = this.title;
        if (str != null && !str.isEmpty()) {
            inflate.findViewById(R.id.filepicker_title).setVisibility(0);
            ((TextView) inflate.findViewById(R.id.filepicker_title)).setText(this.title);
        }
        String str2 = this.doneText;
        if (str2 != null) {
            this.btnSelectDir.setText(str2);
        } else {
            this.btnSelectDir.setVisibility(8);
        }
        this.itemsAdapter = new ItemsAdapter(this, this);
        this.rvItems.setLayoutManager(new LinearLayoutManager(inflate.getContext()));
        this.rvItems.setAdapter(this.itemsAdapter);
        this.drawableDir = ContextCompat.getDrawable(inflate.getContext(), this.directoryIconId);
        this.drawableFile = ContextCompat.getDrawable(inflate.getContext(), this.fileIconId);
        String str3 = this.initDir;
        if (str3 == null) {
            str3 = Environment.getExternalStorageDirectory().getPath();
        }
        loadItems(str3);
    }

    public void onItemClick(Item item) {
        if (item.isDirectory()) {
            loadItems(item.getPath());
        } else if (this.chooserType == ChooserType.FILE_CHOOSER && this.chooserListener != null) {
            dismiss();
            this.chooserListener.onFileSelected(item);
        }
    }

    public boolean shouldCheckItem(File file) {
        return this.checkedItems.contains(file);
    }

    public void onItemCheck(Item item) {
        this.checkedItems.add(item);
        this.tvSelectedCount.setVisibility(0);
        TextView textView = this.tvSelectedCount;
        textView.setText("" + this.checkedItems.size());
    }

    public void onItemUnCheck(Item item) {
        this.checkedItems.remove(item);
        this.tvSelectedCount.setVisibility(0);
        TextView textView = this.tvSelectedCount;
        textView.setText("" + this.checkedItems.size());
    }

    public void onClick(View view) {
        int id = view.getId();
        if (id == R.id.previous_dir_imagebutton) {
            String parent = new File(this.currentDirPath).getParent();
            if (parent != null) {
                loadItems(parent);
            }
        } else if (id == R.id.select_dir_button) {
            this.chooserListener.onSelectFiles(this.currentDirPath, this.checkedItems);
            dismiss();
        }
    }

    private void loadItems(String str) {
        this.currentDirPath = str;
        str.substring(str.lastIndexOf("/") + 1);
        this.tvCurrentDir.setText(str);
        File[] listFiles = new File(str).listFiles(new FileFilter() {
            public boolean accept(File file) {
                if (file.canRead()) {
                    if (FileChooserDialog.this.fileFormats == null || FileChooserDialog.this.fileFormats.length <= 0 || !file.isFile()) {
                        if (!file.isDirectory() || file.getName().startsWith(".")) {
                            return false;
                        }
                        return true;
                    } else if (FileChooserDialog.this.fileFormats == null) {
                        return true;
                    } else {
                        String fileExtension = commonFuncs.getFileExtension(file);
                        if (fileExtension.length() > 1) {
                            for (String equals : FileChooserDialog.this.fileFormats) {
                                if (fileExtension.equals(equals)) {
                                    return true;
                                }
                            }
                        }
                        return false;
                    }
                }
                return false;
            }
        });
        ArrayList arrayList = new ArrayList();
        if (listFiles != null) {
            for (File file : listFiles) {
                arrayList.add(new Item(file.getPath(), file.isFile() ? this.drawableFile : this.drawableDir, !file.isDirectory() && this.chooserType == ChooserType.FILES_CHOOSER));
            }
            Collections.sort(arrayList);
            this.itemsAdapter.setItems(arrayList);
        }
    }

    private void setListeners() {
        this.btnPrevDir.setOnClickListener(this);
        this.btnSelectDir.setOnClickListener(this);
    }

    private void findViews(View view) {
        this.rvItems = (RecyclerView) view.findViewById(R.id.items_recyclerview);
        this.btnPrevDir = (ImageButton) view.findViewById(R.id.previous_dir_imagebutton);
        this.btnSelectDir = (Button) view.findViewById(R.id.select_dir_button);
        this.tvCurrentDir = (TextView) view.findViewById(R.id.current_dir_textview);
        this.tvSelectedCount = (TextView) view.findViewById(R.id.selected_files_count);
    }
}
