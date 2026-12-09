package ing.galgaev.quran;

import android.app.ActionBar;
import android.app.Activity;
import android.app.DialogFragment;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.preference.PreferenceManager;
import android.util.AttributeSet;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.widget.SearchView;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.loader.app.LoaderManager;
import androidx.loader.content.Loader;
import androidx.viewpager.widget.ViewPager;
import com.ToxicBakery.viewpager.transforms.StackTransformer;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.activity.Frag_One_Box;
import ing.galgaev.quran.activity.PrefFastBack;
import ing.galgaev.quran.activity.Quran_Text_Page_Activity;
import ing.galgaev.quran.adapters.PapperAyaPageObjectAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_ListMiX;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.UtilsQPage;
import ing.galgaev.quran.dialog.DialogAddStarOldForPage;
import ing.galgaev.quran.dialog.DialogPapperMushaf;
import ing.galgaev.quran.download.Frag_box_Download;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.PNG_Paper_Service;
import ing.galgaev.quran.service.Quran_Audio_Service;
import ing.galgaev.quran.tab_frags.QuranFragment;
import java.util.LinkedHashSet;
import java.util.Set;

/* loaded from: classes.dex */
public class Q_PaperPage extends FragmentActivity implements LoaderManager.LoaderCallbacks<Cursor>, PlayQuran_ListMiX.AudioLink, SharedPreferences.OnSharedPreferenceChangeListener, SearchView.OnQueryTextListener {
    public static final String LAST_PAPPER_QURAN = "lastPagePos";
    public static final String OPEN_PAGE_QURAN = "openNumOfPage";
    public static final String PAPPER_QURAN_MUSHAF_KEY = "mushaf_ver";
    public static final String PAPPER_QURAN_PREF = "pref_QuranPapper";
    Activity act;
    ActionBar actionBar;
    BroadcastReceiver br;
    private DialogPapperMushaf dialogMushafSelect;
    private UtilsQPage digQPage;
    DialogFragment dlgSaveStar;
    String[] firstSurAyaNumInPage;
    FragmentManager fragManager;
    FrameLayout frameTitle;
    int heightDisplay;
    String hsibLast;
    Intent intentBind;
    boolean isSwitchedChtec;
    int[] kol_ayatov_mushaf6;
    int lastScrollPos;
    Content mViewPager;
    private MenuItem menuItemPlay;
    private MenuItem menuItemStar;
    private int nomerAya;
    private int nomerSuri;
    int[] nums;
    String[] numsStr;
    int openFirstPage;
    private int openNumOfPage;
    int pAya;
    int pSura;
    int page;
    private PapperAyaPageObjectAdapter pageAdapter;
    int pageNumLast;
    private PlayQuran_ListMiX playerHelper;
    Resources res;
    int reversePageNum;
    SharedPreferences sPref;
    private Set<String> starsPages;
    String[] surNames;
    TextView titleCentre;
    TextView titleLeft;
    TextView titleRight;
    int widthDispaly;
    int lastPageNumber = -1;
    boolean isBoundPlayService = false;
    private ServiceConnection sConn = new ServiceConnection() { // from class: ing.galgaev.quran.Q_PaperPage.1
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            Log.d(DB_GBookmarks.LOG_TAG, "ListMiX Player !!!!!!onServiceConnected!!");
            Q_PaperPage q_PaperPage = Q_PaperPage.this;
            q_PaperPage.isBoundPlayService = true;
            q_PaperPage.broadcast_Connection();
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            Log.d(DB_GBookmarks.LOG_TAG, "ListMiX Player !!!!!!!!!!!!!onServiceDisconnected!!");
            Q_PaperPage.this.isBoundPlayService = false;
        }
    };

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioBottom_Next(int i) {
    }

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioError(int i) {
    }

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioStop(int i, int i2) {
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public Loader<Cursor> onCreateLoader(int i, Bundle bundle) {
        return null;
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoadFinished(Loader<Cursor> loader, Cursor cursor) {
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoaderReset(Loader<Cursor> loader) {
    }

    @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
    public boolean onQueryTextChange(String str) {
        return true;
    }

    int reverseNumPager(int i) {
        return (i - 605) * (-1);
    }

    public static class Content extends ViewPager implements View.OnSystemUiVisibilityChangeListener, View.OnClickListener {
        FrameLayout mFrameLayout;
        int mLastSystemUiVis;
        Runnable mNavHider;
        TextView mText;

        private int setUiVisibilityKitKat(boolean z) {
            return !z ? 3847 : 1792;
        }

        private int setUiVisibilityOld(boolean z) {
            return !z ? 1285 : 1280;
        }

        public Content(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.mNavHider = new Runnable() { // from class: ing.galgaev.quran.Q_PaperPage.Content.1
                @Override // java.lang.Runnable
                public void run() {
                    Content.this.setNavVisibility(false);
                }
            };
            this.mText = new TextView(context);
            this.mText.setTextSize(1, 16.0f);
            this.mText.setText(context.getString(R.string.ReverbationEND_summary));
            this.mText.setClickable(false);
            this.mText.setOnClickListener(this);
            this.mText.setTextIsSelectable(true);
            addView(this.mText, new ViewGroup.LayoutParams(-1, -2));
            setOnSystemUiVisibilityChangeListener(this);
        }

        public void init(FrameLayout frameLayout) {
            this.mFrameLayout = frameLayout;
            setNavVisibility(true);
        }

        @Override // android.view.View.OnSystemUiVisibilityChangeListener
        public void onSystemUiVisibilityChange(int i) {
            Log.d(DB_GBookmarks.LOG_TAG, "onSystemUiVisibilityChange ");
            int i2 = this.mLastSystemUiVis ^ i;
            this.mLastSystemUiVis = i;
            if ((i2 & 1) == 0 || (i & 1) != 0) {
                return;
            }
            setNavVisibility(true);
        }

        @Override // android.view.View
        protected void onWindowVisibilityChanged(int i) {
            super.onWindowVisibilityChanged(i);
            setNavVisibility(true);
            getHandler().postDelayed(this.mNavHider, 2000L);
            Log.d(DB_GBookmarks.LOG_TAG, "onWindowVisibilityChanged ");
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            myClick();
        }

        public void myClick() {
            int systemUiVisibility = getSystemUiVisibility();
            int i = systemUiVisibility & 1;
            setNavVisibility(i != 0);
            Log.d(DB_GBookmarks.LOG_TAG, "onClick getSystemUiVisibility() = " + systemUiVisibility);
            StringBuilder sb = new StringBuilder();
            sb.append("(onClick curVis & SYSTEM_UI_FLAG_LOW_PROFILE) != 0 ");
            sb.append(i != 0);
            Log.d(DB_GBookmarks.LOG_TAG, sb.toString());
        }

        void setNavVisibility(boolean z) {
            int uiVisibilityOld;
            Handler handler;
            Log.d(DB_GBookmarks.LOG_TAG, "setNavVisibility ");
            if (Build.VERSION.SDK_INT >= 19) {
                uiVisibilityOld = setUiVisibilityKitKat(z);
            } else {
                uiVisibilityOld = setUiVisibilityOld(z);
            }
            if (((uiVisibilityOld == getSystemUiVisibility()) || z) && (handler = getHandler()) != null) {
                handler.removeCallbacks(this.mNavHider);
            }
            setSystemUiVisibility(uiVisibilityOld);
            this.mFrameLayout.setVisibility(z ? 0 : 4);
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.playerHelper.unBindService();
        unBindService();
    }

    public Activity getActivity(Context context) {
        if (context == null || !(context instanceof ContextWrapper)) {
            return null;
        }
        if (context instanceof Activity) {
            return (Activity) context;
        }
        return getActivity(((ContextWrapper) context).getBaseContext());
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.act = getActivity(this);
        bindServicePlayer();
        this.kol_ayatov_mushaf6 = getResources().getIntArray(R.array.kol_ayatov_mushaf6);
        getWindow().requestFeature(9);
        getWindow().addFlags(128);
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setNavigationBarColor(ContextCompat.getColor(this, R.color.black_trsprnt_50));
        }
        setContentView(R.layout.quran_papper_content_main);
        this.actionBar = getActionBar();
        this.actionBar.setBackgroundDrawable(new ColorDrawable(Color.parseColor("#80000000")));
        this.frameTitle = (FrameLayout) findViewById(R.id.frame_title);
        this.titleLeft = (TextView) findViewById(R.id.title);
        this.titleRight = (TextView) findViewById(R.id.titleRight);
        this.mViewPager = (Content) findViewById(R.id.content);
        this.mViewPager.setPageTransformer(true, new StackTransformer());
        this.mViewPager.init(this.frameTitle);
        this.res = getResources();
        this.playerHelper = new PlayQuran_ListMiX(this, 1, 1, this);
        this.surNames = getResources().getStringArray(R.array.Suri_names_perevod);
        this.sPref = getSharedPreferences("pref_QuranPapper", 0);
        this.starsPages = this.sPref.getStringSet(DialogAddStarOldForPage.SPREF_STARS, new LinkedHashSet());
        this.digQPage = new UtilsQPage(this);
        if (bundle != null && bundle.containsKey("pageNumber")) {
            this.lastPageNumber = bundle.getInt("pageNumber");
        }
        this.pageAdapter = new PapperAyaPageObjectAdapter(this);
        this.mViewPager.setAdapter(this.pageAdapter);
        openPage();
        this.fragManager = getSupportFragmentManager();
        this.dlgSaveStar = new DialogAddStarOldForPage();
        this.dialogMushafSelect = new DialogPapperMushaf();
        this.sPref.registerOnSharedPreferenceChangeListener(this);
    }

    public void bindServicePlayer() {
        Log.d(DB_GBookmarks.LOG_TAG, "ListMiX Player !!!!!!bindServicePlayer ПРОВЕРКА");
        this.intentBind = new Intent("ing.galgaev.quran.service.Quran_Audio_Service");
        this.act.bindService(new Intent(this.act, (Class<?>) Quran_Audio_Service.class), this.sConn, 0);
    }

    private void setMushaf_6_Audio() {
        if (this.sPref.getInt(PAPPER_QURAN_MUSHAF_KEY, 1) == 6) {
            Log.d(DB_GBookmarks.LOG_TAG, "setMushaf_6_chtece() ");
            this.isSwitchedChtec = true;
            SharedPreferences.Editor edit = getSharedPreferences(PlayQuran_ListMiX.PREF_AUDIO_LISTMiX, 0).edit();
            edit.putInt(AudioDlg_Activity.QIRAAT_QURAN_VER, 6);
            edit.apply();
        }
    }

    private void restoreDefMushaf_Audio() {
        if (this.isSwitchedChtec) {
            Log.d(DB_GBookmarks.LOG_TAG, "restoreChtec() from mushaf 6 ");
            SharedPreferences.Editor edit = getSharedPreferences(PlayQuran_ListMiX.PREF_AUDIO_LISTMiX, 0).edit();
            edit.putInt(AudioDlg_Activity.QIRAAT_QURAN_VER, 1);
            edit.apply();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void broadcast_Connection() {
        this.br = new BroadcastReceiver() { // from class: ing.galgaev.quran.Q_PaperPage.2
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                intent.getIntExtra("result", 0);
                if (intExtra == 1) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_STATE_PLAYING");
                    Q_PaperPage.this.state_PLAY();
                }
                if (intExtra == 2) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_STATE_PAUSING");
                    Q_PaperPage.this.state_PAUSE();
                }
                if (intExtra == 9) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_STATE_END");
                    Q_PaperPage.this.state_PAUSE();
                    intent.getIntExtra(Quran_Audio_Service.BR_RESULT_TWO, 0);
                }
                if (intExtra == 6) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_PUSH_STOP");
                    Q_PaperPage.this.unBindService();
                    intent.getIntExtra(Quran_Audio_Service.BR_RESULT_TWO, 0);
                }
                if (intExtra == 12) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_UI_HIDE_PLAY_PANEL");
                }
                if (intExtra == 11) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ListMiX MP_UI_NEXT_STEP");
                    intent.getIntExtra("MP_TEXT_PLAYING", 1);
                    int intExtra2 = intent.getIntExtra(Quran_Audio_Service.BR_RESULT_TWO, 0);
                    int intExtra3 = intent.getIntExtra("result", 0);
                    Q_PaperPage q_PaperPage = Q_PaperPage.this;
                    q_PaperPage.audioNextStep(q_PaperPage.reverseNumPager(q_PaperPage.mViewPager.getCurrentItem() + 1), intExtra2, intExtra3);
                }
            }
        };
        this.act.registerReceiver(this.br, new IntentFilter("ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PLAY() {
        Log.d(DB_GBookmarks.LOG_TAG, "ListMix state_PLAY");
        menuItemStatePause();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PAUSE() {
        Log.d(DB_GBookmarks.LOG_TAG, "ListMix state_PAUSE");
        menuItemStatePlay();
    }

    public void unBindService() {
        Log.d(DB_GBookmarks.LOG_TAG, "ListMiX unBindService()");
        if (this.isBoundPlayService) {
            Log.d(DB_GBookmarks.LOG_TAG, "ListMiX unBindService() ПРОШЕЛ БУДЕТ ОТКЛЮЧАТЬ");
            this.act.unbindService(this.sConn);
            this.act.unregisterReceiver(this.br);
            this.isBoundPlayService = false;
        }
    }

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioNextStep(int i, int i2, int i3) {
        getRectAndPlayNext(i, i2, i3);
    }

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioBottom_Previous(int i) {
        this.lastScrollPos = 0;
    }

    private void openPage() {
        Intent intent = getIntent();
        this.openNumOfPage = intent.getIntExtra(OPEN_PAGE_QURAN, -1);
        Log.d(DB_GBookmarks.LOG_TAG, "openNumOfPage " + this.openNumOfPage);
        int i = this.openNumOfPage;
        if (i != -1) {
            setOpenPage(i);
        } else {
            openPageBySuraAyaNum(intent);
        }
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.Q_PaperPage.3
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i2, float f, int i3) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i2) {
                Log.d(DB_GBookmarks.LOG_TAG, "onPageSelected " + i2);
                Q_PaperPage.this.setInfoTitleText(i2);
                Q_PaperPage.this.setStarIcon(i2);
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i2) {
                Log.d(DB_GBookmarks.LOG_TAG, "onPageScrollStateChanged " + i2);
            }
        });
    }

    private void setOpenPage(int i) {
        this.openFirstPage = i;
        this.mViewPager.setCurrentItem(i);
        setInfoTitleText(i);
        Log.d(DB_GBookmarks.LOG_TAG, "Открываем сразу по номеру страницы " + i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setInfoTitleText(int i) {
        ActionBar actionBar = this.actionBar;
        StringBuilder sb = new StringBuilder();
        sb.append("стр.");
        int i2 = i + 1;
        sb.append(reverseNumPager(i2));
        actionBar.setTitle(sb.toString());
        this.actionBar.setSubtitle("Джуз " + getJuzFromPage(reverseNumPager(i2)));
        this.titleRight.setText(displayMarkerPopup(reverseNumPager(i + 2)));
        this.titleLeft.setText(this.digQPage.getStartEndAyaOnePage(reverseNumPager(i2)));
    }

    private void openPageBySuraAyaNum(Intent intent) {
        this.nomerSuri = intent.getIntExtra("nomerSuri", 1);
        this.nomerAya = intent.getIntExtra("nomerAya", 1);
        Log.d(DB_GBookmarks.LOG_TAG, "----Открываем по Сура Ая " + this.nomerSuri + " : " + this.nomerAya);
        getPageNumFromRes();
    }

    private void getPageNumFromRes() {
        this.reversePageNum = reverseNumPager(this.digQPage.getPageNumBySuraAya(this.nomerSuri, this.nomerAya)) - 1;
        setOpenPage(this.reversePageNum);
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "PappegrPage onSharedPreferenceChanged  key = " + str);
        if (str.equals(DialogAddStarOldForPage.SPREF_STARS)) {
            this.starsPages = this.sPref.getStringSet(DialogAddStarOldForPage.SPREF_STARS, new LinkedHashSet());
            setStarIcon(this.mViewPager.getCurrentItem());
        } else {
            if (str.equals(PAPPER_QURAN_MUSHAF_KEY)) {
                invalidateOptionsMenu();
                refreshPageAdapter();
                setMushaf_6_Audio();
                return;
            }
            this.pageAdapter.ChangeBackViewPagerLogic(0);
        }
    }

    public void menuItemStatePause() {
        this.menuItemPlay.setIcon(R.drawable.ic_action_pause);
    }

    public void menuItemStatePlay() {
        this.menuItemPlay.setIcon(R.drawable.ic_action_play);
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        int i = this.sPref.getInt(PAPPER_QURAN_MUSHAF_KEY, 1);
        getMenuInflater().inflate(R.menu.paper, menu);
        Log.d(DB_GBookmarks.LOG_TAG, " ИНИАЦИАЛИЗАЦИЯ МЕНЮ");
        this.menuItemStar = menu.findItem(R.id.item_bookmark);
        setStarIcon(this.openFirstPage);
        this.menuItemPlay = menu.findItem(R.id.item_play);
        if (i == 1 || i == 6) {
            menu.findItem(R.id.item_play).setVisible(true).setShowAsAction(2);
            menu.findItem(R.id.item_play_prev).setVisible(true).setShowAsAction(2);
            menu.findItem(R.id.item_play_next).setVisible(true).setShowAsAction(2);
        } else {
            menu.findItem(R.id.item_play).setVisible(false);
            menu.findItem(R.id.item_play_prev).setVisible(false);
            menu.findItem(R.id.item_play_next).setVisible(false);
        }
        menu.findItem(R.id.item_night_mode).setChecked(this.sPref.getBoolean("night_mode", false));
        super.onCreateOptionsMenu(menu);
        return true;
    }

    public void getRectAndPlayNext(int i, int i2, int i3) {
        this.pageAdapter.selectAudioAya(i);
        RectF[] playingNow = this.pageAdapter.playingNow(i, i2, i3);
        Path path = new Path();
        path.reset();
        for (int i4 = 0; i4 < playingNow.length; i4++) {
            if (playingNow[i4].top != 0.0f || playingNow[i4].left != 0.0f || playingNow[i4].right != 0.0f || playingNow[i4].bottom != 0.0f) {
                Path path2 = new Path();
                path2.reset();
                path2.addRect(playingNow[i4], Path.Direction.CCW);
                if (Build.VERSION.SDK_INT >= 21) {
                    path.op(path2, Path.Op.UNION);
                } else {
                    path.addPath(path2);
                }
            }
        }
        RectF rectF = new RectF();
        path.computeBounds(rectF, true);
        Rect rect = new Rect((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
        Log.d(DB_GBookmarks.LOG_TAG, rectF.left + " : " + rectF.top + " : " + rectF.right + " : " + rectF.bottom);
        smoothScrollTo(rect.top + (-100));
    }

    public void smoothScrollTo(final int i) {
        this.mViewPager.postDelayed(new Runnable() { // from class: ing.galgaev.quran.Q_PaperPage.4
            @Override // java.lang.Runnable
            public void run() {
                ((ScrollView) Q_PaperPage.this.mViewPager.findViewById(R.id.scroll)).scrollTo(0, (int) (i * (r0.getChildAt(0).getHeight() / Q_PaperPage.this.pageAdapter.getImageHeight())));
            }
        }, 100L);
    }

    public void getRectAndPlay() {
        this.firstSurAyaNumInPage = this.res.getStringArray(R.array.quran_paper_page_start_sura_aya_mushaf6);
        this.numsStr = this.firstSurAyaNumInPage[(604 - this.mViewPager.getCurrentItem()) - 1].split(",");
        this.nums = new int[this.numsStr.length];
        int i = 0;
        while (true) {
            String[] strArr = this.numsStr;
            if (i >= strArr.length) {
                break;
            }
            this.nums[i] = Integer.parseInt(strArr[i]);
            i++;
        }
        Log.d(DB_GBookmarks.LOG_TAG, this.nums[0] + " = " + this.nums[1]);
        this.page = (604 - this.mViewPager.getCurrentItem()) - 1;
        int[] iArr = this.nums;
        this.pSura = iArr[0];
        this.pAya = iArr[1];
        refreshPageAdapter();
        this.pageAdapter.playingNow(this.page, this.pSura, this.pAya);
        Intent putExtra = new Intent(this, (Class<?>) Quran_Audio_Service.class).putExtra("MP_NEW_STATE", 100).putExtra("posSura", this.pSura).putExtra("posAya", this.pAya).putExtra(StartQuranMode.WHAT_QURAN_KEY, PlayQuran_ListMiX.PREF_AUDIO_LISTMiX);
        if (Build.VERSION.SDK_INT >= 26) {
            startForegroundService(putExtra);
        } else {
            startService(putExtra);
        }
    }

    private void setPlayerNewState(int i) {
        Intent putExtra = new Intent(this.act, (Class<?>) Quran_Audio_Service.class).putExtra("MP_NEW_STATE", i);
        if (Build.VERSION.SDK_INT >= 26) {
            this.act.startForegroundService(putExtra);
        } else {
            this.act.startService(putExtra);
        }
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int i = this.sPref.getInt(PAPPER_QURAN_MUSHAF_KEY, 1);
        Intent intent = new Intent();
        switch (menuItem.getItemId()) {
            case R.id.item_add_star /* 2131296542 */:
                Bundle bundle = new Bundle();
                bundle.putInt("QuranPageNumber", this.mViewPager.getCurrentItem());
                this.dlgSaveStar.setArguments(bundle);
                this.dlgSaveStar.show(getFragmentManager(), "dlgSaveStar");
                break;
            case R.id.item_bookmark /* 2131296544 */:
                switchStars(String.valueOf(this.mViewPager.getCurrentItem()));
                break;
            case R.id.item_change_mushaf /* 2131296546 */:
                this.dialogMushafSelect.show(this.fragManager, "dialogMushafSelect");
                refreshPageAdapter();
                break;
            case R.id.item_download_all_mushaf /* 2131296552 */:
                intent.setClass(this, Frag_box_Download.class);
                intent.putExtra("openFrag", 3);
                intent.putExtra(PNG_Paper_Service.MUSHAF_EXTRA, i);
                startActivity(intent);
                break;
            case R.id.item_night_mode /* 2131296567 */:
                boolean z = !this.sPref.getBoolean("night_mode", false);
                this.sPref.edit().putBoolean("night_mode", z).apply();
                menuItem.setChecked(z);
                refreshPageAdapter();
                break;
            case R.id.item_play /* 2131296571 */:
                if ((604 - this.mViewPager.getCurrentItem()) - 1 != this.page) {
                    getRectAndPlay();
                    break;
                } else if (this.isBoundPlayService) {
                    setPlayerNewState(7);
                    break;
                } else {
                    getRectAndPlay();
                    break;
                }
            case R.id.item_play_next /* 2131296572 */:
                setPlayerNewState(4);
                break;
            case R.id.item_play_prev /* 2131296573 */:
                setPlayerNewState(5);
                break;
            case R.id.item_prefer_back /* 2131296575 */:
                if ((i == 2) | (i == 4) | (i == 6)) {
                    showToast("Фон не для этого Мусхафа");
                    break;
                } else {
                    intent.setClass(this, PrefFastBack.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_QuranPapper");
                    startActivity(intent);
                    break;
                }
            case R.id.item_share_prog /* 2131296584 */:
                SharingCommon.shareAPP(this);
                break;
            case R.id.item_show_translate /* 2131296587 */:
                intent.setClass(this, Quran_Text_Page_Activity.class);
                intent.putExtra("page", this.mViewPager.getCurrentItem());
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_QuranPapper");
                startActivity(intent);
                break;
            case R.id.item_stars_page /* 2131296601 */:
                intent.setClass(this, Frag_One_Box.class);
                intent.putExtra("fragShow", "oldStarsModelFrag");
                startActivity(intent);
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private boolean isStarPage(String str) {
        return this.starsPages.contains(str);
    }

    private void switchStars(String str) {
        if (this.starsPages.contains(str)) {
            this.starsPages.remove(str);
            showToastShort("Закладка Удалена");
        } else {
            this.starsPages.add(str);
            showToastShort("Закладка Добавлена");
        }
        setStarIcon(Integer.valueOf(str).intValue());
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putStringSet(DialogAddStarOldForPage.SPREF_STARS, this.starsPages);
        edit.apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setStarIcon(int i) {
        boolean isStarPage = isStarPage(String.valueOf(i));
        MenuItem menuItem = this.menuItemStar;
        if (menuItem != null) {
            if (isStarPage) {
                menuItem.setIcon(R.drawable.ic_action_star);
            } else {
                menuItem.setIcon(R.drawable.ic_action_no_star);
            }
        }
        Log.d(DB_GBookmarks.LOG_TAG, isStarPage + "  закладка  " + i);
    }

    private void refreshPageAdapter() {
        int currentItem = this.mViewPager.getCurrentItem();
        this.pageAdapter.kill_PrepareForGarbageCollector();
        this.pageAdapter = new PapperAyaPageObjectAdapter(this);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(currentItem);
    }

    public void showToast(String str) {
        new VaiToast(this, str, 48, 100);
    }

    private void showToastShort(String str) {
        new VaiToast(this, str, 80, 20, 0);
    }

    @Override // android.app.Activity
    protected void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        bundle.putInt("pageNumber", this.mViewPager.getCurrentItem());
        super.onSaveInstanceState(bundle);
        Log.d(DB_GBookmarks.LOG_TAG, "onSaveInstanceState");
    }

    @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
    public boolean onQueryTextSubmit(String str) {
        Toast.makeText(this, "Searching for: " + str + "...", 0).show();
        return true;
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        restoreDefMushaf_Audio();
        saveLastPagePos();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        setMushaf_6_Audio();
        Log.d(DB_GBookmarks.LOG_TAG, "Q_PaperPage onResume() ");
    }

    void saveLastPagePos() {
        int[] suraNumFromNumPage = this.digQPage.getSuraNumFromNumPage(reverseNumPager(this.mViewPager.getCurrentItem() + 1));
        Log.d(DB_GBookmarks.LOG_TAG, "*Q_PaperPage saveSuraAyaNum " + suraNumFromNumPage[0] + " : " + suraNumFromNumPage[1]);
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt(LAST_PAPPER_QURAN, this.mViewPager.getCurrentItem());
        edit.putInt("lastSura", suraNumFromNumPage[0]);
        edit.putInt("lastAya", suraNumFromNumPage[1]);
        edit.apply();
        PreferenceManager.getDefaultSharedPreferences(this).edit().putString(StartQuranMode.LAST_QURAN_MODE_KEY, "pref_QuranPapper").putInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, suraNumFromNumPage[0]).apply();
    }

    public int getJuzFromPage(int i) {
        int i2 = ((i - 2) / 20) + 1;
        if (i2 > 30) {
            return 30;
        }
        if (i2 < 1) {
            return 1;
        }
        return i2;
    }

    public String displayMarkerPopup(int i) {
        int i2 = UtilsQPage.PAGE_RUB[i];
        if (i2 == -1) {
            int i3 = this.pageNumLast;
            if (i > i3) {
                return this.hsibLast;
            }
            if (i < i3) {
                return "";
            }
            this.pageNumLast = i;
        }
        int i4 = (i2 / 4) + 1;
        StringBuilder sb = new StringBuilder();
        if (i2 % 8 == 0) {
            sb.append("Джуз ");
            sb.append((i4 / 2) + 1);
        } else {
            sb.append("Хизб ");
            sb.append(i4);
            int i5 = i2 % 4;
            if (i5 == 1) {
                sb.append("  ¼");
            } else if (i5 == 2) {
                sb.append("  ½");
            } else if (i5 == 3) {
                sb.append("  ¾");
            }
        }
        String sb2 = sb.toString();
        this.hsibLast = sb2;
        this.pageNumLast = i;
        showToastShort(sb2);
        return sb2;
    }
}
