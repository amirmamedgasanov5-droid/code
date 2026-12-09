package app.sakina.reader.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.text.Html;
import android.text.Spannable;
import android.text.Spanned;
import android.text.style.URLSpan;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.TextView;
import androidx.core.widget.NestedScrollView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import app.sakina.reader.text.TypefaceManager;
import app.sakina.reader.text.TLabel;
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.R;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.screens.TextPageActivity;
import app.sakina.reader.screens.ShowOther;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.ListRecitationController;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.core.UtilsQuranPage;
import app.sakina.reader.core.UtilsTime;
import app.sakina.reader.settings.SettingsFonts;

public class QuranTextPageObjectAdapter extends PagerAdapter {
    private static final String ABZAC = "&nbsp;&nbsp;&nbsp;";
    private static final String LOG_SCROLL = "scroll";
    static final String PACKAGE = "app.sakina.reader";
    static final String PAGE_TAG = "framePage";
    static final String TL_TAG = "TL_Sura_";
    static final char[] dig = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9'};
    static final char[] digAR = {1632, 1633, 1634, 1635, 1636, 1637, 1638, 1639, 1640, 1641};
    ListRecitationController audioPlayer;
    private int colorArabic;
    private int colorPerevod;
    private int colorTranscript;
    private Context ctx;
    View divider;
    private int firstAyaTitle;
    private int firstSuraTitle;
    private String fonVerAR;
    private int idBackground;
    private int idFontTL;
    private String[] imenaMassivovResNames;
    private float intervalArabic;
    private float intervalPerevod;
    private float intervalTranscript;
    private boolean isAlifLong;
    private boolean isListMode;
    private boolean isQuranDirection;
    float lastFingers_Y;
    private int lastPagePlay;
    private int lastPagePos;
    private String[] lastPageSursAyasNumbersArray;
    private int lastSuraPlay;
    private int lastSuraPos;
    private LinearLayout llMain;
    private LayoutInflater mInflater;
    private NestedScrollView mRootScroll;
    ViewPager mViewPager;
    private int nowPos;
    private final String prishol_Ot;
    QuranTextProvider res;
    private int rzmArabic;
    private int rzmPerevod;
    private int rzmTranscript;
    SharedPreferences sPref;
    private Typeface shriftArabic;
    private Typeface shriftPerevod;
    private Typeface shriftTranscript;
    private TLabel tl_coloring_play;
    private TLabel tl_last_played;
    private int txtOtstup;
    private int nextAyaPos = -1;
    private final String DEF_BACKGROUND = "back_25";
    View.OnTouchListener ssilkaTochTL = new View.OnTouchListener() {
        @Override
        public boolean onTouch(View view, MotionEvent motionEvent) {
            TLabel tLabel = (TLabel) view;
            CharSequence spanned = tLabel.getSpanned();
            if (spanned == null) {
                spanned = tLabel.getText();
            }
            Spannable newSpannable = Spannable.Factory.getInstance().newSpannable(spanned);
            int action = motionEvent.getAction();
            if (action != 1 && action != 0) {
                return false;
            }
            int x = (int) motionEvent.getX();
            int y = (int) motionEvent.getY();
            int scrollX = x + tLabel.getScrollX();
            int scrollY = y + tLabel.getScrollY();
            int hitTestPosition = tLabel.hitTestPosition(scrollX, scrollY);
            URLSpan[] uRLSpanArr = (URLSpan[]) newSpannable.getSpans(hitTestPosition, hitTestPosition, URLSpan.class);
            if (uRLSpanArr.length == 0) {
                return false;
            }
            if (action == 1) {
                int[] iArr = new int[2];
                tLabel.getLocationOnScreen(iArr);
                int i = iArr[0];
                int i2 = iArr[1];
                QuranTextPageObjectAdapter qTxtPageObjectAdapter = QuranTextPageObjectAdapter.this;
                qTxtPageObjectAdapter.showPopup((Activity) qTxtPageObjectAdapter.ctx, new int[]{scrollX + i, scrollY + i2}, uRLSpanArr[0].getURL());
            }
            return true;
        }
    };

    @Override
    public int getCount() {
        return 604;
    }

