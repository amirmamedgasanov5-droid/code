package app.sakina.reader.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.media.MediaPlayer;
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
import app.sakina.reader.text.TypefaceManager;
import app.sakina.reader.text.TLabel;
import app.sakina.reader.R;
import app.sakina.reader.screens.NamesActivity;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;

public class NamesPageObjectAdapter extends PagerAdapter {
    public static final String DEF_BACKGROUND = "back_8";
    static final String PACKAGE = "app.sakina.reader";
    private Boolean ArabVisibility;
    private Boolean PerevodVisibility;
    private String TAG_NAME_START = CommonPageObjectAdapter.TAG_NAME_START;
    private Boolean TranscriptVisibility;
    private String[] arabNames;
    private int colorArabic;
    private int colorPerevod;
    private Context ctx;
    private int idBackground;
    private int idFontTL;
    String imenaNaStr;
    private float intervalArabic;
    private float intervalPerevod;
    private boolean isAlifLong;
    float lastFingers_Y;
    private LinearLayout linLayContent;
    private LinearLayout linLay_shapka;
    private View mCurView;
    private LayoutInflater mInflater;
    private final ViewPager mViewPager;
    private int[] namesCount;
    int nowPos;
    QuranTextProvider res;
    private String[] ruNames;
    private int rzmArabic;
    private int rzmArabicQuran;
    private int rzmPerevod;
    SharedPreferences sPref;
    private Typeface shriftArabic;
    private Typeface shriftPerevod;
    private Typeface tfAR;
    private Typeface tfRU;
    private Typeface tfTRANS;
    private String[] transcNames;
    private int txtOtstup;

    public NamesPageObjectAdapter(Context context, int[] iArr, String[] strArr, String[] strArr2, String[] strArr3) {
        this.ctx = context;
        this.namesCount = iArr;
        this.arabNames = strArr;
        this.ruNames = strArr2;
        this.transcNames = strArr3;
        this.sPref = context.getSharedPreferences(NamesActivity.NAMES, 0);
        this.res = QuranTextProvider.getInstance(this.ctx);
        zagruz();
        this.tfAR = Typeface.createFromAsset(this.ctx.getAssets(), "fonts/Quran_3.ttf");
        this.tfRU = Typeface.createFromAsset(this.ctx.getAssets(), "fonts/RLight.ttf");
        this.tfTRANS = Typeface.createFromAsset(this.ctx.getAssets(), "fonts/RBold.ttf");
        this.mViewPager = (ViewPager) ((Activity) this.ctx).findViewById(R.id.common_pager);
    }

    @Override
    public int getCount() {
        return this.namesCount.length;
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
        this.mInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        View inflate = this.mInflater.inflate(R.layout.names_discr_sobiratel, viewGroup, false);
        inflate.setTag(this.TAG_NAME_START + i);
        this.linLay_shapka = (LinearLayout) inflate.findViewById(R.id.namesLinLayShapka);
        this.linLayContent = (LinearLayout) inflate.findViewById(R.id.namesSobiratelLinLay);
        setLinLayMargins(this.txtOtstup);
        ((LinearLayout) inflate.findViewById(R.id.namesLinLayBackground)).setBackgroundResource(this.idBackground);
        dobavitImena(i);
        dobavitOpisanie(i);
        ((ViewPager) viewGroup).addView(inflate);
        return inflate;
    }

