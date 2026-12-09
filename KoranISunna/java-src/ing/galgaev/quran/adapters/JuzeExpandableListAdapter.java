package ing.galgaev.quran.adapters;

import android.content.Context;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.objects.Juze_Child;
import ing.galgaev.quran.objects.Juze_Group;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class JuzeExpandableListAdapter extends BaseExpandableListAdapter {
    String[] RubNames;
    private Context mContext;
    private ArrayList<Juze_Group> mGroups;
    KoranResInst rKoran;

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

    public JuzeExpandableListAdapter(Context context, ArrayList<Juze_Group> arrayList) {
        this.mContext = context;
        this.mGroups = arrayList;
        this.rKoran = KoranResInst.getInstance(context);
        this.RubNames = this.mContext.getResources().getStringArray(R.array.Rub);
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
            view = ((LayoutInflater) this.mContext.getSystemService("layout_inflater")).inflate(R.layout.juze_group_view, (ViewGroup) null);
        }
        ((TextView) view.findViewById(R.id.textGroup)).setText("Джуз " + (i + 1));
        return view;
    }

    private class ViewHolder {
        ImageView imageView;
        TextView txtName;
        TextView txtTitle;

        private ViewHolder() {
        }
    }

    @Override // android.widget.ExpandableListAdapter
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        Juze_Child juze_Child = (Juze_Child) getChild(i, i2);
        LayoutInflater layoutInflater = (LayoutInflater) this.mContext.getSystemService("layout_inflater");
        if (view == null) {
            view = layoutInflater.inflate(R.layout.juze_child_view, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.txtTitle = (TextView) view.findViewById(R.id.tvJuze);
            viewHolder.txtName = (TextView) view.findViewById(R.id.tvJuzeName);
            viewHolder.imageView = (ImageView) view.findViewById(R.id.iconJuze);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        viewHolder.txtTitle.setText(juze_Child.getJuzeName());
        viewHolder.imageView.setImageResource(juze_Child.getImage());
        String str = this.RubNames[(i * 10) + i2];
        if (str.length() < 1) {
            viewHolder.txtName.setVisibility(8);
        } else {
            viewHolder.txtName.setVisibility(0);
            int indexOf = str.indexOf(",");
            int parseInt = Integer.parseInt(str.substring(0, indexOf));
            int parseInt2 = Integer.parseInt(str.substring(indexOf + 1, str.length()));
            StringBuilder sb = new StringBuilder();
            sb.append("<font color=\"#1e7800\"><b>");
            int i3 = parseInt - 1;
            sb.append(KoranResInst.getInstance(this.mContext).getSursTitles_Transliteration()[i3]);
            sb.append("</b></font> - <font color=\"#d2691e\">");
            sb.append(KoranResInst.getInstance(this.mContext).getSursTitles_Perevod()[i3]);
            sb.append("</font> : аят <font color=\"#007564\"><b><i>");
            sb.append(parseInt2);
            sb.append("</i></b></font>");
            viewHolder.txtName.setText(Html.fromHtml(sb.toString()));
        }
        return view;
    }
}
