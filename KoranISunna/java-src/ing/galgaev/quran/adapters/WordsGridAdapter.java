package ing.galgaev.quran.adapters;

import android.content.Context;
import android.content.res.Resources;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class WordsGridAdapter extends BaseAdapter {
    static final String ARRAY = "array";
    static final String PACKAGE = "ing.galgaev.quran";
    public static final String RES_WORDS = "s";
    static final String RES_WORDS_TJVD = "st";
    static final String STRING_EMPTY = "";
    public static final String STRING_H_TAB = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
    public static final String STRING_TAB = "    ";
    public static final String UNDERSCORE = "_";
    private Context mContext;
    private LayoutInflater mInflater;
    String[] wordsAya;

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return null;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return 0L;
    }

    public WordsGridAdapter(Context context, int i, int i2) {
        this.mContext = context;
        this.mInflater = LayoutInflater.from(context);
        Resources resources = context.getResources();
        this.wordsAya = resources.getStringArray(resources.getIdentifier(RES_WORDS + i + "_" + i2, "array", "ing.galgaev.quran"));
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.wordsAya.length;
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        View view2;
        ViewHolder viewHolder;
        if (view == null) {
            viewHolder = new ViewHolder();
            view2 = this.mInflater.inflate(R.layout.poslovnii_gravity_cent, (ViewGroup) null);
            viewHolder.ar = (TextView) view2.findViewById(R.id.tv_ar_cent);
            viewHolder.ru = (TextView) view2.findViewById(R.id.tv_trans_cent);
            view2.setTag(viewHolder);
        } else {
            view2 = view;
            viewHolder = (ViewHolder) view.getTag();
        }
        Log.d(DB_GBookmarks.LOG_TAG, "_____________ " + this.wordsAya[i]);
        viewHolder.ar.setText(this.wordsAya[i]);
        viewHolder.ar.setText(" ББББББББББ ");
        return view2;
    }

    static class ViewHolder {
        TextView ar;
        TextView ru;

        ViewHolder() {
        }
    }
}
