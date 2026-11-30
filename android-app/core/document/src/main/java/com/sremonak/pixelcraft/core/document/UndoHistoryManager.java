package com.sremonak.pixelcraft.core.document;

import org.json.JSONException;

import java.util.LinkedList;

public class UndoHistoryManager {
    private static final int MAX_HISTORY = 45;
    private final LinkedList<String> undoStack = new LinkedList<>();
    private final LinkedList<String> redoStack = new LinkedList<>();

    public void recordSnapshot(ProjectDocument doc) {
        if (doc == null) return;
        String snap = doc.toJsonString();
        if (!undoStack.isEmpty() && undoStack.getLast().equals(snap)) {
            return;
        }
        undoStack.addLast(snap);
        while (undoStack.size() > MAX_HISTORY) {
            undoStack.removeFirst();
        }
        redoStack.clear();
    }

    public boolean canUndo() {
        return undoStack.size() > 1;
    }

    public boolean canRedo() {
        return !redoStack.isEmpty();
    }

    public ProjectDocument undo() {
        if (!canUndo()) return null;
        String current = undoStack.removeLast();
        redoStack.addLast(current);
        try {
            return ProjectDocument.fromJsonString(undoStack.getLast());
        } catch (JSONException e) {
            return null;
        }
    }

    public ProjectDocument redo() {
        if (!canRedo()) return null;
        String next = redoStack.removeLast();
        undoStack.addLast(next);
        try {
            return ProjectDocument.fromJsonString(next);
        } catch (JSONException e) {
            return null;
        }
    }

    public void resetWith(ProjectDocument doc) {
        undoStack.clear();
        redoStack.clear();
        recordSnapshot(doc);
    }

    public int getUndoDepth() {
        return Math.max(0, undoStack.size() - 1);
    }
}
