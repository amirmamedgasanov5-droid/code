package app.sakina.reader.adapters;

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
import app.sakina.reader.R;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.models.FavoriteChild;
import app.sakina.reader.models.FavoriteGroup;
import java.util.ArrayList;

public class QuranFavoritesExpandableListAdapter extends BaseExpandableListAdapter {
    private Context context;
    private ArrayList<FavoriteGroup> groups;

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

    public QuranFavoritesExpandableListAdapter(Context context, ArrayList<FavoriteGroup> arrayList) {
        this.context = context;
        this.groups = arrayList;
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
            view = ((LayoutInflater) this.context.getSystemService("layout_inflater")).inflate(R.layout.stars_quran_child_item, (ViewGroup) null);
        }
        TextView textView = (TextView) view.findViewById(R.id.tvArabicStar);
        TextView textView2 = (TextView) view.findViewById(R.id.tvPerevodStar);
        TextView textView3 = (TextView) view.findViewById(R.id.tvTafsirStar);
        textView.setTypeface(Typeface.createFromAsset(this.context.getAssets(), "fonts/Quran_1.ttf"));
        textView.setText(stars_Child.getAya());
        textView2.setText(Html.fromHtml(stars_Child.getPerevod()));
        textView3.setText(Html.fromHtml(stars_Child.getTafsir()));
        textView3.setOnTouchListener(new View.OnTouchListener() {
            @Override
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
        textView.setTypeface(Typeface.createFromAsset(this.context.getAssets(), SettingsFonts.RU_FONT_13), 1);
        textView.setText(Html.fromHtml(Html.fromHtml(stars_Group.getName()).toString()));
        return view;
    }
}
