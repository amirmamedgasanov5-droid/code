package app.sakina.reader.adapters;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.text.Html;
import android.text.Layout;
import android.text.Spannable;
import android.text.style.ClickableSpan;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.text.TypefaceManager;
import app.sakina.reader.text.TLabel;
import app.sakina.reader.R;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;
import app.sakina.reader.models.CounterItem;
import app.sakina.reader.models.FavoriteChild;
import app.sakina.reader.models.FavoriteGroup;
import java.util.ArrayList;
import java.util.List;

public class QuranGBookmarksRecyclerAdapter extends RecyclerView.Adapter<QuranGBookmarksRecyclerAdapter.ViewHolder> {
    static int ArabInCentre = 0;
    static Boolean ArabReshape = null;
    static Boolean ArabVisibility = null;
    static String[] Arabic = null;
    static final int CENTRE_POS = 1;
    static String NomerSuri = null;
    static int NumeratorInCentre = 0;
    static final String PACKAGENAME = "app.sakina.reader";
    static int PerevodInCentre = 0;
    static Boolean PerevodVisibility = null;
    static final String RES_ARRAY = "array";
    static final int RIGHT_POS = 2;
    static String[] RUS = null;
    static final String TAFSIR = DialogMushaf.Mushaf.T_SAADI_RU.key;
    static final String TAG = "myLogs";
    static String[] Tafsir = null;
    static int TafsirInCentre = 0;
    static Boolean TafsirVisibility = null;
    private static int backDrawId = 0;
    static int bold_italicArabic = 0;
    static int bold_italicNumerator = 0;
    static int bold_italicPerevod = 0;
    static int bold_italicTafsir = 0;
    private static boolean bold_italic_ON = false;
    static int colorArabic = 0;
    private static int colorDividerC = 0;
    private static int colorDividerL = 0;
    private static int colorDividerR = 0;
    static int colorNum = 0;
    static int colorPerevod = 0;
    static int colorTafsir = 0;
    private static int heightDivider = 0;
    private static int idFontTL = 0;
    static float intervalArabic = 0.0f;
    static float intervalPerevod = 0.0f;
    static float intervalTafsir = 0.0f;
    private static boolean isAlifLong = false;
    static boolean isCrutimUp = false;
    static boolean nightRead = false;
    static Boolean numeratorDigits = null;
    static String perevod = null;
    static Boolean pngVisibility = null;
    static boolean podkrashivat_chitaemoe = false;
    static QuranTextProvider res = null;
    static int rzmArabic = 0;
    static int rzmNum = 0;
    static int rzmPerevod = 0;
    static int rzmTafsir = 0;
    private static boolean screenOn = false;
    static Typeface shriftArabic = null;
    static Typeface shriftNum = null;
    static Typeface shriftPerevod = null;
    static Typeface shriftTafsir = null;
    static String sura = null;
    static final String tKEY = "tafsir_key";
    private ArrayList<CounterItem> ayaConterArray;
    AdapterClickListener clickPeredast;
    Context ctx;
    private List<FavoriteChild> deti;
    private FavoriteGroup oneGroup;
    String[] quran;
    String[] tafsir;
    Typeface tfRU;
    String[] translate;
    final String tafsirVER = DialogMushaf.Mushaf.T_SAADI_RU.key;
    final String perevodVER = DialogMushaf.Mushaf.P_KULIEV_OLD.key;
    final String suraVER = DialogMushaf.Mushaf.Q_UTHMAN.key;
    final String tKey = tKEY;
    int lastSura = -5;
    int lastAya = -5;

    public QuranGBookmarksRecyclerAdapter(Context context, AdapterClickListener myAdapterClickListner, FavoriteGroup stars_Group, ArrayList<CounterItem> arrayList) {
        this.ctx = context;
        this.oneGroup = stars_Group;
        this.clickPeredast = myAdapterClickListner;
        this.ayaConterArray = arrayList;
        res = QuranTextProvider.getInstance(this.ctx);
        this.deti = stars_Group.getSpisokChildov();
    }

    public void setCounter(ArrayList<CounterItem> arrayList) {
        this.ayaConterArray = arrayList;
    }

