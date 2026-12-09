package ing.galgaev.quran.common;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Point;
import android.graphics.Typeface;
import android.text.Html;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.util.TypedValue;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.ShowOtherWords;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.database.DB_Local_Timings;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import java.util.Map;

/* loaded from: classes.dex */
public class WordByWord {
    static final String ARRAY = "array";
    static final String PACKAGE = "ing.galgaev.quran";
    public static final String STRING_TAB = "    ";
    public static final String UNDERSCORE = "_";
    static final int WORDS_MUSHAF_AND_TRANS = 3;
    static final int WORDS_MUSHAF_SIMPLE = 1;
    static final int WORDS_MUSHAF_TAJVID = 2;
    static final String bsm = "بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ";
    Boolean ArabVisibility;
    Boolean PerevodVisibility;
    private Map<String, String> allWords;
    TextView ar;
    int colorArabic;
    int colorPerevod;
    private Context ctx;
    DB_Local_Timings dbWords;
    private int disWidth;
    private int indxPlayWord;
    float intervalArabic;
    float intervalPerevod;
    private boolean isAddTab;
    private boolean isClickWord = true;
    boolean isQFormat;
    private LayoutInflater mInflater;
    boolean nightRead;
    Boolean pngVisibility;
    boolean podkrashivat_chitaemoe;
    private final Resources res;
    TextView ru;
    int rzmArabic;
    int rzmPerevod;
    int rzmTahrirArabic;
    SharedPreferences sPref;
    Typeface shriftArabic;
    Typeface shriftPerevod;
    int suraNum;
    String trans;
    String verMushaf;
    int verWordsMushaf;
    static final String RES_WORDS_TJVD = DialogMushaf.Mushaf.QW_WORDS_TJVD.key;
    static final String RES_WORDS = DialogMushaf.Mushaf.QW_WORDS.key;
    static final String RES_WORDS_RU = DialogMushaf.Mushaf.QW_WORDS_TRANS.key;

    public WordByWord(Context context, SharedPreferences sharedPreferences, LayoutInflater layoutInflater, int i) {
        this.ctx = context;
        this.res = context.getResources();
        this.mInflater = layoutInflater;
        this.sPref = sharedPreferences;
        this.suraNum = i;
        Display defaultDisplay = ((Activity) context).getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        this.disWidth = point.x;
        this.dbWords = new DB_Local_Timings(context);
        this.dbWords.checkAndOpen();
    }

    public void setWordIndx(int i, int i2) {
        this.indxPlayWord = i2;
    }

    public SpannableStringBuilder getCollectedText(int i) {
        return getCollectedText(i, null);
    }

    public SpannableStringBuilder getCollectedText(int i, LinearLayout linearLayout) {
        Log.d(DB_GBookmarks.LOG_TAG, "getCollectedText " + i);
        if ((this.verWordsMushaf == 1) | (linearLayout == null)) {
            return collectAyaSimple(i, this.suraNum);
        }
        int i2 = this.verWordsMushaf;
        if (i2 == 2) {
            return collectAyaTJVD(i, this.suraNum);
        }
        if (i2 != 3) {
            return null;
        }
        setWords(linearLayout, i, this.suraNum);
        return null;
    }

    public int convertSpToPixels(float f) {
        return (int) TypedValue.applyDimension(2, f, this.res.getDisplayMetrics());
    }


    private void setTextViewParams(RelativeLayout relativeLayout) {
        findTextView(relativeLayout);
        this.ar.setTextColor(this.colorArabic);
        this.ar.setTextSize(this.rzmArabic);
        this.ar.setTypeface(this.shriftArabic);
        this.ru.setTextColor(this.colorPerevod);
        this.ru.setTextSize(this.rzmPerevod);
        this.ru.setTypeface(this.shriftPerevod);
    }

    private void findTextView(RelativeLayout relativeLayout) {
        this.ar = (TextView) relativeLayout.getChildAt(0);
        if (this.ar.getId() == R.id.tv_ar_cent) {
            this.ru = (TextView) relativeLayout.getChildAt(1);
        } else {
            this.ru = this.ar;
            this.ar = (TextView) relativeLayout.getChildAt(1);
        }
    }

