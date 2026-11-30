package com.imaginstudio.imagetools.pixellab;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import android.widget.Toast;
import com.google.android.exoplayer2.util.MimeTypes;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanelRenderer;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.undo.History;
import java.io.File;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

public class textContainer extends RelativeLayout implements TextComponent.OnSelectEventListener, ShapeComponent.OnSelectEventListener_shape {
    public static final String AB = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
    static final int abLength = 62;
    static SecureRandom rnd = new SecureRandom();
    public int curr_id = -1;
    public int curr_id_shape = -1;
    int lastInserted = -1;
    int lastInserted_shape = -1;
    OnLayersListener layersListener;
    OnSelectionChangedListener mSelectionListener;
    public Map<Integer, ShapeComponent> shapes = new HashMap();
    public Map<Integer, TextComponent> texts = new HashMap();
    int touchDownId = -1;
    public boolean willResize;

    public interface OnLayersListener {
        void objectCountChanged();

        void objectZChange();
    }

    public interface OnSelectionChangedListener {
        void objectTouch();

        void onObjectZChanged(String str, int i);

        void onShapeCreate(String str);

        void onShapeDelete(Bundle bundle, int i, String str);

        void onShapeGeometryChanged(Bundle bundle, String str);

        void onShapeSelectionChanged(boolean z, int i);

        void onTextCreate(String str);

        void onTextDelete(Bundle bundle, int i, String str);

        void onTextDoubleTap();

        void onTextGeometryChanged(Bundle bundle, String str);

        void onTextSelectionChanged(boolean z);
    }

    public enum floatObject {
        left,
        right,
        bottom,
        top,
        center_hor,
        center_ver
    }

    public void resetAll() {
        removeAllViews();
        this.texts.clear();
        this.shapes.clear();
        this.lastInserted = -1;
        this.curr_id = -1;
        this.lastInserted_shape = -1;
        this.curr_id_shape = -1;
    }

