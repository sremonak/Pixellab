package com.imaginstudio.imagetools.pixellab.TextObject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.EmbossMaskFilter;
import android.graphics.MaskFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Build;
import android.text.Layout;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.style.ForegroundColorSpan;
import android.text.style.ScaleXSpan;
import android.text.style.StyleSpan;
import android.text.style.UnderlineSpan;
import android.util.Log;
import android.util.Pair;
import android.widget.TextView;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.functions.interval;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.font.CustomTypefaceSpan;
import java.util.WeakHashMap;

public class CustomTextView extends TextView {
    public static final int FILL_TYPE_COLOR = 1;
    public static final int FILL_TYPE_GRADIENT = 2;
    int additionalHeightSpace;
    int additionalWidthSpace;
    float arcChord;
    float arcHeight;
    spansIntervals boldIds = new spansIntervals();
    private WeakHashMap<String, Pair<Canvas, Bitmap>> canvasStore;
    spansIntervals colorIds = new spansIntervals();
    PointF curveCenter;
    public int curveDegree = 0;
    TextPaint curvePaint;
    double curveRadian;
    float curveRadius;
    private CurveText curveText = new CurveText();
    int defaultColor = ViewCompat.MEASURED_STATE_MASK;
    public onFinishDraw drawMaskListener = null;
    EmbossMaskFilter embossFilter = null;
    spansIntervals fontsIds = new spansIntervals();
    private boolean frozen = false;
    Rect gradient_bounds = null;
    int inPaddingLeft = 0;
    int inPaddingRight = 0;
    private boolean includeEmbossInStroke = false;
    public int inner_color = ViewCompat.MEASURED_STATE_MASK;
    public float inner_dx = 0.0f;
    public float inner_dy = 0.0f;
    boolean inner_enabled;
    public float inner_r = 3.0f;
    public boolean isCurved = false;
    spansIntervals italicIds = new spansIntervals();
    private boolean justifyAlign = false;
    private int letterSpacing = 0;
    private int maxDim = 100;
    int offsetY;
    private String originalText = "";
    Path path;
    Path.Direction pathDirection;
    public int spacing = 0;
    public int strokeColor = ViewCompat.MEASURED_STATE_MASK;
    public int strokeFillType = 1;
    public GradientMaker.GradientFill strokeGradient = new GradientMaker.GradientFill();
    public float strokeWidth = 4.0f;
    public boolean stroke_enabled;
    private Bitmap tempBitmap;
    private Canvas tempCanvas;
    float textWidthLength;
    private BitmapShader textureShader = null;
    int tmpBottom = 0;
    int tmpLeft = 0;
    int tmpRight = 0;
    int tmpTop = 0;
    public boolean tmp_drawing3DDepth = false;
    String unCurvedText;
    spansIntervals underIds = new spansIntervals();
    public double userMaxWidth = -1.0d;
    public float userTextSize = 20.0f;
    /* access modifiers changed from: private */
    public boolean wordSpacing = false;

    public interface onFinishDraw {
        void done(Canvas canvas);
    }

    public static boolean useNewLetterSpacing() {
        return true;
    }

    public void setMaskFilter(EmbossMaskFilter embossMaskFilter) {
        if (Build.VERSION.SDK_INT >= 26) {
            this.embossFilter = embossMaskFilter;
        } else {
            getPaint().setMaskFilter(embossMaskFilter);
        }
    }

    static int maxList(float... fArr) {
        float f = fArr[0];
        for (int i = 1; i < fArr.length; i++) {
            float f2 = fArr[i];
            if (f2 > f) {
                f = f2;
            }
        }
        return (int) f;
    }

