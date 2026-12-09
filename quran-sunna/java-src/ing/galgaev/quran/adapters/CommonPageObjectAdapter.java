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
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.widget.NestedScrollView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.mta.tehreer.graphics.TypefaceManager;
import com.mta.tehreer.widget.TLabel;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.activity.PrefFastBack;
import ing.galgaev.quran.activity.ShowInZagolovokCommon;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class CommonPageObjectAdapter extends PagerAdapter {
    private static final String ABZAC = "&nbsp;&nbsp;&nbsp;";
    public static final String DEF_BACKGROUND = "back_24";
    public static final String TAG_NAME_START = "nPager";
    private Boolean ArabVisibility;
    private Boolean PerevodVisibility;
    private Boolean TranscriptVisibility;
    private TextView chapter;
    private int colorArabic;
    private int colorPerevod;
    private int colorTranscript;
    private Context ctx;
    View divider;
    private int idFontTL;
    private int id_background;
    private String[] imenaMassivovResNames;
    private float intervalArabic;
    private float intervalPerevod;
    private float intervalTranscript;
    boolean isNowAded_Perevod;
    float lastFingers_Y;
    private int lastPagePos;
    private int lastSuraPos;
    private LinearLayout llMain;
    private View mCurView;
    private LayoutInflater mInflater;
    ViewPager mViewPager;
    int nowPos;
    KoranResInst res;
    private int rzmArabic;
    private int rzmArabicQuran;
    private int rzmPerevod;
    private int rzmTranscript;
    SharedPreferences sPref;
    private Typeface shriftArabic;
    private Typeface shriftPerevod;
    private Typeface shriftTranscript;
    private int txtOtstup;
    private int nextAyaPos = -1;
    private boolean isAlifLong = true;
    View.OnClickListener clickAudiolistner = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.CommonPageObjectAdapter.3
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            String str = "k_" + ((int[]) view.getTag())[0];
        }
    };

    public CommonPageObjectAdapter(Context context, String[] strArr) {
        this.ctx = context;
        this.imenaMassivovResNames = strArr;
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost Создан KrepostObjectAdapter");
        this.sPref = context.getSharedPreferences(Common_Page_Activity.COMMON, 0);
        this.res = KoranResInst.getInstance(this.ctx);
        zagruz();
        this.mViewPager = (ViewPager) ((Activity) this.ctx).findViewById(R.id.common_pager);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return this.imenaMassivovResNames.length;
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
    public boolean isViewFromObject(View view, Object obj) {
        return view == ((NestedScrollView) obj);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
        ((ViewPager) viewGroup).removeView((NestedScrollView) obj);
    }

    private void setLinLayMargins(int i) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.llMain.getLayoutParams();
        marginLayoutParams.setMargins(i, 0, i, 0);
        this.llMain.setLayoutParams(marginLayoutParams);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public Object instantiateItem(ViewGroup viewGroup, int i) {
        this.mInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        View inflate = this.mInflater.inflate(R.layout.common_text_sobirai_main, viewGroup, false);
        inflate.setTag(TAG_NAME_START + i);
        this.llMain = (LinearLayout) inflate.findViewById(R.id.CommonSobiratelLinLay);
        setLinLayMargins(this.txtOtstup);
        ((LinearLayout) inflate.findViewById(R.id.LinLayBackground)).setBackgroundResource(this.id_background);
        dobavit(i);
        this.mViewPager.setBackgroundResource(this.id_background);
        ((ViewPager) viewGroup).addView(inflate);
        return inflate;
    }

    private void dobavit(int i) {
        String[] stringArray = this.ctx.getResources().getStringArray(this.ctx.getResources().getIdentifier(this.imenaMassivovResNames[i], "array", "ing.galgaev.quran"));
        int length = stringArray.length;
        int i2 = 0;
        while (i2 < length) {
            int length2 = stringArray[i2].length();
            if (length2 > 7 || stringArray[i2].indexOf(",") <= 0) {
                if (((stringArray[i2].indexOf(",") == -1) | (length2 > 7)) && length2 != 0) {
                    if ((i2 != 0) & (!this.isNowAded_Perevod)) {
                        divider();
                    }
                    dobavitOpisanieRU(stringArray[i2]);
                    this.isNowAded_Perevod = true;
                    if (length != i2 + 1) {
                        divider();
                    }
                }
            } else {
                dobavitKoran(stringArray[i2], i);
                this.isNowAded_Perevod = false;
            }
            i2++;
        }
    }

    private void dobavitKoran(String str, int i) {
        View inflate = this.mInflater.inflate(R.layout.common_quran_one_aya_item, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        this.res.str_numSURA_z_numAYA(str);
        TextView textView = (TextView) inflate.findViewById(R.id.zagolovok);
        TextView textView2 = (TextView) inflate.findViewById(R.id.tvAyaNum);
        Log.d(DB_GBookmarks.LOG_TAG, "lastSuraPos -  " + this.lastSuraPos + " res.getSuraPos -  " + this.res.getSuraPos());
        if ((this.lastSuraPos != this.res.getSuraPos()) | (this.nextAyaPos != this.res.getAyaIndex())) {
            View view = this.divider;
            if (view != null) {
                view.setVisibility(8);
            }
            textView.setText(Html.fromHtml(formiruemZagolovok(this.res.getSuraPos() - 1, this.res.getAyaIndex())));
        } else if (this.lastPagePos == i) {
            textView.setVisibility(8);
            dividerTransperent();
            textView2.setText(this.res.getAyaNum() + "");
        } else {
            textView.setText(Html.fromHtml(formiruemZagolovok(this.res.getSuraPos() - 1, this.res.getAyaIndex())));
        }
        this.lastPagePos = i;
        this.lastSuraPos = this.res.getSuraPos();
        this.nextAyaPos = this.res.getAyaNum();
        TLabel tLabel = (TLabel) inflate.findViewById(R.id.tvArabicAyaName);
        tLabel.setTextColor(this.colorArabic);
        tLabel.setTextSize(this.rzmArabicQuran);
        tLabel.setTypeface(TypefaceManager.getTypeface(Integer.valueOf(this.idFontTL)));
        tLabel.setLineHeightMultiplier(this.intervalArabic);
        tLabel.setSpanned(Html.fromHtml(this.res.getStringARABIC(this.isAlifLong)));
        TextView textView3 = (TextView) inflate.findViewById(R.id.tvPerevodAyaName);
        textView3.setTextColor(this.colorPerevod);
        textView3.setTextSize(this.rzmPerevod);
        textView3.setTypeface(this.shriftPerevod, 1);
        textView3.setLineSpacing(0.0f, this.intervalPerevod);
        textView3.setText(Html.fromHtml("\r" + this.res.getStringPEREVOD()));
        inflate.setTag(this.res.getSuraPos() + "," + this.res.getAyaIndex());
        inflate.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.CommonPageObjectAdapter.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                String obj = view2.getTag().toString();
                int indexOf = obj.indexOf(",");
                new StartQuranMode(CommonPageObjectAdapter.this.ctx, Integer.parseInt(obj.substring(0, indexOf)), Integer.parseInt(obj.substring(indexOf + 1, obj.length())), true);
            }
        });
        this.llMain.addView(inflate, layoutParams);
    }

    private String formiruemZagolovok(int i, int i2) {
        String str = KoranResInst.getInstance(this.ctx).getSursTitles_Transliteration()[i];
        String str2 = KoranResInst.getInstance(this.ctx).getSursTitles_Perevod()[i];
        if (i2 > 0) {
            return "<b>" + str + " - " + str2 + " : " + (i2 + 1) + "</b>";
        }
        return "<b>" + str + " - " + str2 + "</b>";
    }

    private void zagaolovok(int i) {
        this.chapter.setText(Html.fromHtml(i + ""));
        ArrayList arrayList = new ArrayList();
        arrayList.add(0);
        this.chapter.setTag(arrayList);
        this.chapter.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.CommonPageObjectAdapter.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ArrayList<Integer> arrayList2 = (ArrayList) view.getTag();
                Log.d(DB_GBookmarks.LOG_TAG, "Номер Заголовка -  " + arrayList2);
                Intent intent = new Intent();
                intent.setClass(CommonPageObjectAdapter.this.ctx, ShowInZagolovokCommon.class);
                intent.putIntegerArrayListExtra("nomerGlavi", arrayList2);
                CommonPageObjectAdapter.this.ctx.startActivity(intent);
            }
        });
    }

    private void dobavitOpisanieRU(String str) {
        View inflate = this.mInflater.inflate(R.layout.common_pager_text_perevod, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_discr_txt_ru);
        textView.setTextColor(this.colorPerevod);
        textView.setTextSize(this.rzmPerevod);
        textView.setTypeface(this.shriftPerevod);
        textView.setLineSpacing(0.0f, this.intervalPerevod);
        textView.setText(Html.fromHtml(ABZAC + str));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
    }

    private void dobavitArabicDua(String str, int i, int i2) {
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
        if (this.TranscriptVisibility.booleanValue()) {
            divider();
        }
        textView.setTag(new int[]{i + 1, i2});
        textView.setOnClickListener(this.clickAudiolistner);
    }

    private void dobavitTranscriptDua(String str, int i, int i2) {
        View inflate = this.mInflater.inflate(R.layout.common_pager_text_transcript, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_discr_txt_transcr);
        textView.setTextColor(this.colorTranscript);
        textView.setTextSize(this.rzmTranscript);
        textView.setTypeface(this.shriftTranscript);
        textView.setLineSpacing(0.0f, this.intervalTranscript);
        textView.setText(Html.fromHtml(ABZAC + str));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
        textView.setTag(new int[]{i + 1, i2});
        textView.setOnClickListener(this.clickAudiolistner);
    }

    private void divider() {
        this.divider = this.mInflater.inflate(R.layout.divider_base, (ViewGroup) null);
        this.divider.setAlpha(0.7f);
        this.llMain.addView(this.divider);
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
        ImageView imageView = new ImageView(this.ctx);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 3);
        layoutParams.setMargins(70, 10, 70, 10);
        imageView.setLayoutParams(layoutParams);
        imageView.setBackgroundColor(-1593835520);
        this.llMain.addView(imageView);
    }

    private int[] string_SurAya_ToInt(String str) {
        int indexOf = str.indexOf(",");
        int[] iArr = new int[1];
        iArr[0] = Integer.parseInt(str.substring(0, indexOf));
        iArr[1] = Integer.parseInt(str.substring(indexOf + 1, str.length()));
        return iArr;
    }

    public void changeVISIBILITY() {
        zagruz();
    }

    void zagruz() {
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost zagruz");
        this.id_background = this.ctx.getResources().getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, "back_24"), "drawable", "ing.galgaev.quran");
        this.txtOtstup = this.sPref.getInt(MenuF_Fonts.FONT_KEY_INDENT_GROUP, 0);
        this.TranscriptVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.TAFSIR_VIS, true));
        this.ArabVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.ARAB_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.TRANSLATE_VIS, true));
        this.rzmArabic = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_ARAB, 21);
        this.rzmArabicQuran = KoranResInst.convertSpToPixels(this.ctx, this.rzmArabic + 3);
        this.rzmPerevod = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 17);
        this.rzmTranscript = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_TAFSIR, 17);
        this.colorArabic = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorPerevod = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorTranscript = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_TAFSIR, ThemeFontsConfig.DAY_FONT_COLOR);
        this.intervalArabic = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.intervalTranscript = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_TAFSIR, 10) / 10.0f;
        this.shriftArabic = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_1);
        String string = this.sPref.getString(MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_8);
        this.isAlifLong = KoranResInst.isLongAlifFont(string);
        this.idFontTL = this.res.getTahrirFontID(string);
        this.shriftPerevod = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_PEREVOD, null);
        this.shriftTranscript = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_TAFSIR, null);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void setPrimaryItem(ViewGroup viewGroup, int i, Object obj) {
        this.mCurView = (View) obj;
        this.nowPos = i;
    }

    public void fontSizeTwoFingers(float f) {
        if (f < 0.0f) {
            f *= -1.0f;
        }
        if (this.lastFingers_Y > f && this.rzmPerevod > 6) {
            this.rzmArabicQuran = KoranResInst.convertPixelToSp(this.ctx, this.rzmArabicQuran);
            this.rzmArabicQuran -= 2;
            this.rzmArabicQuran = KoranResInst.convertSpToPixels(this.ctx, this.rzmArabicQuran);
            this.rzmArabic--;
            this.rzmPerevod--;
        }
        if (this.lastFingers_Y < f && this.rzmPerevod < 50) {
            this.rzmArabicQuran = KoranResInst.convertPixelToSp(this.ctx, this.rzmArabicQuran);
            this.rzmArabicQuran += 2;
            this.rzmArabicQuran = KoranResInst.convertSpToPixels(this.ctx, this.rzmArabicQuran);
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

    /* JADX WARN: Removed duplicated region for block: B:12:0x0031  */
    /* JADX WARN: Removed duplicated region for block: B:15:0x004c A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void resizeTVs(android.view.ViewGroup r7) {
        /*
            r6 = this;
            int r0 = r7.getChildCount()
            r1 = 0
        L5:
            if (r1 >= r0) goto L4f
            android.view.View r2 = r7.getChildAt(r1)
            boolean r3 = r2 instanceof android.widget.TextView
            if (r3 == 0) goto L36
            android.widget.TextView r2 = (android.widget.TextView) r2
            int r3 = r2.getId()
            r4 = 2131297080(0x7f090338, float:1.8212095E38)
            r5 = 15
            if (r3 == r4) goto L2d
            r4 = 2131297119(0x7f09035f, float:1.8212174E38)
            if (r3 == r4) goto L2a
            switch(r3) {
                case 2131297152: goto L27;
                case 2131297153: goto L2d;
                case 2131297154: goto L2a;
                default: goto L24;
            }
        L24:
            r3 = 15
            goto L2f
        L27:
            int r3 = r6.rzmTranscript
            goto L2f
        L2a:
            int r3 = r6.rzmPerevod
            goto L2f
        L2d:
            int r3 = r6.rzmArabic
        L2f:
            if (r3 == r5) goto L4c
            float r3 = (float) r3
            r2.setTextSize(r3)
            goto L4c
        L36:
            boolean r3 = r2 instanceof com.mta.tehreer.widget.TLabel
            if (r3 == 0) goto L43
            com.mta.tehreer.widget.TLabel r2 = (com.mta.tehreer.widget.TLabel) r2
            int r3 = r6.rzmArabicQuran
            float r3 = (float) r3
            r2.setTextSize(r3)
            goto L4c
        L43:
            boolean r3 = r2 instanceof android.view.ViewGroup
            if (r3 == 0) goto L4c
            android.view.ViewGroup r2 = (android.view.ViewGroup) r2
            r6.resizeTVs(r2)
        L4c:
            int r1 = r1 + 1
            goto L5
        L4f:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.adapters.CommonPageObjectAdapter.resizeTVs(android.view.ViewGroup):void");
    }
}
