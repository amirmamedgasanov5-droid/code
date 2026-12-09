package app.sakina.reader.adapters;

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
import app.sakina.reader.R;
import app.sakina.reader.screens.BookmarkDialogActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.SharingCopyQuran;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.models.ModelShareQuran;

public class HintAdapterList extends BaseAdapter {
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

    @Override
    public long getItemId(int i) {
        return i;
    }

    public HintAdapterList(Context context, int i, int i2) {
        this.ctx = context;
        this.suraNum = i;
        this.ayaNum = i2;
        getSuraFromResourcesToString(i);
        this.lInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        AppLog.d(BookmarksDb.LOG_TAG, "Arabic.length " + this.Arabic.length);
        AppLog.d(BookmarksDb.LOG_TAG, "ayaNum " + i2);
        AppLog.d(BookmarksDb.LOG_TAG, "getCount()  " + getCount());
        this.tfAr = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.Q_FONT_1);
        this.tfTFS = Typeface.createFromAsset(this.ctx.getAssets(), SettingsFonts.RU_FONT_3);
    }

    @Override
    public int getCount() {
        String[] strArr = this.Arabic;
        int length = strArr.length;
        int i = this.ayaNum;
        if (length - i > 9) {
            return 9;
        }
        return strArr.length - i;
    }

    @Override
    public Object getItem(int i) {
        return Integer.valueOf(i);
    }

    @Override
    public View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = this.lInflater.inflate(R.layout.hint_item_quran, viewGroup, false);
        }
        final int i2 = this.ayaNum + i;
        ((TextView) view.findViewById(R.id.tvNumber)).setText(this.suraNum + ":" + (i2 + 1));
        ((ImageView) view.findViewById(R.id.ic_share)).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view2) {
                new SharingCopyQuran(HintAdapterList.this.ctx, new ModelShareQuran(HintAdapterList.this.suraNum, i2, HintAdapterList.this.suraKey, HintAdapterList.this.Arabic[i2], HintAdapterList.this.perevodKey, HintAdapterList.this.RUS[i2], HintAdapterList.this.tafsirKey, HintAdapterList.this.Tafsir[i2])).shareNow();
            }
        });
        ((ImageView) view.findViewById(R.id.ic_bookmark)).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view2) {
                Intent intent = new Intent();
                intent.setClass(HintAdapterList.this.ctx, BookmarkDialogActivity.class);
                intent.putExtra("nomerSuri", HintAdapterList.this.suraNum);
                intent.putExtra("nomerAya", i2 + 1);
                HintAdapterList.this.ctx.startActivity(intent);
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
        QuranTextProvider koranResInst = QuranTextProvider.getInstance(this.ctx);
        koranResInst.getTextByNameKey(this.perevodKey, i);
        this.RUS = koranResInst.getTextByNameKey(this.perevodKey, i);
        this.RUS_2 = koranResInst.getTextByNameKey(this.perevod_2Key, i);
        this.Arabic = koranResInst.getTextByNameKey(this.suraKey, i);
        this.Tafsir = koranResInst.getTextByNameKey(this.tafsirKey, i);
    }
}
