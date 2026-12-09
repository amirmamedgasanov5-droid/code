package ing.galgaev.quran.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.text.Html;
import android.text.method.LinkMovementMethod;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.widget.NestedScrollView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import ing.galgaev.quran.R;
import ing.galgaev.quran.text.TLabel;
import ing.galgaev.quran.activity.Hadis_Navavi_Activity;
import ing.galgaev.quran.activity.PrefFastBack;
import ing.galgaev.quran.activity.PrefFastFonts;
import ing.galgaev.quran.activity.ShowInZagolovokCommon;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.fragments.Infa_Common_Fragment;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.service.BonusPlayerService;
import java.util.HashSet;
import java.util.Set;

/* loaded from: classes.dex */
public class HadisNavaviPageObjectAdapter extends PagerAdapter {
    public static final String DEF_BACKGROUND = "back_30";
    static final String MP3 = ".mp3";
    static final String PACKAGE = "ing.galgaev.quran";
    private static final String TAG_NAME_START = "myPage";
    static final String adrBegin = "http://www.ar-ru.ru/my/40h/hadis";
    private Boolean ArabVisibility;
    private int[] Hadis40ArrayRes;
    private Boolean PerevodVisibility;
    private Boolean TranscriptVisibility;
    private TextView chapter;
    private int colorArabic;
    private int colorPerevod;
    private Context ctx;
    Typeface fontChaptr;
    private int idBackground;
    private float intervalArabic;
    private float intervalPerevod;
    float lastFingers_Y;
    private LinearLayout llMain;
    private View mCurView;
    private LayoutInflater mInflater;
    ViewPager mViewPager;
    int nowPos;
    KoranResInst res;
    private int rzmArabic;
    private int rzmPerevod;
    SharedPreferences sPref;
    private Typeface shriftArabic;
    private Typeface shriftPerevod;
    Set<String> stars;
    private int txtOtstup;
    private final String abzac = "&nbsp;&nbsp;&nbsp;";
    View.OnClickListener clickAudiolistner = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.HadisNavaviPageObjectAdapter.2
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            HadisNavaviPageObjectAdapter.this.playNewPos((int[]) view.getTag());
        }
    };

    public HadisNavaviPageObjectAdapter(Context context, int[] iArr) {
        this.ctx = context;
        this.Hadis40ArrayRes = iArr;
        Log.d(DB_GBookmarks.LOG_TAG, "40Hadisov Создан ObjectAdapter");
        this.sPref = context.getSharedPreferences(Hadis_Navavi_Activity.HADISI, 0);
        this.res = KoranResInst.getInstance(this.ctx);
        zagruz();
        this.mViewPager = (ViewPager) ((Activity) this.ctx).findViewById(R.id.common_pager);
        this.fontChaptr = Typeface.createFromAsset(this.ctx.getAssets(), MenuF_Fonts.RU_FONT_15);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return this.Hadis40ArrayRes.length;
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void notifyDataSetChanged() {
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost notifyDataSetChanged");
        super.notifyDataSetChanged();
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getItemPosition(Object obj) {
        return super.getItemPosition(obj);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
        ((ViewPager) viewGroup).removeView((NestedScrollView) obj);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public boolean isViewFromObject(View view, Object obj) {
        return view == ((NestedScrollView) obj);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public Object instantiateItem(ViewGroup viewGroup, int i) {
        this.mInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        View inflate = this.mInflater.inflate(R.layout.hadisi_text_sobirai_main, viewGroup, false);
        inflate.setTag(TAG_NAME_START + i);
        this.llMain = (LinearLayout) inflate.findViewById(R.id.HadiSobiratelLinLay);
        setLinLayMargins(this.txtOtstup);
        this.chapter = (TextView) inflate.findViewById(R.id.tv_hadis_chapter);
        ((FrameLayout) inflate.findViewById(R.id.FrameLayBackground)).setBackgroundResource(this.idBackground);
        dobavit(i);
        ViewPager viewPager = (ViewPager) viewGroup;
        viewPager.setBackgroundResource(this.idBackground);
        viewPager.addView(inflate);
        return inflate;
    }

    private void setLinLayMargins(int i) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.llMain.getLayoutParams();
        marginLayoutParams.setMargins(i, 0, i, 0);
        this.llMain.setLayoutParams(marginLayoutParams);
    }

    private void dobavit(int i) {
        zagaolovok(i);
        String[] stringArray = this.ctx.getResources().getStringArray(this.Hadis40ArrayRes[i]);
        int length = stringArray.length;
        if (this.ArabVisibility.booleanValue()) {
            dobavitArabicDua(stringArray[0], i);
        }
        if (this.ArabVisibility.booleanValue() & this.PerevodVisibility.booleanValue()) {
            divider();
        }
        if (this.PerevodVisibility.booleanValue()) {
            dobavitPerevodDua(stringArray[1]);
        }
        if (length > 2) {
            BOLD_divider();
            if (this.ArabVisibility.booleanValue()) {
                dobavitArabicDua(stringArray[2], i);
            }
            if (this.ArabVisibility.booleanValue() & this.PerevodVisibility.booleanValue()) {
                divider();
            }
            if (this.PerevodVisibility.booleanValue()) {
                dobavitPerevodDua(stringArray[3]);
            }
        }
    }

    private void zagaolovok(int i) {
        if (this.stars.contains(String.valueOf(i))) {
            this.chapter.setTextColor(-4584395);
            this.chapter.setBackgroundResource(R.drawable.hadis_zagolovok_hadis_star);
        }
        this.chapter.setTypeface(this.fontChaptr, 1);
        this.chapter.setText(Html.fromHtml("Хадис " + (i + 1)));
        this.chapter.setTag(new int[]{i});
        this.chapter.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.HadisNavaviPageObjectAdapter.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int[] iArr = (int[]) view.getTag();
                Log.d(DB_GBookmarks.LOG_TAG, "Номер Заголовка -  " + iArr);
                Intent intent = new Intent();
                intent.setClass(HadisNavaviPageObjectAdapter.this.ctx, ShowInZagolovokCommon.class);
                intent.putExtra(Infa_Common_Fragment.ZAGOLOVOK, HadisNavaviPageObjectAdapter.this.makeZogolovok(iArr));
                intent.putExtra("nomerStranici", iArr[0]);
                intent.putExtra("shara", HadisNavaviPageObjectAdapter.this.getShare_forPager());
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, Hadis_Navavi_Activity.HADISI);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, Hadis_Navavi_Activity.HADISI);
                intent.putExtra(PrefFastFonts.TITLES_SHORT, Hadis_Navavi_Activity.imenaSHORT);
                intent.putExtra(PrefFastFonts.TITLES_FULL, Hadis_Navavi_Activity.imenaFULL);
                HadisNavaviPageObjectAdapter.this.ctx.startActivity(intent);
            }
        });
    }

    private void dobavitPerevodDua(String str) {
        View inflate = this.mInflater.inflate(R.layout.common_pager_text_perevod, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_discr_txt_ru);
        textView.setTextColor(this.colorPerevod);
        textView.setTextSize(this.rzmPerevod);
        textView.setTypeface(this.shriftPerevod);
        textView.setLineSpacing(0.0f, this.intervalPerevod);
        textView.setText(Html.fromHtml("&nbsp;&nbsp;&nbsp;" + str + "<br/>"));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
    }

    private void dobavitArabicDua(String str, int i) {
        View inflate = this.mInflater.inflate(R.layout.common_pager_text_arabic, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_discr_txt_ar);
        textView.setTextColor(this.colorArabic);
        textView.setTextSize(this.rzmArabic);
        textView.setTypeface(this.shriftArabic);
        textView.setLineSpacing(0.0f, this.intervalArabic);
        textView.setText(Html.fromHtml(str));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
        textView.setTag(new int[]{i + 1});
    }

    public void playNewPos(int[] iArr) {
        String str = iArr[0] + MP3;
        String str2 = "http://www.ar-ru.ru/my/40h/hadis" + iArr[0] + MP3;
        Log.d(DB_GBookmarks.LOG_TAG, "файл -  " + str);
        this.ctx.startService(new Intent(this.ctx, (Class<?>) BonusPlayerService.class).putExtra("posData", iArr).putExtra("localPath", "Hadisi_Navavi/hadis").putExtra("fileName", str).putExtra("inetURL", str2).putExtra("title", "40 Хадисов").putExtra("summary", "Хадис №" + (this.nowPos + 1)));
    }

    private void divider() {
        this.llMain.addView(this.mInflater.inflate(R.layout.divider_star, (ViewGroup) null));
    }

    private void BOLD_divider() {
        this.llMain.addView(this.mInflater.inflate(R.layout.divider, (ViewGroup) null));
    }

    public String makeZogolovok(int[] iArr) {
        int i = iArr[0];
        String[] stringArray = this.ctx.getResources().getStringArray(R.array.hadis_names_chapter);
        String[] stringArray2 = this.ctx.getResources().getStringArray(R.array.hadis_arabic_counter);
        String[] stringArray3 = this.ctx.getResources().getStringArray(R.array.hadis_rus_counter);
        return ("<h4>" + stringArray[i] + "</h4>") + stringArray2[i] + "<br/><br/>" + stringArray3[i];
    }

    public String[] getShare_forPager() {
        String replace = getTextFromPager((ViewGroup) this.mViewPager.findViewWithTag(TAG_NAME_START + this.nowPos), new StringBuilder()).replace("◢", "").replace("▲", "");
        Log.d(DB_GBookmarks.LOG_TAG, replace);
        return new String[]{"40 Хадисов Ан-Навави", replace, "Поделиться - Хадис"};
    }

    public String getTextFromPager(ViewGroup viewGroup, StringBuilder sb) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof TextView) {
                sb.append(((TextView) childAt).getText().toString() + "\n \n");
            } else if (childAt instanceof ViewGroup) {
                getTextFromPager((ViewGroup) childAt, sb);
            }
        }
        return sb.toString();
    }

    public void changeVISIBILITY() {
        zagruz();
    }

    void zagruz() {
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost zagruz");
        this.idBackground = this.ctx.getResources().getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, DEF_BACKGROUND), "drawable", "ing.galgaev.quran");
        this.txtOtstup = this.sPref.getInt(MenuF_Fonts.FONT_KEY_INDENT_GROUP, 0);
        this.TranscriptVisibility = Boolean.valueOf(this.sPref.getBoolean("TranscriptVisibilityChb", true));
        this.ArabVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.ARAB_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.TRANSLATE_VIS, true));
        this.stars = this.sPref.getStringSet("stars", new HashSet());
        this.rzmArabic = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_ARAB, 21);
        this.rzmPerevod = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 17);
        this.colorArabic = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorPerevod = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        this.intervalArabic = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.shriftArabic = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_1);
        this.shriftPerevod = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_PEREVOD, null);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void setPrimaryItem(ViewGroup viewGroup, int i, Object obj) {
        this.mCurView = (View) obj;
        this.nowPos = i;
    }

    public void fontSizeTwoFingers(float f) {
        int i;
        int i2;
        if (f < 0.0f) {
            f *= -1.0f;
        }
        if (this.lastFingers_Y > f && (i2 = this.rzmPerevod) > 6) {
            this.rzmArabic--;
            this.rzmPerevod = i2 - 1;
        }
        if (this.lastFingers_Y < f && (i = this.rzmPerevod) < 50) {
            this.rzmArabic++;
            this.rzmPerevod = i + 1;
        }
        this.lastFingers_Y = f;
        setTextSizeInVisble3Pages();
    }

    public void setTextSizeInVisble3Pages() {
        resizeTVs((ViewGroup) this.mCurView);
        ViewPager viewPager = this.mViewPager;
        StringBuilder sb = new StringBuilder();
        sb.append(TAG_NAME_START);
        sb.append(this.nowPos - 1);
        ViewGroup viewGroup = (ViewGroup) viewPager.findViewWithTag(sb.toString());
        if (viewGroup != null) {
            resizeTVs(viewGroup);
        }
        ViewGroup viewGroup2 = (ViewGroup) this.mViewPager.findViewWithTag(TAG_NAME_START + (this.nowPos + 1));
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
                ((TLabel) childAt).setTextSize(this.rzmArabic);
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
