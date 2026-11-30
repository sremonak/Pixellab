package com.imaginstudio.imagetools.pixellab.controls.filePicker;

public class ExternalStorageNotAvailableException extends Exception {
    ExternalStorageNotAvailableException() {
        super("There is no external storage available on this device.");
    }
}