    public QuranTextPageObjectAdapter(Context context, ListRecitationController playQuran_ListMiX, String str) {
        this.ctx = context;
        this.audioPlayer = playQuran_ListMiX;
        this.prishol_Ot = str;
        AppLog.d(BookmarksDb.LOG_TAG, "Создан QTxtPageObjectAdapter");
        this.imenaMassivovResNames = this.ctx.getResources().getStringArray(R.array.stranica_cont_names);
        this.sPref = context.getSharedPreferences(TextPageActivity.PREF_TXT_PAGE, 0);
        this.res = QuranTextProvider.getInstance(this.ctx);
        zagruz();
        if (str.equals("pref_QuranPapper")) {
            this.isListMode = true;
        } else if (str.equals("app.sakina.reader_preferences")) {
            this.isListMode = false;
        }
        this.mViewPager = (ViewPager) ((Activity) this.ctx).findViewById(R.id.common_pager);
    }

    @Override
    public void notifyDataSetChanged() {
        AppLog.d(BookmarksDb.LOG_TAG, "QTxtPageObjectAdapter notifyDataSetChanged");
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
    public void setPrimaryItem(ViewGroup viewGroup, int i, Object obj) {
        this.mRootScroll = (NestedScrollView) obj;
        this.nowPos = i;
        AppLog.d(BookmarksDb.LOG_TAG, "Сейчас страница " + this.nowPos);
    }

    @Override
    public Object instantiateItem(ViewGroup viewGroup, int i) {
        this.mInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        View inflate = this.mInflater.inflate(R.layout.common_text_sobirai_main, viewGroup, false);
        this.llMain = (LinearLayout) inflate.findViewById(R.id.CommonSobiratelLinLay);
        this.llMain.setTag(PAGE_TAG + i);
        setLinLayMargins(this.txtOtstup);
        ((LinearLayout) inflate.findViewById(R.id.LinLayBackground)).setBackgroundResource(this.idBackground);
        addQuran(i);
        this.mViewPager.setBackgroundResource(this.idBackground);
        ((ViewPager) viewGroup).addView(inflate);
        return inflate;
    }

    private void addQuran(int i) {
        int correctPageNum = getCorrectPageNum(i);
        String[] onePageSuraAyaNums = getOnePageSuraAyaNums(correctPageNum);
        AppLog.d(BookmarksDb.LOG_TAG, "position " + correctPageNum);
        if (this.isListMode) {
            modeList(onePageSuraAyaNums, correctPageNum);
        } else {
            modeCell(onePageSuraAyaNums, correctPageNum);
        }
    }

    private int getCorrectPageNum(int i) {
        return this.isQuranDirection ? (i - 603) * (-1) : i;
    }

    private void setLinLayMargins(int i) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.llMain.getLayoutParams();
        marginLayoutParams.setMargins(i, 0, i, 0);
        this.llMain.setLayoutParams(marginLayoutParams);
    }

    private void modeCell(String[] strArr, int i) {
        this.res.str_numSURA_z_numAYA(strArr[1]);
        this.lastSuraPos = this.res.getSuraPos();
        m6addellQuranPage(strArr, 1);
    }

    private String[] getOnePageSuraAyaNums(int i) {
        return this.ctx.getResources().getStringArray(this.ctx.getResources().getIdentifier(this.imenaMassivovResNames[i], "array", "app.sakina.reader"));
    }

    public int[] getPageFirstSuraAya(int i) {
        return UtilsQuranPage.string_SurAya_toArrInt(getOnePageSuraAyaNums(getCorrectPageNum(i))[1]);
    }

    public void ChangeBackViewPagerLogic(int i) {
        int currentItem = this.mViewPager.getCurrentItem();
        LinearLayout linearLayout = (LinearLayout) this.mViewPager.findViewWithTag(PAGE_TAG + currentItem);
        if (linearLayout != null) {
        }
    }