    @Override
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.quran_groups_item_quran, viewGroup, false);
        inflate.setBackgroundResource(backDrawId);
        return new ViewHolder(inflate);
    }

    public void refreshAdapter(FavoriteGroup stars_Group, ArrayList<CounterItem> arrayList) {
        this.oneGroup = stars_Group;
        this.deti = stars_Group.getSpisokChildov();
        this.ayaConterArray = arrayList;
        notifyDataSetChanged();
    }

    @Override
    public void onBindViewHolder(ViewHolder viewHolder, int i) {
        int counter = this.ayaConterArray.get(i).getCounter();
        if (counter > 0) {
            viewHolder.textCounter.setVisibility(0);
            if (counter >= 99999) {
                viewHolder.textCounter.setText("∞");
            } else {
                viewHolder.textCounter.setText(counter + "");
            }
        } else {
            viewHolder.textCounter.setVisibility(8);
        }
        FavoriteChild stars_Child = this.deti.get(i);
        res.setSura_AyaPos(stars_Child.getSuraNum(), stars_Child.getAyaNum() - 1);
        viewHolder.textNumber.setText(stars_Child.getSuraNum() + " : " + stars_Child.getAyaNum());
        if (ArabVisibility.booleanValue()) {
            viewHolder.textArabic.setSpanned(Html.fromHtml(res.getStringARABIC(isAlifLong)));
        }
        if (PerevodVisibility.booleanValue()) {
            viewHolder.textPerevod.setText(Html.fromHtml(res.getStringPEREVOD()));
        }
        if (TafsirVisibility.booleanValue()) {
            viewHolder.textTafsir.setText(Html.fromHtml(res.getStringTAFSIR()));
        }
        if (stars_Child.getComment().equals("")) {
            viewHolder.textComment.setVisibility(8);
        } else {
            viewHolder.textComment.setText(stars_Child.getComment());
        }
    }

    @Override
    public int getItemCount() {
        return this.deti.size();
    }

    class ViewHolder extends RecyclerView.ViewHolder {
        View.OnClickListener clickListener;
        View.OnClickListener ivClickListner;
        private ImageView ivMenu;
        View.OnLongClickListener longClickListener;
        private View.OnTouchListener ssilkaToch;
        private TLabel textArabic;
        private TextView textComment;
        private TextView textCounter;
        private TextView textNumber;
        private TextView textPerevod;
        private TextView textTafsir;

        public ViewHolder(View view) {
            super(view);
            this.ivClickListner = new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    QuranGBookmarksRecyclerAdapter.this.clickPeredast.simpleClick(ViewHolder.this.getLayoutPosition(), view2);
                }
            };
            this.clickListener = new View.OnClickListener() {
                @Override
                public void onClick(View view2) {
                    QuranGBookmarksRecyclerAdapter.this.clickPeredast.simpleClick(ViewHolder.this.getLayoutPosition(), view2);
                }
            };
            this.longClickListener = new View.OnLongClickListener() {
                @Override
                public boolean onLongClick(View view2) {
                    QuranGBookmarksRecyclerAdapter.this.clickPeredast.longClick(ViewHolder.this.getLayoutPosition(), view2);
                    return false;
                }
            };
            this.ssilkaToch = new View.OnTouchListener() {
                @Override
                public boolean onTouch(View view2, MotionEvent motionEvent) {
                    TextView textView = (TextView) view2;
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
            this.textCounter = (TextView) view.findViewById(R.id.tvCounter);
            this.textArabic = (TLabel) view.findViewById(R.id.tvArabic);
            this.textNumber = (TextView) view.findViewById(R.id.tvNumber);
            this.textPerevod = (TextView) view.findViewById(R.id.tvPerevod);
            this.textTafsir = (TextView) view.findViewById(R.id.tvTafsir);
            this.textComment = (TextView) view.findViewById(R.id.tvComment);
            this.ivMenu = (ImageView) view.findViewById(R.id.iv_menu);
            setArabic_TVpref();
            setPerevod_TVpref();
            setTafsir_TVpref();
            view.setOnLongClickListener(this.longClickListener);
            view.setOnClickListener(this.clickListener);
            this.ivMenu.setOnClickListener(this.ivClickListner);
        }

        private void setArabic_TVpref() {
            if (!QuranGBookmarksRecyclerAdapter.ArabVisibility.booleanValue()) {
                this.textArabic.setVisibility(8);
                return;
            }
            this.textArabic.setTextColor(QuranGBookmarksRecyclerAdapter.colorArabic);
            this.textArabic.setTextSize(QuranGBookmarksRecyclerAdapter.rzmArabic);
            this.textArabic.setTypeface(TypefaceManager.getTypeface(Integer.valueOf(QuranGBookmarksRecyclerAdapter.idFontTL)));
            this.textArabic.setLineHeightMultiplier(QuranGBookmarksRecyclerAdapter.intervalArabic);
        }

        private void setPerevod_TVpref() {
            if (!QuranGBookmarksRecyclerAdapter.PerevodVisibility.booleanValue()) {
                this.textPerevod.setVisibility(8);
                return;
            }
            this.textPerevod.setTextColor(QuranGBookmarksRecyclerAdapter.colorPerevod);
            this.textPerevod.setTextSize(QuranGBookmarksRecyclerAdapter.rzmPerevod);
            QuranGBookmarksRecyclerAdapter.setTypeFace_Style(this.textPerevod, QuranGBookmarksRecyclerAdapter.shriftPerevod, QuranGBookmarksRecyclerAdapter.bold_italicPerevod);
            if (QuranGBookmarksRecyclerAdapter.bold_italic_ON) {
                this.textPerevod.setTypeface(QuranGBookmarksRecyclerAdapter.shriftPerevod, QuranGBookmarksRecyclerAdapter.bold_italicPerevod);
            } else {
                this.textPerevod.setTypeface(QuranGBookmarksRecyclerAdapter.shriftPerevod, 1);
            }
            this.textPerevod.setLineSpacing(0.0f, QuranGBookmarksRecyclerAdapter.intervalPerevod);
            this.textPerevod.setOnTouchListener(this.ssilkaToch);
        }

        private void setTafsir_TVpref() {
            if (!QuranGBookmarksRecyclerAdapter.TafsirVisibility.booleanValue()) {
                this.textTafsir.setVisibility(8);
                return;
            }
            this.textTafsir.setTextColor(QuranGBookmarksRecyclerAdapter.colorTafsir);
            this.textTafsir.setTextSize(QuranGBookmarksRecyclerAdapter.rzmTafsir);
            QuranGBookmarksRecyclerAdapter.setTypeFace_Style(this.textTafsir, QuranGBookmarksRecyclerAdapter.shriftTafsir, QuranGBookmarksRecyclerAdapter.bold_italicTafsir);
            this.textTafsir.setLineSpacing(0.0f, QuranGBookmarksRecyclerAdapter.intervalTafsir);
            this.textTafsir.setOnTouchListener(this.ssilkaToch);
        }
    }

    public static void zagruzPref(Context context, SharedPreferences sharedPreferences) {
        AppLog.d("myLogs", "ListMix zagruz");
        screenOn = sharedPreferences.getBoolean("ScreenOnAlways", false);
        TafsirVisibility = Boolean.valueOf(sharedPreferences.getBoolean(SettingsVisibility.TAFSIR_VIS, false));
        ArabVisibility = Boolean.valueOf(sharedPreferences.getBoolean(SettingsVisibility.ARAB_VIS, true));
        PerevodVisibility = Boolean.valueOf(sharedPreferences.getBoolean(SettingsVisibility.TRANSLATE_VIS, true));
        pngVisibility = Boolean.valueOf(sharedPreferences.getBoolean(SettingsVisibility.PNG_AYA_VIS, false));
        ArabReshape = Boolean.valueOf(sharedPreferences.getBoolean("ArabReshapeChb", false));
        backDrawId = context.getResources().getIdentifier(sharedPreferences.getString(QuickBackgroundActivity.KEY_FON, "back_24"), "drawable", "app.sakina.reader");
        numeratorDigits = Boolean.valueOf(sharedPreferences.getBoolean("Style_Number_Arabic", false));
        podkrashivat_chitaemoe = sharedPreferences.getBoolean("Podkrashivat_za_chtecom", true);
        nightRead = sharedPreferences.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
        sura = sharedPreferences.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_UTHMAN.key);
        perevod = sharedPreferences.getString("Choose_Perevod", DialogMushaf.Mushaf.P_KULIEV_OLD.key);
        colorDividerC = sharedPreferences.getInt("colorDividerCentr", -1776412);
        colorDividerL = sharedPreferences.getInt("colorDividerLeft", -1776416);
        colorDividerR = sharedPreferences.getInt("colorDividerRight", -1776416);
        heightDivider = sharedPreferences.getInt("heightDivider", 1);
        bold_italic_ON = sharedPreferences.getBoolean("Fonts_style_on_off", true);
        AppLog.d("myLogs", "ListMix: bold_italic_ON " + bold_italic_ON);
        bold_italicArabic = sharedPreferences.getInt(SettingsFonts.TYPEFONT_KEY_ARAB, 0);
        bold_italicTafsir = sharedPreferences.getInt(SettingsFonts.TYPEFONT_KEY_TAFSIR, 0);
        bold_italicPerevod = sharedPreferences.getInt(SettingsFonts.TYPEFONT_KEY_PEREVOD, 1);
        bold_italicNumerator = sharedPreferences.getInt("typeFont_Numerator", 3);
        rzmArabic = sharedPreferences.getInt(SettingsFonts.SIZE_KEY_ARAB, 18);
        rzmArabic = QuranTextProvider.convertSpToPixels(context, rzmArabic + 3);
        rzmPerevod = sharedPreferences.getInt(SettingsFonts.SIZE_KEY_PEREVOD, 15);
        rzmTafsir = sharedPreferences.getInt(SettingsFonts.SIZE_KEY_TAFSIR, 16);
        rzmNum = sharedPreferences.getInt("sizeFont_Numerator", 15);
        ArabInCentre = sharedPreferences.getInt(SettingsFonts.POSITION_KEY_ARAB, 0);
        TafsirInCentre = sharedPreferences.getInt(SettingsFonts.POSITION_KEY_TAFSIR, 0);
        PerevodInCentre = sharedPreferences.getInt(SettingsFonts.POSITION_KEY_PEREVOD, 0);
        NumeratorInCentre = sharedPreferences.getInt("NumeratorCentre", 0);
        colorArabic = sharedPreferences.getInt(SettingsFonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        colorPerevod = sharedPreferences.getInt(SettingsFonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        colorTafsir = sharedPreferences.getInt(SettingsFonts.COLOR_KEY_TAFSIR, ThemeFontsConfig.DAY_FONT_COLOR);
        colorNum = sharedPreferences.getInt("colorFont_Numerator", ThemeFontsConfig.DAY_FONT_COLOR);
        intervalArabic = sharedPreferences.getInt(SettingsFonts.INTERVAL_KEY_ARAB, 14) / 10.0f;
        intervalPerevod = sharedPreferences.getInt(SettingsFonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        intervalTafsir = sharedPreferences.getInt(SettingsFonts.INTERVAL_KEY_TAFSIR, 10) / 10.0f;
        String string = sharedPreferences.getString(SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_8);
        isAlifLong = QuranTextProvider.isLongAlifFont(string);
        idFontTL = QuranTextProvider.getInstance(context).getTahrirFontID(string);
        shriftArabic = SettingsFonts.changeShrift(context, sharedPreferences, SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_1);
        shriftPerevod = SettingsFonts.changeShrift(context, sharedPreferences, SettingsFonts.FONT_KEY_PEREVOD, null);
        shriftTafsir = SettingsFonts.changeShrift(context, sharedPreferences, SettingsFonts.FONT_KEY_TAFSIR, null);
        shriftNum = SettingsFonts.changeShrift(context, sharedPreferences, SettingsFonts.FONT_KEY_NUMERATOR, null);
    }

    public static void setTypeFace_Style(TextView textView, Typeface typeface, int i) {
        if (bold_italic_ON) {
            textView.setTypeface(typeface, i);
        } else {
            textView.setTypeface(typeface);
        }
    }
}
