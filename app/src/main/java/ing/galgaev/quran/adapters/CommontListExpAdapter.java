package ing.galgaev.quran.adapters;

import android.R;
import android.content.Context;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.ImageView;
import android.widget.TextView;

/* loaded from: classes.dex */
public class CommontListExpAdapter extends BaseExpandableListAdapter {
    private static final int[] EMPTY_STATE_SET = new int[0];
    private static final int[] GROUP_EXPANDED_STATE_SET = {R.attr.state_expanded};
    private static final int[][] GROUP_STATE_SETS = {EMPTY_STATE_SET, GROUP_EXPANDED_STATE_SET};
    private Context ctx;
    private String[] groupNames;
    private String[] res_names;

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

    public CommontListExpAdapter(Context context, String[] strArr) {
        this.ctx = context;
        this.res_names = strArr;
        this.groupNames = getStringArrayFromOneName(strArr[1]);
    }

    private String[] getStringArrayFromOneName(String str) {
        return this.ctx.getResources().getStringArray(this.ctx.getResources().getIdentifier(str, "array", "ing.galgaev.quran"));
    }

    private String[] myGetChildFromRes(int i) {
        return getStringArrayFromOneName(this.res_names[(i + 1) * 2]);
    }

    @Override // android.widget.ExpandableListAdapter
    public int getGroupCount() {
        return this.groupNames.length;
    }

    @Override // android.widget.ExpandableListAdapter
    public int getChildrenCount(int i) {
        return myGetChildFromRes(i).length;
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getGroup(int i) {
        return this.groupNames[i];
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getChild(int i, int i2) {
        return myGetChildFromRes(i)[i2];
    }

    @Override // android.widget.ExpandableListAdapter
    public View getGroupView(int i, boolean z, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) this.ctx.getSystemService("layout_inflater")).inflate(ing.galgaev.quran.R.layout.common_elv_group_view, (ViewGroup) null);
        }
        View findViewById = view.findViewById(ing.galgaev.quran.R.id.image_explist_indicator);
        if (findViewById != null) {
            ImageView imageView = (ImageView) findViewById;
            if (getChildrenCount(i) <= 1) {
                imageView.setVisibility(4);
            } else {
                imageView.setVisibility(0);
                imageView.getDrawable().setState(GROUP_STATE_SETS[z ? 1 : 0]);
            }
        }
        ((TextView) view.findViewById(ing.galgaev.quran.R.id.about_textGroup)).setText((String) getGroup(i));
        return view;
    }

    @Override // android.widget.ExpandableListAdapter
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) this.ctx.getSystemService("layout_inflater")).inflate(ing.galgaev.quran.R.layout.common_elv_child_view, (ViewGroup) null);
        }
        ((TextView) view.findViewById(ing.galgaev.quran.R.id.tv_AboutChild)).setText(Html.fromHtml((String) getChild(i, i2)));
        return view;
    }
}
