package app.sakina.reader.adapters;

import android.R;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import java.util.ArrayList;

public class AboutExpandableListAdapter extends BaseExpandableListAdapter {
    private static final int[] EMPTY_STATE_SET = new int[0];
    private static final int[] GROUP_EXPANDED_STATE_SET = {R.attr.state_expanded};
    private static final int[][] GROUP_STATE_SETS = {EMPTY_STATE_SET, GROUP_EXPANDED_STATE_SET};
    private String[] groupname;
    private Context mContext;
    private ArrayList<ArrayList<String>> mGroups;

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

    public AboutExpandableListAdapter(Context context, ArrayList<ArrayList<String>> arrayList, String[] strArr) {
        this.mContext = context;
        this.mGroups = arrayList;
        this.groupname = strArr;
    }

    @Override
    public int getGroupCount() {
        return this.mGroups.size();
    }

    @Override
    public int getChildrenCount(int i) {
        return this.mGroups.get(i).size();
    }

    @Override
    public Object getGroup(int i) {
        return this.mGroups.get(i);
    }

    @Override
    public Object getChild(int i, int i2) {
        return this.mGroups.get(i).get(i2);
    }

    @Override
    public View getGroupView(int i, boolean z, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) this.mContext.getSystemService("layout_inflater")).inflate(app.sakina.reader.R.layout.about_elv_group_view, (ViewGroup) null);
        }
        View findViewById = view.findViewById(app.sakina.reader.R.id.image_explist_indicator);
        if (findViewById != null) {
            ImageView imageView = (ImageView) findViewById;
            if (getChildrenCount(i) == 0) {
                imageView.setVisibility(4);
            } else {
                imageView.setVisibility(0);
                imageView.getDrawable().setState(GROUP_STATE_SETS[z ? 1 : 0]);
            }
        }
        ((TextView) view.findViewById(app.sakina.reader.R.id.about_textGroup)).setText(this.groupname[i]);
        return view;
    }

    @Override
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) this.mContext.getSystemService("layout_inflater")).inflate(app.sakina.reader.R.layout.about_elv_child_view, (ViewGroup) null);
        }
        ((TextView) view.findViewById(app.sakina.reader.R.id.tv_AboutChild)).setText(this.mGroups.get(i).get(i2));
        return view;
    }
}