    public void setRenderMode(boolean z, float f) {
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            this.shapes.get(num).setRenderMode(z, f);
        }
        for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
            Integer num2 = (Integer) key2.getKey();
            num2.intValue();
            this.texts.get(num2).setRenderMode(z, f);
        }
    }

    public History.ComponentType getCurrentSelectedType() {
        if (this.curr_id != -1) {
            return History.ComponentType.text;
        }
        if (this.curr_id_shape != -1) {
            return History.ComponentType.shape;
        }
        return null;
    }

    public void setSelectionListener(OnSelectionChangedListener onSelectionChangedListener) {
        this.mSelectionListener = onSelectionChangedListener;
    }

    public textContainer(Context context) {
        super(context);
        setClipChildren(false);
        setLayerType(0, (Paint) null);
        setDrawingCacheEnabled(true);
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0) {
            this.touchDownId = passEventToAll(motionEvent);
        } else if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3) {
            int i = this.touchDownId;
            if (i == -1) {
                clickedNothing();
            } else {
                passEventTo(motionEvent, i);
            }
            this.touchDownId = -1;
        } else {
            passEventTo(motionEvent, this.touchDownId);
        }
        return true;
    }

    private void passEventTo(MotionEvent motionEvent, int i) {
        if (i >= 0 && i < getChildCount()) {
            ((AbstractComponent) getChildAt(i)).OnCustomTouchEvent(new CustomMotionEvent(motionEvent, getChildAt(i)));
        }
    }

    private int passEventToAll(MotionEvent motionEvent) {
        CustomMotionEvent customMotionEvent = new CustomMotionEvent();
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            customMotionEvent.updateWith(motionEvent, getChildAt(childCount));
            if (((AbstractComponent) getChildAt(childCount)).OnCustomTouchEvent(customMotionEvent)) {
                return childCount;
            }
        }
        return -1;
    }

    private void clickedNothing() {
        selectTextId(-1);
        selectShapeId(-1);
    }

    public void editCurrentText(String str) {
        int i = this.curr_id;
        if (i != -1 && !this.texts.get(Integer.valueOf(i)).returnText().equals(str)) {
            this.texts.get(Integer.valueOf(this.curr_id)).setText(str, true);
        }
    }

    public String addNewText(int i) {
        this.lastInserted++;
        String randomString = getRandomString(5);
        TextComponent textComponent = new TextComponent(getContext(), i, randomString);
        this.texts.put(Integer.valueOf(this.lastInserted), textComponent);
        textComponent.assigned_id = this.lastInserted;
        selectShapeId(-1);
        selectTextId(this.lastInserted);
        textComponent.setTouchEventListener(this);
        PointF viewOrigin = MainActivity.helperClass.getViewOrigin();
        textComponent.setX(viewOrigin.x);
        textComponent.setY(viewOrigin.y);
        addView(textComponent);
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onTextCreate(randomString);
        }
        return randomString;
    }

    public String addNewShape(int i, ImageSource imageSource, boolean z, float f, float f2, float f3, float f4) {
        this.lastInserted_shape++;
        String randomString = getRandomString(5);
        ShapeComponent shapeComponent = new ShapeComponent(getContext(), i, imageSource, f3, f4, randomString);
        this.shapes.put(Integer.valueOf(this.lastInserted_shape), shapeComponent);
        shapeComponent.assigned_id_shape = this.lastInserted_shape;
        selectTextId(-1);
        selectShapeId(this.lastInserted_shape);
        shapeComponent.setTouchEventListener(this);
        if (z) {
            PointF viewOrigin = MainActivity.helperClass.getViewOrigin();
            shapeComponent.setX(viewOrigin.x);
            shapeComponent.setY(viewOrigin.y);
        } else {
            shapeComponent.setX(f);
            shapeComponent.setY(f2);
        }
        addView(shapeComponent, new RelativeLayout.LayoutParams(-2, -2));
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onShapeCreate(randomString);
        }
        return randomString;
    }

    public AbstractComponent getSelectedComponent() {
        int i = this.curr_id;
        return i != -1 ? this.texts.get(Integer.valueOf(i)) : getCurrentShape();
    }

    public ShapeComponent getCurrentShape() {
        int i = this.curr_id_shape;
        if (i != -1) {
            return this.shapes.get(Integer.valueOf(i));
        }
        return null;
    }

    private ShapeComponent getCurrentOrFirstShape() {
        if (this.shapes.size() <= 0) {
            return null;
        }
        int i = this.curr_id_shape;
        return (ShapeComponent) (i != -1 ? this.shapes.get(Integer.valueOf(i)) : this.shapes.get(0));
    }

    private TextComponent getCurrentOrFirstText() {
        if (this.texts.size() <= 0) {
            return null;
        }
        int i = this.curr_id;
        return (TextComponent) (i != -1 ? this.texts.get(Integer.valueOf(i)) : this.texts.get(0));
    }

    public TextComponent getCurrentText() {
        int i = this.curr_id;
        if (i != -1) {
            return this.texts.get(Integer.valueOf(i));
        }
        return null;
    }

    public void editCurrShape(int i, ImageSource imageSource, boolean z, int i2, int i3) {
        int i4;
        if (imageSource.checkValid() && (i4 = this.curr_id_shape) != -1) {
            if (!z) {
                i2 = 1;
                i3 = 1;
            }
            this.shapes.get(Integer.valueOf(i4)).resetCropPortion();
            this.shapes.get(Integer.valueOf(this.curr_id_shape)).editSrc(i, imageSource, z, (float) i2, (float) i3);
        }
    }

    public void bundleObjects(Bundle bundle) {
        Bundle bundle2 = new Bundle();
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < getChildCount(); i++) {
            if (getChildAt(i) instanceof TextComponent) {
                bundle2.putBundle(MimeTypes.BASE_TYPE_TEXT + String.valueOf(i), ((TextComponent) getChildAt(i)).saveToBundle());
                arrayList.add(MimeTypes.BASE_TYPE_TEXT + String.valueOf(i));
            } else if (getChildAt(i) instanceof ShapeComponent) {
                bundle2.putBundle("shape" + String.valueOf(i), ((ShapeComponent) getChildAt(i)).saveToBundle());
                arrayList.add("shape" + String.valueOf(i));
            }
        }
        if (arrayList.isEmpty()) {
            bundle2.putBoolean(appStateConstants.OBJECTS_SKIP_EMPTY, true);
        }
        bundle.putBundle(appStateConstants.OBJECTS_BUNDLE, bundle2);
        bundle.putStringArrayList(appStateConstants.OBJECTS_IDS, arrayList);
    }

    public void recreateObjects(Bundle bundle, ArrayList<String> arrayList) {
        if (arrayList != null) {
            Iterator<String> it = arrayList.iterator();
            while (it.hasNext()) {
                String next = it.next();
                if (next.contains("shape")) {
                    this.lastInserted_shape++;
                    ShapeComponent shapeComponent = new ShapeComponent(getContext(), bundle.getBundle(next), false, getRandomString(5));
                    this.shapes.put(Integer.valueOf(this.lastInserted_shape), shapeComponent);
                    shapeComponent.assigned_id_shape = this.lastInserted_shape;
                    shapeComponent.setTouchEventListener(this);
                    addView(shapeComponent, arrayList.indexOf(next));
                } else if (next.contains(MimeTypes.BASE_TYPE_TEXT)) {
                    this.lastInserted++;
                    TextComponent textComponent = new TextComponent(getContext(), bundle.getBundle(next), false, getRandomString(5));
                    this.texts.put(Integer.valueOf(this.lastInserted), textComponent);
                    textComponent.assigned_id = this.lastInserted;
                    textComponent.setTouchEventListener(this);
                    addView(textComponent, arrayList.indexOf(next));
                }
            }
        }
    }

    public void moveCurrTextToFront() {
        TextComponent textComponent = this.texts.get(Integer.valueOf(this.curr_id));
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onObjectZChanged(textComponent.reference, indexOfChild(textComponent));
        }
        textComponent.bringToFront();
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectZChange();
        }
        invalidate();
    }

    public void moveCurrShapeToFront() {
        ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(this.curr_id_shape));
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onObjectZChanged(shapeComponent.reference, indexOfChild(shapeComponent));
        }
        shapeComponent.bringToFront();
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectZChange();
        }
        invalidate();
    }

    public void moveCurrTextToBack() {
        int i = this.curr_id;
        if (i != -1) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(i));
            int indexOfChild = indexOfChild(textComponent);
            OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
            if (onSelectionChangedListener != null) {
                onSelectionChangedListener.onObjectZChanged(textComponent.reference, indexOfChild(textComponent));
            }
            if (indexOfChild > 0) {
                detachViewFromParent(indexOfChild);
                attachViewToParent(textComponent, 0, textComponent.getLayoutParams());
            }
            OnLayersListener onLayersListener = this.layersListener;
            if (onLayersListener != null) {
                onLayersListener.objectZChange();
            }
            invalidate();
        }
    }

    public void moveCurrShapeToBack() {
        int i = this.curr_id_shape;
        if (i != -1) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(i));
            int indexOfChild = indexOfChild(shapeComponent);
            OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
            if (onSelectionChangedListener != null) {
                onSelectionChangedListener.onObjectZChanged(shapeComponent.reference, indexOfChild(shapeComponent));
            }
            if (indexOfChild > 0) {
                detachViewFromParent(indexOfChild);
                attachViewToParent(shapeComponent, 0, shapeComponent.getLayoutParams());
            }
            OnLayersListener onLayersListener = this.layersListener;
            if (onLayersListener != null) {
                onLayersListener.objectZChange();
            }
            invalidate();
        }
    }

    public void setObjectIdInLayout(String str, View view, int i, boolean z) {
        if (i >= 0 && i < getChildCount()) {
            if (z) {
                int indexOfChild = indexOfChild(view);
                OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
                if (onSelectionChangedListener != null) {
                    onSelectionChangedListener.onObjectZChanged(str, indexOfChild);
                }
            }
            detachViewFromParent(view);
            attachViewToParent(view, i, view.getLayoutParams());
            invalidate();
            OnLayersListener onLayersListener = this.layersListener;
            if (onLayersListener != null) {
                onLayersListener.objectZChange();
            }
        }
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        if (!(i == i3 && i2 == i4) && this.willResize) {
            for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
                Integer num = (Integer) key.getKey();
                num.intValue();
                this.shapes.get(num).rearrange(i, i2, i3, i4);
            }
            for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
                Integer num2 = (Integer) key2.getKey();
                num2.intValue();
                this.texts.get(num2).rearrange(i, i2, i3, i4);
            }
            this.willResize = false;
        }
    }

    public void copyCurrentShape() {
        this.lastInserted_shape++;
        String randomString = getRandomString(5);
        ShapeComponent shapeComponent = new ShapeComponent(getContext(), this.shapes.get(Integer.valueOf(this.curr_id_shape)).saveToBundle(), true, randomString);
        this.shapes.put(Integer.valueOf(this.lastInserted_shape), shapeComponent);
        shapeComponent.assigned_id_shape = this.lastInserted_shape;
        selectTextId(-1);
        selectShapeId(this.lastInserted_shape);
        shapeComponent.setTouchEventListener(this);
        PointF viewOrigin = MainActivity.helperClass.getViewOrigin();
        shapeComponent.setX(viewOrigin.x);
        shapeComponent.setY(viewOrigin.y);
        addView(shapeComponent);
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onShapeCreate(randomString);
        }
    }

    public void copyCurrentText() {
        this.lastInserted++;
        String randomString = getRandomString(5);
        TextComponent textComponent = new TextComponent(getContext(), this.texts.get(Integer.valueOf(this.curr_id)).saveToBundle(), true, randomString);
        this.texts.put(Integer.valueOf(this.lastInserted), textComponent);
        textComponent.assigned_id = this.lastInserted;
        selectShapeId(-1);
        selectTextId(this.lastInserted);
        textComponent.setTouchEventListener(this);
        PointF viewOrigin = MainActivity.helperClass.getViewOrigin();
        textComponent.setX(viewOrigin.x);
        textComponent.setY(viewOrigin.y);
        addView(textComponent);
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onTextCreate(randomString);
        }
    }

    private void removeShape(int i, boolean z) {
        if (i != -1) {
            if (this.mSelectionListener != null) {
                ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(i));
                this.mSelectionListener.onShapeDelete(shapeComponent.saveToBundle(), indexOfChild(shapeComponent), shapeComponent.reference);
            }
            removeView(this.shapes.get(Integer.valueOf(i)), z);
            this.shapes.remove(Integer.valueOf(i));
            if (i == this.curr_id_shape) {
                selectShapeId(-1);
            }
        }
    }

    private void removeText(int i, boolean z) {
        if (i != -1) {
            if (this.mSelectionListener != null) {
                TextComponent textComponent = this.texts.get(Integer.valueOf(i));
                this.mSelectionListener.onTextDelete(textComponent.saveToBundle(), indexOfChild(textComponent), textComponent.reference);
            }
            removeView(this.texts.get(Integer.valueOf(i)), z);
            this.texts.remove(Integer.valueOf(i));
            if (i == this.curr_id) {
                selectTextId(-1);
            }
        }
    }

    private void removeCurrentShape() {
        removeShape(this.curr_id_shape, true);
    }

    private void removeCurrent() {
        removeText(this.curr_id, true);
    }

    public String getSelectedReference() {
        int i = this.curr_id;
        if (i != -1) {
            return this.texts.get(Integer.valueOf(i)).reference;
        }
        int i2 = this.curr_id_shape;
        if (i2 != -1) {
            return this.shapes.get(Integer.valueOf(i2)).reference;
        }
        return "0";
    }

    public void selectByReference(String str) {
        int i;
        int i2;
        Iterator<Map.Entry<Integer, TextComponent>> it = this.texts.entrySet().iterator();
        while (true) {
            i = -1;
            if (!it.hasNext()) {
                i2 = -1;
                break;
            }
            Integer num = (Integer) it.next().getKey();
            num.intValue();
            if (this.texts.get(num).reference.equals(str)) {
                i2 = this.texts.get(num).assigned_id;
                break;
            }
        }
        Iterator<Map.Entry<Integer, ShapeComponent>> it2 = this.shapes.entrySet().iterator();
        while (true) {
            if (!it2.hasNext()) {
                break;
            }
            Integer num2 = (Integer) it2.next().getKey();
            num2.intValue();
            if (this.shapes.get(num2).reference.equals(str)) {
                i = this.shapes.get(num2).assigned_id_shape;
                break;
            }
        }
        selectShapeId(i);
        selectTextId(i2);
    }

    private void msg(String str) {
        Toast.makeText(getContext(), str, 0).show();
    }

    public void removeCurrentObject() {
        if (this.curr_id != -1) {
            removeCurrent();
        } else if (this.curr_id_shape != -1) {
            removeCurrentShape();
        }
    }

    public void selectTextId(int i) {
        boolean z = true;
        if (i == -1) {
            for (Map.Entry<Integer, TextComponent> key : this.texts.entrySet()) {
                Integer num = (Integer) key.getKey();
                num.intValue();
                if (this.texts.get(num).isSelected()) {
                    this.texts.get(num).toggleSelect(false);
                }
            }
        } else {
            for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
                Integer num2 = (Integer) key2.getKey();
                if (num2.intValue() != i) {
                    if (this.texts.get(num2).isSelected()) {
                        this.texts.get(num2).toggleSelect(false);
                    }
                } else if (!this.texts.get(num2).isSelected()) {
                    this.texts.get(num2).toggleSelect(true);
                }
            }
        }
        if (this.texts.containsKey(Integer.valueOf(i))) {
            this.curr_id = i;
        } else {
            this.curr_id = -1;
        }
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            if (this.curr_id == -1) {
                z = false;
            }
            onSelectionChangedListener.onTextSelectionChanged(z);
        }
    }

    public void redrawAll() {
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            this.shapes.get(num).postInvalidate();
        }
        for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
            Integer num2 = (Integer) key2.getKey();
            num2.intValue();
            this.texts.get(num2).postInvalidate();
        }
    }

    public void selectShapeId(int i) {
        boolean z = true;
        if (i == -1) {
            for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
                Integer num = (Integer) key.getKey();
                num.intValue();
                if (this.shapes.get(num).isSelected()) {
                    this.shapes.get(num).toggleSelect(false);
                }
            }
        } else {
            for (Map.Entry<Integer, ShapeComponent> key2 : this.shapes.entrySet()) {
                Integer num2 = (Integer) key2.getKey();
                if (num2.intValue() != i) {
                    if (this.shapes.get(num2).isSelected()) {
                        this.shapes.get(num2).toggleSelect(false);
                    }
                } else if (!this.shapes.get(num2).isSelected()) {
                    this.shapes.get(num2).toggleSelect(true);
                }
            }
        }
        if (this.shapes.containsKey(Integer.valueOf(i))) {
            this.curr_id_shape = i;
        } else {
            this.curr_id_shape = -1;
        }
        if (this.mSelectionListener != null) {
            int i2 = this.curr_id_shape;
            int shapeType = i2 == -1 ? 0 : this.shapes.get(Integer.valueOf(i2)).getShapeType();
            OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
            if (this.curr_id_shape == -1) {
                z = false;
            }
            onSelectionChangedListener.onShapeSelectionChanged(z, shapeType);
        }
    }

    public void onEvent_SelectText(int i) {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.objectTouch();
        }
        selectShapeId(-1);
        selectTextId(i);
    }

    public void onEvent_doubleTapText() {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onTextDoubleTap();
        }
    }

    public void onEvent_TextGeometryChanged(Bundle bundle, String str) {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onTextGeometryChanged(bundle, str);
        }
    }

    public void onEvent_SelectShape(int i) {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.objectTouch();
        }
        selectTextId(-1);
        selectShapeId(i);
    }

    public void onEvent_ShapeGeometryChanged(Bundle bundle, String str) {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onShapeGeometryChanged(bundle, str);
        }
    }

    public View getObjectByRef(String str) {
        TextComponent textByRef = getTextByRef(str);
        if (textByRef != null) {
            return textByRef;
        }
        return getShapeByRef(str);
    }

    public ShapeComponent getShapeByRef(String str) {
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            if (commonFuncs.compareStrings(this.shapes.get(num).reference, str)) {
                return this.shapes.get(num);
            }
        }
        return null;
    }

    public TextComponent getTextByRef(String str) {
        for (Map.Entry<Integer, TextComponent> key : this.texts.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            if (commonFuncs.compareStrings(this.texts.get(num).reference, str)) {
                return this.texts.get(num);
            }
        }
        return null;
    }

    public void undoCreateText(String str) {
        for (Map.Entry<Integer, TextComponent> key : this.texts.entrySet()) {
            Integer num = (Integer) key.getKey();
            int intValue = num.intValue();
            if (this.texts.get(num).reference.equals(str)) {
                removeView(this.texts.get(num));
                Map<Integer, TextComponent> map = this.texts;
                map.remove(Integer.valueOf(map.get(num).assigned_id));
                if (intValue == this.curr_id) {
                    selectTextId(-1);
                    return;
                }
                return;
            }
        }
    }

    public void undoObjectZChange(String str, int i) {
        View objectByRef = getObjectByRef(str);
        if (objectByRef != null && i > -1) {
            setObjectIdInLayout(str, objectByRef, i, false);
        }
    }

    public void undoCreateShape(String str) {
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            int intValue = num.intValue();
            if (this.shapes.get(num).reference.equals(str)) {
                removeView(this.shapes.get(num));
                Map<Integer, ShapeComponent> map = this.shapes;
                map.remove(Integer.valueOf(map.get(num).assigned_id_shape));
                if (intValue == this.curr_id_shape) {
                    selectShapeId(-1);
                    return;
                }
                return;
            }
        }
    }

    public void undoDeleteText(Bundle bundle, int i, String str) {
        this.lastInserted++;
        TextComponent textComponent = new TextComponent(getContext(), bundle, false, str);
        this.texts.put(Integer.valueOf(this.lastInserted), textComponent);
        textComponent.assigned_id = this.lastInserted;
        textComponent.setTouchEventListener(this);
        selectShapeId(-1);
        selectTextId(this.lastInserted);
        if (i != -1) {
            addView(textComponent, i);
        } else {
            addView(textComponent);
        }
    }

    public void undoDeleteShape(Bundle bundle, int i, String str) {
        this.lastInserted_shape++;
        ShapeComponent shapeComponent = new ShapeComponent(getContext(), bundle, false, str);
        this.shapes.put(Integer.valueOf(this.lastInserted_shape), shapeComponent);
        shapeComponent.assigned_id_shape = this.lastInserted_shape;
        shapeComponent.setTouchEventListener(this);
        selectTextId(-1);
        selectShapeId(this.lastInserted_shape);
        if (i != -1) {
            addView(shapeComponent, i);
        } else {
            addView(shapeComponent);
        }
    }

    static String getRandomString(int i) {
        StringBuilder sb = new StringBuilder(i);
        for (int i2 = 0; i2 < i; i2++) {
            sb.append(AB.charAt(rnd.nextInt(abLength)));
        }
        return sb.toString();
    }

    public void setLayersListener(OnLayersListener onLayersListener) {
        this.layersListener = onLayersListener;
    }

    public void removeObjectsByReferences(ArrayList<String> arrayList) {
        if (arrayList != null && arrayList.size() > 0) {
            Iterator<String> it = arrayList.iterator();
            while (it.hasNext()) {
                removeObjectByReference(History.ComponentType.unspecified, it.next(), false);
            }
        }
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectCountChanged();
        }
    }

    public void removeObjectByReference(History.ComponentType componentType, String str, boolean z) {
        if (componentType == History.ComponentType.unspecified || componentType == History.ComponentType.text) {
            for (Map.Entry<Integer, TextComponent> key : this.texts.entrySet()) {
                Integer num = (Integer) key.getKey();
                int intValue = num.intValue();
                if (this.texts.get(num).reference.equals(str)) {
                    removeText(intValue, z);
                    return;
                }
            }
        }
        if (componentType == History.ComponentType.unspecified || componentType == History.ComponentType.shape) {
            for (Map.Entry<Integer, ShapeComponent> key2 : this.shapes.entrySet()) {
                Integer num2 = (Integer) key2.getKey();
                int intValue2 = num2.intValue();
                if (this.shapes.get(num2).reference.equals(str)) {
                    removeShape(intValue2, z);
                    return;
                }
            }
        }
    }

    public void removeView(View view, boolean z) {
        if (z) {
            removeView(view);
        } else {
            super.removeView(view);
        }
    }

    public void removeView(View view) {
        super.removeView(view);
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectCountChanged();
        }
    }

    public void addView(View view, int i, ViewGroup.LayoutParams layoutParams) {
        super.addView(view, i, layoutParams);
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectCountChanged();
        }
    }

    public PointF computeObjectsCenter(ArrayList<String> arrayList) {
        float f = 0.0f;
        int i = 0;
        float f2 = 0.0f;
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            if (arrayList.contains(this.shapes.get(num).reference)) {
                f += this.shapes.get(num).getPivotX() + this.shapes.get(num).getX();
                f2 += this.shapes.get(num).getPivotY() + this.shapes.get(num).getY();
                i++;
            }
        }
        for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
            Integer num2 = (Integer) key2.getKey();
            num2.intValue();
            if (arrayList.contains(this.texts.get(num2).reference)) {
                f += this.texts.get(num2).getPivotX() + this.texts.get(num2).getX();
                f2 += this.texts.get(num2).getPivotY() + this.texts.get(num2).getY();
                i++;
            }
        }
        float f3 = (float) i;
        return new PointF(f / f3, f2 / f3);
    }

    /* access modifiers changed from: package-private */
    public PointF getGlobalCenter(View view) {
        return new PointF(view.getX() + view.getPivotX(), view.getY() + view.getPivotY());
    }

    public void rotateObjects(ArrayList<String> arrayList, int i) {
        PointF computeObjectsCenter = computeObjectsCenter(arrayList);
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            ShapeComponent shapeComponent = this.shapes.get(num);
            if (arrayList.contains(shapeComponent.reference)) {
                shapeComponent.rotateShape(shapeComponent.angle + i);
                PointF globalCenter = getGlobalCenter(shapeComponent);
                double dist = (double) commonFuncs.dist(globalCenter, computeObjectsCenter);
                double radians = (double) ((float) (Math.toRadians((double) i) + Math.atan2((double) (globalCenter.y - computeObjectsCenter.y), (double) (globalCenter.x - computeObjectsCenter.x))));
                shapeComponent.setX((float) ((((double) computeObjectsCenter.x) + (Math.cos(radians) * dist)) - ((double) shapeComponent.getPivotX())));
                shapeComponent.setY((float) ((((double) computeObjectsCenter.y) + (dist * Math.sin(radians))) - ((double) shapeComponent.getPivotY())));
            }
        }
        for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
            Integer num2 = (Integer) key2.getKey();
            num2.intValue();
            TextComponent textComponent = this.texts.get(num2);
            if (arrayList.contains(textComponent.reference)) {
                textComponent.rotateText(textComponent.angle + i);
                PointF globalCenter2 = getGlobalCenter(textComponent);
                double dist2 = (double) commonFuncs.dist(globalCenter2, computeObjectsCenter);
                double radians2 = (double) ((float) (Math.toRadians((double) i) + Math.atan2((double) (globalCenter2.y - computeObjectsCenter.y), (double) (globalCenter2.x - computeObjectsCenter.x))));
                textComponent.setX((float) ((((double) computeObjectsCenter.x) + (Math.cos(radians2) * dist2)) - ((double) textComponent.getPivotX())));
                textComponent.setY((float) ((((double) computeObjectsCenter.y) + (dist2 * Math.sin(radians2))) - ((double) textComponent.getPivotY())));
            }
        }
    }

    public void hideLockObjects(ArrayList<String> arrayList, boolean z) {
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            ShapeComponent shapeComponent = this.shapes.get(num);
            if (arrayList.contains(shapeComponent.reference)) {
                if (z) {
                    shapeComponent.setHidden(!shapeComponent.isHidden());
                } else {
                    shapeComponent.setLocked(!shapeComponent.isLocked());
                }
            }
        }
        for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
            Integer num2 = (Integer) key2.getKey();
            num2.intValue();
            TextComponent textComponent = this.texts.get(num2);
            if (arrayList.contains(textComponent.reference)) {
                if (z) {
                    textComponent.setHidden(!textComponent.isHidden());
                } else {
                    textComponent.setLocked(!textComponent.isLocked());
                }
            }
        }
    }

    public void positionObjects(ArrayList<String> arrayList, float f, float f2) {
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            ShapeComponent shapeComponent = this.shapes.get(num);
            if (arrayList.contains(shapeComponent.reference)) {
                shapeComponent.setX(shapeComponent.getX() + f);
                shapeComponent.setY(shapeComponent.getY() + f2);
            }
        }
        for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
            Integer num2 = (Integer) key2.getKey();
            num2.intValue();
            TextComponent textComponent = this.texts.get(num2);
            if (arrayList.contains(textComponent.reference)) {
                textComponent.setX(textComponent.getX() + f);
                textComponent.setY(textComponent.getY() + f2);
            }
        }
    }

    public void scaleObjects(ArrayList<String> arrayList, float f) {
        PointF computeObjectsCenter = computeObjectsCenter(arrayList);
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            ShapeComponent shapeComponent = this.shapes.get(num);
            if (arrayList.contains(shapeComponent.reference)) {
                PointF globalCenter = getGlobalCenter(shapeComponent);
                shapeComponent.setX((computeObjectsCenter.x + ((globalCenter.x - computeObjectsCenter.x) * f)) - shapeComponent.getPivotX());
                shapeComponent.setY((computeObjectsCenter.y + ((globalCenter.y - computeObjectsCenter.y) * f)) - shapeComponent.getPivotY());
                shapeComponent.relativeScale(f);
            }
        }
        for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
            Integer num2 = (Integer) key2.getKey();
            num2.intValue();
            TextComponent textComponent = this.texts.get(num2);
            if (arrayList.contains(textComponent.reference)) {
                textComponent.relativeScale(f);
                PointF globalCenter2 = getGlobalCenter(textComponent);
                textComponent.setX((computeObjectsCenter.x + ((globalCenter2.x - computeObjectsCenter.x) * f)) - textComponent.getPivotX());
                textComponent.setY((computeObjectsCenter.y + ((globalCenter2.y - computeObjectsCenter.y) * f)) - textComponent.getPivotY());
            }
        }
    }

    /* JADX WARNING: Code restructure failed: missing block: B:10:0x004b, code lost:
        r6 = r6 - r0;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:12:0x0050, code lost:
        r0 = 0.0f;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:14:0x0053, code lost:
        if (r6 != 0.0f) goto L_0x0059;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:16:0x0057, code lost:
        if (r0 == 0.0f) goto L_?;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:17:0x0059, code lost:
        r1 = r4.shapes.entrySet().iterator();
     */
    /* JADX WARNING: Code restructure failed: missing block: B:19:0x0067, code lost:
        if (r1.hasNext() == false) goto L_0x0099;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:20:0x0069, code lost:
        r2 = (java.lang.Integer) r1.next().getKey();
        r2.intValue();
        r2 = r4.shapes.get(r2);
     */
    /* JADX WARNING: Code restructure failed: missing block: B:21:0x0086, code lost:
        if (r5.contains(r2.reference) == false) goto L_0x0063;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:22:0x0088, code lost:
        r2.setX(r2.getX() + r6);
        r2.setY(r2.getY() + r0);
     */
    /* JADX WARNING: Code restructure failed: missing block: B:23:0x0099, code lost:
        r1 = r4.texts.entrySet().iterator();
     */
    /* JADX WARNING: Code restructure failed: missing block: B:25:0x00a7, code lost:
        if (r1.hasNext() == false) goto L_0x00d9;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:26:0x00a9, code lost:
        r2 = (java.lang.Integer) r1.next().getKey();
        r2.intValue();
        r2 = r4.texts.get(r2);
     */
    /* JADX WARNING: Code restructure failed: missing block: B:27:0x00c6, code lost:
        if (r5.contains(r2.reference) == false) goto L_0x00a3;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:28:0x00c8, code lost:
        r2.setX(r2.getX() + r6);
        r2.setY(r2.getY() + r0);
     */
    /* JADX WARNING: Code restructure failed: missing block: B:37:?, code lost:
        return;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:38:?, code lost:
        return;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:7:0x003e, code lost:
        r6 = r6 - r0;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:8:0x003f, code lost:
        r0 = r6;
        r6 = 0.0f;
     */
    public void relativePosObjects(ArrayList<String> arrayList, floatObject floatobject) {
        float f;
        float f2;
        float f3;
        float f4;
        float f5;
        RectF objectsBoundingBox = getObjectsBoundingBox(arrayList);
        switch (AnonymousClass1.$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject[floatobject.ordinal()]) {
            case 1:
                f = objectsBoundingBox.left * -1.0f;
                break;
            case 2:
                f2 = (float) MainActivity.helperClass.getContainerWidth();
                f3 = objectsBoundingBox.right;
                break;
            case 3:
                f4 = (float) MainActivity.helperClass.getContainerHeight();
                f5 = objectsBoundingBox.bottom;
                break;
            case 4:
                float f6 = objectsBoundingBox.top * -1.0f;
                break;
            case 5:
                f2 = ((float) MainActivity.helperClass.getContainerWidth()) * 0.5f;
                f3 = objectsBoundingBox.centerX();
                break;
            case 6:
                f4 = ((float) MainActivity.helperClass.getContainerHeight()) * 0.5f;
                f5 = objectsBoundingBox.centerY();
                break;
            default:
                f = 0.0f;
                float f7 = 0.0f;
                break;
        }
    }

    /* renamed from: com.imaginstudio.imagetools.pixellab.textContainer$1  reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject;

        /* JADX WARNING: Can't wrap try/catch for region: R(14:0|1|2|3|4|5|6|7|8|9|10|11|12|14) */
        /* JADX WARNING: Failed to process nested try/catch */
        /* JADX WARNING: Missing exception handler attribute for start block: B:11:0x003e */
        /* JADX WARNING: Missing exception handler attribute for start block: B:3:0x0012 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:5:0x001d */
        /* JADX WARNING: Missing exception handler attribute for start block: B:7:0x0028 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:9:0x0033 */
        static {
            int[] iArr = new int[floatObject.values().length];
            $SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject = iArr;
            iArr[floatObject.left.ordinal()] = 1;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject[floatObject.right.ordinal()] = 2;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject[floatObject.bottom.ordinal()] = 3;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject[floatObject.top.ordinal()] = 4;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject[floatObject.center_hor.ordinal()] = 5;
            try {
                $SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject[floatObject.center_ver.ordinal()] = 6;
            } catch (NoSuchFieldError unused) {
            }
        }
    }

    private RectF getObjectsBoundingBox(ArrayList<String> arrayList) {
        float f = 2.1474836E9f;
        float f2 = -2.1474836E9f;
        float f3 = -2.1474836E9f;
        float f4 = 2.1474836E9f;
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            ShapeComponent shapeComponent = this.shapes.get(num);
            if (arrayList.contains(shapeComponent.reference)) {
                if (shapeComponent.getX() < f) {
                    f = shapeComponent.getX();
                }
                if (shapeComponent.getY() < f4) {
                    f4 = shapeComponent.getY();
                }
                if (shapeComponent.getX() + shapeComponent.width_f > f2) {
                    f2 = shapeComponent.getX() + shapeComponent.width_f;
                }
                if (shapeComponent.getY() + shapeComponent.height_f > f3) {
                    f3 = shapeComponent.getY() + shapeComponent.height_f;
                }
            }
        }
        for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
            Integer num2 = (Integer) key2.getKey();
            num2.intValue();
            TextComponent textComponent = this.texts.get(num2);
            if (arrayList.contains(textComponent.reference)) {
                if (textComponent.getX() < f) {
                    f = textComponent.getX();
                }
                if (textComponent.getY() < f4) {
                    f4 = textComponent.getY();
                }
                if (textComponent.getX() + ((float) textComponent.textWidth) > f2) {
                    f2 = textComponent.getX() + ((float) textComponent.textWidth);
                }
                if (textComponent.getY() + ((float) textComponent.textHeight) > f3) {
                    f3 = textComponent.getY() + ((float) textComponent.textHeight);
                }
            }
        }
        return new RectF(f, f4, f2, f3);
    }

    public void mergeObjects(ArrayList<String> arrayList) {
        try {
            Bitmap createBitmap = Bitmap.createBitmap((int) (((float) getWidth()) * 2.0f), (int) (((float) getHeight()) * 2.0f), Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(createBitmap);
            canvas.scale(2.0f, 2.0f);
            setVisibility(4);
            setRenderMode(true, 2.0f);
            hideAllBut(arrayList, true);
            draw(canvas);
            Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(createBitmap);
            if (autoCropBound.right == -1 || autoCropBound.left == -1 || autoCropBound.top == -1 || autoCropBound.bottom == -1) {
                throw new Exception();
            }
            Bitmap autoCropBitmap = DrawingPanelRenderer.autoCropBitmap(createBitmap, autoCropBound);
            File cacheFile = commonFuncs.getCacheFile(commonFuncs.generateName("drawingMerged"), getContext());
            commonFuncs.saveFile(autoCropBitmap, cacheFile, 1);
            removeObjectsByReferences(arrayList);
            setRenderMode(false, 1.0f);
            unHideAll();
            setVisibility(0);
            addNewShape(ShapeComponent.SHAPE_TYPE_DRAWING, new ImageSource(cacheFile.getPath()), false, ((float) autoCropBound.left) / 2.0f, ((float) autoCropBound.top) / 2.0f, ((float) autoCropBound.width()) / 2.0f, ((float) autoCropBound.height()) / 2.0f);
        } catch (Throwable unused) {
            Toast.makeText(getContext(), R.string.error_merge, 0).show();
        }
    }

    /* access modifiers changed from: package-private */
    public void unHideAll() {
        hideAllBut((ArrayList<String>) null, false);
    }

    /* access modifiers changed from: package-private */
    public void hideAllBut(ArrayList<String> arrayList, boolean z) {
        for (Map.Entry<Integer, ShapeComponent> key : this.shapes.entrySet()) {
            Integer num = (Integer) key.getKey();
            num.intValue();
            ShapeComponent shapeComponent = this.shapes.get(num);
            if (arrayList == null || !arrayList.contains(shapeComponent.reference)) {
                if (z) {
                    shapeComponent.hideTemp();
                } else {
                    shapeComponent.unhideTemp();
                }
            }
        }
        for (Map.Entry<Integer, TextComponent> key2 : this.texts.entrySet()) {
            Integer num2 = (Integer) key2.getKey();
            num2.intValue();
            TextComponent textComponent = this.texts.get(num2);
            if (arrayList == null || !arrayList.contains(textComponent.reference)) {
                if (z) {
                    textComponent.hideTemp();
                } else {
                    textComponent.unhideTemp();
                }
            }
        }
    }
}
