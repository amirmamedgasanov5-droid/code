package app.sakina.reader.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.text.Html;
import android.text.method.LinkMovementMethod;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.widget.NestedScrollView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import app.sakina.reader.R;
import app.sakina.reader.screens.AzkarUserContentActivity;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.PreferenceFavoritesCommon;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.storage.UserDuaDb;
import app.sakina.reader.transfer.TimingIn;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;
import app.sakina.reader.models.ModelDua;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.regex.Pattern;

public class AzkarUserPageObjectAdapter extends PagerAdapter {
    static final String ARABIC = "Arabic";
    static final String ARRAY = "array";
    public static final String DEF_BACK = "back_24";
    static final String DIVIDER = "Divider";
    static final int MIN_LENGHT_DUA = 5;
    static final String PACKAGE = "app.sakina.reader";
    static final String PEREVOD = "Perevod";
    static final String RAZBIVKA = "_razbivka";
    static final String TRANSCRIPT = "Transcrip";
    private TextView chapter;
    private int colorArabic;
    private int colorPerevod;
    private int colorTranscript;
    private Context ctx;
    private final UserDuaDb db_user_dua;
    private float intervalArabic;
    private float intervalPerevod;
    private float intervalTranscript;
    private boolean isPerviiAyatKoranRes;
    boolean isShowOnlyStars;
    private Boolean isVisibleArabic;
    private Boolean isVisiblePerevod;
    private Boolean isVisibleTransliteration;
    private LinearLayout llMain;
    private View mCurrentView;
    private LayoutInflater mInflater;
    int posBuffer;
    private Resources res;
    QuranTextProvider resInst;
    private int rzmArabic;
    private int rzmPerevod;
    private int rzmTranscript;
    SharedPreferences sPref;
    private Typeface shriftArabic;
    private Typeface shriftPerevod;
    private Typeface shriftTranscript;
    ViewPager standartPager;
    Set<String> stars;
    int[] starsINT;
    private PreferenceFavoritesCommon starsPref;
    List<ModelDua> userDuas;
    private boolean zdesDelitelyaPerevodNeNado;
    private final String abzac = "&nbsp;&nbsp;&nbsp;";
    private String RES_ADD_DUA_NAME = "krepost_more_dua";
    boolean isDbMode = false;

    public AzkarUserPageObjectAdapter(Context context, boolean z) {
        AppLog.d(BookmarksDb.LOG_TAG, "Krepost Создан KrepostObjectAdapter");
        this.ctx = context;
        this.db_user_dua = new UserDuaDb(this.ctx);
        this.userDuas = new ArrayList();
        if (this.isDbMode) {
            this.userDuas.addAll(this.db_user_dua.query().getAllDua("dua_status = ? OR dua_status = ?", new String[]{Integer.toString(1), Integer.toString(0)}, UserDuaDb.DUA_COL_DATE));
        } else {
            makeInnerList(this.RES_ADD_DUA_NAME);
        }
        this.isShowOnlyStars = z;
        this.sPref = context.getSharedPreferences(AzkarUserContentActivity.PREF_ADD_DUA, 0);
        this.starsPref = new PreferenceFavoritesCommon(this.ctx, AzkarUserContentActivity.PREF_ADD_DUA);
        this.resInst = QuranTextProvider.getInstance(this.ctx);
        zagruz();
        this.standartPager = (ViewPager) ((Activity) this.ctx).findViewById(R.id.common_pager);
    }

    private void makeInnerList(String str) {
        this.res = this.ctx.getResources();
        int intValue = Integer.valueOf(this.res.getStringArray(this.res.getIdentifier(str + "_design", "array", "app.sakina.reader"))[1]).intValue();
        int i = 0;
        while (i <= intValue) {
            StringBuilder sb = new StringBuilder();
            sb.append(str);
            i++;
            sb.append(i);
            AppLog.d(BookmarksDb.LOG_TAG, sb.toString());
            String[] stringArray = this.res.getStringArray(this.res.getIdentifier(str + i, "array", "app.sakina.reader"));
            ModelDua modelDua = new ModelDua();
            modelDua.setTitle(stringArray[0]);
            modelDua.setPerevod(stringArray[1]);
            modelDua.setArabic(stringArray[2]);
            modelDua.setTransliteration(stringArray[3]);
            modelDua.setComment(stringArray[4]);
            this.userDuas.add(modelDua);
        }
    }

