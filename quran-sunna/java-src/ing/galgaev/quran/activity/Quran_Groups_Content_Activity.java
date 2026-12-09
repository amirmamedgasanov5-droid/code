package ing.galgaev.quran.activity;

import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.text.SpannableStringBuilder;
import android.view.Menu;
import android.view.MenuItem;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentStatePagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranGBookmarksRecyclerAdapter;
import ing.galgaev.quran.bookmarks.BookmarksDBAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.bookmarks.MakeBookmarkGroupsArray;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_Zubri;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.dialog.DialogChooseRange;
import ing.galgaev.quran.dialog.DialogGoTo;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.dialog.DialogSoundPWRFX;
import ing.galgaev.quran.fragments.QuranGroupsListFragment;
import ing.galgaev.quran.intrface.BookmarksTransDataInterface;
import ing.galgaev.quran.intrface.PlayerSyncUiFace;
import ing.galgaev.quran.intrface.PlayerZubriFace;
import ing.galgaev.quran.intrface.PlayerZubriPanelFace;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.objects.Counter_Obj;
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.objects.Stars_Group;
import ing.galgaev.quran.saview.VaiToast;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class Quran_Groups_Content_Activity extends AppCompatActivity implements DialogChooseRange.OnRangeSelectedListener, SharedPreferences.OnSharedPreferenceChangeListener, BookmarksTransDataInterface, PlayerZubriPanelFace, PlayerSyncUiFace {
    static final int ALL_ONE_PAGE = 2;
    static final int GROUP_ONE_PAGE = 1;
    public static final String PLAYER_TURN_O_ = "Zakladki_Player";
    public static final String QURAN_GROUPS = "pref_qGroups";
    static final int SURA_ONE_PAGE = 3;
    public static boolean isDbBookmarksEdited;
    private MyFragmentPagerAdapter adapterPager;
    List<ArrayList<Counter_Obj>> allPagesRepeatCounts;
    private AppBarLayout appBarLayout;
    private LinearLayout bottomSheetLayout;
    private CoordinatorLayout coordinLay;
    private ArrayList<Counter_Obj> counterLIST;
    QuranGroupsListFragment curentFragment;
    DialogFragment dlgGoTo;
    DialogFragment dlgMushaf;
    DialogFragment dlgRange;
    private FragmentManager fragManager;
    private ArrayList<Stars_Group> groupsList;
    boolean isChangePrefUI;
    private boolean isPlayerON;
    private BottomSheetBehavior mBottomSheetBehavior;
    private TextView mTitle;
    private int nomerListElement;
    private int nomerPage;
    private ViewPager pager;
    private PlayerZubriFace player;
    SharedPreferences sPref;
    private int sorting_type;
    SharedPreferences sp_Menu;
    private Toolbar toolbar;
    static final String[] imenaSHORT = {"Араб.", "Рус.", "Тафсир"};
    static final String[] imenaFULL = {Panel_Construction.BOOK_QURAN, "Смысловой перевод", "Толкование"};
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    private int page_Mode = 1;
    private ViewPager.OnPageChangeListener pageListner = new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.Quran_Groups_Content_Activity.1
        @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
        public void onPageScrollStateChanged(int i) {
        }

        @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
        public void onPageScrolled(int i, float f, int i2) {
        }

        @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
        public void onPageSelected(int i) {
            Quran_Groups_Content_Activity.this.mTitle.setText(((Stars_Group) Quran_Groups_Content_Activity.this.groupsList.get(i)).getName());
            Quran_Groups_Content_Activity quran_Groups_Content_Activity = Quran_Groups_Content_Activity.this;
            quran_Groups_Content_Activity.curentFragment = quran_Groups_Content_Activity.getCurrentFragment(i);
            Quran_Groups_Content_Activity.this.nomerPage = i;
            if (Quran_Groups_Content_Activity.this.player != null) {
                Quran_Groups_Content_Activity.this.player.setPagerPos(i);
                Quran_Groups_Content_Activity.this.setPanelNormal();
            }
            Log.d(DB_GBookmarks.LOG_TAG, "Quran_Groups_Content_Activity onPageSelected, pos = " + i);
        }
    };
    final int REQUEST_DBEDIT_ACTIVITY = 500;

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void changeWordColor(int i, int i2, SpannableStringBuilder spannableStringBuilder) {
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void coloringListItem(int i) {
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void hideCustAppBar() {
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void removeColorListItem(int i, SpannableStringBuilder spannableStringBuilder) {
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void resetAllListUI() {
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void setGreyBackAllListItems() {
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void setPlayingAyaNow(int i) {
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void setWordIndx(int i, int i2) {
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showRightPanel() {
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void wordBoxClear() {
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviiPuskZakladki", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putBoolean(MenuF_Visibility.TAFSIR_VIS, false);
            edit.putBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, false);
            edit.putBoolean(MenuF_Visibility.TRANSLATE_VIS, false);
            edit.putBoolean(MenuF_Visibility.TAFSIR_VIS, false);
            edit.putString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL);
            edit.putInt(AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, 17);
            edit.commit();
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.quran_groups_appbar_pager);
        getWindow().setFlags(1024, 1024);
        this.fragManager = getSupportFragmentManager();
        isDbBookmarksEdited = false;
        this.coordinLay = (CoordinatorLayout) findViewById(R.id.CoordBaseLayout);
        this.appBarLayout = (AppBarLayout) findViewById(R.id.app_bar);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        this.mTitle = (TextView) this.toolbar.findViewById(R.id.toolbar_title);
        setSupportActionBar(this.toolbar);
        this.dlgRange = new DialogChooseRange();
        this.dlgMushaf = new DialogMushaf();
        this.dlgGoTo = new DialogGoTo();
        this.mTitle.setTypeface(Typeface.createFromAsset(getAssets(), MenuF_Fonts.RU_FONT_13), 1);
        Intent intent = getIntent();
        this.nomerPage = intent.getIntExtra("nPage", 0);
        this.nomerListElement = intent.getIntExtra("nListElement", 0);
        this.sorting_type = intent.getIntExtra("nSortingType", 2);
        if (bundle == null) {
            this.groupsList = intent.getParcelableArrayListExtra("contentData");
        } else {
            createGroupsListFromDB(true);
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Quran_Groups_Content_Activity КОЛИЧЕСТВО СТРАНИЦ =  " + this.groupsList.size());
        this.sPref = getSharedPreferences(QURAN_GROUPS, 0);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(this);
        perviiPuskCheck();
        this.isPlayerON = this.sPref.getBoolean(PLAYER_TURN_O_, false);
        if (bundle == null && this.isPlayerON) {
            this.player = ((MyApp) getApplication()).player_Zubri;
            killZubriPlayer();
        }
        createRepeatAudioList();
        if (this.isPlayerON) {
            playerInit();
        }
        this.pager = (ViewPager) findViewById(R.id.common_pager);
        this.adapterPager = new MyFragmentPagerAdapter(this.fragManager);
        this.pager.setAdapter(this.adapterPager);
        this.pager.setCurrentItem(this.nomerPage);
        try {
            this.mTitle.setText(this.groupsList.get(this.nomerPage).getName());
        } catch (IndexOutOfBoundsException e) {
            e.printStackTrace();
            this.nomerPage--;
            this.mTitle.setText(this.groupsList.get(this.nomerPage).getName());
        }
        this.coordinLay.setBackgroundResource(getResources().getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, "back_24"), "drawable", "ing.galgaev.quran"));
        this.sPref.registerOnSharedPreferenceChangeListener(this);
        QuranGroupsListFragment.isFirstStart = true;
        QuranGBookmarksRecyclerAdapter.zagruzPref(this, this.sPref);
        this.pager.addOnPageChangeListener(this.pageListner);
        this.bottomSheetLayout = (LinearLayout) findViewById(R.id.bottomSheet);
        this.mBottomSheetBehavior = BottomSheetBehavior.from(this.bottomSheetLayout);
        if (this.isPlayerON) {
            setPanelFull();
        } else {
            setPanelHidden();
        }
    }

    private void playerInit() {
        if (((MyApp) getApplication()).player_Zubri == null) {
            this.player = new PlayQuran_Zubri(this, this, this.groupsList, this.nomerPage, this.allPagesRepeatCounts);
            ((MyApp) getApplication()).player_Zubri = this.player;
        } else {
            this.player = ((MyApp) getApplication()).player_Zubri;
            this.player.restoreStatePlayQuran(this, this);
        }
    }

    private void killZubriPlayer() {
        PlayerZubriFace playerZubriFace = this.player;
        if (playerZubriFace != null) {
            playerZubriFace.destroyPlayer();
            this.player = null;
            ((MyApp) getApplication()).player_Zubri = null;
        }
    }

    private void createRepeatAudioList() {
        this.allPagesRepeatCounts = new ArrayList();
        for (int i = 0; i < this.groupsList.size(); i++) {
            this.counterLIST = new ArrayList<>();
            int size = this.groupsList.get(i).getSpisokChildov().size();
            for (int i2 = 0; i2 < size; i2++) {
                Counter_Obj counter_Obj = new Counter_Obj();
                if (this.isPlayerON && i == this.nomerPage) {
                    counter_Obj.setCounter(1);
                }
                this.counterLIST.add(counter_Obj);
            }
            this.allPagesRepeatCounts.add(this.counterLIST);
        }
    }

    @Override // ing.galgaev.quran.intrface.BookmarksTransDataInterface
    public void simleToch(int i, int i2) {
        if (this.isPlayerON) {
            this.player.listItemClicked(1, i2);
            return;
        }
        int suraNum = this.groupsList.get(this.nomerPage).getSpisokChildov().get(i2).getSuraNum();
        int ayaNum = this.groupsList.get(this.nomerPage).getSpisokChildov().get(i2).getAyaNum();
        Bundle bundle = new Bundle();
        bundle.putInt("SuraNumber", suraNum);
        bundle.putInt("AyaNumber", ayaNum - 1);
        this.dlgGoTo.setArguments(bundle);
        this.dlgGoTo.show(getSupportFragmentManager(), "dlgGoTo");
    }

    @Override // ing.galgaev.quran.intrface.BookmarksTransDataInterface
    public void longToch(int i) {
        if (this.isPlayerON) {
            this.player.listItemLongClicked(1, i);
        } else {
            editDB(i);
        }
    }

    @Override // ing.galgaev.quran.intrface.BookmarksTransDataInterface
    public void editDBaction(int i) {
        editDB(i);
    }

    private void editDB(int i) {
        int suraNum = this.groupsList.get(this.nomerPage).getSpisokChildov().get(i).getSuraNum();
        int ayaNum = this.groupsList.get(this.nomerPage).getSpisokChildov().get(i).getAyaNum();
        int id = this.groupsList.get(this.nomerPage).getId();
        int id2 = this.groupsList.get(this.nomerPage).getSpisokChildov().get(i).getId();
        Intent intent = new Intent();
        intent.setClass(this, BookmarkDlg_Activity.class);
        intent.putExtra("nomerSuri", suraNum);
        intent.putExtra("nomerAya", ayaNum);
        intent.putExtra("group_ID", id);
        intent.putExtra("child_ID", id2);
        intent.putExtra("isBookmarkStation", true);
        startActivityForResult(intent, 500);
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void setPanelNormal() {
        this.mBottomSheetBehavior.setState(4);
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void setPanelFull() {
        BottomSheetBehavior bottomSheetBehavior = this.mBottomSheetBehavior;
        if (bottomSheetBehavior != null) {
            bottomSheetBehavior.setState(3);
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void setPanelHidden() {
        this.mBottomSheetBehavior.setState(5);
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void setPanel_Down() {
        if (this.mBottomSheetBehavior.getState() == 3) {
            setPanelNormal();
        } else {
            setPanelHidden();
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showDialogRange() {
        Bundle bundle = new Bundle();
        bundle.putInt(DialogChooseRange.LENGHT_VALUE, this.groupsList.get(this.nomerPage).getSpisokChildov().size());
        this.dlgRange.setArguments(bundle);
        this.dlgRange.show(this.fragManager, "dlgRange");
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showDialogMushaf(String str) {
        showToast("Только для режима \"Заучить\"");
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showPowerFXdialog() {
        Intent intent = new Intent();
        intent.setClass(this, DialogSoundPWRFX.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_GROUPS);
        startActivity(intent);
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showChteciMenu() {
        Intent intent = new Intent();
        intent.setClass(this, AudioDlg_Activity.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_GROUPS);
        startActivity(intent);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void restoreCounter(List<?> list) {
        this.allPagesRepeatCounts = list;
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void notifyDataSetChanged() {
        runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.activity.Quran_Groups_Content_Activity.2
            @Override // java.lang.Runnable
            public void run() {
                Quran_Groups_Content_Activity.this.curentFragment.setAllCounter();
            }
        });
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void changeVisualCounter(final int i) {
        runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.activity.Quran_Groups_Content_Activity.3
            @Override // java.lang.Runnable
            public void run() {
                Quran_Groups_Content_Activity.this.curentFragment.setCounter(i);
            }
        });
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void refreshAllCountersUI() {
        runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.activity.Quran_Groups_Content_Activity.4
            @Override // java.lang.Runnable
            public void run() {
                Quran_Groups_Content_Activity.this.curentFragment.setAllCounter();
                Quran_Groups_Content_Activity.this.adapterPager.notifyDataSetChanged();
            }
        });
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void scrolLV(final int i) {
        runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.activity.Quran_Groups_Content_Activity.5
            @Override // java.lang.Runnable
            public void run() {
                Quran_Groups_Content_Activity.this.curentFragment.scrolLV(i);
            }
        });
    }

    @Override // ing.galgaev.quran.dialog.DialogChooseRange.OnRangeSelectedListener
    public void rangeSelected(int i, int i2, int i3) {
        this.player.setRange(1, i, i2);
    }

    private class MyFragmentPagerAdapter extends FragmentStatePagerAdapter {
        public MyFragmentPagerAdapter(FragmentManager fragmentManager) {
            super(fragmentManager);
        }

        @Override // androidx.fragment.app.FragmentStatePagerAdapter
        public Fragment getItem(int i) {
            Log.d(DB_GBookmarks.LOG_TAG, "MyFragmentPagerAdapter, pos = " + i);
            return QuranGroupsListFragment.newInstance(Quran_Groups_Content_Activity.this.groupsList, Quran_Groups_Content_Activity.this.allPagesRepeatCounts.get(i), i, Quran_Groups_Content_Activity.this.nomerListElement);
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public int getCount() {
            return Quran_Groups_Content_Activity.this.page_Mode == 1 ? Quran_Groups_Content_Activity.this.groupsList.size() : Quran_Groups_Content_Activity.this.page_Mode == 2 ? 1 : 0;
        }
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.groups_content, menu);
        MenuItem findItem = menu.findItem(R.id.item_on_of_player_panel);
        findItem.setChecked(this.isPlayerON);
        if (this.isPlayerON) {
            findItem.setIcon(R.drawable.ic_groups_player_off);
        }
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_on_of_player_panel /* 2131296569 */:
                this.isPlayerON = !this.sPref.getBoolean(PLAYER_TURN_O_, false);
                menuItem.setChecked(this.isPlayerON);
                this.sPref.edit().putBoolean(PLAYER_TURN_O_, this.isPlayerON).commit();
                if (this.isPlayerON) {
                    menuItem.setIcon(R.drawable.ic_groups_player_off);
                    setPanelFull();
                    createRepeatAudioList();
                    playerInit();
                    restartPager();
                    break;
                } else {
                    menuItem.setIcon(R.drawable.ic_groups_player_on);
                    setPanelHidden();
                    killZubriPlayer();
                    break;
                }
            case R.id.item_prefer_back /* 2131296575 */:
                Intent intent = new Intent();
                intent.setClass(this, PrefFastBack.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_GROUPS);
                startActivity(intent);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                Intent intent2 = new Intent();
                intent2.setClass(this, PrefFastFonts.class);
                intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_GROUPS);
                intent2.putExtra(PrefFastFonts.TITLES_SHORT, imenaSHORT);
                intent2.putExtra(PrefFastFonts.TITLES_FULL, imenaFULL);
                startActivity(intent2);
                break;
            case R.id.item_share_prog /* 2131296584 */:
                SharingCommon.shareAPP(this);
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    public void refreshFragment() {
        QuranGBookmarksRecyclerAdapter.zagruzPref(this, this.sPref);
        Fragment findFragmentByTag = this.fragManager.findFragmentByTag("android:switcher:2131296446:" + this.pager.getCurrentItem());
        if (this.pager.getCurrentItem() != 0 || findFragmentByTag == null) {
            return;
        }
        ((QuranGroupsListFragment) findFragmentByTag).adapter.notifyDataSetChanged();
    }

    private void restartPager() {
        this.adapterPager = new MyFragmentPagerAdapter(this.fragManager);
        this.pager.setAdapter(this.adapterPager);
        this.pager.setCurrentItem(this.nomerPage);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public QuranGroupsListFragment getCurrentFragment(int i) {
        FragmentStatePagerAdapter fragmentStatePagerAdapter = (FragmentStatePagerAdapter) this.pager.getAdapter();
        if ((i > fragmentStatePagerAdapter.getCount() - 1) || (i < 0)) {
            return null;
        }
        return (QuranGroupsListFragment) fragmentStatePagerAdapter.instantiateItem((ViewGroup) this.pager, i);
    }

    void refresh_FStatePAdapter(boolean z) {
        this.isChangePrefUI = z;
        int i = this.nomerPage;
        if (i - 1 >= 0) {
            refreshFrag(i - 1);
        }
        refreshFrag(this.nomerPage + 1);
        refreshFrag(this.nomerPage);
        this.isChangePrefUI = false;
    }

    private void refreshFrag(int i) {
        QuranGroupsListFragment currentFragment = getCurrentFragment(i);
        if (currentFragment != null) {
            if (this.isChangePrefUI) {
                QuranGBookmarksRecyclerAdapter.zagruzPref(this, this.sPref);
                currentFragment.refresh_CURRENT_Page();
            } else {
                currentFragment.refreshContent(this.groupsList.get(i), this.allPagesRepeatCounts.get(i));
            }
        }
    }

    void setCHAGESfromDB(boolean z) {
        createGroupsListFromDB(z);
        createRepeatAudioList();
        PlayerZubriFace playerZubriFace = this.player;
        if (playerZubriFace != null) {
            playerZubriFace.setStopPlayer();
            this.player.setNewGroupsZakladki(this.groupsList, this.allPagesRepeatCounts);
            restartPager();
        }
        refresh_FStatePAdapter(false);
        if (z) {
            this.adapterPager.notifyDataSetChanged();
        }
        isDbBookmarksEdited = false;
    }

    private void createGroupsListFromDB(boolean z) {
        BookmarksDBAdapter bookmarksDBAdapter = new BookmarksDBAdapter(this);
        this.groupsList = new MakeBookmarkGroupsArray(this, bookmarksDBAdapter, z).sozdaemGruppj(this.sorting_type);
        bookmarksDBAdapter.closeDB();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        Log.d(DB_GBookmarks.LOG_TAG, "Quran_Groups_Content_Activity onActivityResult ");
        if (i2 == -1 && i == 500) {
            Log.d(DB_GBookmarks.LOG_TAG, "Quran_Groups_Content_Activity БАЗА РЕДАКТИРОВАЛАСЬ");
            setCHAGESfromDB(true);
        }
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        if (str.equals(PrefFastBack.KEY_FON)) {
            this.coordinLay.setBackgroundResource(getResources().getIdentifier(sharedPreferences.getString(PrefFastBack.KEY_FON, "back_24"), "drawable", "ing.galgaev.quran"));
        }
        if (str.equals(DialogSoundPWRFX.KEY_TEMPO)) {
            this.player.setNewValueTempo(this.sPref.getFloat(str, 0.0f));
            return;
        }
        PlayerZubriFace playerZubriFace = this.player;
        if (playerZubriFace != null) {
            playerZubriFace.sPrefLoad();
            this.player.karetkaVisible_ON_OFF();
        }
        refresh_FStatePAdapter(true);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        killZubriPlayer();
        this.adapterPager = null;
        super.onBackPressed();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        Log.d(DB_GBookmarks.LOG_TAG, "Quran_Groups_Content_Activity onDestroy");
        this.sPref.unregisterOnSharedPreferenceChangeListener(this);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        Log.d(DB_GBookmarks.LOG_TAG, "Quran_Groups_Content_Activity onResume");
        if (isDbBookmarksEdited) {
            setCHAGESfromDB(true);
        }
        this.curentFragment = getCurrentFragment(this.nomerPage);
    }

    public void showToast(String str) {
        new VaiToast(this, str, 17, 100);
    }
}