    public void updatePaddings() {
        int paddingLeft = (getPaddingLeft() - this.tmpLeft) + maxList(this.stroke_enabled ? this.strokeWidth * 0.5f : 0.0f, 5.0f) + this.inPaddingLeft;
        int paddingRight = (getPaddingRight() - this.tmpRight) + maxList(this.stroke_enabled ? this.strokeWidth * 0.5f : 0.0f, 5.0f) + this.inPaddingRight;
        int paddingTop = (getPaddingTop() - this.tmpTop) + maxList(this.stroke_enabled ? this.strokeWidth * 0.5f : 0.0f);
        int paddingBottom = (getPaddingBottom() - this.tmpBottom) + maxList(this.stroke_enabled ? this.strokeWidth * 0.5f : 0.0f, negativePart((float) this.spacing));
        this.tmpLeft = paddingLeft;
        this.tmpTop = paddingTop;
        this.tmpRight = paddingRight;
        this.tmpBottom = paddingBottom;
        setShadowLayer(this.inPaddingLeft > 0 ? 1.0f : 0.0f, (float) (-paddingLeft), 0.0f, Color.argb(0, 0, 0, 0));
        setPadding(paddingLeft, paddingTop, paddingRight, paddingBottom);
        textUpdated();
    }

    public CustomTextView(Context context, int i) {
        super(context);
        this.maxDim = i;
        if (this.canvasStore == null) {
            this.canvasStore = new WeakHashMap<>();
        }
        setMinWidth(1);
        updateTextSize(context.getResources().getDisplayMetrics().scaledDensity * this.userTextSize);
        updateText(getContext().getString(R.string.new_text));
        setLayerType(1, (Paint) null);
        setIncludeFontPadding(true);
    }

    /* access modifiers changed from: package-private */
    public float negativePart(float f) {
        if (f >= 0.0f) {
            return 0.0f;
        }
        return Math.abs(f);
    }

    public void setLineSpacing(float f, float f2) {
        super.setLineSpacing(f, f2);
        updatePaddings();
    }

    public int getLetterSpace() {
        return this.letterSpacing;
    }

    public boolean isWordSpacing() {
        return this.wordSpacing;
    }

    public void setWordSpacing(boolean z) {
        this.wordSpacing = z;
        updateText(this.originalText);
    }

    public void setLetterSpace(int i) {
        if (i != 0) {
            this.justifyAlign = false;
        }
        int i2 = this.letterSpacing;
        if ((i2 == 0 || i == 0) && i2 != i) {
            this.letterSpacing = i;
            updateText(this.originalText);
            return;
        }
        this.letterSpacing = i;
        applySpacing();
    }

    public void applySpacing() {
        applySpacing((SpannableString) getText());
    }

    public void applySpacing(SpannableString spannableString) {
        int i;
        for (ScaleXSpan removeSpan : (ScaleXSpan[]) spannableString.getSpans(0, getText().length(), ScaleXSpan.class)) {
            spannableString.removeSpan(removeSpan);
        }
        int i2 = 1;
        if (getText().length() > 1 && (i = this.letterSpacing) != 0) {
            if (this.wordSpacing) {
                float f = (((float) i) / 10.0f) + 1.0f;
                while (i2 < getText().length()) {
                    char charAt = getText().charAt(i2);
                    if (Character.isSpaceChar(charAt) || Character.isWhitespace(charAt)) {
                        spannableString.setSpan(new ScaleXSpan(f), i2, i2 + 1, 33);
                    }
                    i2++;
                }
            } else if (useNewLetterSpacing()) {
                setLetterSpacing(((float) this.letterSpacing) / 100.0f);
            } else {
                float f2 = ((float) this.letterSpacing) / 10.0f;
                while (i2 < getText().length()) {
                    spannableString.setSpan(new ScaleXSpan(f2), i2, i2 + 1, 33);
                    i2 += 2;
                }
            }
        }
        textUpdated();
    }

    /* access modifiers changed from: package-private */
    public void applyJustifyAlign() {
        applyJustifyAlign((SpannableString) getText());
    }

