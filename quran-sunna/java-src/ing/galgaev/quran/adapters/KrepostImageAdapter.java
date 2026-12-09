package ing.galgaev.quran.adapters;

import android.content.Context;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import com.mta.tehreer.unicode.Script;
import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class KrepostImageAdapter extends BaseAdapter {
    public static final int[] PIC_TITLES = {27, R.drawable.krep_svg_day_night, 1, R.drawable.krep_svg_wakeup, 8, R.drawable.krep_svg_omovonie2, 69, R.drawable.krep_svg_eda2, 10, R.drawable.krep_svg_exit_home, 95, R.drawable.krep_svg_verhom3, 13, R.drawable.krep_svg_mosque, 15, R.drawable.krep_svg_speaker, 16, R.drawable.krep_svg_namaz_start, 25, R.drawable.krep_svg_namaz_out, Script.MULTANI, R.drawable.krep_svg_tasbih, 21, R.drawable.ic_menu_book_quran_color_theme_24dp, 14, R.drawable.krep_svg_mosque2, 98, R.drawable.krep_svg_market_in, 11, R.drawable.krep_svg_home_in, 28, R.drawable.krep_svg_sleep2, Script.ANATOLIAN_HIEROGLYPHS, R.drawable.krep_svg_basmalla, 48, R.drawable.krep_svg_childs, 49, R.drawable.krep_svg_seek2, 80, R.drawable.krep_svg_wedding, 61, R.drawable.krep_svg_wind, 63, R.drawable.krep_svg_rain, 26, R.drawable.krep_svg_istihara, 115, R.drawable.krep_svg_kaaba, 68, R.drawable.krep_svg_ramadan, 67, R.drawable.krep_svg_moon2, 35, R.drawable.krep_svg_pechal, 91, R.drawable.krep_svg_dolg, 96, R.drawable.krep_svg_safar2, 36, R.drawable.krep_svg_vrag2};
    private String[] glaviShort;
    private Context mContext;
    private LayoutInflater mInflater;

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return null;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return 0L;
    }

    public KrepostImageAdapter(Context context) {
        this.mContext = context;
        this.mInflater = LayoutInflater.from(context);
        this.glaviShort = context.getResources().getStringArray(R.array.krepost_chapters_short);
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return PIC_TITLES.length / 2;
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        View view2;
        ViewHolder viewHolder;
        if (view == null) {
            viewHolder = new ViewHolder();
            view2 = this.mInflater.inflate(R.layout.krepost_grid_item, (ViewGroup) null);
            viewHolder.imageView = (ImageView) view2.findViewById(R.id.iv_krepost_item);
            viewHolder.textView = (TextView) view2.findViewById(R.id.tv_krepost_item);
            view2.setTag(viewHolder);
        } else {
            view2 = view;
            viewHolder = (ViewHolder) view.getTag();
        }
        viewHolder.imageView.setImageResource(PIC_TITLES[(i * 2) + 1]);
        viewHolder.textView.setText(Html.fromHtml(this.glaviShort[PIC_TITLES[r5] - 1]));
        return view2;
    }

    static class ViewHolder {
        ImageView imageView;
        TextView textView;

        ViewHolder() {
        }
    }
}
