package ing.galgaev.quran.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.os.AsyncTask;
import android.os.Bundle;
import android.text.Html;
import android.text.Spannable;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.widget.NestedScrollView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.mta.tehreer.graphics.TypefaceManager;
import com.mta.tehreer.widget.TLabel;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Show_other_pref;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.common.WordByWord;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.dialog.DialogSendMail;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.objects.SOElement;
import ing.galgaev.quran.saview.SaViewPager;
import java.util.ArrayList;
import java.util.Arrays;

/* loaded from: classes.dex */
public class ShowOtherPageObjectAdapter extends PagerAdapter {
    public static View.OnTouchListener ssilkaTochTL = new View.OnTouchListener() { // from class: ing.galgaev.quran.adapters.ShowOtherPageObjectAdapter.1
        @Override // android.view.View.OnTouchListener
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
            int hitTestPosition = tLabel.hitTestPosition(x + tLabel.getScrollX(), y + tLabel.getScrollY());
            ClickableSpan[] clickableSpanArr = (ClickableSpan[]) newSpannable.getSpans(hitTestPosition, hitTestPosition, ClickableSpan.class);
            if (clickableSpanArr.length == 0) {
                return false;
            }
            if (action == 1) {
                clickableSpanArr[0].onClick(tLabel);
            }
            return true;
        }
    };
    private Typeface bufShrift;
    private int colorArabic;
    private int colorPerevod;
    private int colorTafsir;
    private Context ctx;
    private DialogSendMail dgSendMail;
    private int idBackground;
    private int idFontTL;
    private float intervalArabic;
    private float intervalPerevod;
    private float intervalTafsir;
    private boolean isArabVisibility;
    boolean isClosingActivity;
    private boolean isPerevodVisibility;
    private boolean isTafsirVisibility;
    float lastFingers_Y;
    private View mCurView;
    private LayoutInflater mInflater;
    private final ViewPager mViewPager;
    int nomerSuri;
    int nowPos;
    Resources res;
    KoranResInst resInst;
    private int rzmArabic;
    private int rzmPerevod;
    private int rzmTafsir;
    private Typeface shriftArabic;
    private Typeface shriftPerevod;
    private Typeface shriftTafsir;
    SharedPreferences sp_Menu;
    private ArrayList<String> textsList;
    TLabel tv_SO_arab;
    private int txtOtstup;
    private String verMushaf;
    private WordByWord words;
    private LinearLayout words_box;
    private final String DEF_BACKGROUND = "back_25";
    StringBuilder sharePagerText = new StringBuilder();

    public ShowOtherPageObjectAdapter(Context context, int i) {
        this.ctx = context;
        this.nomerSuri = i;
        Log.d(DB_GBookmarks.LOG_TAG, "Создан ObjectAdapter");
        this.resInst = KoranResInst.getInstance(this.ctx);
        this.res = this.ctx.getResources();
        this.sp_Menu = this.ctx.getSharedPreferences(Show_other_pref.PREF_SHOW_OTHER, 0);
        this.mInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        this.words = new WordByWord(this.ctx, this.sp_Menu, this.mInflater, this.nomerSuri);
        sPrefLoad();
        Log.d(DB_GBookmarks.LOG_TAG, "Колличество ключенных Текстов " + this.textsList.size() + UtilsTime.PROBEL + this.textsList.iterator());
        this.dgSendMail = new DialogSendMail();
        this.mViewPager = (ViewPager) ((Activity) this.ctx).findViewById(R.id.saPager);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String[] getResName(String str, int i) {
        Log.d(DB_GBookmarks.LOG_TAG, "Ресурс " + str + i);
        return this.resInst.getOneSuraTextByNameKey(str, i);
    }

    private String[] getEmptySura(String str, int i) {
        Log.d(DB_GBookmarks.LOG_TAG, "Ресурс " + str + i);
        return this.resInst.getTextByNameKey(str, i);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return this.resInst.getKol_aya_v_surah()[this.nomerSuri - 1];
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void notifyDataSetChanged() {
        Log.d(DB_GBookmarks.LOG_TAG, "ShowOtherPageObjectAdapter notifyDataSetChanged");
        sPrefLoad();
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
        View inflate = this.mInflater.inflate(R.layout.show_in_listmix_other, viewGroup, false);
        inflate.setTag(SaViewPager.TAG_FIND_PAGE + i);
        this.tv_SO_arab = (TLabel) inflate.findViewById(R.id.tv_SO_arab);
        if (this.isArabVisibility && !this.verMushaf.equals(DialogMushaf.Mushaf.QW_WORDS_TRANS)) {
            this.tv_SO_arab.setTypeface(TypefaceManager.getTypeface(Integer.valueOf(this.idFontTL)));
            this.tv_SO_arab.setTextSize(this.rzmArabic);
            this.tv_SO_arab.setExtraLineSpacing(this.intervalArabic);
            this.tv_SO_arab.setOnTouchListener(ssilkaTochTL);
            this.tv_SO_arab.setSpanned(this.words.getCollectedText(i + 1));
            this.tv_SO_arab.setTextColor(this.colorArabic);
        } else {
            this.tv_SO_arab.setVisibility(8);
        }
        LinearLayout linearLayout = (LinearLayout) inflate.findViewById(R.id.idLinlayBox);
        setLinLayMargins(linearLayout, this.txtOtstup);
        for (int i2 = 0; i2 < this.textsList.size(); i2++) {
            new ReadTextAsync(linearLayout, i, i2).execute(this.textsList.get(i2));
        }
        ((ViewPager) viewGroup).addView(inflate);
        return inflate;
    }

    private void setLinLayMargins(LinearLayout linearLayout, int i) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) linearLayout.getLayoutParams();
        marginLayoutParams.setMargins(i, 0, i, 0);
        linearLayout.setLayoutParams(marginLayoutParams);
    }

    public void stopReadingData() {
        this.isClosingActivity = true;
    }

    private class ReadTextAsync extends AsyncTask<String, Integer, String> {
        SOElement el;
        private int inxTxtInList;
        private LinearLayout linBox;
        private int posPage;

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onProgressUpdate(Integer... numArr) {
        }

        public ReadTextAsync(LinearLayout linearLayout, int i, int i2) {
            this.linBox = linearLayout;
            this.posPage = i;
            this.inxTxtInList = i2;
        }

        @Override // android.os.AsyncTask
        protected void onCancelled() {
            super.onCancelled();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public String doInBackground(String... strArr) {
            if (ShowOtherPageObjectAdapter.this.isClosingActivity) {
                return null;
            }
            this.el = new SOElement(ShowOtherPageObjectAdapter.this.ctx, strArr[0]);
            if (this.el.isPerevod()) {
                this.el.setVisible(ShowOtherPageObjectAdapter.this.isPerevodVisibility);
                this.el.setSize(ShowOtherPageObjectAdapter.this.rzmPerevod);
                this.el.setColor(ShowOtherPageObjectAdapter.this.colorPerevod);
                this.el.setInterval(ShowOtherPageObjectAdapter.this.intervalPerevod);
                this.el.setShrift(ShowOtherPageObjectAdapter.this.shriftPerevod);
            } else if (this.el.isTafsir()) {
                this.el.setVisible(ShowOtherPageObjectAdapter.this.isTafsirVisibility);
                this.el.setSize(ShowOtherPageObjectAdapter.this.rzmTafsir);
                this.el.setColor(ShowOtherPageObjectAdapter.this.colorTafsir);
                this.el.setInterval(ShowOtherPageObjectAdapter.this.intervalTafsir);
                SOElement sOElement = this.el;
                sOElement.setShrift(sOElement.isArabicText() ? ShowOtherPageObjectAdapter.this.shriftArabic : ShowOtherPageObjectAdapter.this.shriftTafsir);
            }
            ShowOtherPageObjectAdapter showOtherPageObjectAdapter = ShowOtherPageObjectAdapter.this;
            String str = showOtherPageObjectAdapter.getResName(strArr[0], showOtherPageObjectAdapter.nomerSuri)[this.posPage];
            this.el.setText(str);
            Log.d(DB_GBookmarks.LOG_TAG, this.posPage + " Собираю текст - " + strArr[0]);
            return str;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        public void onPostExecute(String str) {
            if (ShowOtherPageObjectAdapter.this.isClosingActivity || str == null || str.length() < 3 || !this.el.isVisible()) {
                return;
            }
            View inflate = ShowOtherPageObjectAdapter.this.mInflater.inflate(R.layout.show_other_tv_inflate, (ViewGroup) null);
            TextView textView = (TextView) inflate.findViewById(R.id.tv_SO_head);
            textView.setTag(this.el.getTextKey());
            textView.setText(Html.fromHtml(this.el.getTitle()));
            TextView textView2 = (TextView) inflate.findViewById(R.id.tv_SO_context);
            textView2.setTag(this.el.getTextKey());
            textView2.setTextSize(this.el.getSize());
            textView2.setTextColor(this.el.getColor());
            textView2.setLineSpacing(0.0f, this.el.getInterval());
            textView2.setMovementMethod(LinkMovementMethod.getInstance());
            textView2.setTypeface(this.el.getShrift());
            textView2.setText(Html.fromHtml(this.el.getText()));
            ImageView imageView = (ImageView) inflate.findViewById(R.id.iv_letter_to_translator);
            if (this.el.isNoMail()) {
                imageView.setVisibility(8);
            } else {
                imageView.setTag(new String[]{this.el.getMailTo(), this.el.getMailWhatText()});
                imageView.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.ShowOtherPageObjectAdapter.ReadTextAsync.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        String[] strArr = (String[]) view.getTag();
                        ShowOtherPageObjectAdapter.this.sendMail(strArr[0], strArr[1], ReadTextAsync.this.posPage);
                    }
                });
            }
            this.linBox.addView(inflate);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendMail(String str, String str2, int i) {
        Bundle bundle = new Bundle();
        bundle.putString(DialogSendMail.MAIL_ADR_KEY, str);
        bundle.putString(DialogSendMail.MAIL_CTX_KEY, str2);
        bundle.putInt(DialogSendMail.MAIL_SURA, this.nomerSuri);
        bundle.putInt(DialogSendMail.MAIL_AYA, i + 1);
        this.dgSendMail.setArguments(bundle);
        this.dgSendMail.show(((AppCompatActivity) this.ctx).getSupportFragmentManager(), "dgSendMail");
    }

    void sPrefLoad() {
        this.words.zagruz();
        this.verMushaf = this.sp_Menu.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_UTHMAN_TJVD.key);
        this.txtOtstup = this.sp_Menu.getInt(MenuF_Fonts.FONT_KEY_INDENT_GROUP, 0);
        String str = DialogMushaf.Mushaf.P_KULIEV_NEW.key;
        try {
            str = this.sp_Menu.getString(DialogMushaf.MULTI_TEXTS_KEY, DialogMushaf.MULTI_TEXTS_DEF);
        } catch (ClassCastException unused) {
            Log.d(DB_GBookmarks.LOG_TAG, "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! ОБНОВИЛ ТЕКСТЫ");
            this.sp_Menu.edit().putString(DialogMushaf.MULTI_TEXTS_KEY, DialogMushaf.MULTI_TEXTS_DEF).apply();
        }
        this.textsList = new ArrayList<>();
        if (!str.isEmpty()) {
            this.textsList = new ArrayList<>(Arrays.asList(str.split(";")));
        }
        checkDB_files();
        this.isArabVisibility = this.sp_Menu.getBoolean(MenuF_Visibility.ARAB_VIS, true);
        this.isPerevodVisibility = this.sp_Menu.getBoolean(MenuF_Visibility.TRANSLATE_VIS, true);
        this.isTafsirVisibility = this.sp_Menu.getBoolean(MenuF_Visibility.TAFSIR_VIS, true);
        Log.d(DB_GBookmarks.LOG_TAG, "ТЕКСТЫ " + this.textsList.size());
        this.rzmPerevod = this.sp_Menu.getInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 15);
        this.rzmTafsir = this.sp_Menu.getInt(MenuF_Fonts.SIZE_KEY_TAFSIR, 16);
        this.colorArabic = this.sp_Menu.getInt(MenuF_Fonts.COLOR_KEY_ARAB, -1);
        this.colorPerevod = this.sp_Menu.getInt(MenuF_Fonts.COLOR_KEY_PEREVOD, -1);
        this.colorTafsir = this.sp_Menu.getInt(MenuF_Fonts.COLOR_KEY_TAFSIR, -1);
        this.intervalArabic = this.sp_Menu.getInt(MenuF_Fonts.INTERVAL_KEY_ARAB, 12) / 10.0f;
        this.intervalPerevod = this.sp_Menu.getInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.intervalTafsir = this.sp_Menu.getInt(MenuF_Fonts.INTERVAL_KEY_TAFSIR, 10) / 10.0f;
        this.rzmArabic = this.sp_Menu.getInt(MenuF_Fonts.SIZE_KEY_ARAB, 27);
        this.rzmArabic = KoranResInst.convertSpToPixels(this.ctx, this.rzmArabic);
        this.idFontTL = this.resInst.getTahrirFontID(this.sp_Menu.getString(MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_8));
        this.shriftPerevod = MenuF_Fonts.changeShrift(this.ctx, this.sp_Menu, MenuF_Fonts.FONT_KEY_PEREVOD, null);
        this.shriftTafsir = MenuF_Fonts.changeShrift(this.ctx, this.sp_Menu, MenuF_Fonts.FONT_KEY_TAFSIR, null);
    }

    private void checkDB_files() {
        boolean z = false;
        for (int i = 0; i < this.textsList.size(); i++) {
            String str = this.textsList.get(i);
            if (!DialogMushaf.isExistDB(this.ctx, str)) {
                this.textsList.remove(str);
                z = true;
            }
        }
        if (z) {
            this.sp_Menu.edit().putString(DialogMushaf.MULTI_TEXTS_KEY, TextUtils.join(";", this.textsList)).apply();
        }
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
            this.rzmTafsir--;
        }
        if (this.lastFingers_Y < f && (i = this.rzmPerevod) < 50) {
            this.rzmArabic++;
            this.rzmPerevod = i + 1;
            this.rzmTafsir++;
        }
        this.lastFingers_Y = f;
        setTextSizeInVisble3Pages();
    }

    public View getViewGroupTextContainer() {
        return this.mCurView.findViewById(R.id.show_other_pager_container);
    }

    public String getShareText() {
        return getShareTextFromVisiblePage((ViewGroup) getViewGroupTextContainer());
    }

    private String getShareTextFromVisiblePage(ViewGroup viewGroup) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof TextView) {
                String str = (String) childAt.getTag();
                if (str == null || !str.equals(DialogMushaf.Mushaf.P_KULIEV_NEW.key)) {
                    if (str != null && str.equals(DialogMushaf.Mushaf.P_ADEL.key)) {
                        this.sharePagerText.append("\n \n \n" + ((TextView) childAt).getText().toString().replace("#", ""));
                    } else {
                        this.sharePagerText.append("\n \n \n" + ((TextView) childAt).getText().toString());
                    }
                }
            } else if (childAt instanceof ViewGroup) {
                getShareTextFromVisiblePage((ViewGroup) childAt);
            }
        }
        return this.sharePagerText.toString();
    }

    public void setTextSizeInVisble3Pages() {
        resizeTVs((ViewGroup) this.mCurView);
        ViewPager viewPager = this.mViewPager;
        StringBuilder sb = new StringBuilder();
        sb.append(SaViewPager.TAG_FIND_PAGE);
        sb.append(this.nowPos - 1);
        ViewGroup viewGroup = (ViewGroup) viewPager.findViewWithTag(sb.toString());
        if (viewGroup != null) {
            resizeTVs(viewGroup);
        }
        ViewGroup viewGroup2 = (ViewGroup) this.mViewPager.findViewWithTag(SaViewPager.TAG_FIND_PAGE + (this.nowPos + 1));
        if (viewGroup2 != null) {
            resizeTVs(viewGroup2);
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
                if (id == R.id.tv_SO_arab) {
                    i = this.rzmArabic;
                } else {
                    i = id != R.id.tv_SO_context ? 15 : this.rzmPerevod;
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
