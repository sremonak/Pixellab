package com.imaginstudio.imagetools.pixellab.controls.filePicker;

import android.view.View;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.imaginstudio.imagetools.pixellab.R;

class ItemHolder extends RecyclerView.ViewHolder {
    private CheckBox cbItemCheck;
    /* access modifiers changed from: private */
    public OnItemClickListener itemClickListener;
    private ImageView ivItemIcon;
    private TextView tvItemName;

    interface OnItemClickListener {
        void onItemCheck(Item item);

        void onItemClick(Item item);

        void onItemUnCheck(Item item);
    }

    ItemHolder(View view, OnItemClickListener onItemClickListener) {
        super(view);
        this.itemClickListener = onItemClickListener;
        this.ivItemIcon = (ImageView) view.findViewById(R.id.item_icon_imageview);
        this.tvItemName = (TextView) view.findViewById(R.id.item_name_textview);
        this.cbItemCheck = (CheckBox) view.findViewById(R.id.item_check);
    }

    /* access modifiers changed from: package-private */
    public void bind(final Item item, boolean z) {
        this.tvItemName.setText(item.getName());
        this.ivItemIcon.setImageDrawable(item.getIcon());
        this.itemView.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                ItemHolder.this.itemClickListener.onItemClick(item);
            }
        });
        this.cbItemCheck.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    ItemHolder.this.itemClickListener.onItemCheck(item);
                } else {
                    ItemHolder.this.itemClickListener.onItemUnCheck(item);
                }
            }
        });
        if (item.isCheckable()) {
            this.cbItemCheck.setChecked(z);
            this.cbItemCheck.setVisibility(0);
            return;
        }
        this.cbItemCheck.setVisibility(8);
    }
}
