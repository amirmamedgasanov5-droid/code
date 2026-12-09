package ing.galgaev.quran.common;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.text.Html;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.mta.tehreer.graphics.TypefaceManager;
import com.mta.tehreer.widget.TLabel;
import com.nex3z.flowlayout.FlowLayout;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.ShowOtherWords;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.database.DB_Local_Timings;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import java.util.Map;

/* loaded from: classes.dex */
public class WordByWordTahrir {
    static final String ARRAY = "array";
    static final String BAG = " \u200f";
    static final String EMPTY = "";
    static final String HIZB = "۞";
    static final String PACKAGE = "ing.galgaev.quran";
    static final String SPACE = " ";
    public static final String STRING_TAB = "    ";
    public static final String UNDERSCORE = "_";
    static final String UNTD = "-";
    static final String UNTD_SYM = "*";
    public static final int WORDS_MUSHAF_AND_TRANS = 3;
    public static final int WORDS_MUSHAF_SIMPLE = 1;
    public static final int WORDS_MUSHAF_TAJVID = 2;
    static final String bsm = "بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ";
    Boolean ArabVisibility;
    Boolean PerevodVisibility;
    private Map<String, String> allWords;
    TLabel ar;
    private int colorArabic;
    private int colorPerevod;
    private String columnNow;
    private Context ctx;
    private final DB_Local_Timings dbWords;
    private int idFontTL;
    float intervalArabic;
    float intervalPerevod;
    private boolean isAddTab;
    private boolean isQFormat;
    private LayoutInflater mInflater;
    private boolean nightRead;
    Boolean pngVisibility;
    private boolean podkrashivat_chitaemoe;
    private final Resources res;
    TextView ru;
    private int rzmArabic;
    private int rzmPerevod;
    private int rzmTahrirArabic;
    SharedPreferences sPref;
    private Typeface shriftArabic;
    private Typeface shriftPerevod;
    private int suraNum;
    private String tableNow;
    String trans;
    View uniLine;
    String verMushaf;
    private int verWordsMushaf;
    private String wordsQRes;
    static final String RES_WORDS_TJVD = DialogMushaf.Mushaf.QW_WORDS_TJVD.key;
    static final String RES_WORDS = DialogMushaf.Mushaf.QW_WORDS.key;
    static final String RES_WORDS_RU = DialogMushaf.Mushaf.QW_WORDS_TRANS.key;
    private boolean isClickWord = true;
    private boolean isTadjwid = true;
    StringBuilder arabWord = new StringBuilder();
    StringBuilder oneRuWord = new StringBuilder();

