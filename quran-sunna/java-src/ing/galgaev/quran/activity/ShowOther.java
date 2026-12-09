package ing.galgaev.quran.activity;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Point;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.PopupWindow;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import androidx.viewpager.widget.ViewPager;
import com.ToxicBakery.viewpager.transforms.BackgroundToForegroundTransformer;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.ShowOtherPageObjectAdapter;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_Constant;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.common.UtilsQPage;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.saview.SaViewPager;

/* loaded from: classes.dex */
public class ShowOther extends AppCompatActivity implements View.OnClickListener, SharedPreferences.OnSharedPreferenceChangeListener {
    private static String LOG_TAG = "myLogs";
    private static final int REQUEST_EXTERNAL_STORAGE_RESULT = 3;
    private FrameLayout flBaseBack;
    private SaViewPager mViewPager;
    int nomerAya;
    int nomerSuri;
    private ShowOtherPageObjectAdapter pageAdapter;
    ViewPager.OnPageChangeListener pageListner = new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.ShowOther.1
        @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
        public void onPageScrollStateChanged(int i) {
        }

        @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
        public void onPageScrolled(int i, float f, int i2) {
        }

        @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
        public void onPageSelected(int i) {
            if (((MyApp) ShowOther.this.getApplication()).listMiX != null) {
                ((MyApp) ShowOther.this.getApplication()).listMiX.scrolLV(i);
            }
            ShowOther.this.nomerAya = i + 1;
        }
    };
    int pageNum;
    private String prishol_Ot;
    private SharedPreferences sPref;

    private void crutimDownActions() {
    }

    private void crutimUpActions() {
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        Log.d(LOG_TAG, "ShowOther onDestroy");
        this.sPref.unregisterOnSharedPreferenceChangeListener(this);
        super.onDestroy();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        activityWindowParams();
        setContentView(R.layout.show_other_pager);
        Intent intent = getIntent();
        this.nomerSuri = intent.getIntExtra("nomerSuri", 1);
        this.nomerAya = intent.getIntExtra("nomerAya", 0);
        this.prishol_Ot = intent.getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        if (this.prishol_Ot == null) {
            this.prishol_Ot = UtilsTime.PROBEL;
        }
        this.sPref = getSharedPreferences(Show_other_pref.PREF_SHOW_OTHER, 0);
        perviiPuskCheck();
        this.pageAdapter = new ShowOtherPageObjectAdapter(this, this.nomerSuri);
        this.flBaseBack = (FrameLayout) findViewById(R.id.flBack);
        setGradientBack(this.sPref.getInt(PrefFastBack.KEY_FON, PrefFastBack.NIGHT_BACK_COLOR));
        this.sPref.registerOnSharedPreferenceChangeListener(this);
        this.mViewPager = (SaViewPager) findViewById(R.id.saPager);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(this.nomerAya);
        this.mViewPager.setPageTransformer(true, new BackgroundToForegroundTransformer());
        this.mViewPager.addOnPageChangeListener(this.pageListner);
        if ((getApplication() instanceof MyApp) && ((MyApp) getApplication()).listMiX == null) {
            ((ImageView) findViewById(R.id.mp_play)).setVisibility(8);
            ((ImageView) findViewById(R.id.share)).setVisibility(8);
        } else {
            ((ImageView) findViewById(R.id.mp_play)).setOnClickListener(this);
            ((ImageView) findViewById(R.id.share)).setOnClickListener(this);
        }
        ((ImageView) findViewById(R.id.alarm)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.dg_star)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.zubri)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.visual)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.papper)).setOnClickListener(this);
        ((ImageView) findViewById(R.id.shother_settings_click)).setOnClickListener(this);
    }

    void play(int i) {
        if (((MyApp) getApplication()).listMiX != null) {
            ((MyApp) getApplication()).listMiX.playAudio(i + 1);
        }
        finish();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i == 3) {
            if (iArr[0] == 0) {
                play(this.pageNum);
                return;
            } else {
                Toast.makeText(getApplicationContext(), "Нет разрешения на сохранение файла, Аудио не может быть загружено", 0).show();
                return;
            }
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    private void checkPermissonsAndPlay(int i) {
        if (Build.VERSION.SDK_INT >= 23) {
            if (ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
                play(i);
                return;
            }
            if (shouldShowRequestPermissionRationale("android.permission.WRITE_EXTERNAL_STORAGE")) {
                Toast.makeText(getApplicationContext(), "Требуется разрешение на запись", 0).show();
            }
            requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 3);
            return;
        }
        play(i);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.pageNum = this.mViewPager.getCurrentItem();
        switch (view.getId()) {
            case R.id.alarm /* 2131296320 */:
                KoranResInst koranResInst = KoranResInst.getInstance(this);
                koranResInst.setAyaIndex(this.pageNum);
                int i = this.nomerSuri;
                Q_ListMiX.showAddReminder(this, i, this.pageNum, koranResInst.getSurTitleOne_Perevod(i - 1));
                break;
            case R.id.dg_star /* 2131296468 */:
                showBookmark();
                finish();
                break;
            case R.id.mp_play /* 2131296735 */:
                checkPermissonsAndPlay(this.pageNum);
                break;
            case R.id.papper /* 2131296784 */:
                int[] iArr = new int[2];
                view.getLocationInWindow(iArr);
                showQuranPagePopup(this, iArr);
                break;
            case R.id.share /* 2131296954 */:
                int[] iArr2 = new int[2];
                view.getLocationInWindow(iArr2);
                showSharePopup(this, iArr2);
                break;
            case R.id.shother_settings_click /* 2131296957 */:
                showPrefSettings();
                break;
            case R.id.visual /* 2131297215 */:
                Q_ListMiX.showVisualAya(this, this.nomerSuri, this.pageNum);
                finish();
                break;
            case R.id.zubri /* 2131297220 */:
                Q_ListMiX.showRememberAya(this, this.nomerSuri, this.pageNum);
                finish();
                break;
        }
    }

    private void showBookmark() {
        Intent intent = new Intent();
        intent.setClass(this, BookmarkDlg_Activity.class);
        intent.putExtra("nomerSuri", this.nomerSuri);
        intent.putExtra("nomerAya", this.nomerAya + 1);
        startActivity(intent);
        finish();
    }

    private void showPrefSettings() {
        Intent intent = new Intent();
        intent.setClass(this, Show_other_pref.class);
        intent.putExtra("nomerSuri", this.nomerSuri);
        intent.putExtra("nomerAya", this.nomerAya + 1);
        startActivity(intent);
    }

    private void activityWindowParams() {
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        int i = point.x;
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setNavigationBarColor(ContextCompat.getColor(this, R.color.transparent));
        }
        getWindow().setFlags(2, 2);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        isLandScape();
        attributes.height = -2;
        attributes.width = (int) (i * 0.9f);
        attributes.alpha = 1.0f;
        attributes.dimAmount = 0.5f;
        getWindow().setAttributes(attributes);
        setFinishOnTouchOutside(true);
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviipusk_4", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putInt("perviipusk_4", 1);
            setDefaultPrefsValue(edit);
            new PlayQuran_Constant(this).findBadSampleRate();
        }
    }

    public static void setDefaultPrefsValue(SharedPreferences.Editor editor) {
        editor.putString("Choose_Quran_text", DialogMushaf.Mushaf.QW_WORDS_TRANS.key);
        editor.putInt(MenuF_Fonts.COLOR_KEY_ARAB, ThemeFontsConfig.NIGH_FONT_COLOR);
        editor.putInt(MenuF_Fonts.COLOR_KEY_PEREVOD, ThemeFontsConfig.NIGH_FONT_COLOR);
        editor.putInt(MenuF_Fonts.COLOR_KEY_TAFSIR, ThemeFontsConfig.NIGH_FONT_COLOR);
        editor.putInt(PrefFastBack.KEY_FON, PrefFastBack.NIGHT_BACK_COLOR);
        editor.putBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, true);
        editor.putString(DialogMushaf.MULTI_TEXTS_KEY, DialogMushaf.MULTI_TEXTS_DEF);
        editor.apply();
    }

    void tozheRabotaet() {
        double d;
        double d2;
        setFinishOnTouchOutside(true);
        setContentView(R.layout.show_other_pager);
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        if (isLandScape()) {
            d = displayMetrics.widthPixels;
            d2 = 0.7d;
            Double.isNaN(d);
        } else {
            d = displayMetrics.widthPixels;
            d2 = 0.9d;
            Double.isNaN(d);
        }
        setContentView(R.layout.show_other_pager);
        getWindow().setLayout((int) (d * d2), -2);
    }

    public boolean isLandScape() {
        int rotation = ((WindowManager) getSystemService("window")).getDefaultDisplay().getRotation();
        return rotation == 1 || rotation == 3;
    }

    private void restartPagerAdapter() {
        this.pageAdapter = new ShowOtherPageObjectAdapter(this, this.nomerSuri);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(this.nomerAya);
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d(LOG_TAG, "ShowOther onSharedPreferenceChanged " + str);
        if (PrefFastFonts.isLocalWorkPref(str)) {
            return;
        }
        if (str.equals(PrefFastBack.KEY_FON)) {
            setGradientBack(sharedPreferences.getInt(str, R.drawable.show_other_back));
        } else {
            restartPagerAdapter();
        }
    }

    public void setGradientBack(int i) {
        float[] convertRGBtoHSV = PrefColorChoose.convertRGBtoHSV(i);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{Color.HSVToColor(new float[]{convertRGBtoHSV[0], convertRGBtoHSV[1], convertRGBtoHSV[2] - 0.1f}), i});
        gradientDrawable.setCornerRadius(55.0f);
        gradientDrawable.setStroke(1, ViewCompat.MEASURED_STATE_MASK);
        this.flBaseBack.setBackground(gradientDrawable);
        this.sPref.edit().putInt(PrefFastBack.KEY_FON, i).apply();
    }

    private void showQuranPagePopup(Activity activity, int[] iArr) {
        View inflate = ((LayoutInflater) activity.getSystemService("layout_inflater")).inflate(R.layout.popup_go_to_page, (ViewGroup) null);
        final PopupWindow popupWindow = new PopupWindow(activity);
        popupWindow.setContentView(inflate);
        popupWindow.setWidth(-2);
        popupWindow.setHeight(-2);
        popupWindow.setFocusable(true);
        popupWindow.showAtLocation(inflate, 0, iArr[0] + 0, iArr[1] + 0);
        View.OnClickListener onClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.activity.-$$Lambda$ShowOther$0RLyD20Ycm_oNUFa-2MBaqWdgdg
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ShowOther.this.lambda$showQuranPagePopup$0$ShowOther(popupWindow, view);
            }
        };
        ((ImageView) inflate.findViewById(R.id.ivPicPage)).setOnClickListener(onClickListener);
        ((ImageView) inflate.findViewById(R.id.ivTxtPage)).setOnClickListener(onClickListener);
    }

    public /* synthetic */ void lambda$showQuranPagePopup$0$ShowOther(PopupWindow popupWindow, View view) {
        this.pageNum = this.mViewPager.getCurrentItem();
        int id = view.getId();
        if (id == R.id.ivPicPage) {
            Q_ListMiX.showPapperPage(this, this.nomerSuri, this.pageNum);
        } else if (id == R.id.ivTxtPage) {
            UtilsQPage utilsQPage = new UtilsQPage(this);
            int reverseNumPager = utilsQPage.reverseNumPager(utilsQPage.getPageNumBySuraAya(this.nomerSuri, this.nomerAya));
            Intent intent = new Intent();
            intent.setClass(this, Quran_Text_Page_Activity.class);
            intent.putExtra("page", reverseNumPager);
            intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, this.prishol_Ot);
            startActivity(intent);
        }
        popupWindow.dismiss();
        finish();
    }

    private void showSharePopup(Activity activity, int[] iArr) {
        View inflate = ((LayoutInflater) activity.getSystemService("layout_inflater")).inflate(R.layout.popup_other_share, (ViewGroup) null);
        final PopupWindow popupWindow = new PopupWindow(activity);
        popupWindow.setContentView(inflate);
        popupWindow.setWidth(-2);
        popupWindow.setHeight(-2);
        popupWindow.setFocusable(true);
        popupWindow.showAtLocation(inflate, 0, iArr[0] + 0, iArr[1] + 0);
        this.pageNum = this.mViewPager.getCurrentItem();
        View.OnClickListener onClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.activity.-$$Lambda$ShowOther$3J7PbTcLpRx5aYuYL9wYDkZ9YWs
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ShowOther.this.lambda$showSharePopup$1$ShowOther(popupWindow, view);
            }
        };
        ((ImageView) inflate.findViewById(R.id.ivShare)).setOnClickListener(onClickListener);
        ((ImageView) inflate.findViewById(R.id.ivCopy)).setOnClickListener(onClickListener);
        ((ImageView) inflate.findViewById(R.id.ivScreenshot)).setOnClickListener(onClickListener);
        ((ImageView) inflate.findViewById(R.id.ivShareMain)).setOnClickListener(onClickListener);
        ((ImageView) inflate.findViewById(R.id.ivCopyMain)).setOnClickListener(onClickListener);
        ((ImageView) inflate.findViewById(R.id.ivScreenshotMain)).setOnClickListener(onClickListener);
    }

    public /* synthetic */ void lambda$showSharePopup$1$ShowOther(PopupWindow popupWindow, View view) {
        int id = view.getId();
        switch (id) {
            case R.id.ivCopy /* 2131296626 */:
                SharingCommon.copy(this, "Коран - Тафсир", getTextFromAdapter());
                break;
            case R.id.ivCopyMain /* 2131296627 */:
                if (this.prishol_Ot.equals("ing.galgaev.quran_preferences")) {
                    ((MyApp) getApplication()).listMiX.showDialogShareRange(this.pageNum + 1, 2);
                }
                finish();
                break;
            default:
                switch (id) {
                    case R.id.ivScreenshot /* 2131296637 */:
                        sharePagePic();
                        break;
                    case R.id.ivScreenshotMain /* 2131296638 */:
                        if (this.prishol_Ot.equals("ing.galgaev.quran_preferences")) {
                            ((MyApp) getApplication()).listMiX.showDialogShareRange(this.pageNum + 1, 3);
                        }
                        finish();
                        break;
                    case R.id.ivShare /* 2131296639 */:
                        SharingCommon.share(this, "tema", getTextFromAdapter(), Panel_Construction.TEXT_SHARE);
                        break;
                    case R.id.ivShareMain /* 2131296640 */:
                        if (this.prishol_Ot.equals("ing.galgaev.quran_preferences")) {
                            ((MyApp) getApplication()).listMiX.showDialogShareRange(this.pageNum + 1, 1);
                        }
                        finish();
                        break;
                }
        }
        popupWindow.dismiss();
    }

    private String getTextFromAdapter() {
        return ((KoranResInst.getInstance(this).getSursTitles_Perevod()[this.nomerSuri - 1] + " [") + this.nomerSuri + ":" + (this.pageNum + 1) + "]\n \n") + this.pageAdapter.getShareText();
    }

    private void sharePagePic() {
        View viewGroupTextContainer = this.pageAdapter.getViewGroupTextContainer();
        Bitmap createBitmap = Bitmap.createBitmap(viewGroupTextContainer.getWidth(), viewGroupTextContainer.getHeight(), Bitmap.Config.ARGB_8888);
        viewGroupTextContainer.draw(new Canvas(createBitmap));
        SharingCommon.sharePic(this, createBitmap, "other_share.png");
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        Log.d(LOG_TAG, "ShowOther onSaveInstanceState");
    }

    @Override // android.app.Activity
    protected void onRestart() {
        super.onRestart();
        Log.d(LOG_TAG, "ShowOther: onRestart()");
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        Log.d(LOG_TAG, "ShowOther: onStart()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        this.pageAdapter.stopReadingData();
        super.onBackPressed();
        Log.d(LOG_TAG, "ShowOther onBackPressed()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        Log.d(LOG_TAG, "ShowOther onResume()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        Log.d(LOG_TAG, "ShowOther: onPause()");
        super.onPause();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        Log.d(LOG_TAG, "ShowOther onSTOP()");
        super.onStop();
    }

    private void fontSizeChange(float f) {
        this.pageAdapter.fontSizeTwoFingers(f);
    }
}
