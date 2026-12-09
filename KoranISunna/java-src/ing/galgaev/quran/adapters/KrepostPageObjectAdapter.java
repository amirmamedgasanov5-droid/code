package ing.galgaev.quran.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Resources;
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
import com.mta.tehreer.graphics.TypefaceManager;
import com.mta.tehreer.widget.TLabel;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Krepost_Activity;
import ing.galgaev.quran.activity.PrefFastBack;
import ing.galgaev.quran.activity.PrefFastFonts;
import ing.galgaev.quran.activity.ShowInZagolovokCommon;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PrefStarsCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.fragments.Infa_Common_Fragment;
import ing.galgaev.quran.intrface.MyPageInterface;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.BonusPlayerService;
import ing.galgaev.quran.service.PNG_Paper_Service;
import java.util.Set;

/* loaded from: classes.dex */
public class KrepostPageObjectAdapter extends PagerAdapter implements MyPageInterface {
    static final String ARABIC = "Arabic";
    static final String ARRAY = "array";
    public static final String DEF_BACKGROUND = "back_36";
    static final String DIVIDER = "Divider";
    static final String MP3 = ".mp3";
    static final String PACKAGE = "ing.galgaev.quran";
    static final String PEREVOD = "Perevod";
    static final String RAZBIVKA = "_razbivka";
    private static final String TAG_NAME_START = "myPage";
    static final String TRANSCRIPT = "Transcrip";
    static final String adrPackOne = "https://www.quran.ink/mp3/krepost/1/";
    static final String adrPackTwo = "https://www.quran.ink/mp3/krepost/2/";
    private Boolean ArabVisibility;
    private Boolean PerevodVisibility;
    private Boolean TranscriptVisibility;
    private int audioPackNum;
    private TextView chapter;
    private int colorArabic;
    private int colorPerevod;
    private int colorTranscript;
    private Context ctx;
    String fileName;
    private String[] glavi;
    private int[] glaviDlina;
    private int idBackground;
    private int idFontTL;
    private String[] imenaMassivovResKreposti;
    private float intervalArabic;
    private float intervalPerevod;
    private float intervalTranscript;
    private boolean isAlifLong;
    private boolean isAudioOn;
    private boolean isPerviiAyatKoranRes;
    boolean isShowOnlyStars;
    private String lastFileInMP;
    float lastFingers_Y;
    private LinearLayout llMain;
    private View mCurView;
    private LayoutInflater mInflater;
    ViewPager mViewPager;
    MediaPlayer mediaPlayer;
    int nowPos;
    private int posBuffer;
    Resources res;
    KoranResInst resKoran;
    private int rzmArabic;
    private int rzmArabicQuran;
    private int rzmPerevod;
    private int rzmTranscript;
    SharedPreferences sPref;
    private Typeface shriftArabic;
    private Typeface shriftPerevod;
    private Typeface shriftTranscript;
    Set<String> stars;
    int[] starsINT;
    private int txtOtstup;
    private boolean zdesDelitelyaPerevodNeNado;
    private final String abzac = "&nbsp;&nbsp;&nbsp;";
    private String[] defDelitel = {PEREVOD, ARABIC, TRANSCRIPT};
    View.OnClickListener clickAudiolistner = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.KrepostPageObjectAdapter.3
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (KrepostPageObjectAdapter.this.isAudioOn) {
                KrepostPageObjectAdapter.this.playNewPos((int[]) view.getTag());
            }
        }
    };
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.adapters.KrepostPageObjectAdapter.4
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            Log.d(DB_GBookmarks.LOG_TAG, "*****Проигрывание завершено");
            KrepostPageObjectAdapter.this.killMediaPlayer();
        }
    };
    private boolean isBottomEnable = true;

    public KrepostPageObjectAdapter(Context context, boolean z) {
        this.ctx = context;
        this.imenaMassivovResKreposti = this.ctx.getResources().getStringArray(R.array.krepost_string_array_adr_name);
        this.glavi = this.ctx.getResources().getStringArray(R.array.krepost_chapters_short);
        this.isShowOnlyStars = z;
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost Создан KrepostObjectAdapter");
        this.res = context.getResources();
        this.glaviDlina = this.res.getIntArray(R.array.krepost_chap_lenght);
        this.sPref = context.getSharedPreferences("pref_Krepost", 0);
        this.resKoran = KoranResInst.getInstance(this.ctx);
        zagruz();
        this.mViewPager = (ViewPager) ((Activity) this.ctx).findViewById(R.id.common_pager);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        int[] iArr;
        if (this.isShowOnlyStars && (iArr = this.starsINT) != null && iArr.length > 0) {
            return iArr.length;
        }
        return this.imenaMassivovResKreposti.length;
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

    @Override // androidx.viewpager.widget.PagerAdapter
    public Object instantiateItem(ViewGroup viewGroup, int i) {
        int[] iArr;
        this.mInflater = (LayoutInflater) this.ctx.getSystemService("layout_inflater");
        View inflate = this.mInflater.inflate(R.layout.krepost_main_text_sobirai, viewGroup, false);
        this.posBuffer = i;
        if (this.isShowOnlyStars && (iArr = this.starsINT) != null && iArr.length > 0) {
            this.posBuffer = iArr[i];
        }
        inflate.setTag(TAG_NAME_START + i);
        this.llMain = (LinearLayout) inflate.findViewById(R.id.KrepostSobiratelLinLay);
        setLinLayMargins(this.txtOtstup);
        this.chapter = (TextView) inflate.findViewById(R.id.tv_krrepost_chapter);
        ((LinearLayout) inflate.findViewById(R.id.LinLayBackground)).setBackgroundResource(this.idBackground);
        dobavit(this.posBuffer);
        ((ViewPager) viewGroup).addView(inflate);
        return inflate;
    }

    private void setLinLayMargins(int i) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.llMain.getLayoutParams();
        marginLayoutParams.setMargins(i, 0, i, 0);
        this.llMain.setLayoutParams(marginLayoutParams);
    }

    private void dobavit(int i) {
        String[] strArr;
        String[] stringArray = this.res.getStringArray(this.res.getIdentifier(this.imenaMassivovResKreposti[i], "array", "ing.galgaev.quran"));
        int identifier = this.res.getIdentifier(this.imenaMassivovResKreposti[i] + RAZBIVKA, "array", "ing.galgaev.quran");
        if (identifier != 0) {
            strArr = this.res.getStringArray(identifier);
        } else {
            strArr = this.defDelitel;
        }
        zagaolovok(i);
        this.isPerviiAyatKoranRes = true;
        this.zdesDelitelyaPerevodNeNado = strArr.length == 1;
        int length = strArr.length;
        int i2 = 0;
        int i3 = 0;
        while (i2 < length) {
            if (strArr[i2].equals(PEREVOD)) {
                if (length == i2 + 1) {
                    if (i2 > 1) {
                        dividerComment();
                    }
                    this.zdesDelitelyaPerevodNeNado = true;
                } else if (i2 > 1) {
                    BOLD_divider();
                }
                if (this.PerevodVisibility.booleanValue() | this.zdesDelitelyaPerevodNeNado) {
                    dobavitPerevodDua(stringArray[i2]);
                }
            } else if (strArr[i2].equals(ARABIC)) {
                i3++;
                if ((i2 == 3) | (i2 == 5)) {
                    Shalt_divider();
                }
                if (this.ArabVisibility.booleanValue()) {
                    dobavitArabicDua(stringArray[i2], i, i3);
                }
            } else if (strArr[i2].equals(TRANSCRIPT)) {
                if (this.TranscriptVisibility.booleanValue()) {
                    dobavitTranscriptDua(stringArray[i2], i, i3);
                }
            } else if (strArr[i2].indexOf(",") > 0) {
                dobavitKoran(strArr[i2]);
            } else if (strArr[i2].equals(DIVIDER)) {
                this.isPerviiAyatKoranRes = true;
                divider();
            }
            i2++;
        }
    }

    private void zagaolovok(int i) {
        if (this.stars.contains(String.valueOf(i))) {
            this.chapter.setBackgroundResource(R.drawable.krepost_zagolovok_main_star);
        }
        this.chapter.setText(Html.fromHtml(makeHTML_Title(i)));
        this.chapter.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.KrepostPageObjectAdapter.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int[] iArr = (int[]) view.getTag();
                Intent intent = new Intent();
                intent.setClass(KrepostPageObjectAdapter.this.ctx, ShowInZagolovokCommon.class);
                intent.putExtra(Infa_Common_Fragment.ZAGOLOVOK, KrepostPageObjectAdapter.this.makeZogolovok(iArr));
                intent.putExtra("nomerStranici", iArr[0]);
                intent.putExtra("shara", KrepostPageObjectAdapter.this.getShare_forPager());
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Krepost");
                intent.putExtra(PrefFastFonts.TITLES_SHORT, Krepost_Activity.imenaSHORT);
                intent.putExtra(PrefFastFonts.TITLES_FULL, Krepost_Activity.imenaFULL);
                KrepostPageObjectAdapter.this.ctx.startActivity(intent);
            }
        });
    }

    public String makeTitle(int i) {
        return Html.fromHtml(makeHTML_Title(i).replace("<br/>", UtilsTime.PROBEL)).toString();
    }

    private String makeHTML_Title(int i) {
        String str = this.imenaMassivovResKreposti[i];
        int lastIndexOf = str.lastIndexOf("_");
        int intValue = Integer.valueOf(str.substring(str.lastIndexOf("t") + 1, lastIndexOf)).intValue();
        int intValue2 = Integer.valueOf(str.substring(lastIndexOf + 1)).intValue();
        int i2 = intValue - 1;
        this.chapter.setTag(new int[]{i, i2, intValue2, this.glaviDlina[i]});
        if (this.glaviDlina[i] > 1) {
            return this.glavi[i2] + "<br/><big><font color=\"#313f52\">" + intValue2 + "</font>/<font color=\"#8a0000\">" + this.glaviDlina[i] + "</font></big>";
        }
        return this.glavi[i2] + "<br/>";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String makeZogolovok(int[] iArr) {
        int i = iArr[0] + 1;
        int i2 = iArr[1];
        int i3 = iArr[2];
        int i4 = iArr[3];
        return ("<h4>" + this.res.getStringArray(R.array.krepost_chapters)[i2] + "</h4>") + ("<br/><b>Глава № " + (i2 + 1) + "</b>") + ("<br/>" + i3 + " дуа' из " + i4 + " в этой главе") + ("<br/><i>Общий номер дуа' - <big>" + i + "</big></i>");
    }

    private void dobavitPerevodDua(String str) {
        View inflate = this.mInflater.inflate(R.layout.krepost_text_perevod, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_content_perevod);
        textView.setTextColor(this.colorPerevod);
        textView.setTextSize(this.rzmPerevod);
        textView.setTypeface(this.shriftPerevod);
        textView.setLineSpacing(0.0f, this.intervalPerevod);
        textView.setText(Html.fromHtml("&nbsp;&nbsp;&nbsp;" + str));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
        if (this.zdesDelitelyaPerevodNeNado) {
            return;
        }
        divider();
    }

    private void dobavitArabicDua(String str, int i, int i2) {
        View inflate = this.mInflater.inflate(R.layout.krepost_pager_text_arabic, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_content_arabic);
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

    private void dobavitKoran(String str) {
        View inflate = this.mInflater.inflate(R.layout.krepost_quran_one_aya_item, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        this.resKoran.str_numSURA_z_numAYA(str);
        TextView textView = (TextView) inflate.findViewById(R.id.zagolovok);
        if (this.isPerviiAyatKoranRes) {
            String str2 = this.resKoran.getSursTitles_Transliteration()[this.resKoran.getSuraPos() - 1];
            String str3 = this.resKoran.getSursTitles_Perevod()[this.resKoran.getSuraPos() - 1];
            if (this.resKoran.getAyaIndex() > 0) {
                textView.setText(Html.fromHtml("<b>" + str2 + " - " + str3 + " : " + this.resKoran.getAyaNum() + "</b>"));
            } else {
                textView.setText(Html.fromHtml("<b>" + str2 + " - " + str3 + "</b>"));
            }
            this.isPerviiAyatKoranRes = false;
        } else {
            textView.setVisibility(8);
            dividerTransperent();
        }
        TLabel tLabel = (TLabel) inflate.findViewById(R.id.tvArabicAyaName);
        tLabel.setTextColor(this.colorArabic);
        tLabel.setTextSize(this.rzmArabicQuran);
        tLabel.setTypeface(TypefaceManager.getTypeface(Integer.valueOf(this.idFontTL)));
        tLabel.setLineHeightMultiplier(this.intervalArabic);
        tLabel.setSpanned(Html.fromHtml(this.resKoran.getStringARABIC(this.isAlifLong)));
        TextView textView2 = (TextView) inflate.findViewById(R.id.tvPerevodAyaName);
        textView2.setTextColor(this.colorPerevod);
        textView2.setTextSize(this.rzmPerevod);
        textView2.setTypeface(this.shriftPerevod, 1);
        textView2.setLineSpacing(0.0f, this.intervalPerevod);
        textView2.setText(Html.fromHtml("\r" + this.resKoran.getStringPEREVOD()));
        inflate.setTag(this.resKoran.getSuraPos() + "," + this.resKoran.getAyaIndex());
        inflate.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.KrepostPageObjectAdapter.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String obj = view.getTag().toString();
                int indexOf = obj.indexOf(",");
                new StartQuranMode(KrepostPageObjectAdapter.this.ctx, Integer.parseInt(obj.substring(0, indexOf)), Integer.parseInt(obj.substring(indexOf + 1, obj.length())), true);
            }
        });
        this.llMain.addView(inflate, layoutParams);
    }

    private void dobavitTranscriptDua(String str, int i, int i2) {
        View inflate = this.mInflater.inflate(R.layout.krepost_text_transcript, (ViewGroup) null);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -2);
        TextView textView = (TextView) inflate.findViewById(R.id.tv_common_content_transcript);
        textView.setTextColor(this.colorTranscript);
        textView.setTextSize(this.rzmTranscript);
        textView.setTypeface(this.shriftTranscript);
        textView.setLineSpacing(0.0f, this.intervalTranscript);
        textView.setText(Html.fromHtml("&nbsp;&nbsp;&nbsp;" + str));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.llMain.addView(inflate, layoutParams);
        textView.setTag(new int[]{i + 1, i2});
        textView.setOnClickListener(this.clickAudiolistner);
    }

    public MediaPlayer getMediaPlayer() {
        return this.mediaPlayer;
    }

    public void playNewPos(int[] iArr) {
        String str;
        if (!this.isBottomEnable) {
            new VaiToast(this.ctx, "Идет Загрузка", 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS);
            return;
        }
        if (iArr[1] == 1) {
            this.fileName = "k_" + iArr[0] + MP3;
        } else {
            this.fileName = "k_" + iArr[0] + "_" + iArr[1] + MP3;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "файл -  " + this.fileName);
        String str2 = this.fileName;
        String str3 = "https://www.quran.ink/mp3/krepost/1/" + this.fileName;
        if (this.audioPackNum == 2) {
            str3 = "https://www.quran.ink/mp3/krepost/2/" + this.fileName;
            str = "Krepost/2/";
        } else {
            str = "Krepost/1/";
        }
        this.ctx.startService(new Intent(this.ctx, (Class<?>) BonusPlayerService.class).putExtra("posData", iArr).putExtra("localPath", str).putExtra("fileName", this.fileName).putExtra("inetURL", str3).putExtra("title", "Крепость Мусульманина").putExtra("summary", summaryInNotif(iArr[0] - 1)));
    }

    private String summaryInNotif(int i) {
        String str = this.imenaMassivovResKreposti[i];
        int lastIndexOf = str.lastIndexOf("_");
        int intValue = Integer.valueOf(str.substring(str.lastIndexOf("t") + 1, lastIndexOf)).intValue();
        int intValue2 = Integer.valueOf(str.substring(lastIndexOf + 1, str.length())).intValue();
        if (this.glaviDlina[i] > 1) {
            return Html.fromHtml(this.glavi[intValue - 1] + " (" + intValue2 + PNG_Paper_Service.IN_DIR + this.glaviDlina[i] + ")").toString();
        }
        return Html.fromHtml(this.glavi[intValue - 1]).toString();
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

    @Override // androidx.viewpager.widget.PagerAdapter
    public void setPrimaryItem(ViewGroup viewGroup, int i, Object obj) {
        this.mCurView = (View) obj;
        this.nowPos = i;
        Log.d(DB_GBookmarks.LOG_TAG, "Сейчас страница " + this.nowPos);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String[] getShare_forPager() {
        String replace = getTextFromPager((ViewGroup) this.mCurView, new StringBuilder()).replace("◢", "").replace("▲", "");
        Log.d(DB_GBookmarks.LOG_TAG, replace);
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

    @Override // ing.galgaev.quran.intrface.MyPageInterface
    public void changeVISIBILITY() {
        zagruz();
    }

    public void fontSizeTwoFingers(float f) {
        if (f < 0.0f) {
            f *= -1.0f;
        }
        if (this.lastFingers_Y > f && this.rzmPerevod > 6) {
            setTLsize(-2);
            this.rzmArabic--;
            this.rzmPerevod--;
            this.rzmTranscript--;
        }
        if (this.lastFingers_Y < f && this.rzmPerevod < 50) {
            setTLsize(2);
            this.rzmArabic++;
            this.rzmPerevod++;
            this.rzmTranscript++;
        }
        this.lastFingers_Y = f;
        setTextSizeInVisble3Pages();
    }

    private void setTLsize(int i) {
        this.rzmArabic = KoranResInst.convertPixelToSp(this.ctx, this.rzmArabic);
        this.rzmArabic += i;
        this.rzmArabic = KoranResInst.convertSpToPixels(this.ctx, this.rzmArabic);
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
                case 2131297150: goto L2d;
                case 2131297151: goto L2a;
                case 2131297152: goto L27;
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
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.adapters.KrepostPageObjectAdapter.resizeTVs(android.view.ViewGroup):void");
    }

    public void zagruz() {
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost zagruz");
        this.TranscriptVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.TAFSIR_VIS, true));
        this.ArabVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.ARAB_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.TRANSLATE_VIS, true));
        this.idBackground = this.res.getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, DEF_BACKGROUND), "drawable", "ing.galgaev.quran");
        this.txtOtstup = this.sPref.getInt(MenuF_Fonts.FONT_KEY_INDENT_GROUP, 10);
        this.isAudioOn = this.sPref.getBoolean("audioON", true);
        PrefStarsCommon prefStarsCommon = new PrefStarsCommon(this.ctx, "pref_Krepost");
        this.stars = prefStarsCommon.getStarsPagesSet();
        this.starsINT = prefStarsCommon.getStarsPagesNums();
        this.rzmArabic = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_ARAB, 21);
        this.rzmPerevod = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 17);
        this.rzmTranscript = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_TAFSIR, 18);
        this.colorArabic = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorPerevod = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorTranscript = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_TAFSIR, ThemeFontsConfig.DAY_FONT_COLOR);
        this.intervalArabic = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.intervalTranscript = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_TAFSIR, 13) / 10.0f;
        this.shriftArabic = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_1);
        this.rzmArabicQuran = KoranResInst.convertSpToPixels(this.ctx, this.rzmArabic + 5);
        String string = this.sPref.getString(MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_8);
        this.isAlifLong = KoranResInst.isLongAlifFont(string);
        this.idFontTL = this.resKoran.getTahrirFontID(string);
        this.shriftPerevod = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_PEREVOD, null);
        this.shriftTranscript = MenuF_Fonts.changeShrift(this.ctx, this.sPref, MenuF_Fonts.FONT_KEY_TAFSIR, MenuF_Fonts.RU_FONT_23);
        this.audioPackNum = this.sPref.getInt("AudioPackNum", 1);
    }

    @Override // ing.galgaev.quran.intrface.MyPageInterface
    public void restoreMPlayer(String[] strArr) {
        int identifier = this.res.getIdentifier(strArr[0], "raw", "ing.galgaev.quran");
        this.fileName = strArr[0];
        this.lastFileInMP = strArr[0];
        this.mediaPlayer = MediaPlayer.create(this.ctx, identifier);
        this.mediaPlayer.seekTo(Integer.valueOf(strArr[1]).intValue());
        this.mediaPlayer.start();
        this.mediaPlayer.setOnCompletionListener(this.onCompletionListener);
    }

    @Override // ing.galgaev.quran.intrface.MyPageInterface
    public String[] dataSaveMPlayer() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer == null) {
            return new String[]{"noPlay", "noPlay"};
        }
        int currentPosition = mediaPlayer.getCurrentPosition();
        killMediaPlayer();
        return new String[]{this.fileName, String.valueOf(currentPosition)};
    }

    @Override // ing.galgaev.quran.intrface.MyPageInterface
    public void killMediaPlayer() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
            this.mediaPlayer.reset();
            this.mediaPlayer.release();
            this.mediaPlayer = null;
        }
    }
}
