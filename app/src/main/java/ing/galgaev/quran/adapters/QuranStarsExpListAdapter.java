package ing.galgaev.quran.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.text.Html;
import android.text.Layout;
import android.text.Spannable;
import android.text.style.ClickableSpan;
import android.view.LayoutInflater;
import android.view.MotionEvent;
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
public class QuranStarsExpListAdapter extends BaseExpandableListAdapter {
    private Context context;
    private ArrayList<Stars_Group> groups;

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

    public QuranStarsExpListAdapter(Context context, ArrayList<Stars_Group> arrayList) {
        this.context = context;
        this.groups = arrayList;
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
            view = ((LayoutInflater) this.context.getSystemService("layout_inflater")).inflate(R.layout.stars_quran_child_item, (ViewGroup) null);
        }
        TextView textView = (TextView) view.findViewById(R.id.tvArabicStar);
        TextView textView2 = (TextView) view.findViewById(R.id.tvPerevodStar);
        TextView textView3 = (TextView) view.findViewById(R.id.tvTafsirStar);
        textView.setTypeface(Typeface.createFromAsset(this.context.getAssets(), "fonts/Quran_1.ttf"));
        textView.setText(stars_Child.getAya());
        textView2.setText(Html.fromHtml(stars_Child.getPerevod()));
        textView3.setText(Html.fromHtml(stars_Child.getTafsir()));
        textView3.setOnTouchListener(new View.OnTouchListener() { // from class: ing.galgaev.quran.adapters.QuranStarsExpListAdapter.1
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view2, MotionEvent motionEvent) {
                TextView textView4 = (TextView) view2;
                Spannable newSpannable = Spannable.Factory.getInstance().newSpannable(textView4.getText());
                int action = motionEvent.getAction();
                if (action != 1 && action != 0) {
                    return false;
                }
                int x = (int) motionEvent.getX();
                int y = (int) motionEvent.getY();
                int totalPaddingLeft = x - textView4.getTotalPaddingLeft();
                int totalPaddingTop = y - textView4.getTotalPaddingTop();
                int scrollX = totalPaddingLeft + textView4.getScrollX();
                int scrollY = totalPaddingTop + textView4.getScrollY();
                Layout layout = textView4.getLayout();
                int offsetForHorizontal = layout.getOffsetForHorizontal(layout.getLineForVertical(scrollY), scrollX);
                ClickableSpan[] clickableSpanArr = (ClickableSpan[]) newSpannable.getSpans(offsetForHorizontal, offsetForHorizontal, ClickableSpan.class);
                if (clickableSpanArr.length == 0) {
                    return false;
                }
                if (action == 1) {
                    clickableSpanArr[0].onClick(textView4);
                }
                return true;
            }
        });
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
        textView.setTypeface(Typeface.createFromAsset(this.context.getAssets(), MenuF_Fonts.RU_FONT_13), 1);
        textView.setText(Html.fromHtml(Html.fromHtml(stars_Group.getName()).toString()));
        return view;
    }
}
