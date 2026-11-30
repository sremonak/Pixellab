package com.imaginstudio.imagetools.pixellab;

import android.app.AlertDialog;
import android.content.Context;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageButton;

public class textEditorDialog extends AlertDialog {
    EditText editArea;
    /* access modifiers changed from: private */
    public final onTextChangedListener onTextChangedL;
    boolean up = false;

    public interface onTextChangedListener {
        void onTextDone(String str);
    }

    public textEditorDialog(Context context, String str, onTextChangedListener ontextchangedlistener) {
        super(context);
        this.onTextChangedL = ontextchangedlistener;
        View inflate = getLayoutInflater().inflate(R.layout.text_editor_dialog, (ViewGroup) null);
        setView(inflate);
        EditText editText = (EditText) inflate.findViewById(R.id.text_editor_dialog);
        this.editArea = editText;
        editText.setPadding(15, 15, 15, 15);
        this.editArea.append(str);
        this.editArea.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            public void onFocusChange(View view, boolean z) {
                if (z) {
                    textEditorDialog.this.getWindow().setSoftInputMode(5);
                }
            }
        });
        ((Button) inflate.findViewById(R.id.Edit_text_Ok)).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                if (!textEditorDialog.this.editArea.getText().toString().isEmpty()) {
                    textEditorDialog.this.onTextChangedL.onTextDone(textEditorDialog.this.editArea.getText().toString());
                }
                textEditorDialog.this.dismiss();
            }
        });
        ((ImageButton) inflate.findViewById(R.id.Edit_text_switch)).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                if (textEditorDialog.this.up) {
                    int selectionStart = textEditorDialog.this.editArea.getSelectionStart();
                    textEditorDialog.this.editArea.setText(textEditorDialog.this.editArea.getText().toString().toLowerCase());
                    textEditorDialog.this.editArea.setSelection(selectionStart);
                    textEditorDialog.this.up = false;
                    return;
                }
                int selectionStart2 = textEditorDialog.this.editArea.getSelectionStart();
                textEditorDialog.this.editArea.setText(textEditorDialog.this.editArea.getText().toString().toUpperCase());
                textEditorDialog.this.editArea.setSelection(selectionStart2);
                textEditorDialog.this.up = true;
            }
        });
        ((ImageButton) inflate.findViewById(R.id.Edit_text_Clear)).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                textEditorDialog.this.editArea.getText().clear();
                textEditorDialog.this.up = false;
            }
        });
        ((Button) inflate.findViewById(R.id.Edit_text_Cancel)).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                textEditorDialog.this.dismiss();
            }
        });
        this.editArea.setFocusable(true);
        this.editArea.requestFocus();
        try {
            ((InputMethodManager) getContext().getSystemService("input_method")).showSoftInput(this.editArea, 2);
        } catch (Exception unused) {
        }
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getContext().getResources().getDisplayMetrics());
    }

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setSoftInputMode(4);
        getWindow().setFlags(1024, 1024);
    }
}
