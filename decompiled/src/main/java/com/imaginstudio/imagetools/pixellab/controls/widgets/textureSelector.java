package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;
import com.imaginstudio.imagetools.pixellab.controls.functions.uniformScale;

public class textureSelector extends LinearLayout {
    LinearLayout addHere;
    textureSelectorInterface selectorInterface = null;
    ImageButton textureDelete;
    TextView textureName;
    ImageButton textureSelect;

    public interface textureSelectorInterface {
        void maintainChanged(boolean z);

        void scaleChanged(int i);
    }

    /* JADX INFO: super call moved to the top of the method (can break code semantics) */
    public textureSelector(Context context, boolean z, ImageSource imageSource, boolean z2, int i, textureSelectorInterface textureselectorinterface) {
        super(context);
        final boolean z3 = z;
        final textureSelectorInterface textureselectorinterface2 = textureselectorinterface;
        inflate(getContext(), R.layout.texture_selector, this);
        int i2 = i * 10;
        int textureSizeShapeInverse = z3 ? uniformScale.textureSizeShapeInverse(i2) : uniformScale.textureSizeInverse(i2);
        LinearLayout linearLayout = new LinearLayout(getContext());
        this.addHere = linearLayout;
        linearLayout.setOrientation(1);
        this.textureName = (TextView) findViewById(R.id.textureName);
        this.textureSelect = (ImageButton) findViewById(R.id.textureSelect);
        this.textureDelete = (ImageButton) findViewById(R.id.textureDelete);
        this.selectorInterface = textureselectorinterface2;
        this.textureName.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                textureSelector.this.textureSelect.performClick();
            }
        });
        setImagePath(imageSource);
        section_title section_title = new section_title(getContext(), getContext().getString(R.string.option_title_appearance));
        option_label option_label = new option_label(getContext(), getContext().getString(R.string.option_label_maintain_ratio), false, 0, 3);
        option_toggle option_toggle = new option_toggle(getContext(), z2, new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                textureSelectorInterface textureselectorinterface = textureselectorinterface2;
                if (textureselectorinterface != null) {
                    textureselectorinterface.maintainChanged(z);
                }
            }
        });
        final option_label option_label2 = new option_label(getContext(), getContext().getString(R.string.action_resize), true, i * 10, 2);
        slider_ui slider_ui = new slider_ui(getContext(), 1, 17, textureSizeShapeInverse);
        slider_ui.toggleBubble(false);
        this.addHere.addView(section_title);
        this.addHere.addView(option_label);
        this.addHere.addView(option_toggle);
        this.addHere.addView(option_label2);
        this.addHere.addView(slider_ui);
        ((LinearLayout) findViewById(R.id.contentGoesHere)).addView(this.addHere);
        slider_ui.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() {
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                int textureSizeShape = z3 ? uniformScale.textureSizeShape(i) : uniformScale.textureSize(i);
                option_label2.setValue(textureSizeShape);
                textureselectorinterface2.scaleChanged(textureSizeShape / 10);
            }
        });
    }

    public void setNewTextureOnClick(View.OnClickListener onClickListener) {
        this.textureSelect.setOnClickListener(onClickListener);
    }

    public void setDeleteTextureOnClick(View.OnClickListener onClickListener) {
        this.textureDelete.setOnClickListener(onClickListener);
    }

    public void toggleDeleteButton(boolean z) {
        int i = 0;
        findViewById(R.id.textureDeleteSeparator).setVisibility(z ? 0 : 8);
        this.textureDelete.setVisibility(z ? 0 : 8);
        LinearLayout linearLayout = this.addHere;
        if (!z) {
            i = 8;
        }
        linearLayout.setVisibility(i);
    }

    public void setImagePath(ImageSource imageSource) {
        if (imageSource.checkValid()) {
            this.textureName.setText(getContext().getString(R.string.texture_selected));
        } else {
            this.textureName.setText(getContext().getString(R.string.texture_no_texture));
        }
        toggleDeleteButton(imageSource.checkValid());
    }
}
