package app.sakina.reader.adapters;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.text.Html;
import android.text.Layout;
import android.text.Spannable;
import android.text.style.ClickableSpan;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import app.sakina.reader.text.TypefaceManager;
import app.sakina.reader.text.TLabel;
import com.nex3z.flowlayout.FlowLayout;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.core.WordByWordRich;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.network.DownloadInternetFile;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;
import app.sakina.reader.models.CounterItem;
import app.sakina.reader.services.PageImageService;
import java.io.File;
import java.util.ArrayList;

public class QuranMemorizeListAdapter extends BaseAdapter {
    static final String ARRAY = "array";
    public static int NONE_SELECTED = -1518831496;
    static final String PACKAGE = "app.sakina.reader";
    public static int SELECTED = 0;
    static final String STRING_EMPTY = "";
    public static final String STRING_TAB = "    ";
    public static final String UNDERSCORE = "_";
    private Boolean ArabVisibility;
    private String[] Arabic;
    private Boolean PerevodVisibility;
    private String[] RUS;
    private String[] Trans;
    private Boolean TransVisibility;
    private int arabInCentre;
    private ArrayList<CounterItem> ayaConterArray;
    private int colorArabic;
    private int colorNum;
    private int colorPerevod;
    private int colorTrans;
    Context ctx;
    private boolean dynamicTheme;
    private float intervalArabic;
    private float intervalPerevod;
    private float intervalTrans;
    private boolean isEveryWord;
    private boolean isQFormat;
    private LayoutInflater mInflater;
    private boolean nightRead;
    private BitmapFactory.Options options;
    private String perevod;
    private Boolean pngVisibility;
    private boolean podkrashivat_chitaemoe;
    Resources res;
    private final QuranTextProvider resInst;
    private int rzmArabic;
    private int rzmNum;
    private int rzmPerevod;
    private int rzmTrans;
    SharedPreferences sPref;
    private Typeface shriftArabic;
    private Typeface shriftNum;
    private Typeface shriftPerevod;
    private Typeface shriftTrans;
    private String sura;
    private int suraNum;
    private Integer tFontID;
    private int tipNumShrift;
    private String trans;
    private final String vaiFolder;
    private final String vaiFolderPNG;
    WordByWordRich words;
    int wordsMushafVer;
    public static View.OnTouchListener ssilkaTochTL = new View.OnTouchListener() {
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
    private static View.OnTouchListener ssilkaToch = new View.OnTouchListener() {
        @Override
        public boolean onTouch(View view, MotionEvent motionEvent) {
            TextView textView = (TextView) view;
            Spannable newSpannable = Spannable.Factory.getInstance().newSpannable(textView.getText());
            int action = motionEvent.getAction();
            if (action != 1 && action != 0) {
                return false;
            }
            int x = (int) motionEvent.getX();
            int y = (int) motionEvent.getY();
            int totalPaddingLeft = x - textView.getTotalPaddingLeft();
            int totalPaddingTop = y - textView.getTotalPaddingTop();
            int scrollX = totalPaddingLeft + textView.getScrollX();
            int scrollY = totalPaddingTop + textView.getScrollY();
            Layout layout = textView.getLayout();
            int offsetForHorizontal = layout.getOffsetForHorizontal(layout.getLineForVertical(scrollY), scrollX);
            ClickableSpan[] clickableSpanArr = (ClickableSpan[]) newSpannable.getSpans(offsetForHorizontal, offsetForHorizontal, ClickableSpan.class);
            if (clickableSpanArr.length == 0) {
                return false;
            }
            if (action == 1) {
                clickableSpanArr[0].onClick(textView);
            }
            return true;
        }
    };
    public final String QURAN_ZUBRI = "pref_Quran_Zubri";
    private int playAya = -1;
    private final String PNG = PageImageService.PNG;

    private int ayaCor(int i) {
        return i + 1;
    }

    @Override
    public long getItemId(int i) {
        return i;
    }

    public QuranMemorizeListAdapter(Context context, ArrayList<CounterItem> arrayList, int i) {
        this.mInflater = LayoutInflater.from(context);
        this.ctx = context;
        this.ayaConterArray = arrayList;
        this.suraNum = i;
        this.res = context.getResources();
        this.sPref = context.getSharedPreferences("pref_Quran_Zubri", 0);
        this.vaiFolder = AppFolders.getPath_vaiQuran(context);
        this.vaiFolderPNG = this.vaiFolder + "/png/";
        this.resInst = QuranTextProvider.getInstance(context);
        this.words = new WordByWordRich(context, this.sPref, this.mInflater, this.suraNum);
        zagruz();
        getSuraFromResourcesToString(i);
        this.options = new BitmapFactory.Options();
        this.options.inPreferredConfig = Bitmap.Config.ALPHA_8;
    }

    @Override
    public int getCount() {
        return this.RUS.length;
    }

    public void changeVISIBILITY() {
        zagruz();
    }

    @Override
    public Object getItem(int i) {
        return Integer.valueOf(i);
    }

    @Override
    public View getView(int i, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        Bitmap decodeFile;
        if (view == null) {
            view = this.mInflater.inflate(R.layout.quran_zubri_list_item, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.Aya_Counter = (TextView) view.findViewById(R.id.tvCounter);
            viewHolder.Aya_Number = (TextView) view.findViewById(R.id.tvChapNumber);
            viewHolder.Aya_pic = (ImageView) view.findViewById(R.id.ivZubri);
            viewHolder.Aya_Ar_TL = (TLabel) view.findViewById(R.id.tvArabicTL);
            viewHolder.wordFrame = (FlowLayout) view.findViewById(R.id.linlay_words_frame);
            if (this.arabInCentre == 1) {
                viewHolder.wordFrame.setChildSpacing(-65536);
                RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) viewHolder.Aya_Ar_TL.getLayoutParams();
                layoutParams.addRule(11, 0);
                layoutParams.addRule(14);
                viewHolder.Aya_Ar_TL.setGravity(17);
                viewHolder.Aya_Ar_TL.setLayoutParams(layoutParams);
            }
            viewHolder.Aya_Ar_TL.setTextColor(this.colorArabic);
            viewHolder.Aya_Ar_TL.setTextSize(this.rzmArabic);
            viewHolder.Aya_Ar_TL.setTypeface(TypefaceManager.getTypeface(this.tFontID));
            viewHolder.Aya_Ar_TL.setExtraLineSpacing(this.intervalArabic);
            viewHolder.Aya_Ar_TL.setOnTouchListener(ssilkaTochTL);
            viewHolder.Aya_Trans = (TextView) view.findViewById(R.id.tvTransliteration);
            viewHolder.Aya_Trans.setTextColor(this.colorTrans);
            viewHolder.Aya_Trans.setTextSize(this.rzmTrans);
            viewHolder.Aya_Trans.setTypeface(this.shriftTrans);
            viewHolder.Aya_Trans.setLineSpacing(0.0f, this.intervalTrans);
            viewHolder.Aya_Ru = (TextView) view.findViewById(R.id.tvPerevod);
            viewHolder.Aya_Ru.setTextColor(this.colorPerevod);
            viewHolder.Aya_Ru.setTextSize(this.rzmPerevod);
            viewHolder.Aya_Ru.setTypeface(this.shriftPerevod);
            viewHolder.Aya_Ru.setLineSpacing(0.0f, this.intervalPerevod);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        int i2 = this.playAya;
        if (i2 == -1 || i == i2 - 1) {
            view.setBackgroundColor(SELECTED);
        } else {
            view.setBackgroundColor(NONE_SELECTED);
        }
        int counter = this.ayaConterArray.get(i).getCounter();
        if (counter > 0) {
            viewHolder.Aya_Counter.setVisibility(0);
            if (counter >= 99999) {
                viewHolder.Aya_Counter.setText("∞");
            } else {
                viewHolder.Aya_Counter.setText(counter + "");
            }
        } else {
            viewHolder.Aya_Counter.setVisibility(8);
        }
        if (this.pngVisibility.booleanValue() && (decodeFile = BitmapFactory.decodeFile(adrPicString(i + 1), this.options)) != null) {
            if (this.nightRead) {
                decodeFile = doInvert(decodeFile);
            }
            viewHolder.Aya_pic.setImageBitmap(decodeFile);
        }
        if (this.ArabVisibility.booleanValue()) {
            if (this.isEveryWord) {
                int i3 = this.wordsMushafVer;
                if (i3 == 2 || i3 == 1) {
                    viewHolder.Aya_Ar_TL.setSpanned(this.words.collectSpanAya(i + 1, this.suraNum));
                } else if (i3 == 3) {
                    this.words.setWords(viewHolder.wordFrame, i + 1, this.suraNum);
                }
            } else {
                viewHolder.Aya_Ar_TL.setSpanned(Html.fromHtml(this.isQFormat ? replaceHarf(this.Arabic[i]) : this.Arabic[i]));
            }
        }
        if (this.PerevodVisibility.booleanValue()) {
            viewHolder.Aya_Ru.setText(Html.fromHtml(this.RUS[i]));
        } else {
            viewHolder.Aya_Ru.setVisibility(8);
        }
        if (this.TransVisibility.booleanValue()) {
            viewHolder.Aya_Trans.setText(Html.fromHtml(this.Trans[i]));
        } else {
            viewHolder.Aya_Trans.setVisibility(8);
        }
        viewHolder.Aya_Number.setText(ayaCor(i) + "");
        viewHolder.Aya_Counter.setTag(this.ayaConterArray.get(i));
        viewHolder.Aya_Number.setTag(this.ayaConterArray);
        return view;
    }

    static class ViewHolder {
        TLabel Aya_Ar_TL;
        TextView Aya_Counter;
        TextView Aya_Number;
        TextView Aya_Ru;
        TextView Aya_Trans;
        ImageView Aya_pic;
        FlowLayout wordFrame;

        ViewHolder() {
        }
    }

    static String replaceHarf(String str) {
        return str.replace("رَٰ", "رَ\u200cٰ").replace("زَٰ", "زَ\u200cٰ").replace("دَٰ", "دَ\u200cٰ").replace("ذَٰ", "ذَ\u200cٰ").replace("وَٰ", "وَ\u200cٰ").replace("رَّٰ", "رَّ\u200bٰ").replace("زَّٰ", "زَّ\u200bٰ").replace("دَّٰ", "دَّ\u200bٰ").replace("ذَّٰ", "ذَّ\u200bٰ").replace("وَّٰ", "وَّ\u200bٰ").replace("َٰ", "َـٰ");
    }

    private String adrPicString(int i) {
        return this.vaiFolderPNG + this.suraNum + "_" + i + PageImageService.PNG;
    }

    public void setCounter(ArrayList<CounterItem> arrayList) {
        this.ayaConterArray = arrayList;
        notifyDataSetChanged();
    }

    public void setPlayingAyaNow(int i) {
        this.playAya = i;
    }

    public void setWordIndx(int i, int i2) {
        this.playAya = i;
    }

    public void getSuraFromResourcesToString(int i) {
        String valueOf = String.valueOf(i);
        this.RUS = this.resInst.getTextByNameKey(this.perevod, i);
        if (this.TransVisibility.booleanValue()) {
            this.Trans = this.resInst.getTextByNameKey(this.trans, i);
        }
        if (this.isEveryWord) {
            return;
        }
        this.Arabic = this.ctx.getResources().getStringArray(this.ctx.getResources().getIdentifier(this.sura + valueOf, "array", "app.sakina.reader"));
    }

    public void zagruz() {
        AppLog.d(BookmarksDb.LOG_TAG, "ListMix zagruz");
        this.pngVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.PNG_AYA_VIS, false));
        this.ArabVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.ARAB_VIS, true));
        this.TransVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.TAFSIR_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.TRANSLATE_VIS, true));
        this.isQFormat = this.sPref.getBoolean("ArabReshapeChb", false);
        this.arabInCentre = this.sPref.getInt(SettingsFonts.POSITION_KEY_ARAB, 1);
        this.podkrashivat_chitaemoe = this.sPref.getBoolean("Podkrashivat_za_chtecom", true);
        this.nightRead = this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
        this.sura = this.sPref.getString("Choose_Quran_text", DialogMushaf.Mushaf.QW_WORDS_TRANS.key);
        checkTransliteration();
        this.words.zagruz();
        this.perevod = this.sPref.getString("Choose_Perevod", DialogMushaf.Mushaf.P_KULIEV_OLD.key);
        this.tipNumShrift = this.sPref.getInt("typeFont_Numerator", 3);
        this.rzmArabic = this.sPref.getInt(SettingsFonts.SIZE_KEY_ARAB, 26);
        this.rzmPerevod = this.sPref.getInt(SettingsFonts.SIZE_KEY_PEREVOD, 15);
        this.rzmNum = this.sPref.getInt("sizeFont_Numerator", 15);
        this.rzmTrans = this.sPref.getInt(SettingsFonts.SIZE_KEY_TAFSIR, 17);
        this.colorArabic = this.sPref.getInt(SettingsFonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorPerevod = this.sPref.getInt(SettingsFonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorNum = this.sPref.getInt("colorFont_Numerator", ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorTrans = this.sPref.getInt(SettingsFonts.COLOR_KEY_TAFSIR, ThemeFontsConfig.DAY_FONT_COLOR);
        this.intervalArabic = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.intervalTrans = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_TAFSIR, 10) / 10.0f;
        this.tFontID = Integer.valueOf(this.resInst.getTahrirFontID(this.sPref.getString(SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_1)));
        this.shriftArabic = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_1);
        this.shriftPerevod = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_PEREVOD, null);
        this.shriftTrans = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_TAFSIR, null);
        this.shriftNum = SettingsFonts.changeShrift(this.ctx, this.sPref, SettingsFonts.FONT_KEY_NUMERATOR, null);
        AppLog.d(AppLog.MY_LOGS, "QuranNaizustAdapter Font " + this.shriftPerevod);
        this.isEveryWord = false;
        if (this.sura.contains(DialogMushaf.Mushaf.QW_WORDS.key)) {
            this.isEveryWord = true;
            this.wordsMushafVer = 1;
            if (this.sura.equals(DialogMushaf.Mushaf.QW_WORDS_TJVD.key)) {
                this.wordsMushafVer = 2;
            } else if (this.sura.contains(DialogMushaf.Mushaf.QW_WORDS_TRANS.key)) {
                this.wordsMushafVer = 3;
                this.rzmPerevod += 2;
            }
        }
        this.rzmArabic = convertSpToPixels(this.rzmArabic);
    }

    private void checkTransliteration() {
        this.trans = DialogMushaf.Mushaf.PT_TRANSLITER_ENG.key;
        String str = this.vaiFolder + DialogMushaf.DB_TXT_FOLDER + this.trans;
        File file = new File(str);
        if (!this.TransVisibility.booleanValue() || file.exists()) {
            return;
        }
        this.TransVisibility = false;
        new File(this.vaiFolder + DialogMushaf.DB_TXT_FOLDER).mkdirs();
        new DownloadInternetFile(this.ctx, str, Boolean.valueOf(DialogMushaf.isZipFile(this.trans))).execute(DialogMushaf.DB_URL_BEGIN + this.trans);
        ((Activity) this.ctx).finish();
    }

    public int convertSpToPixels(float f) {
        return (int) TypedValue.applyDimension(2, f, this.res.getDisplayMetrics());
    }

    public static Bitmap doInvert(Bitmap bitmap) {
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_4444);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint = new Paint();
        ColorMatrix colorMatrix = new ColorMatrix();
        colorMatrix.setSaturation(0.0f);
        ColorMatrix colorMatrix2 = new ColorMatrix();
        colorMatrix2.set(new float[]{-1.0f, 0.0f, 0.0f, 0.0f, 255.0f, 0.0f, -1.0f, 0.0f, 0.0f, 255.0f, 0.0f, 0.0f, -1.0f, 0.0f, 255.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f});
        colorMatrix2.preConcat(colorMatrix);
        paint.setColorFilter(new ColorMatrixColorFilter(colorMatrix2));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        return createBitmap;
    }
}
