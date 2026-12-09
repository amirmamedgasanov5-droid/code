package app.sakina.reader;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Parcelable;
import android.os.StrictMode;
import android.preference.PreferenceManager;
import android.text.Html;
import android.text.Layout;
import android.text.Spannable;
import android.text.style.ClickableSpan;
import android.view.ContextMenu;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.ActionBarDrawerToggle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.app.AppCompatDialogFragment;
import androidx.appcompat.widget.Toolbar;
import androidx.core.content.ContextCompat;
import androidx.core.view.GravityCompat;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.FragmentManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.snackbar.Snackbar;
import app.sakina.reader.text.TypefaceManager;
import app.sakina.reader.text.TLabel;
import com.nex3z.flowlayout.FlowLayout;
import app.sakina.reader.screens.BookmarkDialogActivity;
import app.sakina.reader.screens.BoxPagerActivity;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.screens.QuickFontsActivity;
import app.sakina.reader.screens.ThemeListActivity;
import app.sakina.reader.screens.ReminderAddOneActivity;
import app.sakina.reader.screens.ShowOther;
import app.sakina.reader.adapters.QuranChapterRecyclerAdapter;
import app.sakina.reader.adapters.QuranLeftPaneListMiXAdapter;
import app.sakina.reader.adapters.QuranRightPaneListMiXRecyclerAdapter;
import app.sakina.reader.core.FabController;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.ListRecitationController;
import app.sakina.reader.core.SharingCommon;
import app.sakina.reader.core.SharingCopyQuran;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.core.UtilsTime;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.core.WordByWordRich;
import app.sakina.reader.dialogs.DialogAddFavorite;
import app.sakina.reader.dialogs.DialogChooseRange;
import app.sakina.reader.dialogs.DialogGoTo;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.dialogs.ReminderAddingTaskDialogFragment;
import app.sakina.reader.search.QuranSearchAll;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;
import app.sakina.reader.settings.SettingsMain;
import app.sakina.reader.models.ModelShareQuran;
import app.sakina.reader.models.PanelLayout;
import app.sakina.reader.widgets.ToastBar;
import app.sakina.reader.services.PageImageService;
import app.sakina.reader.pages.QuranFragment;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