    /* access modifiers changed from: package-private */
    public void applyJustifyAlign(SpannableString spannableString) {
        int i;
        for (ScaleXSpan removeSpan : (ScaleXSpan[]) spannableString.getSpans(0, getText().length(), ScaleXSpan.class)) {
            spannableString.removeSpan(removeSpan);
        }
        if (this.justifyAlign) {
            try {
                Layout layout = getLayout();
                int i2 = 0;
                int i3 = 0;
                while (i2 < getLineCount() - 1) {
                    int lineEnd = layout.getLineEnd(i2);
                    int i4 = i3 + 1;
                    int i5 = 0;
                    int i6 = i4;
                    while (true) {
                        i = lineEnd - 1;
                        if (i6 >= i) {
                            break;
                        }
                        if (getText().charAt(i6) == ' ') {
                            i5++;
                        }
                        i6++;
                    }
                    float measuredWidth = ((((float) ((getMeasuredWidth() - getCompoundPaddingLeft()) - getCompoundPaddingRight())) - Layout.getDesiredWidth(getText(), i3, lineEnd, getLayout().getPaint())) / (((float) i5) * getPaint().measureText(" "))) + 1.0f;
                    if (measuredWidth > 1.0f) {
                        while (i4 < i) {
                            if (getText().charAt(i4) == ' ') {
                                spannableString.setSpan(new ScaleXSpan(measuredWidth), i4, i4 + 1, 33);
                            }
                            i4++;
                        }
                    }
                    i2++;
                    i3 = lineEnd;
                }
            } catch (Exception e) {
                for (ScaleXSpan removeSpan2 : (ScaleXSpan[]) spannableString.getSpans(0, getText().length(), ScaleXSpan.class)) {
                    spannableString.removeSpan(removeSpan2);
                }
                e.printStackTrace();
            }
        }
        invalidate();
    }

    public void updateText(String str, int i) {
        if (i == -1) {
            i = this.originalText.length();
        }
        updateEnds(i, str.length());
        this.originalText = str;
        if (this.letterSpacing == 0 || this.wordSpacing) {
            if (useNewLetterSpacing()) {
                setLetterSpacing(0.0f);
            }
            setText(str, TextView.BufferType.SPANNABLE);
        } else if (!useNewLetterSpacing()) {
            setText(this.originalText.replaceAll(".(?=.)", "$0 "), TextView.BufferType.SPANNABLE);
        } else if (useNewLetterSpacing()) {
            setText(str, TextView.BufferType.SPANNABLE);
        }
        applySpans();
        textUpdated();
    }

    public void updateText(String str) {
        updateText(str, this.originalText.length());
    }

    /* access modifiers changed from: package-private */
    public void updateEnds(int i, int i2) {
        this.fontsIds.updateEnds(i, i2);
        this.colorIds.updateEnds(i, i2);
        this.boldIds.updateEnds(i, i2);
        this.italicIds.updateEnds(i, i2);
        this.underIds.updateEnds(i, i2);
    }

    /* access modifiers changed from: package-private */
    public void printRect(Rect rect, int i) {
        Log.d("justify", "line : " + i + " : Left : " + rect.left + ", top : " + rect.top + ", right : " + rect.right + ", bottom : " + rect.bottom);
    }

    public void applySpans() {
        SpannableString spannableString = (SpannableString) getText();
        applySpacing(spannableString);
        removeSpans(spannableString);
        for (interval next : this.fontsIds.getIntervals()) {
            int max = Math.max(0, offsetStart(next.getStart()));
            int min = Math.min(offsetEnd(next.getStart(), next.getEnd(), max), getText().length());
            if (max < getText().length() && min >= max) {
                spannableString.setSpan(new CustomTypefaceSpan(next.getFont().getTypeface()), max, min, 34);
            }
        }
        for (interval next2 : this.colorIds.getIntervals()) {
            int max2 = Math.max(0, offsetStart(next2.getStart()));
            int min2 = Math.min(offsetEnd(next2.getStart(), next2.getEnd(), max2), getText().length());
            if (max2 < getText().length() && min2 >= max2) {
                spannableString.setSpan(new ForegroundColorSpan(next2.getColor()), max2, min2, 33);
            }
        }
        for (interval next3 : this.boldIds.getIntervals()) {
            int max3 = Math.max(0, offsetStart(next3.getStart()));
            int min3 = Math.min(offsetEnd(next3.getStart(), next3.getEnd(), max3), getText().length());
            if (max3 < getText().length() && min3 >= max3) {
                spannableString.setSpan(new StyleSpan(1), max3, min3, 33);
            }
        }
        for (interval next4 : this.italicIds.getIntervals()) {
            int max4 = Math.max(0, offsetStart(next4.getStart()));
            int min4 = Math.min(offsetEnd(next4.getStart(), next4.getEnd(), max4), getText().length());
            if (max4 < getText().length() && min4 >= max4) {
                spannableString.setSpan(new StyleSpan(2), max4, min4, 33);
            }
        }
        for (interval next5 : this.underIds.getIntervals()) {
            int max5 = Math.max(0, offsetStart(next5.getStart()));
            int min5 = Math.min(offsetEnd(next5.getStart(), next5.getEnd(), max5), getText().length());
            if (max5 < getText().length() && min5 >= max5) {
                spannableString.setSpan(new UnderlineSpan(), max5, min5, 33);
            }
        }
    }