    private void makeInnerResText() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < this.userDuas.size(); i++) {
            AppLog.d(BookmarksDb.LOG_TAG, "Krepost userDuas " + i);
            ModelDua modelDua = this.userDuas.get(i);
            sb.append("<string-array name=\"krepost_more_dua");
            sb.append(modelDua.getTitle());
            sb.append("\">");
            sb.append(System.getProperty("line.separator"));
            sb.append("<item>");
            sb.append(modelDua.getTitle());
            sb.append("</item>");
            sb.append(System.getProperty("line.separator"));
            sb.append("<item><![CDATA[");
            sb.append(modelDua.getPerevod());
            sb.append("]]></item>");
            sb.append(System.getProperty("line.separator"));
            sb.append("<item>");
            sb.append(modelDua.getArabic());
            sb.append("</item>");
            sb.append(System.getProperty("line.separator"));
            sb.append("<item><![CDATA[");
            sb.append(modelDua.getTransliteration());
            sb.append("]]></item>");
            sb.append(System.getProperty("line.separator"));
            sb.append("<item><![CDATA[");
            sb.append(modelDua.getComment());
            sb.append("]]></item>");
            sb.append("</string-array>");
            sb.append(System.getProperty("line.separator"));
            sb.append(System.getProperty("line.separator"));
        }
        TimingIn.writeToFile(this.ctx, sb.toString());
    }

    @Override
    public int getCount() {
        int[] iArr;
        if (this.isShowOnlyStars && (iArr = this.starsINT) != null && iArr.length > 0) {
            return iArr.length;
        }
        return this.userDuas.size();
    }

    @Override
    public void notifyDataSetChanged() {
        AppLog.d(BookmarksDb.LOG_TAG, "Krepost notifyDataSetChanged");
        super.notifyDataSetChanged();
    }

    @Override
    public int getItemPosition(Object obj) {
        return super.getItemPosition(obj);
    }

    @Override
    public boolean isViewFromObject(View view, Object obj) {
        return view == ((NestedScrollView) obj);
    }

    @Override
    public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
        ((ViewPager) viewGroup).removeView((NestedScrollView) obj);
    }

    @Override
    public Object instantiateItem(ViewGroup viewGroup, int i) {
        int[] iArr;
        this.mInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        View inflate = this.mInflater.inflate(R.layout.krepost_main_text_sobirai, viewGroup, false);
        this.posBuffer = i;
        if (this.isShowOnlyStars && (iArr = this.starsINT) != null && iArr.length > 0) {
            this.posBuffer = iArr[i];
        }
        inflate.setTag("myPage" + i);
        this.llMain = (LinearLayout) inflate.findViewById(R.id.KrepostSobiratelLinLay);
        this.chapter = (TextView) inflate.findViewById(R.id.tv_krrepost_chapter);
        ((LinearLayout) inflate.findViewById(R.id.LinLayBackground)).setBackgroundResource(this.ctx.getResources().getIdentifier(this.sPref.getString(QuickBackgroundActivity.KEY_FON, "back_24"), "drawable", "app.sakina.reader"));
        dobavit(this.posBuffer);
        ((ViewPager) viewGroup).addView(inflate);
        return inflate;
    }

    public static boolean checkWithRegExp(String str) {
        return Pattern.compile("-?\\d+").matcher(str).matches();
    }

    private void dobavit(int i) {
        ModelDua modelDua = this.userDuas.get(i);
        addTitle(modelDua, i);
        if (this.isVisiblePerevod.booleanValue()) {
            addPerevodDua(modelDua);
        }
        if (this.isVisibleArabic.booleanValue()) {
            addArabicDua(modelDua, i);
        }
        if (this.isVisibleTransliteration.booleanValue()) {
            addTransliterationDua(modelDua, i);
        }
        addCommentDua(modelDua, i);
    }

    private void addCommentDua(ModelDua modelDua, int i) {
        if (modelDua.getComment().length() < 5) {
            return;
        }
        dividerComment();
        View inflate = this.mInflater.inflate(R.layout.krepost_text_perevod, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_content_perevod);
        textView.setTextColor(this.colorPerevod);
        textView.setTextSize(this.rzmPerevod);
        textView.setTypeface(this.shriftPerevod);
        textView.setLineSpacing(0.0f, this.intervalPerevod);
        textView.setText(Html.fromHtml("&nbsp;&nbsp;&nbsp;" + modelDua.getComment()));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
    }

    private void addTitle(ModelDua modelDua, int i) {
        if (this.stars.contains(String.valueOf(i))) {
            this.chapter.setBackgroundResource(R.drawable.krepost_zagolovok_main_star);
        }
        this.chapter.setText(Html.fromHtml(modelDua.getTitle() + "<br/>"));
    }

    private String makeZogolovok(int[] iArr) {
        int i = iArr[0] + 1;
        int i2 = iArr[1];
        int i3 = iArr[2];
        int i4 = iArr[3];
        return ("<h4>" + this.ctx.getResources().getStringArray(R.array.krepost_chapters)[i2] + "</h4>") + ("<br/><b>Глава № " + (i2 + 1) + "</b>") + ("<br/>" + i3 + " дуа' из " + i4 + " в этой главе") + ("<br/><i>Общий номер дуа' - <big>" + i + "</big></i>");
    }

    private void addPerevodDua(ModelDua modelDua) {
        if (modelDua.getPerevod().length() < 5) {
            return;
        }
        View inflate = this.mInflater.inflate(R.layout.krepost_text_perevod, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_content_perevod);
        textView.setTextColor(this.colorPerevod);
        textView.setTextSize(this.rzmPerevod);
        textView.setTypeface(this.shriftPerevod);
        textView.setLineSpacing(0.0f, this.intervalPerevod);
        textView.setText(Html.fromHtml("&nbsp;&nbsp;&nbsp;" + modelDua.getPerevod()));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
        if (this.isVisibleArabic.booleanValue() || this.isVisibleTransliteration.booleanValue()) {
            if ((modelDua.getArabic().length() > 5) || (modelDua.getTransliteration().length() > 5)) {
                divider();
            }
        }
    }

    private void addArabicDua(ModelDua modelDua, int i) {
        if (modelDua.getArabic().length() < 5) {
            return;
        }
        View inflate = this.mInflater.inflate(R.layout.krepost_pager_text_arabic, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_content_arabic);
        textView.setTextColor(this.colorArabic);
        textView.setTextSize(this.rzmArabic);
        textView.setTypeface(this.shriftArabic);
        textView.setLineSpacing(0.0f, this.intervalArabic);
        textView.setText(Html.fromHtml(modelDua.getArabic()));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
        if (!this.isVisibleTransliteration.booleanValue() || modelDua.getTransliteration().length() <= 5) {
            return;
        }
        divider();
    }

    private void addTransliterationDua(ModelDua modelDua, int i) {
        if (modelDua.getTransliteration().length() < 5) {
            return;
        }
        View inflate = this.mInflater.inflate(R.layout.krepost_text_transcript, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_content_transcript);
        textView.setTextColor(this.colorTranscript);
        textView.setTextSize(this.rzmTranscript);
        textView.setTypeface(this.shriftTranscript);
        textView.setLineSpacing(0.0f, this.intervalTranscript);
        textView.setText(Html.fromHtml("&nbsp;&nbsp;&nbsp;" + modelDua.getTransliteration()));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
    }

    private void dobavitKoran(String str) {
        View inflate = this.mInflater.inflate(R.layout.krepost_quran_one_aya_item, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        this.resInst.str_numSURA_z_numAYA(str);
        TextView textView = (TextView) inflate.findViewById(R.id.zagolovok);
        if (this.isPerviiAyatKoranRes) {
            String str2 = QuranTextProvider.getInstance(this.ctx).getSursTitles_Transliteration()[this.resInst.getSuraPos() - 1];
            String str3 = QuranTextProvider.getInstance(this.ctx).getSursTitles_Perevod()[this.resInst.getSuraPos() - 1];
            if (this.resInst.getAyaIndex() > 0) {
                textView.setText(Html.fromHtml("<b>" + str2 + " - " + str3 + " : " + this.resInst.getAyaNum() + "</b>"));
            } else {
                textView.setText(Html.fromHtml("<b>" + str2 + " - " + str3 + "</b>"));
            }
            this.isPerviiAyatKoranRes = false;
        } else {
            textView.setVisibility(8);
            dividerTransperent();
        }
        TextView textView2 = (TextView) inflate.findViewById(R.id.tvArabicAyaName);
        textView2.setTextColor(this.colorArabic);
        textView2.setTextSize(this.rzmArabic);
        textView2.setTypeface(this.shriftArabic);
        textView2.setLineSpacing(0.0f, this.intervalArabic);
        textView2.setText(Html.fromHtml(this.resInst.getStringARABIC(false)));
        TextView textView3 = (TextView) inflate.findViewById(R.id.tvPerevodAyaName);
        textView3.setTextColor(this.colorPerevod);
        textView3.setTextSize(this.rzmPerevod);
        textView3.setTypeface(this.shriftPerevod, 1);
        textView3.setLineSpacing(0.0f, this.intervalPerevod);
        textView3.setText(Html.fromHtml("\r" + this.resInst.getStringPEREVOD()));
        inflate.setTag(this.resInst.getSuraPos() + "," + this.resInst.getAyaIndex());
        inflate.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                String obj = view.getTag().toString();
                int indexOf = obj.indexOf(",");
                new StartQuranMode(AzkarUserPageObjectAdapter.this.ctx, Integer.parseInt(obj.substring(0, indexOf)), Integer.parseInt(obj.substring(indexOf + 1, obj.length())), true);
            }
        });
        this.llMain.addView(inflate, layoutParams);
    }

    private void divider() {
        this.llMain.addView(this.mInflater.inflate(R.layout.divider_base, (ViewGroup) null));
    }

    private void BOLD_divider() {
        this.llMain.addView(this.mInflater.inflate(R.layout.divider, (ViewGroup) null));
    }

    private void Shalt_divider() {
        this.llMain.addView(this.mInflater.inflate(R.layout.divider_shalt, (ViewGroup) null));
    }

    private void dividerTransperent() {
        ImageView imageView = new ImageView(this.ctx);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 1);
        layoutParams.setMargins(10, 10, 10, 10);
        imageView.setLayoutParams(layoutParams);
        imageView.setBackgroundColor(436207616);
        this.llMain.addView(imageView);
    }

    private void dividerComment() {
        this.llMain.addView(this.mInflater.inflate(R.layout.divider_comment, (ViewGroup) null));
    }

    @Override
    public void setPrimaryItem(ViewGroup viewGroup, int i, Object obj) {
        this.mCurrentView = (View) obj;
    }

    private String[] getShare_forPager() {
        String replace = getTextFromPager((ViewGroup) this.mCurrentView, new StringBuilder()).replace("◢", "").replace("▲", "");
        AppLog.d(BookmarksDb.LOG_TAG, replace);
        return new String[]{"Азкар", replace, "Поделиться - Ду'а"};
    }

    public String getTextFromPager(ViewGroup viewGroup, StringBuilder sb) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof TextView) {
                TextView textView = (TextView) childAt;
                if (textView.getId() != R.id.zagolovok) {
                    sb.append(textView.getText().toString() + "\n \n");
                } else if (textView.getVisibility() == 0) {
                    sb.append(textView.getText().toString().toUpperCase() + "\n \n");
                }
            } else if (childAt instanceof ViewGroup) {
                getTextFromPager((ViewGroup) childAt, sb);
            }
        }
        return sb.toString();
    }

    public void changeVISIBILITY() {
        zagruz();
    }

    public void zagruz() {
        AppLog.d(BookmarksDb.LOG_TAG, "KrepostUserAdapter zagruz");
        this.isVisibleTransliteration = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.TAFSIR_VIS, true));
        this.isVisibleArabic = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.ARAB_VIS, true));
        this.isVisiblePerevod = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.TRANSLATE_VIS, true));
        this.stars = this.starsPref.getStarsPagesSet();
        this.starsINT = this.starsPref.getStarsPagesNums();
        this.rzmArabic = this.sPref.getInt(SettingsFonts.SIZE_KEY_ARAB, 21);
        this.rzmPerevod = this.sPref.getInt(SettingsFonts.SIZE_KEY_PEREVOD, 17);
        this.rzmTranscript = this.sPref.getInt(SettingsFonts.SIZE_KEY_TAFSIR, 16);
        this.colorArabic = this.sPref.getInt(SettingsFonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorPerevod = this.sPref.getInt(SettingsFonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorTranscript = this.sPref.getInt(SettingsFonts.COLOR_KEY_TAFSIR, ThemeFontsConfig.DAY_FONT_COLOR);
        this.intervalArabic = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.intervalTranscript = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_TAFSIR, 10) / 10.0f;
        this.shriftArabic = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_1);
        this.shriftPerevod = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_PEREVOD, null);
        this.shriftTranscript = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_TAFSIR, null);
    }

    private String addLink(int i, int i2) {
        return String.format(" <a href=\"sura-activity://list_quran?sura=%d&aya=%d\"><small>(%d)</small></a> ", Integer.valueOf(i), Integer.valueOf(i2), Integer.valueOf(i2));
    }
}