public class SurahListScreen extends AppCompatActivity implements AbsListView.OnScrollListener, SharedPreferences.OnSharedPreferenceChangeListener, DialogGoTo.onSomeEventListener, View.OnClickListener, ListRecitationController.AudioLink, DialogChooseRange.OnRangeSelectedListener {
    static final String DVOETOCHIE = ":";
    static final String DVOETOCHIE_AR = " ٭ ";
    static final String PACKAGENAME = "app.sakina.reader";
    static final String PNG = ".png";
    public static final String PREF_LISTMiX = "app.sakina.reader_preferences";
    public static final int RANGE_COPY = 2;
    public static final int RANGE_PIC = 3;
    public static final int RANGE_SHARE = 1;
    private static final int REQUEST_EXTERNAL_STORAGE_RESULT = 3;
    static final String RES_ARRAY = "array";
    static final int SHOW_OTHER_ACTIVITY_From = 55;
    static final String TAG = "myLogs";
    static final String TOCHKI_tri = "...";
    static final String UNDERSCORE = "_";
    public static final int idArabic = 2131297082;
    int ArabInCentre;
    Boolean ArabReshape;
    Boolean ArabVisibility;
    String[] Arabic;
    String NomerSuri;
    int NumeratorInCentre;
    int PerevodInCentre;
    Boolean PerevodVisibility;
    String[] RUS;
    String[] Tafsir;
    int TafsirInCentre;
    Boolean TafsirVisibility;
    View ayaColor;
    String[] aya_leftPanel;
    int bold_italicArabic;
    int bold_italicNumerator;
    int bold_italicPerevod;
    int bold_italicTafsir;
    private boolean bold_italic_ON;
    int colorArabic;
    private int colorDividerC;
    private int colorDividerL;
    private int colorDividerR;
    int colorNum;
    int colorPerevod;
    int colorTafsir;
    AppCompatDialogFragment dlgGoTo;
    AppCompatDialogFragment dlgMushaf;
    AppCompatDialogFragment dlgSaveStar;
    AppCompatDialogFragment dlgShareRange;
    boolean dynamicTheme;
    EfficientAdapter effadapter;
    FabController fabs;
    public ThemeFontsConfig fontsConf;
    FragmentManager fragManager;
    private int heightDivider;
    ViewHolder holder;
    private int idFontTL;
    float intervalArabic;
    float intervalPerevod;
    float intervalTafsir;
    boolean isCrutimUp;
    private boolean isEveryWord;
    private boolean isEveryWordTranslate;
    private boolean isFastScrollerOn;
    private int isMovingDetectCount;
    private boolean isShowOther;
    private boolean isSilkaIzDrugihKnig;
    private boolean isSledovat_chtec;
    private boolean isTwoFingersON;
    private int lastAyaNum;
    float lastFingers_Y;
    LinearLayout linLay_base;
    private boolean link;
    float lis;
    ListView lvMain;
    public DrawerLayout mBokovoiLayout;
    ListView mDrawerCustomList;
    private LayoutInflater mInflater;
    boolean nightRead;
    int nomerSuriInt;
    Boolean numeratorDigits;
    private ListRecitationController playerHelper;
    private int playerPosAya;
    Boolean pngVisibility;
    boolean podkrashivat_chitaemoe;
    int propuskTochChangeFontSize;
    public RecyclerView recyclerview;
    private QuranTextProvider resInst;
    int rzmArabic;
    int rzmNum;
    int rzmPerevod;
    int rzmTafsir;
    private boolean screenOn;
    Typeface shriftArabic;
    Typeface shriftNum;
    Typeface shriftPerevod;
    Typeface shriftTafsir;
    SharedPreferences sp_Menu;
    Parcelable state;
    ActionBarDrawerToggle toggle;
    Toolbar toolbar;
    TextView tvBokovoiHeader;
    private int txtOtstup;
    String vaiQURANdirPNG;
    String verMushaf;
    String verPerevod;
    String verTafsir;
    WordByWordRich words;
    private int wordsMushafVer;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", "Тафсир"};
    public static final String[] imenaFULL = {PanelLayout.BOOK_QURAN, "Смысловой перевод", "Толкование"};
    public static View.OnTouchListener ssilkaTochTL = new View.OnTouchListener() {
        @Override
        public boolean onTouch(View view, MotionEvent motionEvent) {
            AppLog.d("myLogs", "Нажатие TL ");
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
            AppLog.d("myLogs", "Нажатие TL MotionEvent.ACTION_UP || action == MotionEvent.ACTION_DOWN");
            int hitTestPosition = tLabel.hitTestPosition(x + tLabel.getScrollX(), y + tLabel.getScrollY());
            ClickableSpan[] clickableSpanArr = (ClickableSpan[]) newSpannable.getSpans(hitTestPosition, hitTestPosition, ClickableSpan.class);
            if (clickableSpanArr.length == 0) {
                AppLog.d("myLogs", "Нажатие TL  link.length == 0");
                return false;
            }
            if (action == 1) {
                clickableSpanArr[0].onClick(tLabel);
                AppLog.d("myLogs", "Нажатие TL  onClick Event start");
            } else {
                AppLog.d("myLogs", "Нажатие TL  action != MotionEvent.ACTION_UP");
            }
            return true;
        }
    };
    static View.OnTouchListener ssilkaToch = new View.OnTouchListener() {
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
            AppLog.d("myLogs", clickableSpanArr.toString());
            if (action == 1) {
                clickableSpanArr[0].onClick(textView);
            }
            return true;
        }
    };
    private boolean thIsActivityVISIBLE = false;
    final int CENTRE_POS = 1;
    final int RIGHT_POS = 2;
    private boolean krutim = false;
    private boolean perevodNeedTochListner = true;
    private int audioTextPlayer = -1;
    private float start_Y = -1.0f;
    private float y = -1.0f;
    private boolean isFirstTouch = true;
    Handler myHandler = new Handler();
    Runnable myRunnable = new Runnable() {
        @Override
        public void run() {
            SurahListScreen.this.isMovingDetectCount = 0;
        }
    };
    boolean isFastDoubleTap = false;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() {
        @Override
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            AppLog.d("myLogs", "Короткая Позиция= " + i + "   ID = " + j);
            if (SurahListScreen.this.isShowOther && !SurahListScreen.this.isFastDoubleTap) {
                SurahListScreen q_ListMiX = SurahListScreen.this;
                q_ListMiX.showOther(q_ListMiX.nomerSuriInt, i);
            }
            SurahListScreen.this.isFastDoubleTap = true;
            new Handler().postDelayed(new Runnable() {
                @Override
                public void run() {
                    SurahListScreen.this.isFastDoubleTap = false;
                }
            }, 2000L);
        }
    };
    AdapterView.OnItemLongClickListener itemLongListener = new AdapterView.OnItemLongClickListener() {
        @Override
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            AppLog.d("myLogs", "Догая Позиция= " + i + "   ID = " + j);
            return false;
        }
    };

    private void _____________________________________() {
    }

    private static int checkSuraNumber(int i, int i2) {
        return i2;
    }

    @Override
    public void audioStop(int i, int i2) {
    }

    @Override
    public void onScroll(AbsListView absListView, int i, int i2, int i3) {
    }

    static /* synthetic */ int access$1204(SurahListScreen q_ListMiX) {
        int i = q_ListMiX.isMovingDetectCount + 1;
        q_ListMiX.isMovingDetectCount = i;
        return i;
    }

    private class EfficientAdapter extends BaseAdapter {
        @Override
        public long getItemId(int i) {
            return i;
        }

        public EfficientAdapter(Context context, SharedPreferences sharedPreferences) {
            SurahListScreen.this.words = new WordByWordRich(context, SurahListScreen.this.sp_Menu, SurahListScreen.this.mInflater, SurahListScreen.this.nomerSuriInt);
            SurahListScreen.this.words.zagruz();
        }

        @Override
        public int getCount() {
            return SurahListScreen.this.RUS.length;
        }

        @Override
        public Object getItem(int i) {
            return Integer.valueOf(i);
        }

        @Override
        public View getView(int i, View view, ViewGroup viewGroup) {
            if (view == null) {
                view = SurahListScreen.this.mInflater.inflate(R.layout.listmix_item_quran, (ViewGroup) null);
                SurahListScreen q_ListMiX = SurahListScreen.this;
                q_ListMiX.holder = q_ListMiX.new ViewHolder();
                if (SurahListScreen.this.podkrashivat_chitaemoe) {
                    SurahListScreen.this.holder.viewColoring = view.findViewById(R.id.viewNowPlayColoring);
                }
                SurahListScreen.this.holder.wordFrame = (FlowLayout) view.findViewById(R.id.linlay_words_frame);
                SurahListScreen.this.holder.textArabic = (TLabel) view.findViewById(R.id.tvArabicTL);
                if (SurahListScreen.this.ArabInCentre == 1) {
                    SurahListScreen.this.holder.wordFrame.setChildSpacing(-65536);
                    RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) SurahListScreen.this.holder.textArabic.getLayoutParams();
                    layoutParams.addRule(11, 0);
                    layoutParams.addRule(14);
                    SurahListScreen.this.holder.textArabic.setGravity(17);
                    SurahListScreen.this.holder.textArabic.setLayoutParams(layoutParams);
                }
                SurahListScreen.this.holder.textArabic.setOnTouchListener(SurahListScreen.ssilkaTochTL);
                SurahListScreen.this.holder.textArabic.setTextColor(SurahListScreen.this.colorArabic);
                SurahListScreen.this.holder.textArabic.setLineHeightMultiplier(SurahListScreen.this.intervalArabic);
                SurahListScreen.this.holder.textArabic.setTextSize(SurahListScreen.this.rzmArabic);
                SurahListScreen.this.holder.textArabic.setTypeface(TypefaceManager.getTypeface(Integer.valueOf(SurahListScreen.this.idFontTL)));
                if (SurahListScreen.this.pngVisibility.booleanValue()) {
                    SurahListScreen.this.holder.Aya_pic = (ImageView) view.findViewById(R.id.ivAya);
                }
                SurahListScreen.this.holder.textPerevod = (TextView) view.findViewById(R.id.tvPerevod);
                if (SurahListScreen.this.PerevodInCentre == 1) {
                    ((RelativeLayout.LayoutParams) SurahListScreen.this.holder.textPerevod.getLayoutParams()).addRule(14);
                    SurahListScreen.this.holder.textPerevod.setGravity(17);
                }
                SurahListScreen.this.holder.textPerevod.setTextColor(SurahListScreen.this.colorPerevod);
                SurahListScreen.this.holder.textPerevod.setTextSize(SurahListScreen.this.rzmPerevod);
                SurahListScreen q_ListMiX2 = SurahListScreen.this;
                q_ListMiX2.setTypeFace_Style(q_ListMiX2.holder.textPerevod, SurahListScreen.this.shriftPerevod, SurahListScreen.this.bold_italicPerevod);
                if (SurahListScreen.this.bold_italic_ON) {
                    SurahListScreen.this.holder.textPerevod.setTypeface(SurahListScreen.this.shriftPerevod, SurahListScreen.this.bold_italicPerevod);
                } else {
                    SurahListScreen.this.holder.textPerevod.setTypeface(SurahListScreen.this.shriftPerevod, 1);
                }
                SurahListScreen.this.holder.textPerevod.setLineSpacing(0.0f, SurahListScreen.this.intervalPerevod);
                if (SurahListScreen.this.perevodNeedTochListner) {
                    SurahListScreen.this.holder.textPerevod.setOnTouchListener(SurahListScreen.ssilkaToch);
                }
                SurahListScreen.this.holder.textTafsir = (TextView) view.findViewById(R.id.tvTafsir);
                if (SurahListScreen.this.TafsirInCentre == 1) {
                    SurahListScreen.this.holder.textTafsir.setGravity(17);
                }
                SurahListScreen.this.holder.textTafsir.setTextColor(SurahListScreen.this.colorTafsir);
                SurahListScreen.this.holder.textTafsir.setTextSize(SurahListScreen.this.rzmTafsir);
                SurahListScreen q_ListMiX3 = SurahListScreen.this;
                q_ListMiX3.setTypeFace_Style(q_ListMiX3.holder.textTafsir, SurahListScreen.this.shriftTafsir, SurahListScreen.this.bold_italicTafsir);
                SurahListScreen.this.holder.textTafsir.setLineSpacing(0.0f, SurahListScreen.this.intervalTafsir);
                if (SurahListScreen.this.link) {
                    SurahListScreen.this.holder.textTafsir.setOnTouchListener(SurahListScreen.ssilkaToch);
                }
                SurahListScreen.this.holder.textNumber = (TextView) view.findViewById(R.id.tvNumber);
                if (SurahListScreen.this.NumeratorInCentre != 0) {
                    RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) SurahListScreen.this.holder.textNumber.getLayoutParams();
                    if (SurahListScreen.this.NumeratorInCentre == 1) {
                        layoutParams2.addRule(14);
                        SurahListScreen.this.holder.textNumber.setPadding(0, 50, 0, 0);
                    }
                    if (SurahListScreen.this.NumeratorInCentre == 2) {
                        layoutParams2.addRule(11);
                    }
                }
                SurahListScreen.this.holder.textNumber.setTextColor(SurahListScreen.this.colorNum);
                SurahListScreen.this.holder.textNumber.setTextSize(SurahListScreen.this.rzmNum);
                SurahListScreen q_ListMiX4 = SurahListScreen.this;
                q_ListMiX4.setTypeFace_Style(q_ListMiX4.holder.textNumber, SurahListScreen.this.shriftNum, SurahListScreen.this.bold_italicNumerator);
                view.setTag(SurahListScreen.this.holder);
            } else {
                SurahListScreen.this.holder = (ViewHolder) view.getTag();
            }
            if (SurahListScreen.this.pngVisibility.booleanValue()) {
                SurahListScreen.this.holder.Aya_pic.setVisibility(0);
                if (!SurahListScreen.this.krutim) {
                    SurahListScreen.this.holder.Aya_pic.setImageBitmap(SurahListScreen.this.makeBitmap(i + 1));
                    SurahListScreen.this.holder.Aya_pic.setTag(null);
                } else if (!SurahListScreen.this.isCrutimUp) {
                    SurahListScreen.this.holder.Aya_pic.setImageBitmap(SurahListScreen.this.makeBitmap(i + 1));
                } else {
                    SurahListScreen.this.holder.Aya_pic.setTag(this);
                }
            }
            if (SurahListScreen.this.ArabVisibility.booleanValue()) {
                SurahListScreen q_ListMiX5 = SurahListScreen.this;
                q_ListMiX5.zateretFonTextView(q_ListMiX5.holder.textArabic, i);
                if (SurahListScreen.this.isEveryWord) {
                    if (SurahListScreen.this.wordsMushafVer != 1 && SurahListScreen.this.wordsMushafVer != 2) {
                        if (SurahListScreen.this.wordsMushafVer == 3) {
                            SurahListScreen q_ListMiX6 = SurahListScreen.this;
                            q_ListMiX6.zateretFonTextView(q_ListMiX6.holder.wordFrame, i);
                            SurahListScreen.this.words.setWords(SurahListScreen.this.holder.wordFrame, i + 1, SurahListScreen.this.nomerSuriInt);
                            SurahListScreen.this.holder.textArabic.setVisibility(8);
                        }
                    } else {
                        SurahListScreen.this.holder.wordFrame.setVisibility(8);
                        SurahListScreen.this.holder.textArabic.setSpanned(SurahListScreen.this.words.collectSpanAya(i + 1, SurahListScreen.this.nomerSuriInt));
                    }
                } else {
                    SurahListScreen.this.holder.wordFrame.setVisibility(8);
                    if (!SurahListScreen.this.ArabReshape.booleanValue()) {
                        SurahListScreen.this.holder.textArabic.setSpanned(Html.fromHtml(SurahListScreen.this.Arabic[i]));
                    } else {
                        SurahListScreen.this.holder.textArabic.setSpanned(Html.fromHtml(QuranTextProvider.replaceHarf(SurahListScreen.this.Arabic[i])));
                    }
                }
            } else {
                SurahListScreen.this.holder.wordFrame.setVisibility(8);
                SurahListScreen.this.holder.textArabic.setVisibility(8);
            }
            if (SurahListScreen.this.PerevodVisibility.booleanValue()) {
                SurahListScreen q_ListMiX7 = SurahListScreen.this;
                q_ListMiX7.zateretFonTextView(q_ListMiX7.holder.textPerevod, i);
                SurahListScreen.this.holder.textPerevod.setText(Html.fromHtml(SurahListScreen.this.RUS[i]));
            } else {
                SurahListScreen.this.holder.textPerevod.setVisibility(8);
            }
            String str = (i + 1) + "";
            if (SurahListScreen.this.numeratorDigits.booleanValue()) {
                SurahListScreen.this.holder.textNumber.setText(SurahListScreen.replaceToArabicDigit(str + SurahListScreen.DVOETOCHIE_AR + SurahListScreen.this.NomerSuri));
            } else {
                SurahListScreen.this.holder.textNumber.setText(SurahListScreen.this.NomerSuri + SurahListScreen.DVOETOCHIE + str);
            }
            if (SurahListScreen.this.TafsirVisibility.booleanValue()) {
                SurahListScreen q_ListMiX8 = SurahListScreen.this;
                q_ListMiX8.zateretFonTextView(q_ListMiX8.holder.textTafsir, i);
                if (SurahListScreen.this.Tafsir[i].length() > 0) {
                    SurahListScreen.this.holder.textTafsir.setVisibility(0);
                    if (!SurahListScreen.this.krutim) {
                        SurahListScreen.this.holder.textTafsir.setText(Html.fromHtml(SurahListScreen.this.Tafsir[i]), TextView.BufferType.SPANNABLE);
                        SurahListScreen.this.holder.textTafsir.setTag(null);
                    } else if (SurahListScreen.this.isCrutimUp) {
                        SurahListScreen.this.holder.textTafsir.setText(SurahListScreen.TOCHKI_tri);
                        SurahListScreen.this.holder.textTafsir.setTag(this);
                    } else {
                        SurahListScreen.this.holder.textTafsir.setText(Html.fromHtml(SurahListScreen.this.Tafsir[i]), TextView.BufferType.SPANNABLE);
                    }
                } else {
                    SurahListScreen.this.holder.textTafsir.setVisibility(8);
                }
            } else {
                SurahListScreen.this.holder.textTafsir.setVisibility(8);
            }
            if (SurahListScreen.this.podkrashivat_chitaemoe) {
                SurahListScreen q_ListMiX9 = SurahListScreen.this;
                q_ListMiX9.krasimFonColorView(q_ListMiX9.holder, i);
            }
            return view;
        }
    }

    public void zateretFonTextView(View view, int i) {
        if (!this.podkrashivat_chitaemoe || this.audioTextPlayer == -1) {
            return;
        }
        view.setBackgroundColor(0);
    }

    public void krasimFonColorView(ViewHolder viewHolder, int i) {
        viewHolder.viewColoring.setBackgroundResource(0);
        int i2 = this.audioTextPlayer;
        if (i2 == -1 || i != this.playerPosAya - 1) {
            return;
        }
        if (i2 == 1) {
            if (this.ArabVisibility.booleanValue()) {
                if (this.isEveryWordTranslate) {
                    viewHolder.wordFrame.setBackgroundResource(R.drawable.quran_play_color_pressed);
                    return;
                } else {
                    viewHolder.textArabic.setBackgroundResource(R.drawable.quran_play_color_pressed);
                    return;
                }
            }
            viewHolder.viewColoring.setBackgroundResource(R.drawable.quran_play_color_not_visiblezone_listmix);
            return;
        }
        if (i2 == 2) {
            if (this.PerevodVisibility.booleanValue()) {
                viewHolder.textPerevod.setBackgroundResource(R.drawable.quran_play_translate_color_pressed);
                return;
            } else {
                viewHolder.viewColoring.setBackgroundResource(R.drawable.quran_play_color_not_visiblezone_listmix);
                return;
            }
        }
        if (i2 != 3) {
            return;
        }
        if (this.TafsirVisibility.booleanValue()) {
            viewHolder.textTafsir.setBackgroundResource(R.drawable.quran_play_tafsir_color_pressed);
        } else {
            viewHolder.viewColoring.setBackgroundResource(R.drawable.quran_play_color_not_visiblezone_listmix);
        }
    }

    public void setTypeFace_Style(TextView textView, Typeface typeface, int i) {
        if (this.bold_italic_ON) {
            textView.setTypeface(typeface, i);
        } else {
            textView.setTypeface(typeface);
        }
    }

    class ViewHolder {
        ImageView Aya_pic;
        TLabel textArabic;
        TextView textNumber;
        TextView textPerevod;
        TextView textTafsir;
        View viewColoring;
        FlowLayout wordFrame;

        ViewHolder() {
        }
    }

    public Bitmap makeBitmap(int i) {
        Bitmap decodeFile = BitmapFactory.decodeFile(this.vaiQURANdirPNG + this.nomerSuriInt + "_" + i + ".png");
        return this.nightRead & (decodeFile != null) ? doInvert(decodeFile) : decodeFile;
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

    static String replaceToArabicDigit(String str) {
        return str.replace(PageImageService.D0, "٠").replace(ReminderWidget.WG_QURAN, "١").replace(ReminderWidget.WG_QURAN_STARS, "٢").replace(ReminderWidget.WG_ULYAMA, "٣").replace(ReminderWidget.WG_AZKAR_STAR, "٤").replace(ReminderWidget.WG_NAMES, "٥").replace(ReminderWidget.WG_HIJRA, "٦").replace("7", "٧").replace("8", "٨").replace("9", "٩");
    }

    @Override
    public void onScrollStateChanged(AbsListView absListView, int i) {
        absListView.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View view, MotionEvent motionEvent) {
                SurahListScreen.this.y = motionEvent.getY();
                if (SurahListScreen.this.isFirstTouch && SurahListScreen.this.start_Y == -1.0f) {
                    SurahListScreen q_ListMiX = SurahListScreen.this;
                    q_ListMiX.start_Y = q_ListMiX.y;
                    SurahListScreen q_ListMiX2 = SurahListScreen.this;
                    q_ListMiX2.lis = q_ListMiX2.y;
                    SurahListScreen.this.isFirstTouch = false;
                }
                int action = motionEvent.getAction();
                if ((motionEvent.getPointerCount() == 2) & SurahListScreen.this.isTwoFingersON) {
                    if (SurahListScreen.access$1204(SurahListScreen.this) < 23) {
                        return false;
                    }
                    SurahListScreen.this.myHandler.removeCallbacks(SurahListScreen.this.myRunnable);
                    SurahListScreen.this.myHandler.postDelayed(SurahListScreen.this.myRunnable, 1000L);
                    int findPointerIndex = motionEvent.findPointerIndex(action & 8);
                    SurahListScreen.this.propuskTochChangeFontSize++;
                    if (SurahListScreen.this.propuskTochChangeFontSize > 2) {
                        SurahListScreen.this.propuskTochChangeFontSize = 0;
                    }
                    if (action == 2 && findPointerIndex != -1) {
                        try {
                            AppLog.d("myLogs", ", Разница = " + (motionEvent.getY(0) - motionEvent.getY(1)));
                            SurahListScreen.this.fontSizeChange(motionEvent.getY(0) - motionEvent.getY(1));
                        } catch (IllegalArgumentException unused) {
                            AppLog.d("myLogs", ", IllegalArgumentException");
                        }
                    }
                }
                if (action == 0) {
                    SurahListScreen q_ListMiX3 = SurahListScreen.this;
                    q_ListMiX3.lis = q_ListMiX3.y;
                    SurahListScreen q_ListMiX4 = SurahListScreen.this;
                    q_ListMiX4.start_Y = q_ListMiX4.y;
                } else if (action == 2) {
                    if (SurahListScreen.this.lis > SurahListScreen.this.y) {
                        if (SurahListScreen.this.TafsirVisibility.booleanValue() | SurahListScreen.this.pngVisibility.booleanValue()) {
                            SurahListScreen.this.isCrutimUp = true;
                        }
                        if (SurahListScreen.this.start_Y - 100.0f > SurahListScreen.this.y) {
                            SurahListScreen.this.crutimUpActions();
                        }
                    } else {
                        if (SurahListScreen.this.TafsirVisibility.booleanValue() | SurahListScreen.this.pngVisibility.booleanValue()) {
                            SurahListScreen.this.isCrutimUp = false;
                        }
                        if (SurahListScreen.this.start_Y + 100.0f < SurahListScreen.this.y) {
                            SurahListScreen.this.crutimDownActions();
                        }
                    }
                }
                SurahListScreen q_ListMiX5 = SurahListScreen.this;
                q_ListMiX5.lis = q_ListMiX5.y;
                return false;
            }
        });
        if (this.TafsirVisibility.booleanValue() || this.pngVisibility.booleanValue()) {
            if (i != 0) {
                if (i == 1) {
                    this.krutim = true;
                    return;
                } else {
                    if (i != 2) {
                        return;
                    }
                    this.krutim = true;
                    return;
                }
            }
            this.krutim = false;
            int firstVisiblePosition = absListView.getFirstVisiblePosition();
            int childCount = absListView.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                if (this.pngVisibility.booleanValue()) {
                    ImageView imageView = (ImageView) absListView.getChildAt(i2).findViewById(R.id.ivAya);
                    if (imageView.getTag() != null) {
                        imageView.setImageBitmap(makeBitmap(firstVisiblePosition + i2 + 1));
                        imageView.setTag(null);
                    }
                }
                if (this.TafsirVisibility.booleanValue()) {
                    int i3 = firstVisiblePosition + i2;
                    if (this.Tafsir[i3].length() > 2) {
                        TextView textView = (TextView) absListView.getChildAt(i2).findViewById(R.id.tvTafsir);
                        if (textView.getTag() != null) {
                            textView.setText(Html.fromHtml(this.Tafsir[i3]), TextView.BufferType.SPANNABLE);
                            textView.setTag(null);
                        }
                    }
                }
            }
        }
    }

    public void fontSizeChange(float f) {
        WordByWordRich wordByWordTahrir;
        if (f < 0.0f) {
            f *= -1.0f;
        }
        if (this.lastFingers_Y > f && this.rzmPerevod > 6) {
            this.rzmArabic = QuranTextProvider.convertPixelToSp(this, this.rzmArabic);
            this.rzmArabic -= 2;
            this.rzmArabic = QuranTextProvider.convertSpToPixels(this, this.rzmArabic);
            this.rzmPerevod--;
            this.rzmTafsir--;
        }
        if (this.lastFingers_Y < f && this.rzmPerevod < 50) {
            this.rzmArabic = QuranTextProvider.convertPixelToSp(this, this.rzmArabic);
            this.rzmArabic += 2;
            this.rzmArabic = QuranTextProvider.convertSpToPixels(this, this.rzmArabic);
            this.rzmPerevod++;
            this.rzmTafsir++;
        }
        this.lastFingers_Y = f;
        if (this.isEveryWordTranslate && (wordByWordTahrir = this.words) != null) {
            wordByWordTahrir.setFontsSizeDynamicly(this.rzmArabic, this.rzmPerevod);
        }
        refresh_list_View_simple();
    }

    private void refresh_list_View_simple() {
        this.state = this.lvMain.onSaveInstanceState();
        this.lvMain.setAdapter((ListAdapter) this.effadapter);
        this.lvMain.onRestoreInstanceState(this.state);
    }

    public void crutimUpActions() {
        this.fabs.scrollClose();
    }

    public void crutimDownActions() {
        this.fabs.scrollShow();
    }

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.listmix_main);
        AppLog.d("myLogs", "ListMix onCreate");
        this.vaiQURANdirPNG = AppFolders.getPath_vaiQuran(this) + "png/";
        this.fabs = new FabController(this);
        bokovayaPanel();
        this.linLay_base = (LinearLayout) findViewById(R.id.linLay_base);
        Intent intent = getIntent();
        this.nomerSuriInt = intent.getIntExtra("nomerSuri", 1);
        int intExtra = intent.getIntExtra("nomerAya", 0);
        this.isSilkaIzDrugihKnig = intent.getBooleanExtra(StartQuranMode.QURAN_SILKA_IZ_KNIG, false);
        try {
            this.nomerSuriInt = Integer.parseInt(intent.getData().getQueryParameter("sura"));
            intExtra = Integer.parseInt(intent.getData().getQueryParameter("aya")) - 1;
            this.isSilkaIzDrugihKnig = true;
        } catch (NullPointerException e) {
            AppLog.d("myLogs", "Ошибка: intent.getData().getQueryParameter  - NullPointerException " + e.getMessage());
        }
        if (bundle != null && bundle.containsKey("saveSuraNum")) {
            this.nomerSuriInt = bundle.getInt("saveSuraNum");
            intExtra = bundle.getInt("saveAyaNum");
            AppLog.d("myLogs", "onCreate восстановление при повороте экрана" + this.nomerSuriInt);
        }
        this.playerHelper = new ListRecitationController(this, this.nomerSuriInt, intExtra, this);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(this);
        this.fontsConf = new ThemeFontsConfig(this);
        this.resInst = QuranTextProvider.getInstance(this);
        zagruz();
        this.sp_Menu.registerOnSharedPreferenceChangeListener(this);
        if (this.screenOn) {
            getWindow().addFlags(128);
        }
        AppLog.d("myLogs", "onCreate nomerSuriInt " + this.nomerSuriInt);
        AppLog.d("myLogs", "onCreate nomerAyaInt " + intExtra);
        getSuraFromResourcesToString(this.nomerSuriInt);
        if (this.verPerevod.equals(DialogMushaf.Mushaf.P_KULIEV_OLD.key)) {
            this.perevodNeedTochListner = false;
        } else {
            this.perevodNeedTochListner = true;
        }
        this.mInflater = LayoutInflater.from(this);
        this.effadapter = new EfficientAdapter(this, this.sp_Menu);
        this.lvMain = (ListView) findViewById(R.id.lvMain);
        setListMargins(this.txtOtstup);
        if (this.txtOtstup > 10) {
            this.lvMain.setVerticalScrollBarEnabled(false);
        }
        if (this.isFastScrollerOn) {
            this.lvMain.setFastScrollEnabled(true);
        }
        this.lvMain.setAdapter((ListAdapter) this.effadapter);
        this.lvMain.setSelection(checkSuraNumber(this.nomerSuriInt, intExtra));
        this.lvMain.setOnScrollListener(this);
        this.lvMain.setOnItemClickListener(this.itemListener);
        registerForContextMenu(this.lvMain);
        setBarNight(this.nightRead);
        this.linLay_base.setBackgroundResource(getBackgroundTheme());
        dividerColor();
        this.fragManager = getSupportFragmentManager();
        this.dlgGoTo = new DialogGoTo();
        this.dlgMushaf = new DialogMushaf();
        this.dlgShareRange = new DialogChooseRange();
        this.dlgSaveStar = new DialogAddFavorite();
        perviiPusk(intExtra);
    }

    private void setBarNight(boolean z) {
        if (!z || Build.VERSION.SDK_INT < 21) {
            return;
        }
        getWindow().setNavigationBarColor(ContextCompat.getColor(this, R.color.black));
    }

    private void setListMargins(int i) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.lvMain.getLayoutParams();
        marginLayoutParams.setMargins(i, 0, i, 0);
        this.lvMain.setLayoutParams(marginLayoutParams);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        AppLog.d("myLogs", "onNewIntent() --> someEvent");
        someEvent(intent.getIntExtra("nomerSuri", 1), intent.getIntExtra("nomerAya", 0));
    }

    @Override
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.fab_1 /* 2131296487 */:
                this.mBokovoiLayout.openDrawer(GravityCompat.START);
                break;
            case R.id.fab_2 /* 2131296488 */:
                this.fontsConf.dayNightSwitch();
                break;
            case R.id.fab_3 /* 2131296489 */:
                showPereitiDialog(this.nomerSuriInt);
                break;
        }
    }

    private void bokovayaPanel() {
        this.aya_leftPanel = getResources().getStringArray(R.array.aya_leftPanel);
        this.mBokovoiLayout = (DrawerLayout) findViewById(R.id.drawer_layout);
        this.toggle = new ActionBarDrawerToggle(this, this.mBokovoiLayout, this.toolbar, R.string.drawer_open, R.string.drawer_close) {
            @Override
            public void onDrawerOpened(View view) {
            }

            @Override
            public void onDrawerClosed(View view) {
                SurahListScreen.this.setNewTextCustomBokovoiHeader();
            }
        };
        this.toggle.syncState();
        custumBokovoiLeftListView();
        custumBokovoiRightListView();
    }

    private void custumBokovoiRightListView() {
        int[] iArr = QuranChapterRecyclerAdapter.SNAME_WHITE_ADR;
        this.recyclerview = (RecyclerView) findViewById(R.id.right_drawer_recycle);
        this.recyclerview.setLayoutManager(new LinearLayoutManager(this, 1, false));
        ArrayList arrayList = new ArrayList();
        QuranRightPaneListMiXRecyclerAdapter.Item item = new QuranRightPaneListMiXRecyclerAdapter.Item(0, "Суры");
        item.invisibleChildren = new ArrayList();
        String[] sursTitles_Transliteration = QuranTextProvider.getInstance(this).getSursTitles_Transliteration();
        int i = 0;
        while (i < 114) {
            List<QuranRightPaneListMiXRecyclerAdapter.Item> list = item.invisibleChildren;
            StringBuilder sb = new StringBuilder();
            int i2 = i + 1;
            sb.append(i2);
            sb.append(UtilsTime.PROBEL);
            sb.append(sursTitles_Transliteration[i]);
            list.add(new QuranRightPaneListMiXRecyclerAdapter.Item(sb.toString(), iArr[i]));
            i = i2;
        }
        arrayList.add(item);
        arrayList.add(new QuranRightPaneListMiXRecyclerAdapter.Item(0, PanelLayout.PREFS_THEME));
        arrayList.add(new QuranRightPaneListMiXRecyclerAdapter.Item(PanelLayout.SETTINGS_AUDIO, R.drawable.ic_menu_chtec_white_24dp));
        arrayList.add(new QuranRightPaneListMiXRecyclerAdapter.Item(PanelLayout.INTERFACE_THEME, R.drawable.ic_menu_theme_white_24dp));
        arrayList.add(new QuranRightPaneListMiXRecyclerAdapter.Item(PanelLayout.INTERFACE_BACKGROUND, R.drawable.ic_menu_background_white_24dp));
        arrayList.add(new QuranRightPaneListMiXRecyclerAdapter.Item(PanelLayout.SETTINGS_FAST, R.drawable.ic_menu_settings_cogwheel_white_24dp));
        arrayList.add(new QuranRightPaneListMiXRecyclerAdapter.Item(PanelLayout.PREFS_THEME, R.drawable.ic_menu_settings_gears2_white_24dp));
        arrayList.add(new QuranRightPaneListMiXRecyclerAdapter.Item(PanelLayout.SETTINGS_MAIN, R.drawable.ic_menu_settings_gears_white_24dp));
        this.recyclerview.setAdapter(new QuranRightPaneListMiXRecyclerAdapter(this, arrayList));
    }

    private void custumBokovoiLeftListView() {
        this.mDrawerCustomList = (ListView) findViewById(R.id.left_drawer);
        View inflate = getLayoutInflater().inflate(R.layout.listmix_leftpanel_header, (ViewGroup) null);
        this.tvBokovoiHeader = (TextView) inflate.findViewById(R.id.tvHeaderTitle);
        this.mDrawerCustomList.addHeaderView(inflate);
        this.mDrawerCustomList.setAdapter((ListAdapter) new QuranLeftPaneListMiXAdapter(this));
        this.mDrawerCustomList.setOnItemClickListener(new DrawerItemClickListener());
        this.mDrawerCustomList.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (Build.VERSION.SDK_INT >= 19) {
                    SurahListScreen.this.mDrawerCustomList.scrollListBy(830);
                } else {
                    SurahListScreen.this.mDrawerCustomList.setSelection(1);
                }
            }
        }, 2000L);
    }

    public void setNewTextCustomBokovoiHeader() {
        this.tvBokovoiHeader.setText(Html.fromHtml(this.aya_leftPanel[new Random().nextInt(this.aya_leftPanel.length)]));
    }

    private class DrawerItemClickListener implements AdapterView.OnItemClickListener {
        private DrawerItemClickListener() {
        }

        @Override
        public void onItemClick(AdapterView adapterView, View view, int i, long j) {
            SurahListScreen.this.selectItem_DrawerLayout(view, i);
        }
    }

    void snackBarMessage(View view, String str) {
        Snackbar make = Snackbar.make(view, str, 0);
        ((TextView) make.getView().findViewById(R.id.snackbar_text)).setTextColor(-1);
        make.show();
    }

    public void selectItem_DrawerLayout(View view, int i) {
        Intent intent;
        if (i == 0) {
            return;
        }
        String charSequence = ((TextView) view.findViewById(R.id.tvLMlleftPanel)).getText().toString();
        if (charSequence.equals("NE_ZAKRIVAI")) {
            return;
        }
        intent = new Intent();
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        switch (charSequence) {
            case "Сменить Мусхаф":
                showDialogMushaf("Choose_Quran_text");
                break;
            case "Красивое Чтение":
                fragBooksOpen(5);
                break;
            case "Сменить текст":
                showDialogMushaf("Choose_Perevod");
                break;
            case "Изображения Аятов":
                this.fontsConf.quranImagesSwitch();
                break;
            case "Cменить текcт":
                showDialogMushaf("Choose_Tafsir");
                break;
            case "О книге":
                fragBooksOpen(0);
                break;
            case "Сменить тему":
                intent.setClass(this, ThemeListActivity.class);
                startActivity(intent);
                break;
            case "Выбрать фон":
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, getPackageName() + "_preferences");
                intent.setClass(this, QuickBackgroundActivity.class);
                startActivity(intent);
                break;
            case "Шрифты":
                showPrefFastFonts();
                break;
            case "Все Настройки":
                startActivity(new Intent(this, (Class<?>) SettingsMain.class));
                break;
            case "Поиск в Суре":
                QuranSearchAll.FIND_InOneSURA(this.nomerSuriInt);
                onSearchRequested();
                break;
            case "Как пользоваться":
                try {
                    startActivity(new Intent("android.intent.action.VIEW", Uri.parse("")));
                    break;
                } catch (ActivityNotFoundException e) {
                    e.printStackTrace();
                    startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://youtu.be/Nht0uK_c_rQ")));
                    break;
                }
            case "Дополнительно":
                this.mBokovoiLayout.openDrawer(GravityCompat.END);
                break;
        }
        edit.apply();
        this.mBokovoiLayout.closeDrawer(this.mDrawerCustomList);
    }

    private void perviiPusk(int i) {
        if (this.sp_Menu.getInt("openDrawerFirst", 0) == 0) {
            this.mBokovoiLayout.openDrawer(this.mDrawerCustomList);
            SharedPreferences.Editor edit = this.sp_Menu.edit();
            edit.putInt("openDrawerFirst", 1);
            edit.apply();
            this.lvMain.setSelection(i);
            showDialogMushaf("Choose_Quran_text");
            checkPermissons();
        }
    }

    private void fragBooksOpen(int i) {
        Intent intent = new Intent();
        intent.putExtra("openFragment", i);
        intent.setClass(this, BoxPagerActivity.class);
        startActivity(intent);
    }

    private int getBackgroundTheme() {
        if (!this.dynamicTheme) {
            return getResources().getIdentifier(this.sp_Menu.getString(QuickBackgroundActivity.KEY_FON, "quran_read_background_yellow"), "drawable", "app.sakina.reader");
        }
        if (this.nightRead) {
            this.fontsConf.dayNightSwitch();
        }
        int nextInt = new Random().nextInt(39);
        return getResources().getIdentifier("back_" + nextInt, "drawable", "app.sakina.reader");
    }

    private void dividerColor() {
        this.lvMain.setDivider(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{this.colorDividerL, this.colorDividerC, this.colorDividerR}));
        this.lvMain.setDividerHeight(this.heightDivider);
    }

    @Override
    public void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
        super.onCreateContextMenu(contextMenu, view, contextMenuInfo);
        getMenuInflater().inflate(R.menu.context_menu, contextMenu);
    }

    @Override
    public boolean onContextItemSelected(MenuItem menuItem) {
        int i = ((AdapterView.AdapterContextMenuInfo) menuItem.getMenuInfo()).position;
        switch (menuItem.getItemId()) {
            case R.id.cntx_menu_Player /* 2131296432 */:
                showVisualAya(this, this.nomerSuriInt, i);
                return true;
            case R.id.cntx_menu_add_reminder /* 2131296433 */:
                this.resInst.setAyaIndex(i);
                showAddReminder(this, this.nomerSuriInt, i, this.resInst.getSurTitleOne_Perevod(this.nomerSuriInt - 1));
                return true;
            case R.id.cntx_menu_copy /* 2131296434 */:
                shareCopy(i);
                return true;
            case R.id.cntx_menu_fast_pref /* 2131296435 */:
                showPrefFastFonts();
                return true;
            case R.id.cntx_menu_group_update /* 2131296436 */:
            default:
                return super.onContextItemSelected(menuItem);
            case R.id.cntx_menu_learn /* 2131296437 */:
                showRememberAya(this, this.nomerSuriInt, i);
                return true;
            case R.id.cntx_menu_play /* 2131296438 */:
                this.playerHelper.playAyaNow(i + 1);
                return true;
            case R.id.cntx_menu_share /* 2131296439 */:
                shareShare(i);
                return true;
            case R.id.cntx_menu_star /* 2131296440 */:
                showAddStarDialog(this, this.nomerSuriInt, i);
                return true;
        }
    }

    @Override
    public void someEvent(final int i, final int i2) {
        AppLog.d("myLogs", "ListMix someEvent ПЕРЕХОД");
        this.lvMain.post(new Runnable() {
            @Override
            public void run() {
                AppLog.d(AppLog.MY_LOGS, " someEvent  suraPerehod,аyaPerehod. = " + i2);
                SurahListScreen.this.audioTextPlayer = -1;
                SurahListScreen.this.playerPosAya = -1;
                SurahListScreen q_ListMiX = SurahListScreen.this;
                int i3 = i;
                q_ListMiX.nomerSuriInt = i3;
                q_ListMiX.getSuraFromResourcesToString(i3);
                SurahListScreen.this.lvMain.setAdapter((ListAdapter) SurahListScreen.this.effadapter);
                SurahListScreen.this.lvMain.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        SurahListScreen.this.lvMain.setSelection(i2 - 1);
                    }
                }, 500L);
                SurahListScreen.this.playerHelper.resumePlayerSD(SurahListScreen.this.nomerSuriInt, i2 - 1);
                SurahListScreen q_ListMiX2 = SurahListScreen.this;
                q_ListMiX2.saveSuraAyaNum(q_ListMiX2.nomerSuriInt, i2 - 1);
            }
        });
    }

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        AppLog.d("myLogs", "ListMiX onSharedPreferenceChanged  key = " + str);
        if ((str.equals("lastSura") | str.equals("lastAya") | StartQuranMode.LAST_QURAN_MODE_KEY.equals(str)) || QuranFragment.LAST_SURA_QURAN_MODE_KEY.equals(str)) {
            return;
        }
        if (str.equals(SettingsFonts.FONT_KEY_INDENT_GROUP)) {
            setListMargins(sharedPreferences.getInt(str, 0));
            return;
        }
        if (str.equals("isFastScrollerOn_InlistMix")) {
            this.lvMain.setFastScrollEnabled(sharedPreferences.getBoolean("isFastScrollerOn_InlistMix", false));
            return;
        }
        if (str.equals(SettingsVisibility.TAFSIR_VIS)) {
            this.TafsirVisibility = Boolean.valueOf(this.sp_Menu.getBoolean(SettingsVisibility.TAFSIR_VIS, true));
            getSuraFromResourcesToString(this.NomerSuri);
        }
        if (str.equals("ScreenOnAlways")) {
            if (sharedPreferences.getBoolean("ScreenOnAlways", false)) {
                getWindow().addFlags(128);
                return;
            } else {
                getWindow().clearFlags(128);
                return;
            }
        }
        if (str.equals(QuickBackgroundActivity.KEY_FON)) {
            AppLog.d("myLogs", "ListMiX fon_listmix  key = " + str);
            this.linLay_base.setBackgroundResource(getResources().getIdentifier(this.sp_Menu.getString(QuickBackgroundActivity.KEY_FON, "quran_read_background_yellow"), "drawable", "app.sakina.reader"));
        }
        if (str.equals("Choose_Quran_text")) {
            loadPref_MushafVer();
            getArabicRes(this.nomerSuriInt);
        }
        if (str.equals("Choose_Perevod")) {
            this.verPerevod = sharedPreferences.getString(str, DialogMushaf.Mushaf.P_KULIEV_OLD.key);
            this.RUS = this.resInst.getTextByNameKey(this.verPerevod, this.nomerSuriInt);
            if (this.verPerevod.equals(DialogMushaf.Mushaf.P_KULIEV_OLD.key)) {
                this.perevodNeedTochListner = false;
            } else {
                this.perevodNeedTochListner = true;
            }
        }
        if (str.equals("Choose_Tafsir")) {
            this.verTafsir = sharedPreferences.getString(str, DialogMushaf.Mushaf.T_SAADI_RU.key);
            this.Tafsir = this.resInst.getOneSuraTextByNameKey(this.verTafsir, this.nomerSuriInt);
        }
        if (str.equals(ThemeFontsConfig.KEY_NIGHT_MODE) && sharedPreferences.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false)) {
            setBarNight(true);
        }
        if (sharedPreferences.getBoolean("Group_Loading", false)) {
            return;
        }
        refresh_list_View();
        dividerColor();
    }

    private void getArabicRes(int i) {
        WordByWordRich wordByWordTahrir;
        if (this.isEveryWordTranslate && (wordByWordTahrir = this.words) != null) {
            wordByWordTahrir.setSuraNum(this.nomerSuriInt);
        }
        if (this.isEveryWord) {
            return;
        }
        this.Arabic = this.resInst.getTextByNameKey(this.verMushaf, i);
    }

    private void refresh_list_View() {
        zagruz();
        AppLog.d("myLogs", "ListMix refresh_list_View");
        this.state = this.lvMain.onSaveInstanceState();
        this.lvMain.setAdapter((ListAdapter) this.effadapter);
        this.lvMain.onRestoreInstanceState(this.state);
    }

    void saveSuraAyaNum(int i, int i2) {
        AppLog.d("myLogs", "ListMix saveSuraAyaNum");
        if (this.isSilkaIzDrugihKnig) {
            return;
        }
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putInt("lastSura", i);
        edit.putInt("lastAya", i2);
        edit.putString(StartQuranMode.LAST_QURAN_MODE_KEY, "app.sakina.reader_preferences");
        edit.putInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, i);
        edit.apply();
    }

    void zagruz() {
        AppLog.d("myLogs", "ListMix zagruz");
        this.screenOn = this.sp_Menu.getBoolean("ScreenOnAlways", false);
        this.TafsirVisibility = Boolean.valueOf(this.sp_Menu.getBoolean(SettingsVisibility.TAFSIR_VIS, true));
        this.ArabVisibility = Boolean.valueOf(this.sp_Menu.getBoolean(SettingsVisibility.ARAB_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sp_Menu.getBoolean(SettingsVisibility.TRANSLATE_VIS, true));
        this.pngVisibility = Boolean.valueOf(this.sp_Menu.getBoolean(SettingsVisibility.PNG_AYA_VIS, false));
        this.ArabReshape = Boolean.valueOf(this.sp_Menu.getBoolean("ArabReshapeChb", true));
        this.rzmArabic = QuranTextProvider.convertSpToPixels(this, this.sp_Menu.getInt(SettingsFonts.SIZE_KEY_ARAB, 18));
        this.bold_italicArabic = this.sp_Menu.getInt(SettingsFonts.TYPEFONT_KEY_ARAB, 0);
        this.ArabInCentre = this.sp_Menu.getInt(SettingsFonts.POSITION_KEY_ARAB, 0);
        this.colorArabic = this.sp_Menu.getInt(SettingsFonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.intervalArabic = this.sp_Menu.getInt(SettingsFonts.INTERVAL_KEY_ARAB, 12) / 10.0f;
        this.idFontTL = this.resInst.getTahrirFontID(this.sp_Menu.getString(SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_1));
        this.rzmPerevod = this.sp_Menu.getInt(SettingsFonts.SIZE_KEY_PEREVOD, 15);
        this.rzmTafsir = this.sp_Menu.getInt(SettingsFonts.SIZE_KEY_TAFSIR, 16);
        this.rzmNum = this.sp_Menu.getInt("sizeFont_Numerator", 15);
        loadPref_MushafVer();
        if (this.isEveryWord) {
            this.wordsMushafVer = 1;
            if (this.verMushaf.equals(DialogMushaf.Mushaf.QW_WORDS_TJVD.key)) {
                this.wordsMushafVer = 2;
            } else if (this.verMushaf.contains(DialogMushaf.Mushaf.QW_WORDS_TRANS.key)) {
                this.isEveryWordTranslate = true;
                this.wordsMushafVer = 3;
                this.rzmPerevod += 2;
                WordByWordRich wordByWordTahrir = this.words;
                if (wordByWordTahrir != null) {
                    wordByWordTahrir.zagruz();
                }
            }
        }
        this.link = this.sp_Menu.getBoolean("link_Switch", true);
        this.isShowOther = this.sp_Menu.getBoolean("open_Other_InListmix", true);
        this.isFastScrollerOn = this.sp_Menu.getBoolean("isFastScrollerOn_InlistMix", false);
        this.isSledovat_chtec = this.sp_Menu.getBoolean("Sledovat_chtec", true);
        this.podkrashivat_chitaemoe = this.sp_Menu.getBoolean("Podkrashivat_za_chtecom", true);
        this.numeratorDigits = Boolean.valueOf(this.sp_Menu.getBoolean("Style_Number_Arabic", false));
        this.dynamicTheme = this.sp_Menu.getBoolean("dynamicTheme", false);
        this.nightRead = this.sp_Menu.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
        this.isTwoFingersON = this.sp_Menu.getBoolean("two_fingers_work", true);
        this.verPerevod = textAvailableCheck("Choose_Perevod", DialogMushaf.Mushaf.P_KULIEV_OLD.key);
        this.verTafsir = textAvailableCheck("Choose_Tafsir", DialogMushaf.Mushaf.T_SAADI_RU.key);
        this.colorDividerC = this.sp_Menu.getInt("colorDividerCentr", 2021950596);
        this.colorDividerL = this.sp_Menu.getInt("colorDividerLeft", 2021950596);
        this.colorDividerR = this.sp_Menu.getInt("colorDividerRight", 2021950596);
        this.heightDivider = this.sp_Menu.getInt("heightDivider", 1);
        this.bold_italic_ON = this.sp_Menu.getBoolean("Fonts_style_on_off", true);
        this.bold_italicTafsir = this.sp_Menu.getInt(SettingsFonts.TYPEFONT_KEY_TAFSIR, 0);
        this.bold_italicPerevod = this.sp_Menu.getInt(SettingsFonts.TYPEFONT_KEY_PEREVOD, 1);
        this.bold_italicNumerator = this.sp_Menu.getInt("typeFont_Numerator", 3);
        this.txtOtstup = this.sp_Menu.getInt(SettingsFonts.FONT_KEY_INDENT_GROUP, 30);
        this.TafsirInCentre = this.sp_Menu.getInt(SettingsFonts.POSITION_KEY_TAFSIR, 0);
        this.PerevodInCentre = this.sp_Menu.getInt(SettingsFonts.POSITION_KEY_PEREVOD, 0);
        this.NumeratorInCentre = this.sp_Menu.getInt("NumeratorCentre", 0);
        this.colorPerevod = this.sp_Menu.getInt(SettingsFonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorTafsir = this.sp_Menu.getInt(SettingsFonts.COLOR_KEY_TAFSIR, ThemeFontsConfig.DAY_FONT_COLOR);
        this.colorNum = this.sp_Menu.getInt("colorFont_Numerator", 1711276032);
        this.intervalPerevod = this.sp_Menu.getInt(SettingsFonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.intervalTafsir = this.sp_Menu.getInt(SettingsFonts.INTERVAL_KEY_TAFSIR, 10) / 10.0f;
        this.shriftPerevod = SettingsFonts.changeShrift(this, this.sp_Menu, SettingsFonts.FONT_KEY_PEREVOD, null);
        this.shriftTafsir = SettingsFonts.changeShrift(this, this.sp_Menu, SettingsFonts.FONT_KEY_TAFSIR, null);
        this.shriftNum = SettingsFonts.changeShrift(this, this.sp_Menu, SettingsFonts.FONT_KEY_NUMERATOR, null);
    }

    void loadPref_MushafVer() {
        this.verMushaf = this.sp_Menu.getString("Choose_Quran_text", DialogMushaf.Mushaf.QW_WORDS_TRANS.key);
        this.isEveryWord = false;
        this.isEveryWordTranslate = false;
        if (this.verMushaf.contains(DialogMushaf.Mushaf.QW_WORDS.key)) {
            this.isEveryWord = true;
        }
    }

    private String textAvailableCheck(String str, String str2) {
        String string = this.sp_Menu.getString(str, str2);
        if (DialogMushaf.isExistDB(this, string)) {
            return string;
        }
        this.sp_Menu.edit().putString(str, str2).apply();
        return str2;
    }

    void getSuraFromResourcesToString(int i) {
        if ((i > 114) | (i <= 0)) {
            i = 1;
        }
        this.NomerSuri = String.valueOf(i);
        getSuraFromResourcesToString(this.NomerSuri);
    }

    void getSuraFromResourcesToString(String str) {
        AppLog.d("myLogs", "ListMix: ИМЯ ресурса Корана  " + this.verMushaf + str);
        getArabicRes(Integer.valueOf(str).intValue());
        this.RUS = this.resInst.getTextByNameKey(this.verPerevod, Integer.valueOf(str).intValue());
        if (this.TafsirVisibility.booleanValue()) {
            this.Tafsir = this.resInst.getOneSuraTextByNameKey(this.verTafsir, Integer.valueOf(str).intValue());
        } else {
            this.Tafsir = null;
        }
    }

    public void shareListElementsInPic(int i, int i2) {
        StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().build());
        SharingCommon.sharePic(this, getWholeListViewItemsToBitmap(i, i2), "other_share.png");
    }

    public Bitmap getWholeListViewItemsToBitmap(int i, int i2) {
        ListView listView = this.lvMain;
        ListAdapter adapter = listView.getAdapter();
        int i3 = i - 1;
        int i4 = i2 - 1;
        AppLog.d(AppLog.MY_LOGS, "itemscount " + i4 + " itemfirst " + i3);
        ArrayList arrayList = new ArrayList();
        int i5 = 0;
        while (i3 <= i4) {
            View view = adapter.getView(i3, null, listView);
            view.measure(View.MeasureSpec.makeMeasureSpec(listView.getWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(0, 0));
            view.layout(0, 0, view.getMeasuredWidth(), view.getMeasuredHeight());
            view.setDrawingCacheEnabled(true);
            view.buildDrawingCache();
            view.setBackgroundResource(getBackgroundTheme());
            arrayList.add(view.getDrawingCache());
            i5 += view.getMeasuredHeight();
            i3++;
        }
        Bitmap createBitmap = Bitmap.createBitmap(listView.getMeasuredWidth(), i5, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint = new Paint();
        int i6 = 0;
        for (int i7 = 0; i7 < arrayList.size(); i7++) {
            Bitmap bitmap = (Bitmap) arrayList.get(i7);
            if (bitmap != null) {
                canvas.drawBitmap(bitmap, 0.0f, i6, paint);
                i6 += bitmap.getHeight();
                bitmap.recycle();
            } else {
                new ToastBar(this, "error pic. convertation " + (i7 + 1));
            }
        }
        return createBitmap;
    }

    public void shareShare(int i) {
        new SharingCopyQuran(this, getShareModel(i)).shareNow();
    }

    public void shareCopy(int i) {
        new SharingCopyQuran(this, getShareModel(i)).copyNow();
    }

    private ModelShareQuran getShareModel(int i) {
        return new ModelShareQuran(this.nomerSuriInt, i + 1, this.verMushaf, getShareTxtAya(i), this.verPerevod, this.RUS[i], this.verTafsir, getShareTxtTfs(i));
    }

    private String getShareTxtAya(int i) {
        String[] strArr = this.Arabic;
        if (strArr != null) {
            return strArr[i];
        }
        return null;
    }

    private String getShareTxtTfs(int i) {
        String[] strArr = this.Tafsir;
        if (strArr != null) {
            return strArr[i];
        }
        return null;
    }

    @Override
    public void rangeSelected(int i, int i2, int i3) {
        ArrayList arrayList = new ArrayList();
        if (i3 == 1) {
            for (int i4 = i - 1; i4 <= i2 - 1; i4++) {
                arrayList.add(getShareModel(i4));
            }
            new SharingCopyQuran(this, arrayList).shareNow();
            return;
        }
        if (i3 == 2) {
            for (int i5 = i - 1; i5 <= i2 - 1; i5++) {
                arrayList.add(getShareModel(i5));
            }
            new SharingCopyQuran(this, arrayList).copyNow();
        } else {
            if (i3 != 3) {
                return;
            }
            shareListElementsInPic(i, i2);
        }
    }

    public void showDialogShareRange(final int i, final int i2) {
        new Handler().postDelayed(new Runnable() {
            @Override
            public void run() {
                Bundle bundle = new Bundle();
                bundle.putInt(DialogChooseRange.LENGHT_VALUE, SurahListScreen.this.RUS.length);
                bundle.putInt(DialogChooseRange.AYA_START, i);
                bundle.putInt(DialogChooseRange.AYA_END, i);
                bundle.putInt(DialogChooseRange.CONFIG, i2);
                SurahListScreen.this.dlgShareRange.setArguments(bundle);
                SurahListScreen.this.dlgShareRange.show(SurahListScreen.this.fragManager, "dlgShareRange");
            }
        }, 300L);
    }

    public static void showVisualAya(Context context, int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(context, ImmersiveScreen.class);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2);
        context.startActivity(intent);
    }

    public static void showAddReminder(Context context, int i, int i2, String str) {
        Intent intent = new Intent(context, (Class<?>) ReminderAddOneActivity.class);
        StringBuilder sb = new StringBuilder();
        sb.append(str);
        sb.append(" : ");
        int i3 = i2 + 1;
        sb.append(i3);
        intent.putExtra("title", sb.toString());
        intent.putExtra(ReminderAddingTaskDialogFragment.TYPE_KEY, 0);
        intent.putExtra("link", i + "," + i3);
        context.startActivity(intent);
    }

    public static void showRememberAya(Context context, int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(context, MemorizeScreen.class);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2);
        context.startActivity(intent);
    }

    public void showOther(int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(this, ShowOther.class);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "app.sakina.reader_preferences");
        super.startActivityForResult(intent, 55);
    }

    public void showDialogMushaf(String str) {
        Bundle bundle = new Bundle();
        bundle.putString(StartQuranMode.WHAT_QURAN_KEY, "app.sakina.reader_preferences");
        bundle.putString(DialogMushaf.AUDIO_PREF_KEY, ListRecitationController.PREF_AUDIO_LISTMiX);
        bundle.putString(DialogMushaf.TEXT_CHANGE_VER, str);
        this.dlgMushaf.setArguments(bundle);
        this.dlgMushaf.show(this.fragManager, "dlgMushaf");
    }

    public void startDialogDelayedTime(final int i, final boolean z) {
        new Handler().postDelayed(new Runnable() {
            @Override
            public void run() {
                if (z) {
                    SurahListScreen q_ListMiX = SurahListScreen.this;
                    SurahListScreen.showAddStarDialog(q_ListMiX, q_ListMiX.nomerSuriInt, i);
                } else {
                    SurahListScreen q_ListMiX2 = SurahListScreen.this;
                    q_ListMiX2.showPereitiDialog(q_ListMiX2.nomerSuriInt);
                }
            }
        }, 300L);
    }

    public static void showAddStarDialog(Context context, int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(context, BookmarkDialogActivity.class);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2 + 1);
        context.startActivity(intent);
    }

    public void showPereitiDialog(int i) {
        Bundle bundle = new Bundle();
        bundle.putInt("SuraNumber", i);
        this.dlgGoTo.setArguments(bundle);
        this.dlgGoTo.show(this.fragManager, "dlgGoTo");
    }

    public void showPrefFastFonts() {
        Intent intent = new Intent();
        intent.setClass(this, QuickFontsActivity.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, getPackageName() + "_preferences");
        intent.putExtra(QuickFontsActivity.TITLES_SHORT, imenaSHORT);
        intent.putExtra(QuickFontsActivity.TITLES_FULL, imenaFULL);
        startActivity(intent);
    }

    public static void showPapperPage(Context context, int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(context, MushafPageScreen.class);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2 + 1);
        context.startActivity(intent);
    }

    public void scrolLV(int i) {
        if (this.TafsirVisibility.booleanValue()) {
            this.lvMain.setSelection(i);
        } else {
            this.lvMain.smoothScrollToPositionFromTop(i, 0);
        }
    }

    @Override
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        AppLog.d("myLogs", "onActivityResult ");
        if (i2 == -1 && i == 55) {
            int intExtra = intent.getIntExtra("dialogNum", 1);
            if (intExtra == 1) {
                AppLog.d("myLogs", "addStarDialog 1 ");
                showAddStarDialog(this, this.nomerSuriInt, intent.getIntExtra("pereitiNA", 1));
            } else {
                if (intExtra != 2) {
                    return;
                }
                AppLog.d("myLogs", "pereitiDialog 1 ");
                showPereitiDialog(this.nomerSuriInt);
            }
        }
    }

    @Override
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("saveSuraNum", this.playerHelper.getAudioSuraNum());
        bundle.putInt("saveAyaNum", this.lvMain.getFirstVisiblePosition());
        AppLog.d("myLogs", "onSaveInstanceState");
    }

    @Override
    protected void onRestart() {
        super.onRestart();
        AppLog.d("myLogs", "ListMix: onRestart()");
        this.nomerSuriInt = this.playerHelper.getAudioSuraNum();
        getSuraFromResourcesToString(this.playerHelper.getAudioSuraNum());
    }

    @Override
    protected void onStart() {
        super.onStart();
        AppLog.d("myLogs", "ListMix: onStart()");
        this.playerHelper.bindServicePlayer();
        if (getApplication() instanceof ReaderApp) {
            AppLog.d("myLogs", "ListMix: onStart() instanceof MyApp");
            ((ReaderApp) getApplication()).listMiX = this;
        }
        this.thIsActivityVISIBLE = true;
    }

    @Override
    public void onBackPressed() {
        if (this.mBokovoiLayout.isDrawerOpen(GravityCompat.START)) {
            this.mBokovoiLayout.closeDrawer(GravityCompat.START);
        } else {
            super.onBackPressed();
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (getApplication() instanceof ReaderApp) {
            ((ReaderApp) getApplication()).listMiX = this;
        }
        this.mBokovoiLayout.addDrawerListener(this.toggle);
        AppLog.d("myLogs", "ListMix onResume()");
        this.thIsActivityVISIBLE = true;
    }

    @Override
    protected void onPause() {
        this.mBokovoiLayout.removeDrawerListener(this.toggle);
        AppLog.d("myLogs", "ListMix: onPause() первая позиция листа - " + this.lvMain.getFirstVisiblePosition());
        saveSuraAyaNum(this.nomerSuriInt, this.lvMain.getFirstVisiblePosition());
        super.onPause();
    }

    @Override
    protected void onStop() {
        AppLog.d("myLogs", "ListMix onSTOP");
        this.playerHelper.unBindService();
        this.thIsActivityVISIBLE = false;
        super.onStop();
    }

    @Override
    protected void onDestroy() {
        AppLog.d("myLogs", "ListMix onDestroy");
        this.sp_Menu.unregisterOnSharedPreferenceChangeListener(this);
        if (getApplication() instanceof ReaderApp) {
            ((ReaderApp) getApplication()).listMiX = null;
        }
        super.onDestroy();
    }

    @Override
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i == 3) {
            if (iArr[0] == 0) {
                return;
            }
            Toast.makeText(getApplicationContext(), "Нет разрешения на сохранение файлов, загрузка дополнительных файлов недоступна", 0).show();
            return;
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    private void checkPermissons() {
        if (Build.VERSION.SDK_INT < 23 || ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
            return;
        }
        if (shouldShowRequestPermissionRationale("android.permission.WRITE_EXTERNAL_STORAGE")) {
            Toast.makeText(getApplicationContext(), "Требуется разрешение на запись", 0).show();
        }
        requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 3);
    }

    private void playingAyaColorBackground(int i) {
        if (this.podkrashivat_chitaemoe) {
            int i2 = i - 1;
            int firstVisiblePosition = this.lvMain.getFirstVisiblePosition();
            int i3 = i2 - firstVisiblePosition;
            int childCount = this.lvMain.getChildCount();
            if (i3 < 0 || i3 >= childCount) {
                AppLog.d("myLogs", "Неполучается ПОДКРАСИТЬ нужную позицию, т.к. (позиция) не отображается на экране.");
            } else {
                View childAt = this.lvMain.getChildAt(i3);
                this.ayaColor = childAt.findViewById(R.id.viewNowPlayColoring);
                int i4 = R.drawable.quran_counter_back;
                if ((this.audioTextPlayer == 1) & this.ArabVisibility.booleanValue()) {
                    if (this.isEveryWordTranslate) {
                        this.ayaColor = childAt.findViewById(R.id.linlay_words_frame);
                    } else {
                        this.ayaColor = childAt.findViewById(R.id.tvArabicTL);
                    }
                    i4 = R.drawable.quran_play_color;
                }
                if ((this.audioTextPlayer == 2) & this.PerevodVisibility.booleanValue()) {
                    this.ayaColor = childAt.findViewById(R.id.tvPerevod);
                    i4 = R.drawable.quran_play_translate_color;
                }
                if ((this.audioTextPlayer == 3) & this.TafsirVisibility.booleanValue()) {
                    this.ayaColor = childAt.findViewById(R.id.tvTafsir);
                    i4 = R.drawable.quran_play_tafsir_color;
                }
                colorOneTextView(childAt, this.ayaColor, i4);
            }
            int i5 = this.lastAyaNum;
            if (i5 != i2) {
                int i6 = i5 - firstVisiblePosition;
                if ((i6 < childCount) & (i6 >= 0)) {
                    resetTextViewBackground(this.lvMain.getChildAt(i6));
                }
            }
            this.lastAyaNum = i2;
        }
    }

    private void colorOneTextView(View view, View view2, int i) {
        resetTextViewBackground(view);
        view2.setBackgroundResource(i);
    }

    private void resetTextViewBackground(View view) {
        view.findViewById(this.isEveryWordTranslate ? R.id.linlay_words_frame : R.id.tvArabicTL).setBackgroundColor(0);
        view.findViewById(R.id.tvPerevod).setBackgroundColor(0);
        view.findViewById(R.id.tvTafsir).setBackgroundColor(0);
        view.findViewById(R.id.viewNowPlayColoring).setBackgroundColor(0);
    }

    private void scrollingListView(int i) {
        if (this.isSledovat_chtec && (this.audioTextPlayer != 3)) {
            scrolLV(i - 1);
        }
    }

    public void playAudio(int i) {
        this.playerHelper.playAyaNow(i);
    }

    @Override
    public void audioNextStep(int i, int i2, int i3) {
        this.audioTextPlayer = i;
        this.playerPosAya = i3;
        scrollingListView(i3);
        playingAyaColorBackground(i3);
    }

    @Override
    public void audioError(int i) {
        this.mBokovoiLayout.openDrawer(GravityCompat.END);
    }

    @Override
    public void audioBottom_Next(int i) {
        scrollingListView(i);
    }

    @Override
    public void audioBottom_Previous(int i) {
        scrolLV(i);
    }
}