    public int offsetStart(int i) {
        return (this.letterSpacing == 0 || this.wordSpacing || useNewLetterSpacing()) ? i : (i * 2) - 1;
    }

    public int offsetEnd(int i, int i2, int i3) {
        return (this.letterSpacing == 0 || this.wordSpacing || useNewLetterSpacing()) ? i2 : i3 + ((i2 - i) * 2);
    }

    private void removeSpans(SpannableString spannableString) {
        for (CustomTypefaceSpan removeSpan : (CustomTypefaceSpan[]) spannableString.getSpans(0, getText().length(), CustomTypefaceSpan.class)) {
            spannableString.removeSpan(removeSpan);
        }
        for (ForegroundColorSpan removeSpan2 : (ForegroundColorSpan[]) spannableString.getSpans(0, getText().length(), ForegroundColorSpan.class)) {
            spannableString.removeSpan(removeSpan2);
        }
        for (StyleSpan removeSpan3 : (StyleSpan[]) spannableString.getSpans(0, getText().length(), StyleSpan.class)) {
            spannableString.removeSpan(removeSpan3);
        }
        for (UnderlineSpan removeSpan4 : (UnderlineSpan[]) spannableString.getSpans(0, getText().length(), UnderlineSpan.class)) {
            spannableString.removeSpan(removeSpan4);
        }
    }

    public void removeColorSpans() {
        SpannableString spannableString = (SpannableString) getText();
        for (ForegroundColorSpan removeSpan : (ForegroundColorSpan[]) spannableString.getSpans(0, getText().length(), ForegroundColorSpan.class)) {
            spannableString.removeSpan(removeSpan);
        }
    }

    public void restoreColorSpans() {
        SpannableString spannableString = (SpannableString) getText();
        for (interval next : this.colorIds.getIntervals()) {
            int max = Math.max(0, offsetStart(next.getStart()));
            int min = Math.min(offsetEnd(next.getStart(), next.getEnd(), max), getText().length());
            if (max < getText().length()) {
                spannableString.setSpan(new ForegroundColorSpan(next.getColor()), max, min, 33);
            }
        }
    }

    public void textUpdated() {
        if (this.isCurved) {
            setCurve(this.curveDegree);
        }
        requestLayout();
        postInvalidate();
    }

    public String returnActualText() {
        return this.originalText;
    }

    public int getTextLength() {
        String str = this.originalText;
        if (str != null) {
            return str.length();
        }
        return 0;
    }

    public void updateTextSize(float f) {
        double d = (double) this.userTextSize;
        setTextSize(0, f);
        this.userTextSize = f;
        double d2 = this.userMaxWidth;
        if (d2 != -1.0d) {
            double d3 = d2 * (((double) f) / d);
            this.userMaxWidth = d3;
            setMaxWidth((int) d3);
        }
        textUpdated();
    }

    public void clearStroke() {
        this.stroke_enabled = false;
        textUpdated();
    }

    public void setStrokeFill(boolean z, float f, int i, int i2, GradientMaker.GradientFill gradientFill) {
        this.stroke_enabled = z;
        if (z) {
            if (f == 0.0f) {
                f = 0.1f;
            }
            this.strokeWidth = f;
            this.strokeColor = i2;
            this.strokeFillType = i;
            this.strokeGradient = gradientFill;
        }
        updatePaddings();
    }

    public void setInnerShadow(boolean z, float f, float f2, float f3, int i) {
        this.inner_enabled = z;
        if (z) {
            this.inner_r = Math.max(f, 0.1f);
            this.inner_dx = f2;
            this.inner_dy = f3;
            this.inner_color = i;
        }
        invalidate();
    }

