package ing.galgaev.quran.adapters;

import android.content.Context;
import android.graphics.Typeface;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.menu.MenuF_Fonts;

/* loaded from: classes.dex */
public class CommonListGlaviEffAdapter extends BaseAdapter {
    Context ctx;
    private String[] glavi;
    private LayoutInflater mInflater;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public CommonListGlaviEffAdapter(Context context, String[] strArr) {
        this.mInflater = LayoutInflater.from(context);
        this.ctx = context;
        this.glavi = strArr;
    }

    public void myRefreshAdapter(String[] strArr) {
        this.glavi = strArr;
        notifyDataSetChanged();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.glavi.length;
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return Integer.valueOf(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        if (view == null) {
            view = this.mInflater.inflate(R.layout.common_list_item_chapter, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            viewHolder.textNumber.setTypeface(Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_7));
            viewHolder.textChapShort = (TextView) view.findViewById(R.id.tvChapShort);
            viewHolder.textChapShort.setTypeface(Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_14));
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        viewHolder.textChapShort.setText(Html.fromHtml(this.glavi[i]));
        viewHolder.textNumber.setText((i + 1) + "");
        return view;
    }

    static class ViewHolder {
        TextView textChapShort;
        TextView textNumber;

        ViewHolder() {
        }
    }
}
