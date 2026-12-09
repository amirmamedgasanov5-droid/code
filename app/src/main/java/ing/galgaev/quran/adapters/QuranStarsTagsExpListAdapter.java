package ing.galgaev.quran.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.Stars_Child;
import ing.galgaev.quran.objects.Stars_Group;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class QuranStarsTagsExpListAdapter extends BaseExpandableListAdapter {
    private Context context;
    private ArrayList<Stars_Group> groups;
    private Typeface tf;
    private Typeface tfChd;

    @Override // android.widget.ExpandableListAdapter
    public long getChildId(int i, int i2) {
        return i2;
    }

    @Override // android.widget.ExpandableListAdapter
    public long getGroupId(int i) {
        return i;
    }

    @Override // android.widget.ExpandableListAdapter
    public boolean hasStableIds() {
        return true;
    }

    @Override // android.widget.ExpandableListAdapter
    public boolean isChildSelectable(int i, int i2) {
        return true;
    }

    public QuranStarsTagsExpListAdapter(Context context, ArrayList<Stars_Group> arrayList) {
        this.context = context;
        this.groups = arrayList;
        this.tf = Typeface.createFromAsset(context.getAssets(), MenuF_Fonts.RU_FONT_13);
        this.tfChd = Typeface.createFromAsset(context.getAssets(), MenuF_Fonts.RU_FONT_6);
    }

    public void myRefreshAdapter(ArrayList<Stars_Group> arrayList) {
        this.groups = arrayList;
        notifyDataSetChanged();
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getChild(int i, int i2) {
        return this.groups.get(i).getSpisokChildov().get(i2);
    }

    @Override // android.widget.ExpandableListAdapter
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        Stars_Child stars_Child = (Stars_Child) getChild(i, i2);
        if (view == null) {
            view = ((LayoutInflater) this.context.getSystemService("layout_inflater")).inflate(R.layout.stars_quran_tags_child_item, (ViewGroup) null);
        }
        TextView textView = (TextView) view.findViewById(R.id.tvPerevodStar);
        textView.setTypeface(this.tfChd);
        textView.setText(Html.fromHtml(stars_Child.getPerevod().toString()));
        return view;
    }

    @Override // android.widget.ExpandableListAdapter
    public int getChildrenCount(int i) {
        return this.groups.get(i).getSpisokChildov().size();
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getGroup(int i) {
        return this.groups.get(i);
    }

    @Override // android.widget.ExpandableListAdapter
    public int getGroupCount() {
        return this.groups.size();
    }

    @Override // android.widget.ExpandableListAdapter
    public View getGroupView(int i, boolean z, View view, ViewGroup viewGroup) {
        Stars_Group stars_Group = (Stars_Group) getGroup(i);
        if (view == null) {
            view = ((LayoutInflater) this.context.getSystemService("layout_inflater")).inflate(R.layout.stars_quran_group_item, (ViewGroup) null);
        }
        TextView textView = (TextView) view.findViewById(R.id.tv_stars_group_name);
        textView.setTypeface(this.tf, 1);
        textView.setText(Html.fromHtml(Html.fromHtml(stars_Group.getName()).toString()));
        return view;
    }
}