    /** Строит строки «слово за словом»: арабское слово с переводом под ним. */
    public void setWords(LinearLayout linearLayout, int i, int i2) {
        if (this.pngVisibility != null && this.pngVisibility.booleanValue()) {
            setBihindPicWordsLinLay(linearLayout, i, i2);
            return;
        }
        linearLayout.removeAllViews();
        String[] stringArray = this.res.getStringArray(this.res.getIdentifier(RES_WORDS + i2 + "_" + i, "array", "ing.galgaev.quran"));
        LinearLayout createRow = createRow();
        int i3 = 0;
        for (int i4 = 0; i4 < stringArray.length; i4++) {
            final int wordIndex = i4;
            final int ayaNumber = i;
            RelativeLayout relativeLayout = (RelativeLayout) this.mInflater.inflate(R.layout.poslovnii_gravity_cent, (ViewGroup) null);
            setTextViewParams(relativeLayout);
            this.ar.setText(Html.fromHtml(stringArray[i4]));
            String str = this.allWords != null ? this.allWords.get(i2 + "_" + i + "_" + (i4 + 1)) : null;
            this.ru.setText(str == null ? "" : str);
            if (this.isClickWord) {
                relativeLayout.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.WordByWord.6
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        WordByWord.this.setWordAction(ayaNumber, wordIndex);
                    }
                });
            }
            relativeLayout.measure(0, 0);
            int measuredWidth = i3 + relativeLayout.getMeasuredWidth();
            if (measuredWidth >= this.disWidth) {
                linearLayout.addView(createRow);
                measuredWidth = relativeLayout.getMeasuredWidth();
                createRow = createRow();
            }
            i3 = measuredWidth;
            createRow.addView(relativeLayout);
        }
        linearLayout.addView(createRow);
    }

    private LinearLayout createRow() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setPadding(0, 30, 0, 30);
        return linearLayout;
    }

    public void setBihindPicWordsLinLay(LinearLayout linearLayout, final int i, int i2) {
        String str;
        String str2;
        String str3;
        ImageView imageView;
        TextView textView;
        int i3;
        int i4;
        TextView textView2;
        int i5;
        ImageView imageView2;
        LinearLayout linearLayout2;
        int i6 = i2;
        Resources resources = this.res;
        StringBuilder sb = new StringBuilder();
        sb.append(RES_WORDS);
        sb.append(i6);
        String str4 = "_";
        sb.append("_");
        sb.append(i);
        String str5 = "ing.galgaev.quran";
        int length = this.res.getStringArray(resources.getIdentifier(sb.toString(), "array", "ing.galgaev.quran")).length;
        int childCount = linearLayout.getChildCount();
        String str6 = "raw";
        String str7 = "a";
        String str8 = DB_GBookmarks.LOG_TAG;
        if (childCount == 0) {
            LinearLayout createRow = createRow();
            int i7 = 0;
            int i8 = 0;
            while (i7 < length) {
                StringBuilder sb2 = new StringBuilder();
                sb2.append("a");
                sb2.append(this.suraNum);
                sb2.append("_");
                sb2.append(i);
                sb2.append("_");
                int i9 = i7 + 1;
                sb2.append(i9);
                String sb3 = sb2.toString();
                Log.d(str8, " adr =  " + sb3);
                String str9 = this.allWords.get(i6 + "_" + i + "_" + i9);
                this.allWords.get(i6 + "_" + i + "_" + (i7 + 2));
                Bitmap decodeStream = BitmapFactory.decodeStream(this.ctx.getResources().openRawResource(this.ctx.getResources().getIdentifier(sb3, "raw", "ing.galgaev.quran")));
                RelativeLayout relativeLayout = (RelativeLayout) this.mInflater.inflate(R.layout.poslovnii_gravity_picz_cent, (ViewGroup) null);
                ImageView imageView3 = (ImageView) relativeLayout.findViewById(R.id.tv_ar_cent);
                TextView textView3 = (TextView) relativeLayout.findViewById(R.id.tv_trans_cent);
                String str10 = str8;
                textView3.setTextColor(this.colorPerevod);
                textView3.setTextSize(this.rzmPerevod);
                textView3.setTypeface(this.shriftPerevod);
                final int clickedWord7 = i7;
                if (this.isClickWord) {
                    imageView3.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.WordByWord.4
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            WordByWord.this.setWordAction(i, clickedWord7);
                        }
                    });
                }
                imageView3.setImageBitmap(decodeStream);
                textView3.setText(str9);
                relativeLayout.measure(0, 0);
                int measuredWidth = i8 + relativeLayout.getMeasuredWidth();
                if (measuredWidth >= this.disWidth) {
                    linearLayout.addView(createRow);
                    measuredWidth = relativeLayout.getMeasuredWidth();
                    linearLayout2 = createRow();
                } else {
                    linearLayout2 = createRow;
                }
                i8 = measuredWidth;
                linearLayout2.addView(relativeLayout);
                createRow = linearLayout2;
                i7 = i9;
                str8 = str10;
            }
            linearLayout.addView(createRow);
            return;
        }
        String str11 = DB_GBookmarks.LOG_TAG;
        LinearLayout linearLayout3 = (LinearLayout) linearLayout.getChildAt(0);
        for (int i10 = 0; i10 < linearLayout.getChildCount(); i10++) {
            LinearLayout linearLayout4 = (LinearLayout) linearLayout.getChildAt(i10);
            if (i10 != 0) {
                linearLayout4.setVisibility(8);
            }
            for (int i11 = 1; i11 < linearLayout4.getChildCount(); i11++) {
                ((RelativeLayout) linearLayout4.getChildAt(i11)).setVisibility(8);
            }
        }
        int i12 = 0;
        int i13 = 0;
        int i14 = 0;
        int i15 = 0;
        TextView textView4 = null;
        while (i12 < length) {
            Resources resources2 = this.ctx.getResources();
            StringBuilder sb4 = new StringBuilder();
            sb4.append(str7);
            int i16 = length;
            sb4.append(this.suraNum);
            sb4.append(str4);
            sb4.append(i);
            sb4.append(str4);
            int i17 = i12 + 1;
            sb4.append(i17);
            Bitmap decodeStream2 = BitmapFactory.decodeStream(this.ctx.getResources().openRawResource(resources2.getIdentifier(sb4.toString(), str6, str5)));
            String str12 = str5;
            String str13 = this.allWords.get(i6 + str4 + i + str4 + i17);
            Map<String, String> map = this.allWords;
            StringBuilder sb5 = new StringBuilder();
            sb5.append(i6);
            sb5.append(str4);
            sb5.append(i);
            sb5.append(str4);
            String str14 = str6;
            sb5.append(i12 + 2);
            map.get(sb5.toString());
            String str15 = this.allWords.get(i6 + str4 + i + str4 + i12);
            RelativeLayout relativeLayout2 = (RelativeLayout) linearLayout3.getChildAt(i13);
            int i18 = i13 + 1;
            if (relativeLayout2 == null) {
                relativeLayout2 = (RelativeLayout) this.mInflater.inflate(R.layout.poslovnii_gravity_picz_cent, (ViewGroup) null);
                imageView = (ImageView) relativeLayout2.findViewById(R.id.tv_ar_cent);
                textView = (TextView) relativeLayout2.findViewById(R.id.tv_trans_cent);
                str = str4;
                StringBuilder sb6 = new StringBuilder();
                str2 = str7;
                sb6.append(" СОЗДАЛ НОВЫЙ БОКС ");
                sb6.append(i12);
                str3 = str11;
                Log.d(str3, sb6.toString());
                textView.setTextColor(this.colorPerevod);
                textView.setTextSize(this.rzmPerevod);
                textView.setTypeface(this.shriftPerevod);
                linearLayout3.addView(relativeLayout2);
            } else {
                str = str4;
                str2 = str7;
                str3 = str11;
                relativeLayout2.setVisibility(0);
                imageView = (ImageView) relativeLayout2.findViewById(R.id.tv_ar_cent);
                textView = (TextView) relativeLayout2.findViewById(R.id.tv_trans_cent);
            }
            StringBuilder sb7 = new StringBuilder();
            LinearLayout linearLayout5 = linearLayout3;
            sb7.append(" коробка ");
            sb7.append(i12);
            Log.d(str3, sb7.toString());
            final int clickedWord12 = i12;
            if (this.isClickWord) {
                imageView.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.WordByWord.5
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        WordByWord.this.setWordAction(i, clickedWord12);
                    }
                });
            }
            imageView.setImageBitmap(decodeStream2);
            textView.setText(str13);
            relativeLayout2.measure(0, 0);
            int measuredWidth2 = i14 + relativeLayout2.getMeasuredWidth();
            StringBuilder sb8 = new StringBuilder();
            sb8.append("Аят ");
            sb8.append(i);
            sb8.append(" Поле ");
            int i19 = i15 + 1;
            sb8.append(i19);
            TextView textView5 = textView;
            sb8.append(" Ширина ");
            sb8.append(measuredWidth2);
            sb8.append("  ");
            sb8.append(str13);
            Log.d(str3, sb8.toString());
            if (measuredWidth2 >= this.disWidth) {
                relativeLayout2.setVisibility(8);
                LinearLayout linearLayout6 = (LinearLayout) linearLayout.getChildAt(i19);
                StringBuilder sb9 = new StringBuilder();
                sb9.append(" Строка под номером ");
                sb9.append(i19);
                sb9.append("  = ");
                sb9.append(linearLayout6 == null);
                sb9.append("  ");
                sb9.append(str13);
                Log.d(str3, sb9.toString());
                if (linearLayout6 == null) {
                    linearLayout6 = createRow();
                    linearLayout.addView(linearLayout6);
                    i5 = 0;
                } else {
                    i5 = 0;
                    linearLayout6.setVisibility(0);
                }
                relativeLayout2 = (RelativeLayout) linearLayout6.getChildAt(i5);
                if (relativeLayout2 == null) {
                    RelativeLayout relativeLayout3 = (RelativeLayout) this.mInflater.inflate(R.layout.poslovnii_gravity_picz_cent, (ViewGroup) null);
                    imageView2 = (ImageView) relativeLayout3.findViewById(R.id.tv_ar_cent);
                    TextView textView6 = (TextView) relativeLayout3.findViewById(R.id.tv_trans_cent);
                    Log.d(str3, " ***************** СОЗДАЛ НОВЫЙ БОКС " + i12);
                    textView6.setTextColor(this.colorPerevod);
                    textView6.setTextSize((float) this.rzmPerevod);
                    textView6.setTypeface(this.shriftPerevod);
                    linearLayout6.addView(relativeLayout3);
                    textView2 = textView6;
                    relativeLayout2 = relativeLayout3;
                } else {
                    relativeLayout2.setVisibility(0);
                    imageView2 = (ImageView) relativeLayout2.findViewById(R.id.tv_ar_cent);
                    textView2 = (TextView) relativeLayout2.findViewById(R.id.tv_trans_cent);
                }
                Log.d(str3, " коробка " + i12);
                if (this.isClickWord) {
                    imageView2.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.WordByWord.6
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            WordByWord.this.setWordAction(i, clickedWord12);
                        }
                    });
                }
                imageView2.setImageBitmap(decodeStream2);
                textView2.setText(str13);
                relativeLayout2.measure(0, 0);
                i4 = relativeLayout2.getMeasuredWidth() + 0;
                linearLayout5 = linearLayout6;
                i15 = i19;
                i3 = 1;
            } else {
                i3 = i18;
                i4 = measuredWidth2;
                textView2 = textView5;
            }
            if (str13.length() != 1 || str13.indexOf("*") == -1) {
                textView4 = textView2;
            } else {
                textView4.setText(str15);
                relativeLayout2.setVisibility(8);
            }
            i6 = i2;
            i14 = i4;
            i13 = i3;
            length = i16;
            linearLayout3 = linearLayout5;
            str5 = str12;
            i12 = i17;
            str6 = str14;
            str4 = str;
            str11 = str3;
            str7 = str2;
        }
    }

    public SpannableStringBuilder collectAyaTJVD(int i, int i2) {
        Resources resources = this.ctx.getResources();
        String[] stringArray = resources.getStringArray(resources.getIdentifier(RES_WORDS_TJVD + i2 + "_" + i, "array", "ing.galgaev.quran"));
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        if (i == 1) {
            if ((i2 != 1) & (i2 != 9)) {
                spannableStringBuilder.append((CharSequence) bsm).append((CharSequence) System.getProperty("line.separator"));
            }
        }
        for (int i3 = 0; i3 < stringArray.length; i3++) {
            SpannableString spannableString = new SpannableString(Html.fromHtml(stringArray[i3]));
            spannableString.setSpan(new VaiSpan(i, i3, this.colorArabic), 0, spannableString.length(), 16711680);
            spannableStringBuilder.append((CharSequence) spannableString);
            spannableStringBuilder.append((CharSequence) "    ");
        }
        return spannableStringBuilder;
    }

    public SpannableStringBuilder collectAyaSimple(int i, int i2) {
        Resources resources = this.ctx.getResources();
        String[] stringArray = resources.getStringArray(resources.getIdentifier(RES_WORDS + i2 + "_" + i, "array", "ing.galgaev.quran"));
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        if (i == 1) {
            if ((i2 != 1) & (i2 != 9)) {
                spannableStringBuilder.append((CharSequence) bsm).append((CharSequence) System.getProperty("line.separator"));
            }
        }
        for (int i3 = 0; i3 < stringArray.length; i3++) {
            SpannableString spannableString = new SpannableString(stringArray[i3]);
            spannableString.setSpan(new VaiSpan(i, i3, this.colorArabic), 0, stringArray[i3].length(), 16711680);
            spannableStringBuilder.append((CharSequence) spannableString);
            spannableStringBuilder.append((CharSequence) "    ");
        }
        return spannableStringBuilder;
    }

    public void setWordAction(int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(this.ctx, ShowOtherWords.class);
        intent.putExtra("nomerSuri", this.suraNum);
        intent.putExtra("nomerAya", i);
        intent.putExtra("nomerSlova", i2);
        this.ctx.startActivity(intent);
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
            if (WordByWord.this.isClickWord) {
                WordByWord.this.setWordAction(this.nAya, this.nWord);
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
        String str;
        String str2;
        Log.d(DB_GBookmarks.LOG_TAG, "WordByWord zagruz");
        this.pngVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.PNG_AYA_VIS, false));
        this.ArabVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.ARAB_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.TRANSLATE_VIS, false));
        this.isQFormat = this.sPref.getBoolean("ArabReshapeChb", false);
        this.podkrashivat_chitaemoe = this.sPref.getBoolean("Podkrashivat_za_chtecom", true);
        this.nightRead = this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
        this.verMushaf = this.sPref.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_UTHMAN_TJVD.key);
        if (this.verMushaf.contains(DialogMushaf.Mushaf.QW_WORDS.key)) {
            this.verWordsMushaf = 1;
            if (this.verMushaf.equals(DialogMushaf.Mushaf.QW_WORDS_TJVD.key)) {
                this.verWordsMushaf = 2;
            } else if (this.verMushaf.contains(DialogMushaf.Mushaf.QW_WORDS_TRANS.key)) {
                this.verWordsMushaf = 3;
                if (!this.verMushaf.equals(DialogMushaf.Mushaf.QW_WORDS_TRANS.key) && this.verMushaf.equals(DialogMushaf.Mushaf.QW_WORDS_TRANS_ING.key)) {
                    str = DB_Local_Timings.DB_TABLE_ENG;
                    str2 = DB_Local_Timings.COLUMN_ENG;
                } else {
                    str = DB_Local_Timings.DB_TABLE_RU;
                    str2 = DB_Local_Timings.COLUMN_RU;
                }
                this.allWords = this.dbWords.getDoshSuraArray(this.suraNum, str, str2);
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
        this.shriftArabic = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_1);
        this.shriftPerevod = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_PEREVOD, null);
        this.isAddTab = this.sPref.getBoolean("Razdelyat_slova_probelami", true);
        this.isClickWord = this.sPref.getBoolean("Clickable_Word", true);
        Log.d(Log.MY_LOGS, "WordByWord Font " + this.shriftPerevod);
    }
}
