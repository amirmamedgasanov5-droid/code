package app.sakina.reader.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.TextView;
import app.sakina.reader.R;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.models.FavoriteChild;
import app.sakina.reader.models.FavoriteGroup;
import java.util.ArrayList;

public class QuranFavoritesTagsExpandableListAdapter extends BaseExpandableListAdapter {
    private Context context;
    private ArrayList<FavoriteGroup> groups;
    private Typeface tf;
    private Typeface tfChd;

    @Override
    public long getChildId(int i, int i2) {
        return i2;
    }

    @Override
    public long getGroupId(int i) {
        return i;
    }

    @Override
    public boolean hasStableIds() {
        return true;
    }

    @Override
    public boolean isChildSelectable(int i, int i2) {
        return true;
    }

    public QuranFavoritesTagsExpandableListAdapter(Context context, ArrayList<FavoriteGroup> arrayList) {
        this.context = context;
        this.groups = arrayList;
        this.tf = Typeface.createFromAsset(context.getAssets(), SettingsFonts.RU_FONT_13);
        this.tfChd = Typeface.createFromAsset(context.getAssets(), SettingsFonts.RU_FONT_6);
    }

    public void myRefreshAdapter(ArrayList<FavoriteGroup> arrayList) {
        this.groups = arrayList;
        notifyDataSetChanged();
    }

    @Override
    public Object getChild(int i, int i2) {
        return this.groups.get(i).getSpisokChildov().get(i2);
    }

    @Override
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        FavoriteChild stars_Child = (FavoriteChild) getChild(i, i2);
        if (view == null) {
            view = ((LayoutInflater) this.context.getSystemService("layout_inflater")).inflate(R.layout.stars_quran_tags_child_item, (ViewGroup) null);
        }
        TextView textView = (TextView) view.findViewById(R.id.tvPerevodStar);
        textView.setTypeface(this.tfChd);
        textView.setText(Html.fromHtml(stars_Child.getPerevod().toString()));
        return view;
    }

    @Override
    public int getChildrenCount(int i) {
        return this.groups.get(i).getSpisokChildov().size();
    }

    @Override
    public Object getGroup(int i) {
        return this.groups.get(i);
    }

    @Override
    public int getGroupCount() {
        return this.groups.size();
    }

    @Override
    public View getGroupView(int i, boolean z, View view, ViewGroup viewGroup) {
        FavoriteGroup stars_Group = (FavoriteGroup) getGroup(i);
        if (view == null) {
            view = ((LayoutInflater) this.context.getSystemService("layout_inflater")).inflate(R.layout.stars_quran_group_item, (ViewGroup) null);
        }
        TextView textView = (TextView) view.findViewById(R.id.tv_stars_group_name);
        textView.setTypeface(this.tf, 1);
        textView.setText(Html.fromHtml(Html.fromHtml(stars_Group.getName()).toString()));
        return view;
    }
}
