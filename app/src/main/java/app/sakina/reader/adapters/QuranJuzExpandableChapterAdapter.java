package app.sakina.reader.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import app.sakina.reader.R;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.models.JuzChild;
import app.sakina.reader.models.JuzGroup;
import java.util.ArrayList;

public class QuranJuzExpandableChapterAdapter extends BaseExpandableListAdapter {
    private Context mContext;
    private ArrayList<JuzGroup> mGroups;
    private Typeface tfGroup;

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

    public QuranJuzExpandableChapterAdapter(Context context, ArrayList<JuzGroup> arrayList) {
        this.mContext = context;
        this.mGroups = arrayList;
        this.tfGroup = Typeface.createFromAsset(this.mContext.getAssets(), SettingsFonts.RU_FONT_6);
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

    @Override
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        View view2;
        JuzChild juze_Child = (JuzChild) getChild(i, i2);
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
