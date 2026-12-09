package ing.galgaev.quran.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.Juze_Child;
import ing.galgaev.quran.objects.Juze_Group;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class QuranJuzeExpChapterAdapter extends BaseExpandableListAdapter {
    private Context mContext;
    private ArrayList<Juze_Group> mGroups;
    private Typeface tfGroup;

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

    public QuranJuzeExpChapterAdapter(Context context, ArrayList<Juze_Group> arrayList) {
        this.mContext = context;
        this.mGroups = arrayList;
        this.tfGroup = Typeface.createFromAsset(this.mContext.getAssets(), MenuF_Fonts.RU_FONT_6);
    }

    @Override // android.widget.ExpandableListAdapter
    public int getGroupCount() {
        return this.mGroups.size();
    }

    @Override // android.widget.ExpandableListAdapter
    public int getChildrenCount(int i) {
        return this.mGroups.get(i).getSpisokChildov().size();
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getGroup(int i) {
        return this.mGroups.get(i);
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getChild(int i, int i2) {
        return this.mGroups.get(i).getSpisokChildov().get(i2);
    }

    @Override // android.widget.ExpandableListAdapter
    public View getGroupView(int i, boolean z, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) this.mContext.getSystemService("layout_inflater")).inflate(R.layout.quran_juze_group_view, (ViewGroup) null);
        }
        TextView textView = (TextView) view.findViewById(R.id.textGroup);
        textView.setTypeface(this.tfGroup, 1);
        textView.setText((i + 1) + "");
        return view;
    }

    private class ViewHolder {
        ImageView imageView;
        TextView txtTitle;

        private ViewHolder() {
        }
    }

    @Override // android.widget.ExpandableListAdapter
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        View view2;
        Juze_Child juze_Child = (Juze_Child) getChild(i, i2);
        LayoutInflater layoutInflater = (LayoutInflater) this.mContext.getSystemService("layout_inflater");
        if (view == null) {
            view2 = layoutInflater.inflate(R.layout.quran_juze_child_view, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.txtTitle = (TextView) view2.findViewById(R.id.tvJuze);
            viewHolder.imageView = (ImageView) view2.findViewById(R.id.iconJuze);
            view2.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
            view2 = view;
        }
        viewHolder.txtTitle.setText(juze_Child.getJuzeName());
        viewHolder.imageView.setImageResource(juze_Child.getImage());
        return view2;
    }
}