    /* access modifiers changed from: protected */
    public void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
    }

    public void onDraw(Canvas canvas) {
        Canvas canvas2 = canvas;
        if (this.letterSpacing == 0) {
            applyJustifyAlign();
        }
        float[] fArr = new float[9];
        canvas2.getMatrix().getValues(fArr);
        float max = Math.max(1.0f, fArr[0]);
        float max2 = Math.max(1.0f, fArr[4]);
        getPaint().setAntiAlias(true);
        getPaint().setDither(true);
        if (this.stroke_enabled) {
            MaskFilter maskFilter = getPaint().getMaskFilter();
            if (!this.includeEmbossInStroke) {
                getPaint().setMaskFilter((MaskFilter) null);
            }
            freeze();
            removeColorSpans();
            int currentTextColor = getCurrentTextColor();
            TextPaint textPaint = new TextPaint();
            textPaint.setAntiAlias(true);
            textPaint.setDither(true);
            textPaint.setFilterBitmap(true);
            TextPaint textPaint2 = new TextPaint();
            textPaint2.set(getPaint());
            textPaint.set(getPaint());
            textPaint.setStyle(Paint.Style.STROKE);
            textPaint.setStrokeJoin(Paint.Join.ROUND);
            textPaint.setStrokeCap(Paint.Cap.ROUND);
            int i = (this.strokeFillType != 2 || this.gradient_bounds == null) ? this.strokeColor : -16777216;
            setTextColor(i);
            textPaint.setStrokeWidth(this.strokeWidth);
            textPaint.setColor(i);
            superCanvas supercanvas = new superCanvas();
            Bitmap createBitmap = Bitmap.createBitmap((int) (((float) getMeasuredWidth()) * max), (int) (((float) getMeasuredHeight()) * max2), Bitmap.Config.ARGB_8888);
            supercanvas.setBitmap(createBitmap);
            supercanvas.scale(max, max2);
            textPaint.setShader((Shader) null);
            if (this.strokeFillType == 2 && this.gradient_bounds != null) {
                textPaint.setAlpha(255);
                textPaint.setShader(this.strokeGradient.getShader(this.gradient_bounds));
            }
            getPaint().set(textPaint);
            if (this.isCurved) {
                this.curvePaint = new TextPaint(getPaint());
                applyFontToCurve();
            }
            drawStuff(supercanvas);
            Paint paint = new Paint();
            paint.setAntiAlias(true);
            paint.setDither(true);
            paint.setFilterBitmap(true);
            canvas2.drawBitmap(createBitmap, (Rect) null, new RectF(0.0f, 0.0f, (float) getMeasuredWidth(), (float) getMeasuredHeight()), paint);
            createBitmap.recycle();
            getPaint().set(textPaint2);
            setTextColor(currentTextColor);
            restoreColorSpans();
            if (!this.includeEmbossInStroke) {
                getPaint().setMaskFilter(maskFilter);
            }
            unfreeze();
            super.invalidate();
            super.requestLayout();
        }
        if (this.isCurved) {
            this.curvePaint = new TextPaint(getPaint());
            applyFontToCurve();
            applyColorToCurve();
        }
        TextPaint textPaint3 = new TextPaint();
        if (this.textureShader != null) {
            textPaint3.set(getPaint());
            getPaint().setShader(this.textureShader);
        }
        drawStuff(canvas);
        if (this.textureShader != null) {
            getPaint().set(textPaint3);
        }
        if (this.inner_enabled) {
            freeze();
            removeColorSpans();
            int currentTextColor2 = getCurrentTextColor();
            TextPaint textPaint4 = new TextPaint();
            textPaint4.setAntiAlias(true);
            textPaint4.setDither(true);
            textPaint4.setFilterBitmap(true);
            TextPaint textPaint5 = new TextPaint();
            textPaint5.set(getPaint());
            textPaint4.set(getPaint());
            textPaint4.setShader((Shader) null);
            generateTempCanvas(max, max2);
            setTextColor(this.inner_color);
            textPaint4.setColor(this.inner_color);
            textPaint4.setShader((Shader) null);
            getPaint().set(textPaint4);
            if (this.isCurved) {
                this.curvePaint = new TextPaint(getPaint());
                applyFontToCurve();
            }
            drawStuff(this.tempCanvas);
            setTextColor(ViewCompat.MEASURED_STATE_MASK);
            textPaint4.setColor(ViewCompat.MEASURED_STATE_MASK);
            textPaint4.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
            textPaint4.setMaskFilter(new BlurMaskFilter(this.inner_r, BlurMaskFilter.Blur.NORMAL));
            this.tempCanvas.save();
            this.tempCanvas.translate(this.inner_dx, this.inner_dy);
            getPaint().set(textPaint4);
            if (this.isCurved) {
                this.curvePaint = new TextPaint(getPaint());
                applyFontToCurve();
            }
            drawStuff(this.tempCanvas);
            try {
                this.tempCanvas.restore();
            } catch (IllegalStateException unused) {
            }
            Paint paint2 = new Paint();
            paint2.setFilterBitmap(true);
            paint2.setDither(true);
            paint2.setAntiAlias(true);
            canvas2.drawBitmap(this.tempBitmap, (Rect) null, new Rect(0, 0, getWidth(), getHeight()), paint2);
            this.tempCanvas.drawColor(0, PorterDuff.Mode.CLEAR);
            getPaint().set(textPaint5);
            setTextColor(currentTextColor2);
            restoreColorSpans();
            unfreeze();
            invalidate();
        }
    }

    /* access modifiers changed from: protected */
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
    }

    public void draw(Canvas canvas) {
        if (this.embossFilter != null) {
            float[] fArr = new float[9];
            canvas.getMatrix().getValues(fArr);
            Bitmap createBitmap = Bitmap.createBitmap((int) (Math.max(1.0f, fArr[0]) * ((float) getWidth())), (int) (Math.max(1.0f, fArr[4]) * ((float) getHeight())), Bitmap.Config.ARGB_8888);
            super.draw(new Canvas(createBitmap));
            Bitmap extractAlpha = createBitmap.extractAlpha();
            Paint paint = new Paint();
            paint.setMaskFilter(this.embossFilter);
            paint.setDither(true);
            paint.setAntiAlias(true);
            paint.setFilterBitmap(true);
            paint.setShader(new BitmapShader(createBitmap, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT));
            canvas.drawBitmap(extractAlpha, 0.0f, 0.0f, paint);
        } else {
            super.draw(canvas);
        }
        onFinishDraw onfinishdraw = this.drawMaskListener;
        if (onfinishdraw != null) {
            onfinishdraw.done(canvas);
        }
    }

    private void drawStuff(Canvas canvas) {
        getPaint().clearShadowLayer();
        if (this.isCurved) {
            drawCurvedText(canvas);
        } else {
            super.onDraw(canvas);
        }
    }

    public void setIncludeEmbossInStroke(boolean z) {
        this.includeEmbossInStroke = z;
    }

    private void drawCurvedText(Canvas canvas) {
        this.curvePaint.setTextAlign(Paint.Align.CENTER);
        this.curvePaint.setShader(getPaint().getShader());
        canvas.drawTextOnPath(this.curveText.getSpacedText(), this.path, 0.0f, this.curveDegree < 0 ? (float) Math.abs(this.curvePaint.getFontMetricsInt().top) : 0.0f, this.curvePaint);
    }

    private void applyFontToCurve() {
        boolean isCoverAll = this.boldIds.isCoverAll(getTextLength());
        boolean isCoverAll2 = this.italicIds.isCoverAll(getTextLength());
        this.curvePaint.setFakeBoldText(isCoverAll);
        this.curvePaint.setTextSkewX(isCoverAll2 ? -0.25f : 0.0f);
        interval lastAttr = this.fontsIds.getLastAttr();
        if (lastAttr != null) {
            this.curvePaint.setTypeface(lastAttr.getFont().getTypeface());
        }
    }

    private void applyColorToCurve() {
        if (!this.tmp_drawing3DDepth) {
            interval lastAttr = this.colorIds.getLastAttr();
            if (lastAttr != null) {
                this.curvePaint.setColor(lastAttr.getColor());
                return;
            }
            return;
        }
        this.curvePaint.setColor(getTextColors().getDefaultColor());
    }

    public void setBlack() {
        ((SpannableString) getText()).setSpan(new ForegroundColorSpan(ViewCompat.MEASURED_STATE_MASK), 0, getTextLength(), 33);
    }

    public void setColorToSelection(int i, int i2, int i3) {
        this.colorIds.addInterval(new interval(i2, i3, i));
        applySpans();
    }

    public void setBoldToSelection(int i, int i2) {
        this.boldIds.addInterval(new interval(i, i2));
        applySpans();
    }

    public void setItalicToSelection(int i, int i2) {
        this.italicIds.addInterval(new interval(i, i2));
        applySpans();
    }

    public void setUnderToSelection(int i, int i2) {
        this.underIds.addInterval(new interval(i, i2));
        applySpans();
    }

    public void setFonts(spansIntervals spansintervals) {
        this.fontsIds = spansintervals;
        applySpans();
    }

    public void clearStyles(int i, int i2) {
        this.boldIds.removeInterval(i, i2);
        this.italicIds.removeInterval(i, i2);
        this.underIds.removeInterval(i, i2);
        applySpans();
    }

    public void setTextureShader(BitmapShader bitmapShader) {
        this.textureShader = bitmapShader;
    }

    public boolean isJustifyAlign() {
        return this.justifyAlign;
    }

    public void setJustifyAlign(boolean z) {
        this.justifyAlign = z;
        if (z) {
            setLetterSpace(0);
        }
    }

    class CurveText {
        int curveSpacing;
        String spacedText;
        String unspacedText;

        private CurveText() {
        }

        /* access modifiers changed from: package-private */
        public void setText(String str, int i) {
            if (!str.equals(this.unspacedText) || this.curveSpacing != i) {
                this.unspacedText = str;
                this.curveSpacing = i;
                applySpacing();
            }
        }

        /* access modifiers changed from: package-private */
        public String getSpacedText() {
            return this.spacedText;
        }

        /* access modifiers changed from: package-private */
        public void applySpacing() {
            int i = this.curveSpacing;
            if (i > 0) {
                StringBuilder sb = new StringBuilder("$0");
                for (int i2 = 0; i2 < this.curveSpacing / 10; i2++) {
                    sb.append(" ");
                }
                this.spacedText = this.unspacedText.replaceAll(CustomTextView.this.wordSpacing ? ".(?=\\s)" : ".(?=.)", sb.toString());
            } else if (i == 0) {
                this.spacedText = this.unspacedText;
            } else {
                this.spacedText = this.unspacedText.replaceAll("\\s", "");
            }
        }
    }

    /* JADX WARNING: Code restructure failed: missing block: B:7:?, code lost:
        return android.graphics.Typeface.createFromFile(r3);
     */
    /* JADX WARNING: Code restructure failed: missing block: B:8:?, code lost:
        return android.graphics.Typeface.DEFAULT;
     */
    /* JADX WARNING: Failed to process nested try/catch */
    /* JADX WARNING: Missing exception handler attribute for start block: B:4:0x000f */
    public Typeface createFontFromPath(String str) {
        return Typeface.createFromAsset(getContext().getAssets(), str);
    }

    public void setCurve(int i) {
        int i2;
        this.isCurved = i != 0;
        float f = 0.0f;
        if (useNewLetterSpacing() && !this.wordSpacing) {
            if (!this.isCurved) {
                setLetterSpacing(((float) this.letterSpacing) / 100.0f);
            } else {
                setLetterSpacing(0.0f);
            }
        }
        this.curveDegree = i;
        if (i != 0) {
            this.userMaxWidth = -1.0d;
            setMaxWidth(Integer.MAX_VALUE);
        }
        if (this.isCurved) {
            this.curvePaint = new TextPaint(getPaint());
            applyFontToCurve();
            this.curveText.setText(this.originalText, this.letterSpacing);
            this.unCurvedText = this.curveText.getSpacedText();
            Paint.FontMetricsInt fontMetricsInt = new Paint.FontMetricsInt();
            this.curvePaint.getFontMetricsInt(fontMetricsInt);
            this.path = new Path();
            this.pathDirection = Path.Direction.CW;
            this.textWidthLength = this.curvePaint.measureText(this.unCurvedText);
            double radians = Math.toRadians((double) Math.abs(this.curveDegree));
            this.curveRadian = radians;
            float f2 = (float) (((double) this.textWidthLength) / radians);
            this.curveRadius = f2;
            this.arcChord = f2 * 2.0f * ((float) Math.sin(radians / 2.0d));
            this.arcHeight = (this.curveRadius + 0.0f) * (1.0f - ((float) Math.cos(this.curveRadian / 2.0d)));
            int i3 = this.curveDegree > 0 ? -(this.curvePaint.getFontMetricsInt().top * 2) : ((-this.curvePaint.getFontMetricsInt().top) + this.curvePaint.getFontMetricsInt().bottom) * 2;
            this.additionalWidthSpace = i3;
            this.additionalWidthSpace = (int) (((float) i3) * ((float) Math.sin(this.curveRadian / 2.0d)));
            float f3 = (float) (this.curvePaint.getFontMetricsInt().bottom - this.curvePaint.getFontMetricsInt().top);
            if (this.curveDegree < 0) {
                f = ((float) this.curvePaint.getFontMetricsInt().bottom) * (1.0f - ((float) Math.cos(this.curveRadian / 2.0d)));
            }
            this.additionalHeightSpace = (int) (f3 + f);
            this.offsetY = ((int) (this.curveRadius - ((float) fontMetricsInt.top))) + getPaddingTop();
            if (this.curveDegree < 0) {
                this.pathDirection = Path.Direction.CCW;
                int i4 = (int) (-this.curveRadius);
                this.offsetY = i4;
                this.offsetY = (int) (((float) i4) + ((float) (((int) this.arcHeight) + getPaddingTop())) + (((float) this.curvePaint.getFontMetricsInt().bottom) * (1.0f - ((float) Math.cos(this.curveRadian / 2.0d)))));
                i2 = -90;
            } else {
                i2 = 90;
            }
            float paddingRight = this.arcChord + ((float) getPaddingRight()) + ((float) getPaddingLeft()) + ((float) this.additionalWidthSpace);
            int i5 = this.inPaddingLeft;
            PointF pointF = new PointF((((paddingRight - ((float) i5)) - ((float) this.inPaddingRight)) * 0.5f) + ((float) i5), (float) this.offsetY);
            this.curveCenter = pointF;
            this.path.addCircle(pointF.x, this.curveCenter.y, this.curveRadius, this.pathDirection);
            Matrix matrix = new Matrix();
            matrix.setRotate((float) i2, this.curveCenter.x, this.curveCenter.y);
            this.path.transform(matrix);
        }
        requestLayout();
        postInvalidate();
    }

    /* access modifiers changed from: protected */
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (this.isCurved) {
            setMeasuredDimension(((int) this.arcChord) + getPaddingLeft() + getPaddingRight() + this.additionalWidthSpace, ((int) this.arcHeight) + this.additionalHeightSpace + getPaddingTop() + getPaddingBottom());
        } else {
            setMeasuredDimension(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    private void generateTempCanvas(float f, float f2) {
        String format = String.format("%dx%d", new Object[]{Integer.valueOf(getWidth()), Integer.valueOf(getHeight())});
        Pair pair = this.canvasStore.get(format);
        if (pair != null) {
            this.tempCanvas = (Canvas) pair.first;
            this.tempBitmap = (Bitmap) pair.second;
            return;
        }
        this.tempCanvas = new Canvas();
        Bitmap createBitmap = Bitmap.createBitmap((int) (((float) getWidth()) * f), (int) (((float) getHeight()) * f2), Bitmap.Config.ARGB_8888);
        this.tempBitmap = createBitmap;
        this.tempCanvas.setBitmap(createBitmap);
        this.tempCanvas.scale(f, f2);
        this.canvasStore.put(format, new Pair(this.tempCanvas, this.tempBitmap));
    }

    public void freeze() {
        this.frozen = true;
    }

    public void unfreeze() {
        this.frozen = false;
    }

    public void requestLayout() {
        if (!this.frozen) {
            super.requestLayout();
        }
    }

    public void postInvalidate() {
        if (!this.frozen) {
            super.postInvalidate();
        }
    }

    public void postInvalidate(int i, int i2, int i3, int i4) {
        if (!this.frozen) {
            super.postInvalidate(i, i2, i3, i4);
        }
    }

    public void invalidate() {
        if (!this.frozen) {
            super.invalidate();
        }
    }

    public void invalidate(Rect rect) {
        if (!this.frozen) {
            super.invalidate(rect);
        }
    }

    public void invalidate(int i, int i2, int i3, int i4) {
        if (!this.frozen) {
            super.invalidate(i, i2, i3, i4);
        }
    }
}
