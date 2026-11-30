package com.sremonak.pixelcraft.util;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.provider.OpenableColumns;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;

public class ExportFileProvider extends ContentProvider {
    public static final String AUTHORITY = "com.sremonak.pixelcraft.provider";

    public static Uri getUriForExportFile(File file) {
        return new Uri.Builder()
                .scheme("content")
                .authority(AUTHORITY)
                .appendPath("shared_exports")
                .appendPath(file.getName())
                .build();
    }

    @Override
    public boolean onCreate() {
        return true;
    }

    private File resolveSafeFile(Uri uri) throws FileNotFoundException {
        if (getContext() == null || uri == null || uri.getLastPathSegment() == null) {
            throw new FileNotFoundException("Invalid URI");
        }
        String leaf = uri.getLastPathSegment();
        File sharedDir = new File(getContext().getCacheDir(), "shared_exports");
        File legacyDir = new File(getContext().getCacheDir(), "exports");

        File candidate = new File(sharedDir, leaf);
        File baseDir = sharedDir;
        if (!candidate.exists()) {
            File alt = new File(legacyDir, leaf);
            if (alt.exists()) {
                candidate = alt;
                baseDir = legacyDir;
            }
        }
        try {
            String baseCanon = baseDir.getCanonicalPath();
            String candCanon = candidate.getCanonicalPath();
            if (!candCanon.startsWith(baseCanon + File.separator)) {
                throw new SecurityException("Blocked path traversal");
            }
        } catch (IOException e) {
            throw new FileNotFoundException("Failed canonical check");
        }
        if (!candidate.exists()) {
            throw new FileNotFoundException("Export file does not exist");
        }
        return candidate;
    }

    @Override
    public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs, String sortOrder) {
        try {
            File file = resolveSafeFile(uri);
            String[] cols = projection != null ? projection : new String[]{OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE};
            MatrixCursor cursor = new MatrixCursor(cols, 1);
            Object[] row = new Object[cols.length];
            for (int i = 0; i < cols.length; i++) {
                if (OpenableColumns.DISPLAY_NAME.equals(cols[i])) {
                    row[i] = file.getName();
                } else if (OpenableColumns.SIZE.equals(cols[i])) {
                    row[i] = file.length();
                } else {
                    row[i] = null;
                }
            }
            cursor.addRow(row);
            return cursor;
        } catch (Exception e) {
            return null;
        }
    }

    @Override
    public String getType(Uri uri) {
        String name = uri.getLastPathSegment();
        if (name == null) return "image/png";
        String lower = name.toLowerCase();
        if (lower.endsWith(".jpg") || lower.endsWith(".jpeg")) return "image/jpeg";
        if (lower.endsWith(".webp")) return "image/webp";
        if (lower.endsWith(".pxc")) return "application/zip";
        if (lower.endsWith(".pcs") || lower.endsWith(".json")) return "application/json";
        return "image/png";
    }

    @Override
    public ParcelFileDescriptor openFile(Uri uri, String mode) throws FileNotFoundException {
        File file = resolveSafeFile(uri);
        return ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY);
    }

    @Override
    public Uri insert(Uri uri, ContentValues values) {
        throw new UnsupportedOperationException("Read-only provider");
    }

    @Override
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        return 0;
    }

    @Override
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
        return 0;
    }
}
