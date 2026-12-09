package app.sakina.reader.adapters;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.MemorizeScreen;
import app.sakina.reader.MushafPageScreen;
import app.sakina.reader.ImmersiveScreen;
import app.sakina.reader.R;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.screens.QuickFontsActivity;
import app.sakina.reader.screens.ThemeListActivity;
import app.sakina.reader.screens.RecitationPrefsActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.models.PanelLayout;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public class RightPanelRecyclerAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    public static final int CHILD = 1;
    public static final int HEADER = 0;
    private Context ctx;
    private List<Item> data;
    ThemeFontsConfig fonts_thems;
    private final SharedPreferences sPref;

    public RightPanelRecyclerAdapter(Context context, List<Item> list) {
        this.ctx = context;
        this.data = list;
        this.sPref = context.getSharedPreferences("pref_Quran_Zubri", 0);
        this.fonts_thems = new ThemeFontsConfig(context, "pref_Quran_Zubri");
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
                        case -1309173743:
                            if (charSequence.equals(PanelLayout.QURAN_PLAYER_PANEL_CHANGE)) {
                                c = 4;
                                break;
                            }
                            c = 65535;
                            break;
                        case -1228753163:
                            if (charSequence.equals(PanelLayout.INTERFACE_BACKGROUND)) {
                                c = 1;
                                break;
                            }
                            c = 65535;
                            break;
                        case -622126637:
                            if (charSequence.equals(PanelLayout.QURAN_PLAYER_PANEL)) {
                                c = 3;
                                break;
                            }
                            c = 65535;
                            break;
                        case -372265324:
                            if (charSequence.equals(PanelLayout.QURAN_PAGE)) {
                                c = 7;
                                break;
                            }
                            c = 65535;
                            break;
                        case 787953403:
                            if (charSequence.equals(PanelLayout.INTERFACE_THEME)) {
                                c = 0;
                                break;
                            }
                            c = 65535;
                            break;
                        case 986174725:
                            if (charSequence.equals(PanelLayout.INTERFACE_DAY_NIGHT)) {
                                c = '\t';
                                break;
                            }
                            c = 65535;
                            break;
                        case 1007647780:
                            if (charSequence.equals(PanelLayout.QURAN_VISUAL_PLAYER)) {
                                c = 6;
                                break;
                            }
                            c = 65535;
                            break;
                        case 1398956393:
                            if (charSequence.equals(PanelLayout.QURAN_LISTMiX)) {
                                c = '\b';
                                break;
                            }
                            c = 65535;
                            break;
                        case 1705955813:
                            if (charSequence.equals(PanelLayout.SETTINGS)) {
                                c = 2;
                                break;
                            }
                            c = 65535;
                            break;
                        case 1936613806:
                            if (charSequence.equals(PanelLayout.QURAN_FONT_SETUP)) {
                                c = 5;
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
                            if (RightPanelRecyclerAdapter.this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false)) {
                                RightPanelRecyclerAdapter.this.fonts_thems.dayNightSwitch();
                            }
                            intent.setClass(RightPanelRecyclerAdapter.this.ctx, ThemeListActivity.class);
                            intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
                            RightPanelRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case 1:
                            intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
                            intent.setClass(RightPanelRecyclerAdapter.this.ctx, QuickBackgroundActivity.class);
                            RightPanelRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case 2:
                            intent.setClass(RightPanelRecyclerAdapter.this.ctx, RecitationPrefsActivity.class);
                            intent.putExtra(RecitationPrefsActivity.HIDE_SOME_BT, true);
                            RightPanelRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case 3:
                            ((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).setPanel_Hide_Unhide();
                            break;
                        case 4:
                            SharedPreferences.Editor edit = RightPanelRecyclerAdapter.this.sPref.edit();
                            edit.putBoolean(MemorizeScreen.SECOND_MPANEL, !RightPanelRecyclerAdapter.this.sPref.getBoolean(MemorizeScreen.SECOND_MPANEL, false));
                            edit.commit();
                            break;
                        case 5:
                            intent.setClass(RightPanelRecyclerAdapter.this.ctx, QuickFontsActivity.class);
                            intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
                            intent.putExtra(QuickFontsActivity.TITLES_SHORT, MemorizeScreen.imenaSHORT);
                            intent.putExtra(QuickFontsActivity.TITLES_FULL, MemorizeScreen.imenaFULL);
                            RightPanelRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case 6:
                            intent.setClass(RightPanelRecyclerAdapter.this.ctx, ImmersiveScreen.class);
                            intent.putExtra("nomerSuri", ((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).getSuraNum());
                            intent.putExtra("nomerAya", ((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).getAyaNum());
                            RightPanelRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case 7:
                            intent.setClass(RightPanelRecyclerAdapter.this.ctx, MushafPageScreen.class);
                            intent.putExtra("nomerSuri", ((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).getSuraNum());
                            intent.putExtra("nomerAya", ((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).getAyaNum());
                            RightPanelRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case '\b':
                            intent.setClass(RightPanelRecyclerAdapter.this.ctx, SurahListScreen.class);
                            intent.putExtra("nomerSuri", ((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).getSuraNum());
                            intent.putExtra("nomerAya", ((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).getAyaNum() - 1);
                            RightPanelRecyclerAdapter.this.ctx.startActivity(intent);
                            break;
                        case '\t':
                            RightPanelRecyclerAdapter.this.fonts_thems.dayNightSwitch();
                            break;
                    }
                    if (!charSequence.matches("^\\D*$")) {
                        ((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).perehodSura(i, 1);
                    }
                    ((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).mBokovoiLayout.closeDrawer(((MemorizeScreen) RightPanelRecyclerAdapter.this.ctx).recyclerview);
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
                    int indexOf = RightPanelRecyclerAdapter.this.data.indexOf(listGroupViewHolder.refferalItem);
                    int i4 = indexOf + 1;
                    Iterator<Item> it = item.invisibleChildren.iterator();
                    int i5 = i4;
                    while (it.hasNext()) {
                        RightPanelRecyclerAdapter.this.data.add(i5, it.next());
                        i5++;
                    }
                    RightPanelRecyclerAdapter.this.notifyItemRangeInserted(i4, (i5 - indexOf) - 1);
                    listGroupViewHolder.btn_expand_toggle.setImageResource(R.drawable.ic_menu_group_opened_white_24dp);
                    item.invisibleChildren = null;
                    return;
                }
                item.invisibleChildren = new ArrayList();
                int i6 = 0;
                int indexOf2 = RightPanelRecyclerAdapter.this.data.indexOf(listGroupViewHolder.refferalItem);
                while (true) {
                    i3 = indexOf2 + 1;
                    if (RightPanelRecyclerAdapter.this.data.size() <= i3 || ((Item) RightPanelRecyclerAdapter.this.data.get(i3)).type != 1) {
                        break;
                    }
                    item.invisibleChildren.add(RightPanelRecyclerAdapter.this.data.remove(i3));
                    i6++;
                }
                RightPanelRecyclerAdapter.this.notifyItemRangeRemoved(i3, i6);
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
