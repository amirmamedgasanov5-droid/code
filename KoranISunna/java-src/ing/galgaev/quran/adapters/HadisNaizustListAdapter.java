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
import ing.galgaev.quran.objects.Counter_Obj;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class HadisNaizustListAdapter extends BaseAdapter {
    Context ctx;
    private String[] hadis;
    ArrayList<Counter_Obj> hadisParts;
    private LayoutInflater mInflater;
    private final Typeface tf;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public HadisNaizustListAdapter(Context context, String[] strArr, ArrayList<Counter_Obj> arrayList) {
        this.mInflater = LayoutInflater.from(context);
        this.ctx = context;
        this.hadis = strArr;
        this.hadisParts = arrayList;
        this.tf = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.Q_FONT_1);
    }

    public void myRefreshAdapter(String[] strArr) {
        this.hadis = strArr;
        notifyDataSetChanged();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.hadis.length / 3;
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return Integer.valueOf(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        if (view == null) {
            view = this.mInflater.inflate(R.layout.hadis_zubri_list_item, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.textCounter = (TextView) view.findViewById(R.id.tvCounter);
            viewHolder.textNumber = (TextView) view.findViewById(R.id.tvChapNumber);
            viewHolder.HadiZ_Ar = (TextView) view.findViewById(R.id.tvHadiZ_ar);
            viewHolder.HadiZ_Ar.setTypeface(this.tf);
            viewHolder.HadiZ_Ar.setTextSize(22.0f);
            viewHolder.HadiZ_Ru = (TextView) view.findViewById(R.id.tvHadiZ_ru);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        int i2 = i * 3;
        view.setBackgroundColor(0);
        int counter = this.hadisParts.get(i).getCounter();
        if (counter > 0) {
            viewHolder.textCounter.setText(counter + "");
        } else {
            viewHolder.textCounter.setText("");
        }
        viewHolder.HadiZ_Ar.setText(Html.fromHtml(this.hadis[i2 + 1]));
        viewHolder.HadiZ_Ru.setText(Html.fromHtml(this.hadis[i2 + 2]));
        viewHolder.textNumber.setText((i + 1) + "");
        viewHolder.textCounter.setTag(this.hadisParts.get(i));
        viewHolder.textNumber.setTag(this.hadisParts);
        return view;
    }

    static class ViewHolder {
        TextView HadiZ_Ar;
        TextView HadiZ_Ru;
        TextView textCounter;
        TextView textNumber;

        ViewHolder() {
        }
    }
}
