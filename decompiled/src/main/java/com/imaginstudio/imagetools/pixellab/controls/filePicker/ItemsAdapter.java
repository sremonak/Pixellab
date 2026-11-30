package com.imaginstudio.imagetools.pixellab.controls.filePicker;

import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder;
import java.util.ArrayList;
import java.util.List;

class ItemsAdapter extends RecyclerView.Adapter<ItemHolder> {
    private ItemHolder.OnItemClickListener itemClickListener;
    private List<Item> items = new ArrayList();
    private final FileChooserDialog parent;

    ItemsAdapter(ItemHolder.OnItemClickListener onItemClickListener, FileChooserDialog fileChooserDialog) {
        this.itemClickListener = onItemClickListener;
        this.parent = fileChooserDialog;
    }

    /* access modifiers changed from: package-private */
    public void setItems(List<Item> list) {
        this.items = list;
        notifyDataSetChanged();
    }

    public ItemHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ItemHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.filepicker_list_item, viewGroup, false), this.itemClickListener);
    }

    public void onBindViewHolder(ItemHolder itemHolder, int i) {
        Item item = this.items.get(i);
        itemHolder.bind(item, item.isCheckable() && this.parent.shouldCheckItem(item));
    }

    public int getItemCount() {
        return this.items.size();
    }
}