    private void setLinLayMargins(int i) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.linLayContent.getLayoutParams();
        marginLayoutParams.setMargins(i, 0, i, 0);
        this.linLayContent.setLayoutParams(marginLayoutParams);
    }

    private void dobavitOpisanie(int i) {
        for (String str : this.ctx.getResources().getStringArray(this.ctx.getResources().getIdentifier("names_content" + (i + 1), "array", "app.sakina.reader"))) {
            if (str.length() <= 7) {
                View inflate = this.mInflater.inflate(R.layout.names_discr_quran_item, (ViewGroup) null);
                ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
                this.res.str_numSURA_z_numAYA(str);
                TLabel tLabel = (TLabel) inflate.findViewById(R.id.tvArabicAyaName);
                tLabel.setTextColor(this.colorArabic);
                tLabel.setTextSize(this.rzmArabicQuran);
                tLabel.setTypeface(TypefaceManager.getTypeface(Integer.valueOf(this.idFontTL)));
                tLabel.setLineHeightMultiplier(this.intervalArabic);
                tLabel.setSpanned(Html.fromHtml(this.res.getStringARABIC(this.isAlifLong)));
                TextView textView = (TextView) inflate.findViewById(R.id.tvPerevodAyaName);
                textView.setTextColor(this.colorPerevod);
                textView.setTextSize(this.rzmPerevod);
                textView.setTypeface(this.shriftPerevod, 1);
                textView.setLineSpacing(0.0f, this.intervalPerevod);
                textView.setText(Html.fromHtml(this.res.getStringPEREVOD()));
                ((TextView) inflate.findViewById(R.id.zagolovok)).setText(this.res.get_Sura_Aya_ChapterNames());
                inflate.setTag(this.res.getSuraPos() + "," + this.res.getAyaIndex());
                inflate.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View view) {
                        String obj = view.getTag().toString();
                        int indexOf = obj.indexOf(",");
                        new StartQuranMode(NamesPageObjectAdapter.this.ctx, Integer.parseInt(obj.substring(0, indexOf)), Integer.parseInt(obj.substring(indexOf + 1, obj.length())), true);
                    }
                });
                this.linLayContent.addView(inflate, layoutParams);
            } else {
                View inflate2 = this.mInflater.inflate(R.layout.names_discr_text, (ViewGroup) null);
                ViewGroup.LayoutParams layoutParams2 = new ViewGroup.LayoutParams(-1, -2);
                TextView textView2 = (TextView) inflate2.findViewById(R.id.tv_name_discr_txt_cont);
                textView2.setTextColor(this.colorPerevod);
                textView2.setTextSize(this.rzmPerevod);
                textView2.setTypeface(this.shriftPerevod);
                textView2.setLineSpacing(0.0f, this.intervalPerevod);
                textView2.setText(Html.fromHtml(str));
                textView2.setMovementMethod(LinkMovementMethod.getInstance());
                this.linLayContent.addView(inflate2, layoutParams2);
            }
        }
    }

    public String getPageNames(int i) {
        int[] intArray = this.ctx.getResources().getIntArray(this.ctx.getResources().getIdentifier("names_dev_" + (i + 1), "array", "app.sakina.reader"));
        this.imenaNaStr = "";
        for (int i2 = 0; i2 < intArray.length; i2++) {
            this.imenaNaStr += this.ruNames[intArray[i2] - 1];
            if (i2 < intArray.length - 1) {
                this.imenaNaStr += ", ";
            }
        }
        return this.imenaNaStr;
    }

    private void dobavitImena(int i) {
        int[] intArray = this.ctx.getResources().getIntArray(this.ctx.getResources().getIdentifier("names_dev_" + (i + 1), "array", "app.sakina.reader"));
        for (int i2 = 0; i2 < intArray.length; i2++) {
            if (i2 > 0) {
                dividerComment();
            }
            View inflate = this.mInflater.inflate(R.layout.names_discr_names, (ViewGroup) null);
            ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
            int i3 = intArray[i2] - 1;
            String str = this.arabNames[i3];
            String str2 = this.ruNames[i3];
            String str3 = this.transcNames[i3];
            TextView textView = (TextView) inflate.findViewById(R.id.tv_ArabicName);
            textView.setTypeface(this.tfAR);
            textView.setText(str);
            TextView textView2 = (TextView) inflate.findViewById(R.id.tv_TranscripName);
            textView2.setTypeface(this.tfTRANS, 1);
            textView2.setText(Html.fromHtml(str3));
            TextView textView3 = (TextView) inflate.findViewById(R.id.tv_PerevodName);
            textView3.setTypeface(this.tfRU, 0);
            textView3.setText(str2);
            inflate.setTag(Integer.valueOf(intArray[i2]));
            inflate.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View view) {
                    int intValue = ((Integer) view.getTag()).intValue();
                    MediaPlayer create = MediaPlayer.create(NamesPageObjectAdapter.this.ctx, NamesPageObjectAdapter.this.ctx.getResources().getIdentifier("n_" + intValue, "raw", "app.sakina.reader"));
                    if (create.isPlaying()) {
                        return;
                    }
                    create.start();
                }
            });
            this.linLay_shapka.addView(inflate, layoutParams);
        }
    }

    private void dividerComment() {
        ImageView imageView = new ImageView(this.ctx);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 1);
        layoutParams.setMargins(85, 0, 85, 0);
        imageView.setLayoutParams(layoutParams);
        imageView.setBackgroundColor(-1931227224);
        this.linLay_shapka.addView(imageView);
    }

    public void changeVISIBILITY() {
        zagruz();
    }

    void zagruz() {
        AppLog.d(BookmarksDb.LOG_TAG, "Krepost zagruz");
        this.idBackground = this.ctx.getResources().getIdentifier(this.sPref.getString(QuickBackgroundActivity.KEY_FON, DEF_BACKGROUND), "drawable", "app.sakina.reader");
        this.txtOtstup = this.sPref.getInt(SettingsFonts.FONT_KEY_INDENT_GROUP, 0);
        this.TranscriptVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.TAFSIR_VIS, true));
        this.ArabVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.ARAB_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.TRANSLATE_VIS, true));
        this.rzmArabic = this.sPref.getInt(SettingsFonts.SIZE_KEY_ARAB, 21);
        this.rzmArabicQuran = QuranTextProvider.convertSpToPixels(this.ctx, this.rzmArabic + 3);
        this.rzmPerevod = this.sPref.getInt(SettingsFonts.SIZE_KEY_PEREVOD, 17);
        this.colorArabic = this.sPref.getInt(SettingsFonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorPerevod = this.sPref.getInt(SettingsFonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        this.intervalArabic = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        String string = this.sPref.getString(SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_8);
        this.isAlifLong = QuranTextProvider.isLongAlifFont(string);
        this.idFontTL = this.res.getTahrirFontID(string);
        this.shriftArabic = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_1);
        this.shriftPerevod = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_PEREVOD, null);
    }

    @Override
    public void setPrimaryItem(ViewGroup viewGroup, int i, Object obj) {
        this.mCurView = (View) obj;
        this.nowPos = i;
    }

    public void fontSizeTwoFingers(float f) {
        if (f < 0.0f) {
            f *= -1.0f;
        }
        if (this.lastFingers_Y > f && this.rzmPerevod > 6) {
            this.rzmArabicQuran = QuranTextProvider.convertPixelToSp(this.ctx, this.rzmArabicQuran);
            this.rzmArabicQuran -= 2;
            this.rzmArabicQuran = QuranTextProvider.convertSpToPixels(this.ctx, this.rzmArabicQuran);
            this.rzmArabic--;
            this.rzmPerevod--;
        }
        if (this.lastFingers_Y < f && this.rzmPerevod < 50) {
            this.rzmArabicQuran = QuranTextProvider.convertPixelToSp(this.ctx, this.rzmArabicQuran);
            this.rzmArabicQuran += 2;
            this.rzmArabicQuran = QuranTextProvider.convertSpToPixels(this.ctx, this.rzmArabicQuran);
            this.rzmArabic++;
            this.rzmPerevod++;
        }
        this.lastFingers_Y = f;
        setTextSizeInVisble3Pages();
    }

    public void setTextSizeInVisble3Pages() {
        resizeTVs((ViewGroup) this.mCurView);
        ViewPager viewPager = this.mViewPager;
        StringBuilder sb = new StringBuilder();
        sb.append(this.TAG_NAME_START);
        sb.append(this.nowPos - 1);
        ViewGroup viewGroup = (ViewGroup) viewPager.findViewWithTag(sb.toString());
        if (viewGroup != null) {
            resizeTVs(viewGroup);
        }
        ViewGroup viewGroup2 = (ViewGroup) this.mViewPager.findViewWithTag(this.TAG_NAME_START + (this.nowPos + 1));
        if (viewGroup2 != null) {
            resizeTVs(viewGroup2);
        }
    }

    public void resizeTVs(ViewGroup viewGroup) {
        int i;
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = viewGroup.getChildAt(i2);
            if (childAt instanceof TLabel) {
                ((TLabel) childAt).setTextSize(this.rzmArabicQuran);
            } else if (childAt instanceof TextView) {
                TextView textView = (TextView) childAt;
                switch (textView.getId()) {
                    case R.id.tvArabicAyaName /* 2131297080 */:
                    case R.id.tv_common_discr_txt_ar /* 2131297153 */:
                        i = this.rzmArabic;
                        break;
                    case R.id.tvPerevodAyaName /* 2131297119 */:
                    case R.id.tv_common_discr_txt_ru /* 2131297154 */:
                    case R.id.tv_name_discr_txt_cont /* 2131297165 */:
                        i = this.rzmPerevod;
                        break;
                    default:
                        i = 15;
                        break;
                }
                if (i != 15) {
                    textView.setTextSize(i);
                }
            } else if (childAt instanceof ViewGroup) {
                resizeTVs((ViewGroup) childAt);
            }
        }
    }
}