    public void setWords(FlowLayout flowLayout, final int i, int i2) {
        String[] stringArray = this.res.getStringArray(this.res.getIdentifier(this.wordsQRes + i2 + "_" + i, "array", "ing.galgaev.quran"));
        int length = stringArray.length;
        int i3 = stringArray[0].equals(HIZB) ? 1 : 0;
        if (flowLayout.getChildCount() != 0) {
            for (int i4 = 1; i4 < flowLayout.getChildCount(); i4++) {
                ((RelativeLayout) flowLayout.getChildAt(i4)).setVisibility(8);
            }
        }
        int i5 = 0;
        while (i5 < length) {
            RelativeLayout relativeLayout = (RelativeLayout) flowLayout.getChildAt(i5);
            if (relativeLayout == null) {
                relativeLayout = createWordBox(flowLayout);
            } else {
                relativeLayout.setVisibility(0);
                findTextViews(relativeLayout);
            }
            final int i6 = i5 - i3;
            if (this.isClickWord) {
                this.ar.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.WordByWordTahrir.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        WordByWordTahrir.this.setWordAction(i, i6);
                    }
                });
            }
            this.arabWord.delete(0, Integer.MAX_VALUE);
            this.oneRuWord.delete(0, Integer.MAX_VALUE);
            this.arabWord.append(stringArray[i5]);
            if (i6 != -1) {
                this.oneRuWord.append(this.allWords.get(i2 + "_" + i + "_" + (i6 + 1)));
                while (true) {
                    String str = this.allWords.get(i2 + "_" + i + "_" + ((i5 - i3) + 2));
                    int i7 = i5 + 1;
                    if (i7 < length && str != null && str.indexOf(UNTD_SYM) == 0) {
                        StringBuilder sb = this.arabWord;
                        sb.append(" ");
                        sb.append(stringArray[i7]);
                        StringBuilder sb2 = this.oneRuWord;
                        sb2.append(UNTD);
                        sb2.insert(0, UNTD);
                        i5 = i7;
                    }
                }
            }
            this.arabWord.append(BAG);
            this.ar.setSpanned(Html.fromHtml(this.arabWord.toString()));
            this.ru.setText(this.oneRuWord);
            relativeLayout.setTag("" + i + i6);
            i5++;
        }
    }

    private RelativeLayout createWordBox(FlowLayout flowLayout) {
        RelativeLayout relativeLayout = (RelativeLayout) this.mInflater.inflate(R.layout.poslovnii_tahrir_gravity_cent, (ViewGroup) null);
        findTextViewAndSetParams(relativeLayout);
        flowLayout.addView(relativeLayout);
        return relativeLayout;
    }

    private void findTextViewAndSetParams(RelativeLayout relativeLayout) {
        findTextViews(relativeLayout);
        this.ar.setTextColor(this.colorArabic);
        this.ar.setTextSize(this.rzmTahrirArabic);
        this.ar.setTypeface(TypefaceManager.getTypeface(Integer.valueOf(this.idFontTL)));
        this.ru.setTextColor(this.colorPerevod);
        this.ru.setTextSize(this.rzmPerevod);
        this.ru.setTypeface(this.shriftPerevod);
    }

    private void findTextViews(RelativeLayout relativeLayout) {
        View childAt = relativeLayout.getChildAt(0);
        if (childAt.getId() == R.id.tv_ar_cent) {
            this.ar = (TLabel) childAt;
            this.ru = (TextView) relativeLayout.getChildAt(1);
        } else {
            this.ar = (TLabel) relativeLayout.getChildAt(1);
            this.ru = (TextView) childAt;
        }
    }

    public WordByWordTahrir(Context context, SharedPreferences sharedPreferences, LayoutInflater layoutInflater, int i) {
        this.ctx = context;
        this.res = context.getResources();
        this.mInflater = layoutInflater;
        this.sPref = sharedPreferences;
        this.suraNum = i;
        this.dbWords = new DB_Local_Timings(context);
        this.dbWords.checkAndOpen();
    }

    public void setSuraNum(int i) {
        this.suraNum = i;
        zagruz();
    }

    public int convertSpToPixels(float f) {
        return (int) TypedValue.applyDimension(2, f, this.res.getDisplayMetrics());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public SpannableStringBuilder collectSpanAya(int i, int i2) {
        Resources resources = this.ctx.getResources();
        StringBuilder sb = new StringBuilder();
        sb.append(this.isTadjwid ? RES_WORDS_TJVD : RES_WORDS);
        sb.append(i2);
        sb.append("_");
        sb.append(i);
        String[] stringArray = resources.getStringArray(resources.getIdentifier(sb.toString(), "array", "ing.galgaev.quran"));
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        if (i == 1) {
            if ((i2 != 9) & (i2 != 1)) {
                spannableStringBuilder.append((CharSequence) bsm).append((CharSequence) System.getProperty("line.separator"));
            }
        }
        int i3 = stringArray[0].equals(HIZB) ? 1 : 0;
        for (int i4 = 0; i4 < stringArray.length; i4++) {
            SpannableString spannableString = new SpannableString(this.isTadjwid ? Html.fromHtml(stringArray[i4]) : stringArray[i4]);
            spannableString.setSpan(new VaiSpan(i, i4 - i3, this.colorArabic), 0, spannableString.length(), 16711680);
            spannableStringBuilder.append((CharSequence) spannableString);
            spannableStringBuilder.append((CharSequence) "    ");
        }
        return spannableStringBuilder;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setWordAction(int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(this.ctx, ShowOtherWords.class);
        intent.putExtra("nomerSuri", this.suraNum);
        intent.putExtra("nomerAya", i);
        intent.putExtra("nomerSlova", i2);
        this.ctx.startActivity(intent);
    }

    public void setFontsSizeDynamicly(int i, int i2) {
        this.rzmTahrirArabic = i;
        this.rzmPerevod = i2;
    }

    private class VaiSpan extends ClickableSpan {
        final int color;
        final int nAya;
        final int nWord;

        public VaiSpan(int i, int i2, int i3) {
            this.nAya = i;
            this.nWord = i2;
            this.color = i3;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            Log.d(DB_GBookmarks.LOG_TAG, " tahrir click word" + WordByWordTahrir.this.isClickWord + " word action " + WordByWordTahrir.RES_WORDS + this.nAya + "_" + this.nWord);
            if (WordByWordTahrir.this.isClickWord) {
                WordByWordTahrir.this.setWordAction(this.nAya, this.nWord);
            }
        }

        @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
        public void updateDrawState(TextPaint textPaint) {
            super.updateDrawState(textPaint);
            textPaint.setUnderlineText(false);
            textPaint.setColor(this.color);
        }
    }

    public void zagruz() {
        Log.d(DB_GBookmarks.LOG_TAG, "WordByWord zagruz");
        this.pngVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.PNG_AYA_VIS, false));
        this.ArabVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.ARAB_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.TRANSLATE_VIS, false));
        this.isQFormat = this.sPref.getBoolean("ArabReshapeChb", false);
        this.podkrashivat_chitaemoe = this.sPref.getBoolean("Podkrashivat_za_chtecom", true);
        this.nightRead = this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
        this.isTadjwid = this.sPref.getBoolean("WordsTajweedChb", true);
        this.wordsQRes = this.isTadjwid ? RES_WORDS_TJVD : RES_WORDS;
        this.verMushaf = this.sPref.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_UTHMAN_TJVD.key);
        if (this.verMushaf.contains(DialogMushaf.Mushaf.QW_WORDS.key)) {
            this.verWordsMushaf = 1;
            if (this.verMushaf.equals(DialogMushaf.Mushaf.QW_WORDS_TJVD.key)) {
                this.verWordsMushaf = 2;
            } else if (this.verMushaf.contains(DialogMushaf.Mushaf.QW_WORDS_TRANS.key)) {
                this.verWordsMushaf = 3;
                this.tableNow = DB_Local_Timings.DB_TABLE_RU;
                this.columnNow = DB_Local_Timings.COLUMN_RU;
                if (!this.verMushaf.equals(DialogMushaf.Mushaf.QW_WORDS_TRANS.key) && this.verMushaf.equals(DialogMushaf.Mushaf.QW_WORDS_TRANS_ING.key)) {
                    this.tableNow = DB_Local_Timings.DB_TABLE_ENG;
                    this.columnNow = DB_Local_Timings.COLUMN_ENG;
                }
                this.allWords = this.dbWords.getDoshSuraArray(this.suraNum, this.tableNow, this.columnNow);
            }
        }
        this.trans = "SuraTransliteration";
        this.rzmArabic = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_ARAB, 26);
        this.rzmTahrirArabic = convertSpToPixels(this.rzmArabic);
        this.rzmPerevod = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 15);
        this.colorArabic = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorPerevod = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        this.intervalArabic = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.shriftArabic = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_8);
        this.shriftPerevod = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_PEREVOD, null);
        this.rzmArabic = KoranResInst.convertSpToPixels(this.ctx, this.rzmArabic + 3);
        String string = this.sPref.getString(MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_8);
        KoranResInst.isLongAlifFont(string);
        this.idFontTL = KoranResInst.getInstance(this.ctx).getTahrirFontID(string);
        this.isAddTab = this.sPref.getBoolean("Razdelyat_slova_probelami", true);
        this.isClickWord = this.sPref.getBoolean("Clickable_Word", true);
        Log.d(Log.MY_LOGS, "WordByWord Font " + this.shriftPerevod);
    }
}
