package com.imaginstudio.imagetools.pixellab;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.ImageView;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.core.content.FileProvider;
import androidx.fragment.app.FragmentManager;
import com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog;
import java.io.File;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

public class projectsBrowser extends AlertDialog {
    static final int SORT_DATE_ASC = 1;
    static final int SORT_DATE_DESC = 0;
    static final int SORT_NAME_ASC = 3;
    static final int SORT_NAME_DESC = 2;
    ProjectListAdapter adapter;
    int currentSort = 0;
    private FileChooserDialog fileChooserDialog;
    ListView holder;
    private final boolean pickPLP;
    projectPickEvent projectEvent;
    View v;

    interface ProjectAdapterListener {
        void projectClicked(String str);

        void projectDelete(String str, boolean z);

        void projectShare(File file);
    }

    interface projectPickEvent {
        void loadProject(String str);

        void removeProject(String str);
    }

    public projectsBrowser(Context context, boolean z, FragmentManager fragmentManager, projectPickEvent projectpickevent) {
        super(context);
        this.projectEvent = projectpickevent;
        this.pickPLP = z;
    }

    private List<File> getDirLists(File file) {
        ArrayList arrayList = new ArrayList();
        File[] listFiles = file.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                if (file2.isDirectory()) {
                    arrayList.add(file2);
                }
            }
        }
        return arrayList;
    }

    public void dismiss() {
        FileChooserDialog fileChooserDialog2 = this.fileChooserDialog;
        if (fileChooserDialog2 != null && fileChooserDialog2.isShowing()) {
            this.fileChooserDialog.dismiss();
        }
        super.dismiss();
    }

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setLayout(-1, -1);
        getWindow().setBackgroundDrawable(new ColorDrawable(0));
        getWindow().setFlags(1024, 1024);
        View inflate = LayoutInflater.from(getContext()).inflate(R.layout.projects_browser, (ViewGroup) null);
        this.v = inflate;
        setContentView(inflate);
        ListView listView = (ListView) this.v.findViewById(R.id.InsertProjects);
        this.holder = listView;
        listView.setDivider((Drawable) null);
        this.holder.setDividerHeight(0);
        this.v.findViewById(R.id.objectBrowser_ok).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                projectsBrowser.this.dismiss();
            }
        });
        this.v.findViewById(R.id.objectBrowser_sort).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                AlertDialog.Builder builder = new AlertDialog.Builder(projectsBrowser.this.getContext());
                builder.setSingleChoiceItems((CharSequence[]) new String[]{projectsBrowser.this.getContext().getString(R.string.date_desc), projectsBrowser.this.getContext().getString(R.string.date_asc), projectsBrowser.this.getContext().getString(R.string.name_desc), projectsBrowser.this.getContext().getString(R.string.name_asc)}, projectsBrowser.this.currentSort, (DialogInterface.OnClickListener) null);
                builder.setPositiveButton(17039370, (DialogInterface.OnClickListener) new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        projectsBrowser.this.currentSort = ((AlertDialog) dialogInterface).getListView().getCheckedItemPosition();
                        projectsBrowser.this.adapter.sort(new ProjectsCompare());
                        projectsBrowser.this.adapter.notifyDataSetChanged();
                    }
                });
                builder.setNegativeButton(17039360, (DialogInterface.OnClickListener) null);
                builder.show();
            }
        });
        ProjectListAdapter projectListAdapter = new ProjectListAdapter(this.v.getContext(), new ProjectAdapterListener() {
            public void projectClicked(String str) {
                projectsBrowser.this.projectEvent.loadProject(str);
                projectsBrowser.this.dismiss();
            }

            public void projectShare(File file) {
                File file2 = new File(projectsBrowser.this.getContext().getFilesDir().toString());
                File returnAvailableFile = commonFuncs.returnAvailableFile(file2, file.getName() + ".plp");
                if (commonFuncs.zipFolder(file.getAbsolutePath(), returnAvailableFile.getAbsolutePath())) {
                    Context context = projectsBrowser.this.getContext();
                    Toast.makeText(context, projectsBrowser.this.getContext().getString(R.string.saved_as) + returnAvailableFile.getAbsolutePath(), 1).show();
                    try {
                        Intent intent = new Intent("android.intent.action.SEND");
                        intent.setType("application/zip");
                        Context context2 = projectsBrowser.this.getContext();
                        intent.putExtra("android.intent.extra.STREAM", FileProvider.getUriForFile(context2, projectsBrowser.this.getContext().getPackageName() + ".fileprovider", returnAvailableFile));
                        intent.addFlags(1);
                        projectsBrowser.this.getContext().startActivity(intent);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                } else {
                    Toast.makeText(projectsBrowser.this.getContext(), R.string.saving_failed, 0).show();
                }
            }

            public void projectDelete(String str, boolean z) {
                projectsBrowser.this.projectEvent.removeProject(str);
                if (z) {
                    projectsBrowser.this.dismiss();
                }
            }
        });
        this.adapter = projectListAdapter;
        updateUserPresets(projectListAdapter);
        this.holder.setAdapter(this.adapter);
        this.v.findViewById(R.id.objectBrowser_open).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                projectsBrowser.this.showPLPPicker();
            }
        });
        if (this.pickPLP) {
            try {
                showPLPPicker();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    private class ProjectsCompare implements Comparator<ProjectItem> {
        private ProjectsCompare() {
        }

        public int compare(ProjectItem projectItem, ProjectItem projectItem2) {
            int i = -1;
            if (projectsBrowser.this.currentSort == 1 || projectsBrowser.this.currentSort == 0) {
                int i2 = projectsBrowser.this.currentSort == 1 ? 1 : -1;
                if (projectItem.projectDir.lastModified() > projectItem2.projectDir.lastModified()) {
                    i = 1;
                } else if (projectItem.projectDir.lastModified() >= projectItem2.projectDir.lastModified()) {
                    i = 0;
                }
                return i2 * i;
            }
            if (projectsBrowser.this.currentSort == 3) {
                i = 1;
            }
            return i * ((int) Math.signum((float) projectItem.projectDir.getName().compareTo(projectItem2.projectDir.getName())));
        }
    }

    private void updateUserPresets(ProjectListAdapter projectListAdapter) {
        projectListAdapter.clear();
        List<File> dirLists = getDirLists(new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/presets"));
        List<File> dirLists2 = getDirLists(new File(getContext().getFilesDir().toString() + "/presets"));
        for (File add : dirLists) {
            dirLists2.add(add);
        }
        for (File next : dirLists2) {
            if (next.isDirectory() && !new File(next, "deleted").exists() && new File(next, "data.plab").exists()) {
                projectListAdapter.add(new ProjectItem(next));
            }
        }
        projectListAdapter.sort(new ProjectsCompare());
    }

    /* access modifiers changed from: private */
    public void showPLPPicker() {
        FileChooserDialog fileChooserDialog2 = new FileChooserDialog(getContext(), FileChooserDialog.ChooserType.FILE_CHOOSER, getContext().getString(R.string.open_plp_file), (String) null, Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS).getAbsolutePath(), new String[]{"plp"}, R.drawable.ic_plab_file, R.drawable.file_picker_folder, new FileChooserDialog.ChooserListener() {
            public void onSelectFiles(String str, ArrayList<File> arrayList) {
            }

            public void onFileSelected(File file) {
                new Handler(Looper.getMainLooper()).postDelayed(new projectsBrowser$5$$ExternalSyntheticLambda0(this, file), 500);
            }

            /* access modifiers changed from: package-private */
            /* renamed from: lambda$onFileSelected$0$com-imaginstudio-imagetools-pixellab-projectsBrowser$5  reason: not valid java name */
            public /* synthetic */ void m168x86a3d1af(final File file) {
                AlertDialog.Builder message = new AlertDialog.Builder(projectsBrowser.this.getContext()).setMessage((int) R.string.also_add);
                message.setTitle((CharSequence) "opening project : " + file.getName()).setPositiveButton((CharSequence) projectsBrowser.this.getContext().getString(R.string.open_add), (DialogInterface.OnClickListener) new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        projectsBrowser.this.openPLP(file, true);
                    }
                }).setNegativeButton((int) R.string.open_only, (DialogInterface.OnClickListener) new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        projectsBrowser.this.openPLP(file, false);
                    }
                }).show();
            }
        });
        this.fileChooserDialog = fileChooserDialog2;
        fileChooserDialog2.show();
    }

    /* access modifiers changed from: private */
    public void openPLP(File file, boolean z) {
        FileChooserDialog fileChooserDialog2 = this.fileChooserDialog;
        if (fileChooserDialog2 != null && fileChooserDialog2.isShowing()) {
            this.fileChooserDialog.dismiss();
        }
        File returnAvailableFile = commonFuncs.returnAvailableFile(new File(getContext().getFilesDir().toString() + "/presets"), commonFuncs.getFileNameNoExtension(file));
        commonFuncs.unzipFile(file, returnAvailableFile);
        this.projectEvent.loadProject(returnAvailableFile.getAbsolutePath());
        if (!z) {
            this.projectEvent.removeProject(returnAvailableFile.getAbsolutePath());
        }
        dismiss();
    }

    class ProjectItem {
        File projectDir;

        public ProjectItem(File file) {
            this.projectDir = file;
        }
    }

    class ProjectListAdapter extends ArrayAdapter<ProjectItem> {
        ProjectAdapterListener listener;

        public ProjectListAdapter(Context context, ProjectAdapterListener projectAdapterListener) {
            super(context, 0);
            this.listener = projectAdapterListener;
        }

        public View getView(int i, View view, ViewGroup viewGroup) {
            final ProjectItem projectItem = (ProjectItem) getItem(i);
            if (view == null) {
                view = LayoutInflater.from(getContext()).inflate(R.layout.project_item, viewGroup, false);
            }
            if (projectItem != null) {
                ((TextView) view.findViewById(R.id.project_item_text)).setText(projectItem.projectDir.getName());
                view.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View view) {
                        if (ProjectListAdapter.this.listener != null) {
                            ProjectListAdapter.this.listener.projectClicked(projectItem.projectDir.getAbsolutePath());
                        }
                    }
                });
                view.findViewById(R.id.project_share).setOnClickListener(new View.OnClickListener() {
                    public void onClick(View view) {
                        if (ProjectListAdapter.this.listener != null) {
                            ProjectListAdapter.this.listener.projectShare(projectItem.projectDir);
                        }
                    }
                });
                view.findViewById(R.id.project_delete).setOnClickListener(new View.OnClickListener() {
                    public void onClick(View view) {
                        if (ProjectListAdapter.this.listener != null) {
                            String string = ProjectListAdapter.this.getContext().getString(R.string.preset_delete_confirm);
                            AlertDialog.Builder builder = new AlertDialog.Builder(ProjectListAdapter.this.getContext());
                            builder.setTitle((CharSequence) ProjectListAdapter.this.getContext().getString(R.string.confirm_operation));
                            builder.setMessage((CharSequence) string);
                            builder.setNegativeButton(17039369, (DialogInterface.OnClickListener) null);
                            builder.setPositiveButton((CharSequence) ProjectListAdapter.this.getContext().getString(17039379), (DialogInterface.OnClickListener) new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface dialogInterface, int i) {
                                    ProjectAdapterListener projectAdapterListener = ProjectListAdapter.this.listener;
                                    String absolutePath = projectItem.projectDir.getAbsolutePath();
                                    boolean z = true;
                                    if (ProjectListAdapter.this.getCount() != 1) {
                                        z = false;
                                    }
                                    projectAdapterListener.projectDelete(absolutePath, z);
                                    ProjectListAdapter.this.remove(projectItem);
                                    ProjectListAdapter.this.notifyDataSetChanged();
                                }
                            });
                            builder.show();
                        }
                    }
                });
                Bitmap decodeFile = BitmapFactory.decodeFile(new File(projectItem.projectDir, "thumb").getAbsolutePath());
                if (decodeFile != null && decodeFile.getWidth() > 0 && decodeFile.getHeight() > 0) {
                    ((ImageView) view.findViewById(R.id.project_thumb)).setImageBitmap(decodeFile);
                }
            }
            return view;
        }
    }
}
