package com.imaginstudio.imagetools.pixellab;

import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.ArrayAdapter;
import android.widget.EditText;
import android.widget.Spinner;
import android.widget.Toast;
import androidx.core.net.MailTo;

public class ContactDialog extends AlertDialog {
    private EditText editArea;

    /* renamed from: info  reason: collision with root package name */
    String f38info;
    Spinner type;
    View v;

    protected ContactDialog(Context context, String str) {
        super(context);
        this.f38info = str;
        View inflate = getLayoutInflater().inflate(R.layout.contact_dialog, (ViewGroup) null);
        setView(inflate);
        inflate.findViewById(R.id.contact_dialog_ok).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                if (ContactDialog.this.getMessage().length() > 15) {
                    ContactDialog.this.sendMessage();
                    ContactDialog.this.dismiss();
                    return;
                }
                Toast.makeText(ContactDialog.this.getContext(), "Message below required length !", 0).show();
            }
        });
        inflate.findViewById(R.id.contact_dialog_cancel).setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ContactDialog.this.dismiss();
            }
        });
        this.type = (Spinner) inflate.findViewById(R.id.contact_dialog_type);
        this.type.setAdapter(new ArrayAdapter(inflate.getContext(), 17367048, new String[]{inflate.getContext().getString(R.string.feedback_bug), inflate.getContext().getString(R.string.feedback_idea), inflate.getContext().getString(R.string.feedback_question)}));
        EditText editText = (EditText) inflate.findViewById(R.id.contact_dialog_content);
        this.editArea = editText;
        editText.setPadding(15, 15, 15, 15);
        this.editArea.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            public void onFocusChange(View view, boolean z) {
                if (z) {
                    ContactDialog.this.getWindow().setSoftInputMode(5);
                }
            }
        });
        this.editArea.setFocusable(true);
        this.editArea.requestFocus();
        try {
            ((InputMethodManager) getContext().getSystemService("input_method")).showSoftInput(this.editArea, 2);
        } catch (Exception unused) {
        }
    }

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setSoftInputMode(4);
        getWindow().setFlags(1024, 1024);
    }

    /* access modifiers changed from: private */
    public String getMessage() {
        return this.editArea.getText() != null ? this.editArea.getText().toString() : "";
    }

    /* access modifiers changed from: package-private */
    public String getType() {
        int selectedItemPosition = this.type.getSelectedItemPosition();
        if (selectedItemPosition == 0) {
            return "bug";
        }
        if (selectedItemPosition == 1) {
            return "idea";
        }
        if (selectedItemPosition != 2) {
            return "message";
        }
        return "question";
    }

    /* access modifiers changed from: private */
    public void sendMessage() {
        try {
            composeEmail(new String[]{"imaginstudio.apps@gmail.com"}, "Feedback For PixelLab 1.9");
        } catch (Throwable unused) {
            Toast.makeText(getContext(), getContext().getString(R.string.email_load_error), 0).show();
        }
    }

    private void composeEmail(String[] strArr, String str) {
        Intent intent = new Intent("android.intent.action.SENDTO");
        intent.setData(Uri.parse(MailTo.MAILTO_SCHEME));
        intent.putExtra("android.intent.extra.EMAIL", strArr);
        intent.putExtra("android.intent.extra.SUBJECT", str);
        intent.putExtra("android.intent.extra.TEXT", "Feedback (" + getType() + ") : \n-" + getMessage() + "\n\n\n\nDevice info (don't remove) : " + this.f38info);
        if (intent.resolveActivity(getContext().getPackageManager()) != null) {
            getContext().startActivity(intent);
        } else {
            Toast.makeText(getContext(), getContext().getString(R.string.no_email_app), 0).show();
        }
    }
}
