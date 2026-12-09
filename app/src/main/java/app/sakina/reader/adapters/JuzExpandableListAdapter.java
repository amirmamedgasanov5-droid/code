package app.sakina.reader.adapters;

import android.content.Context;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import app.sakina.reader.R;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.models.JuzChild;
import app.sakina.reader.models.JuzGroup;
import java.util.ArrayList;

public class JuzExpandableListAdapter extends BaseExpandableListAdapter {
    String[] RubNames;
    private Context mContext;
    private ArrayList<JuzGroup> mGroups;
    QuranTextProvider rKoran;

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

    public JuzExpandableListAdapter(Context context, ArrayList<JuzGroup> arrayList) {
        this.mContext = context;
        this.mGroups = arrayList;
        this.rKoran = QuranTextProvider.getInstance(context);
        this.RubNames = this.mContext.getResources().getStringArray(R.array.Rub);
    }

    @Override
    public int getGroupCount() {
        return this.mGroups.size();
    }

    @Override
    public int getChildrenCount(int i) {
        return this.mGroups.get(i).getSpisokChildov().size();
    }

    @Override
    public Object getGroup(int i) {
        return this.mGroups.get(i);
    }

    @Override
    public Object getChild(int i, int i2) {
        return this.mGroups.get(i).getSpisokChildov().get(i2);
    }

    @Override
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

    @Override
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        JuzChild juze_Child = (JuzChild) getChild(i, i2);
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
            sb.append(QuranTextProvider.getInstance(this.mContext).getSursTitles_Transliteration()[i3]);
            sb.append("</b></font> - <font color=\"#d2691e\">");
            sb.append(QuranTextProvider.getInstance(this.mContext).getSursTitles_Perevod()[i3]);
            sb.append("</font> : аят <font color=\"#007564\"><b><i>");
            sb.append(parseInt2);
            sb.append("</i></b></font>");
            viewHolder.txtName.setText(Html.fromHtml(sb.toString()));
        }
        return view;
    }
}