    public void findTL_ViewInOnePage(ViewGroup viewGroup, String str) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof TLabel) {
                TLabel tLabel = (TLabel) childAt;
                if (str.equals((String) tLabel.getTag())) {
                    this.tl_coloring_play = tLabel;
                }
            } else if (childAt instanceof ViewGroup) {
                findTL_ViewInOnePage((ViewGroup) childAt, str);
            }
        }
    }

    public void playingNow(int i, int i2, int i3) {
        TLabel tLabel;
        int correctPageNum = getCorrectPageNum(i);
        AppLog.d(AppLog.MY_LOGS, "posPlay " + i + " CorrectPos " + correctPageNum);
        if ((this.lastPagePlay != correctPageNum || this.lastSuraPlay != i2) && (tLabel = this.tl_last_played) != null) {
            tLabel.setSpanned(findAndColorAya(this.lastPageSursAyasNumbersArray, this.lastSuraPlay, -1));
        }
        LinearLayout linearLayout = (LinearLayout) this.mViewPager.findViewWithTag(PAGE_TAG + i);
        String[] onePageSuraAyaNums = getOnePageSuraAyaNums(correctPageNum);
        if (linearLayout != null) {
            this.tl_coloring_play = null;
            findTL_ViewInOnePage(linearLayout, TL_TAG + i2);
            TLabel tLabel2 = this.tl_coloring_play;
            if (tLabel2 != null) {
                tLabel2.setSpanned(findAndColorAya(onePageSuraAyaNums, i2, i3));
                this.tl_last_played = this.tl_coloring_play;
            }
        }
        this.lastPageSursAyasNumbersArray = onePageSuraAyaNums;
        this.lastPagePlay = correctPageNum;
        this.lastSuraPlay = i2;
    }

    private Spanned findAndColorAya(String[] strArr, int i, int i2) {
        StringBuilder sb = new StringBuilder();
        for (int i3 = 1; i3 < strArr.length; i3++) {
            this.res.str_numSURA_z_numAYA(strArr[i3]);
            if (this.res.getSuraPos() == i) {
                add_AyaWithTags(sb, this.res.getSuraPos(), i2, this.res.getAyaNum());
            }
        }
        return Html.fromHtml(sb.toString());
    }

    private void add_AyaWithTags(StringBuilder sb, int i, int i2, int i3) {
        sb.append("<a href=\"");
        sb.append(i);
        sb.append(",");
        sb.append(i3);
        sb.append("\">");
        if (i2 == i3) {
            sb.append("<font color='#00008B'>");
            add_Aya_and_Number(sb);
            sb.append("</font>");
        } else {
            add_Aya_and_Number(sb);
        }
        sb.append("</a>");
    }

    public StringBuilder convertNumbersToArabic(boolean z) {
        String replace = String.valueOf(this.res.getAyaNum()).replace(dig[1], digAR[1]).replace(dig[2], digAR[2]).replace(dig[3], digAR[3]).replace(dig[4], digAR[4]).replace(dig[5], digAR[5]).replace(dig[6], digAR[6]).replace(dig[7], digAR[7]).replace(dig[8], digAR[8]).replace(dig[9], digAR[9]).replace(dig[0], digAR[0]);
        if (z) {
            return new StringBuilder(replace).reverse();
        }
        return new StringBuilder(replace);
    }

    private void add_Aya_and_Number(StringBuilder sb) {
        sb.append(this.res.getStringARABIC(this.isAlifLong));
        if (this.fonVerAR.equals(SettingsFonts.Q_FONT_8)) {
            sb.append(UtilsTime.PROBEL);
            sb.append((CharSequence) convertNumbersToArabic(true));
            sb.append(UtilsTime.PROBEL);
        } else if (this.fonVerAR.equals(SettingsFonts.Q_FONT_2) | this.fonVerAR.equals(SettingsFonts.Q_FONT_5) | this.fonVerAR.equals(SettingsFonts.Q_FONT_10)) {
            sb.append(UtilsTime.PROBEL);
            sb.append((CharSequence) convertNumbersToArabic(true));
            sb.append("\u06dd ");
        } else if (this.fonVerAR.equals(SettingsFonts.Q_FONT_1) | this.fonVerAR.equals(SettingsFonts.Q_FONT_11)) {
            sb.append(" ﴿");
            sb.append((CharSequence) convertNumbersToArabic(false));
            sb.append("﴾ ");
        } else {
            sb.append(" ﴿");
            sb.append(this.res.getAyaNum());
            sb.append("﴾ ");
        }
    }

    private void m6addellQuranPage(String[] strArr, int i) {
        StringBuilder sb = new StringBuilder();
        this.res.str_numSURA_z_numAYA(strArr[i]);
        this.firstAyaTitle = this.res.getAyaNum();
        this.firstSuraTitle = this.res.getSuraPos();
        while (i < strArr.length) {
            this.res.str_numSURA_z_numAYA(strArr[i]);
            if (this.lastSuraPos != this.res.getSuraPos()) {
                addNewView(this.lastSuraPos, sb);
                this.lastSuraPos = this.res.getSuraPos();
                m6addellQuranPage(strArr, i);
                return;
            }
            add_AyaWithTags(sb, this.res.getSuraPos(), -1, this.res.getAyaNum());
            i++;
        }
        AppLog.d(BookmarksDb.LOG_TAG, "последняя сура или едениственная");
        addNewView(this.res.getSuraPos(), sb);
    }

    private void addNewView(int i, StringBuilder sb) {
        View inflate = this.mInflater.inflate(R.layout.quran_one_page_item, (ViewGroup) null);
        ((TextView) inflate.findViewById(R.id.zagolovok)).setText(Html.fromHtml(createTitle(this.firstSuraTitle - 1, this.firstAyaTitle - 1)));
        TLabel tLabel = (TLabel) inflate.findViewById(R.id.tvPageSura);
        tLabel.setTag(TL_TAG + i);
        tLabel.setOnTouchListener(this.ssilkaTochTL);
        AppLog.d(BookmarksDb.LOG_TAG, "set Tag : TL_Sura_" + i);
        tLabel.setTextColor(this.colorArabic);
        tLabel.setTextSize((float) this.rzmArabic);
        tLabel.setTypeface(TypefaceManager.getTypeface(Integer.valueOf(this.idFontTL)));
        tLabel.setLineHeightMultiplier(this.intervalArabic);
        tLabel.setSpanned(Html.fromHtml(sb.toString()));
        this.llMain.addView(inflate, new ViewGroup.LayoutParams(-1, -2));
    }

    public void scrollToAyaRow(int i, int i2) {
        this.res.str_numSURA_z_numAYA(i + "," + i2);
        String stringARABIC = this.res.getStringARABIC(this.isAlifLong);
        LinearLayout linearLayout = (LinearLayout) this.mViewPager.findViewWithTag(PAGE_TAG + this.mViewPager.getCurrentItem());
        AppLog.d(LOG_SCROLL, i + "," + i2 + " linLay.hight = " + linearLayout.getMeasuredHeight());
        findTextAndScrollTo(linearLayout, stringARABIC);
    }

    public void findTextAndScrollTo(ViewGroup viewGroup, String str) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof TLabel) {
                TLabel tLabel = (TLabel) childAt;
                Spanned spanned = tLabel.getSpanned();
                int indexOf = spanned.toString().indexOf(str);
                if (indexOf != -1) {
                    Rect rect = new Rect();
                    tLabel.getGlobalVisibleRect(rect);
                    this.mRootScroll.scrollBy(0, rect.top);
                    AppLog.d(LOG_SCROLL, "HEIGHT       :" + rect.height());
                    AppLog.d(LOG_SCROLL, "top          :" + rect.top);
                    AppLog.d(LOG_SCROLL, "bottom       :" + rect.bottom);
                    float length = (((float) indexOf) / ((float) spanned.toString().length())) - 0.1f;
                    int i2 = (int) (((float) (rect.bottom - rect.top)) * length);
                    AppLog.d(LOG_SCROLL, "view getY = " + childAt.getY() + "  v.getHeight() = " + childAt.getHeight());
                    AppLog.d(LOG_SCROLL, "ration = " + length + " scrollValue = " + i2);
                    AppLog.d(LOG_SCROLL, "rectf.height = " + rect.height() + " rectf.top = " + rect.top + " rectf.bottom = " + rect.bottom);
                    AppLog.d(LOG_SCROLL, "------------------------------ ");
                    this.mRootScroll.smoothScrollBy(0, i2);
                }
            } else if (childAt instanceof ViewGroup) {
                findTextAndScrollTo((ViewGroup) childAt, str);
            }
        }
    }

    private void modeList(String[] strArr, int i) {
        for (int i2 = 1; i2 < strArr.length; i2++) {
            String str = strArr[i2];
            View inflate = this.mInflater.inflate(R.layout.common_quran_one_aya_item, (ViewGroup) null);
            ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
            this.res.str_numSURA_z_numAYA(str);
            TextView textView = (TextView) inflate.findViewById(R.id.zagolovok);
            TextView textView2 = (TextView) inflate.findViewById(R.id.tvAyaNum);
            if ((this.lastSuraPos != this.res.getSuraPos()) | (this.nextAyaPos != this.res.getAyaIndex())) {
                View view = this.divider;
                if (view != null) {
                    view.setVisibility(8);
                }
                textView.setText(Html.fromHtml(createTitle(this.res.getSuraPos() - 1, this.res.getAyaIndex())));
            } else if (this.lastPagePos == i) {
                textView.setVisibility(8);
                dividerTransperent();
                textView2.setText(this.res.getAyaNum() + "");
            } else {
                textView.setText(Html.fromHtml(createTitle(this.res.getSuraPos() - 1, this.res.getAyaIndex())));
            }
            this.lastPagePos = i;
            this.lastSuraPos = this.res.getSuraPos();
            this.nextAyaPos = this.res.getAyaNum();
            TLabel tLabel = (TLabel) inflate.findViewById(R.id.tvArabicAyaName);
            tLabel.setTextColor(this.colorArabic);
            tLabel.setTextSize(this.rzmArabic);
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
            inflate.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    String obj = view2.getTag().toString();
                    int indexOf = obj.indexOf(",");
                    int parseInt = Integer.parseInt(obj.substring(0, indexOf));
                    int parseInt2 = Integer.parseInt(obj.substring(indexOf + 1));
                    Intent intent = new Intent();
                    intent.setClass(QuranTextPageObjectAdapter.this.ctx, SurahListScreen.class);
                    intent.putExtra("nomerSuri", parseInt);
                    intent.putExtra("nomerAya", parseInt2);
                    QuranTextPageObjectAdapter.this.ctx.startActivity(intent);
                }
            });
            this.llMain.addView(inflate, layoutParams);
        }
    }

    private String createTitle(int i, int i2) {
        String str = QuranTextProvider.getInstance(this.ctx).getSursTitles_Transliteration()[i];
        String str2 = QuranTextProvider.getInstance(this.ctx).getSursTitles_Perevod()[i];
        if (i2 > 0) {
            return "<b>" + str + " - " + str2 + " : " + (i2 + 1) + "</b>";
        }
        return "<b>" + str + " - " + str2 + "</b>";
    }

    public void showPopup(Activity activity, int[] iArr, final String str) {
        View inflate = ((LayoutInflater) activity.getSystemService("layout_inflater")).inflate(R.layout.popup_txt_pager, (LinearLayout) activity.findViewById(R.id.llSortChangePopup));
        final PopupWindow popupWindow = new PopupWindow(activity);
        popupWindow.setContentView(inflate);
        popupWindow.setFocusable(true);
        popupWindow.setBackgroundDrawable(null);
        popupWindow.showAtLocation(inflate, 0, iArr[0] + 30, iArr[1] + 30);
        View.OnClickListener onClickListener = new View.OnClickListener() {
            @Override
            public final void onClick(View view) {
                QuranTextPageObjectAdapter.this.lambda$showPopup$0$QTxtPageObjectAdapter(str, popupWindow, view);
            }
        };
        ((ImageView) inflate.findViewById(R.id.ivPlay)).setOnClickListener(onClickListener);
        ((ImageView) inflate.findViewById(R.id.ivShowOther)).setOnClickListener(onClickListener);
    }

    public /* synthetic */ void lambda$showPopup$0$QTxtPageObjectAdapter(String str, PopupWindow popupWindow, View view) {
        int[] string_SurAya_toArrInt = UtilsQuranPage.string_SurAya_toArrInt(str);
        int id = view.getId();
        if (id == R.id.ivPlay) {
            this.audioPlayer.resumePlayerSD(string_SurAya_toArrInt[0], string_SurAya_toArrInt[1]);
            this.audioPlayer.playAyaNow(string_SurAya_toArrInt[1]);
        } else if (id == R.id.ivShowOther) {
            showOther(this.ctx, string_SurAya_toArrInt[0], string_SurAya_toArrInt[1]);
        }
        popupWindow.dismiss();
    }

    public void showOther(Context context, int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(context, ShowOther.class);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2 - 1);
        context.startActivity(intent);
    }

    private void dividerTransperent() {
        ImageView imageView = new ImageView(this.ctx);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 1);
        layoutParams.setMargins(10, 10, 10, 10);
        imageView.setLayoutParams(layoutParams);
        imageView.setBackgroundColor(436207616);
        this.llMain.addView(imageView);
    }

    public void changeVISIBILITY() {
        zagruz();
    }

    public void setMode(boolean z) {
        this.isListMode = z;
    }

    void zagruz() {
        AppLog.d(BookmarksDb.LOG_TAG, "txtPage zagruz");
        this.isQuranDirection = this.sPref.getBoolean(TextPageActivity.DIRECTION_TXT_PAGE, true);
        this.idBackground = this.ctx.getResources().getIdentifier(this.sPref.getString(QuickBackgroundActivity.KEY_FON, "back_25"), "drawable", "app.sakina.reader");
        this.txtOtstup = this.sPref.getInt(SettingsFonts.FONT_KEY_INDENT_GROUP, 0);
        this.rzmArabic = this.sPref.getInt(SettingsFonts.SIZE_KEY_ARAB, 33);
        this.rzmPerevod = this.sPref.getInt(SettingsFonts.SIZE_KEY_PEREVOD, 17);
        this.rzmTranscript = this.sPref.getInt(SettingsFonts.SIZE_KEY_TAFSIR, 17);
        this.colorArabic = this.sPref.getInt(SettingsFonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorPerevod = this.sPref.getInt(SettingsFonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorTranscript = this.sPref.getInt(SettingsFonts.COLOR_KEY_TAFSIR, ThemeFontsConfig.DAY_FONT_COLOR);
        this.intervalArabic = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.intervalTranscript = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_TAFSIR, 10) / 10.0f;
        this.rzmArabic = QuranTextProvider.convertSpToPixels(this.ctx, this.rzmArabic + 3);
        this.fonVerAR = this.sPref.getString(SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_8);
        this.isAlifLong = QuranTextProvider.isLongAlifFont(this.fonVerAR);
        this.idFontTL = this.res.getTahrirFontID(this.fonVerAR);
        this.shriftArabic = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_1);
        this.shriftPerevod = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_PEREVOD, null);
        this.shriftTranscript = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_TAFSIR, null);
    }

    public void fontSizeTwoFingers(float f) {
        if (f < 0.0f) {
            f *= -1.0f;
        }
        if (this.lastFingers_Y > f && this.rzmPerevod > 6) {
            setTLsize(-2);
            this.rzmPerevod--;
            this.rzmTranscript--;
        }
        if (this.lastFingers_Y < f && this.rzmPerevod < 50) {
            setTLsize(2);
            this.rzmPerevod++;
            this.rzmTranscript++;
        }
        this.lastFingers_Y = f;
        setTextSizeInVisble3Pages();
    }

    private void setTLsize(int i) {
        this.rzmArabic = QuranTextProvider.convertPixelToSp(this.ctx, this.rzmArabic);
        this.rzmArabic += i;
        this.rzmArabic = QuranTextProvider.convertSpToPixels(this.ctx, this.rzmArabic);
    }

    public void setTextSizeInVisble3Pages() {
        ViewGroup viewGroup = (ViewGroup) this.mViewPager.findViewWithTag(PAGE_TAG + this.nowPos);
        if (viewGroup != null) {
            resizeTVs(viewGroup);
        }
        ViewPager viewPager = this.mViewPager;
        StringBuilder sb = new StringBuilder();
        sb.append(PAGE_TAG);
        sb.append(this.nowPos - 1);
        ViewGroup viewGroup2 = (ViewGroup) viewPager.findViewWithTag(sb.toString());
        if (viewGroup2 != null) {
            resizeTVs(viewGroup2);
        }
        ViewGroup viewGroup3 = (ViewGroup) this.mViewPager.findViewWithTag(PAGE_TAG + (this.nowPos + 1));
        if (viewGroup3 != null) {
            resizeTVs(viewGroup3);
        }
    }

    public void resizeTVs(ViewGroup viewGroup) {
        int i;
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = viewGroup.getChildAt(i2);
            if (childAt instanceof TextView) {
                TextView textView = (TextView) childAt;
                int id = textView.getId();
                if (id == R.id.tvPerevodAyaName) {
                    i = this.rzmPerevod;
                } else {
                    i = id != R.id.tv_common_content_transcript ? 15 : this.rzmTranscript;
                }
                if (i != 15) {
                    textView.setTextSize(i);
                }
            } else if (childAt instanceof TLabel) {
                ((TLabel) childAt).setTextSize(this.rzmArabic);
            } else if (childAt instanceof ViewGroup) {
                resizeTVs((ViewGroup) childAt);
            }
        }
    }
}
