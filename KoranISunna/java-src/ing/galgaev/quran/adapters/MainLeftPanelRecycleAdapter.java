package ing.galgaev.quran.adapters;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.First_Main_Activity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.ThemeFontsConfig;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class MainLeftPanelRecycleAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    public static final int CHILD = 1;
    public static final int HEADER = 0;
    private Context ctx;
    private List<Item> data;
    ThemeFontsConfig fonts_thems;
    private final SharedPreferences sPref;

    public MainLeftPanelRecycleAdapter(Context context, List<Item> list) {
        this.ctx = context;
        this.data = list;
        this.sPref = context.getSharedPreferences("pref_Quran_Zubri", 0);
        this.fonts_thems = new ThemeFontsConfig(context, "pref_Quran_Zubri");
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        viewGroup.getContext();
        if (i == 0) {
            return new ListGroupViewHolder(((LayoutInflater) viewGroup.getContext().getSystemService("layout_inflater")).inflate(R.layout.main_leftpanel_group, viewGroup, false));
        }
        if (i != 1) {
            return null;
        }
        return new ListChildViewHolder(((LayoutInflater) viewGroup.getContext().getSystemService("layout_inflater")).inflate(R.layout.main_leftpanel_child, viewGroup, false));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder viewHolder, final int i) {
        final Item item = this.data.get(i);
        int i2 = item.type;
        if (i2 != 0) {
            if (i2 != 1) {
                return;
            }
            final ListChildViewHolder listChildViewHolder = (ListChildViewHolder) viewHolder;
            listChildViewHolder.child_title.setText(this.data.get(i).text);
            listChildViewHolder.child_title.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.MainLeftPanelRecycleAdapter.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    Log.d(DB_GBookmarks.LOG_TAG, "recycleRightPanel " + i);
                    new Intent();
                    ((First_Main_Activity) MainLeftPanelRecycleAdapter.this.ctx).leftPanelSelected(listChildViewHolder.child_title.getText().toString());
                }
            });
            return;
        }
        final ListGroupViewHolder listGroupViewHolder = (ListGroupViewHolder) viewHolder;
        listGroupViewHolder.refferalItem = item;
        listGroupViewHolder.header_title.setText(item.text);
        View.OnClickListener onClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.MainLeftPanelRecycleAdapter.1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int i3;
                if (item.invisibleChildren != null) {
                    int indexOf = MainLeftPanelRecycleAdapter.this.data.indexOf(listGroupViewHolder.refferalItem);
                    int i4 = indexOf + 1;
                    Iterator<Item> it = item.invisibleChildren.iterator();
                    int i5 = i4;
                    while (it.hasNext()) {
                        MainLeftPanelRecycleAdapter.this.data.add(i5, it.next());
                        i5++;
                    }
                    MainLeftPanelRecycleAdapter.this.notifyItemRangeInserted(i4, (i5 - indexOf) - 1);
                    listGroupViewHolder.btn_expand_toggle.setImageResource(R.drawable.ic_menu_group_opened_white_24dp);
                    item.invisibleChildren = null;
                    return;
                }
                item.invisibleChildren = new ArrayList();
                int i6 = 0;
                int indexOf2 = MainLeftPanelRecycleAdapter.this.data.indexOf(listGroupViewHolder.refferalItem);
                while (true) {
                    i3 = indexOf2 + 1;
                    if (MainLeftPanelRecycleAdapter.this.data.size() <= i3 || ((Item) MainLeftPanelRecycleAdapter.this.data.get(i3)).type != 1) {
                        break;
                    }
                    item.invisibleChildren.add(MainLeftPanelRecycleAdapter.this.data.remove(i3));
                    i6++;
                }
                MainLeftPanelRecycleAdapter.this.notifyItemRangeRemoved(i3, i6);
                listGroupViewHolder.btn_expand_toggle.setImageResource(R.drawable.ic_menu_group_closed_white_24dp);
            }
        };
        if (item.invisibleChildren == null) {
            listGroupViewHolder.btn_expand_toggle.setImageResource(R.drawable.ic_menu_group_opened_white_24dp);
        } else {
            listGroupViewHolder.btn_expand_toggle.setImageResource(R.drawable.ic_menu_group_closed_white_24dp);
        }
        listGroupViewHolder.header_title.setOnClickListener(onClickListener);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        return this.data.get(i).type;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.data.size();
    }

    private static class ListGroupViewHolder extends RecyclerView.ViewHolder {
        public ImageView btn_expand_toggle;
        public TextView header_title;
        public Item refferalItem;

        public ListGroupViewHolder(View view) {
            super(view);
            this.header_title = (TextView) view.findViewById(R.id.header_title);
            this.btn_expand_toggle = (ImageView) view.findViewById(R.id.btn_expand_toggle);
        }
    }

    private static class ListChildViewHolder extends RecyclerView.ViewHolder {
        public TextView child_title;

        public ListChildViewHolder(View view) {
            super(view);
            this.child_title = (TextView) view.findViewById(R.id.child_title);
        }
    }

    public static class Item {
        public List<Item> invisibleChildren;
        public String text;
        public int type;

        public Item() {
        }

        public Item(int i, String str) {
            this.type = i;
            this.text = str;
        }

        public Item(String str) {
            this.type = 1;
            this.text = str;
        }
    }
}
