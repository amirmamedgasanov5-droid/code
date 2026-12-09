package app.sakina.reader.adapters;

import android.content.Context;
import android.content.Intent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.R;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.screens.ThemeListActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.ListRecitationController;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.settings.SettingsTheme;
import app.sakina.reader.settings.SettingsMain;
import app.sakina.reader.models.PanelLayout;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public class QuranRightPaneListMiXRecyclerAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    public static final int CHILD = 1;
    public static final int HEADER = 0;
    private Context ctx;
    private List<Item> data;

    public QuranRightPaneListMiXRecyclerAdapter(Context context, List<Item> list) {
        this.ctx = context;
        this.data = list;
    }

    @Override
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        viewGroup.getContext();
        if (i == 0) {
            return new ListGroupViewHolder(((LayoutInflater) viewGroup.getContext().getSystemService("layout_inflater")).inflate(R.layout.listmix_rightpanel_group, viewGroup, false));
        }
        if (i != 1) {
            return null;
        }
        return new ListChildViewHolder(((LayoutInflater) viewGroup.getContext().getSystemService("layout_inflater")).inflate(R.layout.listmix_rightpanel_child, viewGroup, false));
    }

    @Override
    public void onBindViewHolder(RecyclerView.ViewHolder viewHolder, final int i) {
        final Item item = this.data.get(i);
        int i2 = item.type;
        if (i2 != 0) {
            if (i2 != 1) {
                return;
            }
            final ListChildViewHolder listChildViewHolder = (ListChildViewHolder) viewHolder;
            listChildViewHolder.child_title.setText(this.data.get(i).text);
            listChildViewHolder.iv_child.setImageResource(this.data.get(i).imageResID);
            listChildViewHolder.child_title.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View view) {
                    char c;
                    AppLog.d(BookmarksDb.LOG_TAG, "recycleRightPanel " + i);
                    Intent intent = new Intent();
                    String charSequence = listChildViewHolder.child_title.getText().toString();
                    switch (charSequence.hashCode()) {
                        case -1228753163:
                            if (charSequence.equals(PanelLayout.INTERFACE_BACKGROUND)) {
                                c = 2;
                                break;
                            }
                            c = 65535;
                            break;
                        case -519967253:
                            if (charSequence.equals(PanelLayout.SETTINGS_MAIN)) {
                                c = 5;
                                break;
                            }
                            c = 65535;
                            break;
                        case -444476287:
                            if (charSequence.equals(PanelLayout.PREFS_THEME)) {
                                c = 3;
                                break;
                            }
                            c = 65535;
                            break;
                        case 750234073:
                            if (charSequence.equals(PanelLayout.SETTINGS_AUDIO)) {
                                c = 0;
                                break;
                            }
                            c = 65535;
                            break;
                        case 787953403:
                            if (charSequence.equals(PanelLayout.INTERFACE_THEME)) {
                                c = 1;
                                break;
                            }
                            c = 65535;
                            break;
                        case 986174725:
                            if (charSequence.equals(PanelLayout.INTERFACE_DAY_NIGHT)) {
                                c = 6;
                                break;
                            }
                            c = 65535;
                            break;
                        case 1434695021:
                            if (charSequence.equals(PanelLayout.SETTINGS_FAST)) {
                                c = 4;
                                break;
                            }
                            c = 65535;
                            break;
                        default:
                            c = 65535;
                            break;
                    }
                    switch (c) {
                        case 0:
                            intent.setClass(QuranRightPaneListMiXRecyclerAdapter.this.ctx, AudioDialogActivity.class);
                            intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, ListRecitationController.PREF_AUDIO_LISTMiX);
                            QuranRightPaneListMiXRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case 1:
                            intent.setClass(QuranRightPaneListMiXRecyclerAdapter.this.ctx, ThemeListActivity.class);
                            intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "app.sakina.reader_preferences");
                            QuranRightPaneListMiXRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case 2:
                            intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, QuranRightPaneListMiXRecyclerAdapter.this.ctx.getPackageName() + "_preferences");
                            intent.setClass(QuranRightPaneListMiXRecyclerAdapter.this.ctx, QuickBackgroundActivity.class);
                            QuranRightPaneListMiXRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case 3:
                            Intent intent2 = new Intent(QuranRightPaneListMiXRecyclerAdapter.this.ctx, (Class<?>) SettingsMain.class);
                            intent2.putExtra(":android:show_fragment", SettingsTheme.class.getName());
                            intent2.putExtra(":android:no_headers", true);
                            QuranRightPaneListMiXRecyclerAdapter.this.ctx.startActivity(intent2);
                            break;
                        case 4:
                            ((SurahListScreen) QuranRightPaneListMiXRecyclerAdapter.this.ctx).showPrefFastFonts();
                            break;
                        case 5:
                            QuranRightPaneListMiXRecyclerAdapter.this.ctx.startActivity(new Intent(QuranRightPaneListMiXRecyclerAdapter.this.ctx, (Class<?>) SettingsMain.class));
                            break;
                        case 6:
                            ((SurahListScreen) QuranRightPaneListMiXRecyclerAdapter.this.ctx).fontsConf.dayNightSwitch();
                            break;
                    }
                    if (!charSequence.matches("^\\D*$")) {
                        ((SurahListScreen) QuranRightPaneListMiXRecyclerAdapter.this.ctx).someEvent(i, 1);
                    }
                    ((SurahListScreen) QuranRightPaneListMiXRecyclerAdapter.this.ctx).mBokovoiLayout.closeDrawer(((SurahListScreen) QuranRightPaneListMiXRecyclerAdapter.this.ctx).recyclerview);
                }
            });
            return;
        }
        final ListGroupViewHolder listGroupViewHolder = (ListGroupViewHolder) viewHolder;
        listGroupViewHolder.refferalItem = item;
        listGroupViewHolder.header_title.setText(item.text);
        View.OnClickListener onClickListener = new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                int i3;
                if (item.invisibleChildren != null) {
                    int indexOf = QuranRightPaneListMiXRecyclerAdapter.this.data.indexOf(listGroupViewHolder.refferalItem);
                    int i4 = indexOf + 1;
                    Iterator<Item> it = item.invisibleChildren.iterator();
                    int i5 = i4;
                    while (it.hasNext()) {
                        QuranRightPaneListMiXRecyclerAdapter.this.data.add(i5, it.next());
                        i5++;
                    }
                    QuranRightPaneListMiXRecyclerAdapter.this.notifyItemRangeInserted(i4, (i5 - indexOf) - 1);
                    listGroupViewHolder.btn_expand_toggle.setImageResource(R.drawable.ic_menu_group_opened_white_24dp);
                    item.invisibleChildren = null;
                    return;
                }
                item.invisibleChildren = new ArrayList();
                int i6 = 0;
                int indexOf2 = QuranRightPaneListMiXRecyclerAdapter.this.data.indexOf(listGroupViewHolder.refferalItem);
                while (true) {
                    i3 = indexOf2 + 1;
                    if (QuranRightPaneListMiXRecyclerAdapter.this.data.size() <= i3 || ((Item) QuranRightPaneListMiXRecyclerAdapter.this.data.get(i3)).type != 1) {
                        break;
                    }
                    item.invisibleChildren.add(QuranRightPaneListMiXRecyclerAdapter.this.data.remove(i3));
                    i6++;
                }
                QuranRightPaneListMiXRecyclerAdapter.this.notifyItemRangeRemoved(i3, i6);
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

    @Override
    public int getItemViewType(int i) {
        return this.data.get(i).type;
    }

    @Override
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
        public ImageView iv_child;

        public ListChildViewHolder(View view) {
            super(view);
            this.child_title = (TextView) view.findViewById(R.id.child_title);
            this.iv_child = (ImageView) view.findViewById(R.id.child_icon);
        }
    }

    public static class Item {
        public int imageResID;
        public List<Item> invisibleChildren;
        public String text;
        public int type;

        public Item() {
        }

        public Item(int i, String str) {
            this.type = i;
            this.text = str;
        }

        public Item(String str, int i) {
            this.type = 1;
            this.text = str;
            this.imageResID = i;
        }
    }
}
