package ing.galgaev.quran.adapters;

import android.content.Context;
import android.content.Intent;
import android.graphics.Typeface;
import android.text.Html;
import android.text.method.LinkMovementMethod;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.BookmarkDlg_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.SharingCopyQuran;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.ModelShareQuran;

/* loaded from: classes.dex */
public class HintAdapterLv extends BaseAdapter {
    private String[] Arabic;
    private String[] RUS;
    private String[] RUS_2;
    private String[] Tafsir;
    private int ayaNum;
    private Context ctx;
    private LayoutInflater lInflater;
    private int suraNum;
    private Typeface tfAr;
    private Typeface tfTFS;
    private final String EMPTY = "";
    final String tafsirKey = DialogMushaf.Mushaf.T_SAADI_RU.key;
    final String perevodKey = DialogMushaf.Mushaf.P_KULIEV_OLD.key;
    final String perevod_2Key = DialogMushaf.Mushaf.P_ADEL.key;
    final String suraKey = DialogMushaf.Mushaf.Q_SIMPLE_EXCH.key;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public HintAdapterLv(Context context, int i, int i2) {
        this.ctx = context;
        this.suraNum = i;
        this.ayaNum = i2;
        getSuraFromResourcesToString(i);
        this.lInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        Log.d(DB_GBookmarks.LOG_TAG, "Arabic.length " + this.Arabic.length);
        Log.d(DB_GBookmarks.LOG_TAG, "ayaNum " + i2);
        Log.d(DB_GBookmarks.LOG_TAG, "getCount()  " + getCount());
        this.tfAr = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.Q_FONT_1);
        this.tfTFS = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_3);
    }

    @Override // android.widget.Adapter
    public int getCount() {
        String[] strArr = this.Arabic;
        int length = strArr.length;
        int i = this.ayaNum;
        if (length - i > 9) {
            return 9;
        }
        return strArr.length - i;
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return Integer.valueOf(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = this.lInflater.inflate(R.layout.hint_item_quran, viewGroup, false);
        }
        final int i2 = this.ayaNum + i;
        ((TextView) view.findViewById(R.id.tvNumber)).setText(this.suraNum + ":" + (i2 + 1));
        ((ImageView) view.findViewById(R.id.ic_share)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.HintAdapterLv.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                new SharingCopyQuran(HintAdapterLv.this.ctx, new ModelShareQuran(HintAdapterLv.this.suraNum, i2, HintAdapterLv.this.suraKey, HintAdapterLv.this.Arabic[i2], HintAdapterLv.this.perevodKey, HintAdapterLv.this.RUS[i2], HintAdapterLv.this.tafsirKey, HintAdapterLv.this.Tafsir[i2])).shareNow();
            }
        });
        ((ImageView) view.findViewById(R.id.ic_bookmark)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.HintAdapterLv.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                Intent intent = new Intent();
                intent.setClass(HintAdapterLv.this.ctx, BookmarkDlg_Activity.class);
                intent.putExtra("nomerSuri", HintAdapterLv.this.suraNum);
                intent.putExtra("nomerAya", i2 + 1);
                HintAdapterLv.this.ctx.startActivity(intent);
            }
        });
        TextView textView = (TextView) view.findViewById(R.id.tvArabic);
        textView.setText(Html.fromHtml(this.Arabic[i2]));
        textView.setTypeface(this.tfAr);
        ((TextView) view.findViewById(R.id.tvPerevod)).setText(Html.fromHtml(this.RUS[i2]));
        TextView textView2 = (TextView) view.findViewById(R.id.tvPerevod_2);
        textView2.setText(Html.fromHtml(this.RUS_2[i2]));
        textView2.setMovementMethod(LinkMovementMethod.getInstance());
        RelativeLayout relativeLayout = (RelativeLayout) view.findViewById(R.id.rlDivider_2);
        if (this.Tafsir[i2].length() > 1) {
            relativeLayout.setVisibility(0);
            TextView textView3 = (TextView) view.findViewById(R.id.tvTafsir);
            textView3.setText(Html.fromHtml(this.Tafsir[i2]));
            textView3.setMovementMethod(LinkMovementMethod.getInstance());
            textView3.setTypeface(this.tfTFS);
            textView3.setTextSize(23.0f);
        } else {
            relativeLayout.setVisibility(8);
            ((TextView) view.findViewById(R.id.tvTafsir)).setText("");
        }
        return view;
    }

    void getSuraFromResourcesToString(int i) {
        KoranResInst koranResInst = KoranResInst.getInstance(this.ctx);
        koranResInst.getTextByNameKey(this.perevodKey, i);
        this.RUS = koranResInst.getTextByNameKey(this.perevodKey, i);
        this.RUS_2 = koranResInst.getTextByNameKey(this.perevod_2Key, i);
        this.Arabic = koranResInst.getTextByNameKey(this.suraKey, i);
        this.Tafsir = koranResInst.getTextByNameKey(this.tafsirKey, i);
    }
}
