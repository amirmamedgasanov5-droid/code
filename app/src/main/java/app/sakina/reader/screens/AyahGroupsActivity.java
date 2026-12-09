package app.sakina.reader.screens;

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
import app.sakina.reader.ReaderApp;
import app.sakina.reader.R;
import app.sakina.reader.adapters.QuranGBookmarksRecyclerAdapter;
import app.sakina.reader.bookmarks.BookmarksDBAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.bookmarks.MakeBookmarkGroupsArray;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.RecitationController;
import app.sakina.reader.core.SharingCommon;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.dialogs.DialogChooseRange;
import app.sakina.reader.dialogs.DialogGoTo;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.dialogs.DialogSoundPWRFX;
import app.sakina.reader.fragments.QuranGroupsListFragment;
import app.sakina.reader.contracts.BookmarksTransDataInterface;
import app.sakina.reader.contracts.PlayerSyncUiFace;
import app.sakina.reader.contracts.PlayerFace;
import app.sakina.reader.contracts.PlayerPanelFace;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;
import app.sakina.reader.models.CounterItem;
import app.sakina.reader.models.PanelLayout;
import app.sakina.reader.models.FavoriteGroup;
import app.sakina.reader.widgets.ToastBar;
import java.util.ArrayList;
import java.util.List;

public class AyahGroupsActivity extends AppCompatActivity implements DialogChooseRange.OnRangeSelectedListener, SharedPreferences.OnSharedPreferenceChangeListener, BookmarksTransDataInterface, PlayerPanelFace, PlayerSyncUiFace {
    static final int ALL_ONE_PAGE = 2;
    static final int GROUP_ONE_PAGE = 1;
    public static final String PLAYER_TURN_O_ = "Zakladki_Player";
    public static final String QURAN_GROUPS = "pref_qGroups";
    static final int SURA_ONE_PAGE = 3;
    public static boolean isDbBookmarksEdited;
    private MyFragmentPagerAdapter adapterPager;
    List<ArrayList<CounterItem>> allPagesRepeatCounts;
    private AppBarLayout appBarLayout;
    private LinearLayout bottomSheetLayout;
    private CoordinatorLayout coordinLay;
    private ArrayList<CounterItem> counterLIST;
    QuranGroupsListFragment curentFragment;
    DialogFragment dlgGoTo;
    DialogFragment dlgMushaf;
    DialogFragment dlgRange;
    private FragmentManager fragManager;
    private ArrayList<FavoriteGroup> groupsList;
    boolean isChangePrefUI;
    private boolean isPlayerON;
    private BottomSheetBehavior mBottomSheetBehavior;
    private TextView mTitle;
    private int nomerListElement;
    private int nomerPage;
    private ViewPager pager;
    private PlayerFace player;
    SharedPreferences sPref;
    private int sorting_type;
    SharedPreferences sp_Menu;
    private Toolbar toolbar;
    static final String[] imenaSHORT = {"Араб.", "Рус.", "Тафсир"};
    static final String[] imenaFULL = {PanelLayout.BOOK_QURAN, "Смысловой перевод", "Толкование"};
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    private int page_Mode = 1;
    private ViewPager.OnPageChangeListener pageListner = new ViewPager.OnPageChangeListener() {
        @Override
        public void onPageScrollStateChanged(int i) {
        }

        @Override
        public void onPageScrolled(int i, float f, int i2) {
        }

        @Override
        public void onPageSelected(int i) {
            AyahGroupsActivity.this.mTitle.setText(((FavoriteGroup) AyahGroupsActivity.this.groupsList.get(i)).getName());
            AyahGroupsActivity quran_Groups_Content_Activity = AyahGroupsActivity.this;
            quran_Groups_Content_Activity.curentFragment = quran_Groups_Content_Activity.getCurrentFragment(i);
            AyahGroupsActivity.this.nomerPage = i;
            if (AyahGroupsActivity.this.player != null) {
                AyahGroupsActivity.this.player.setPagerPos(i);
                AyahGroupsActivity.this.setPanelNormal();
            }
            AppLog.d(BookmarksDb.LOG_TAG, "Quran_Groups_Content_Activity onPageSelected, pos = " + i);
        }
    };
    final int REQUEST_DBEDIT_ACTIVITY = 500;

    @Override
    public void changeWordColor(int i, int i2, SpannableStringBuilder spannableStringBuilder) {
    }

    @Override
    public void coloringListItem(int i) {
    }

    @Override
    public void hideCustAppBar() {
    }

    @Override
    public void removeColorListItem(int i, SpannableStringBuilder spannableStringBuilder) {
    }

    @Override
    public void resetAllListUI() {
    }

    @Override
    public void setGreyBackAllListItems() {
    }

    @Override
    public void setPlayingAyaNow(int i) {
    }

    @Override
    public void setWordIndx(int i, int i2) {
    }

    @Override
    public void showRightPanel() {
    }

    @Override
    public void wordBoxClear() {
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviiPuskZakladki", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putBoolean(SettingsVisibility.TAFSIR_VIS, false);
            edit.putBoolean(AudioDialogActivity.IS_BEZiNTERVAL_MODE, false);
            edit.putBoolean(SettingsVisibility.TRANSLATE_VIS, false);
            edit.putBoolean(SettingsVisibility.TAFSIR_VIS, false);
            edit.putString(AudioDialogActivity.SELECTED_CHTEC_INTERVAL, AudioDialogActivity.DEFAULT_CHTEC_INTERVAL);
            edit.putInt(AudioDialogActivity.SELECTED_CHTEC_INTRVL_INDX, 17);
            edit.commit();
        }
    }

    @Override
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
        this.mTitle.setTypeface(Typeface.createFromAsset(getAssets(), SettingsFonts.RU_FONT_13), 1);
        Intent intent = getIntent();
        this.nomerPage = intent.getIntExtra("nPage", 0);
        this.nomerListElement = intent.getIntExtra("nListElement", 0);
        this.sorting_type = intent.getIntExtra("nSortingType", 2);
        if (bundle == null) {
            this.groupsList = intent.getParcelableArrayListExtra("contentData");
        } else {
            createGroupsListFromDB(true);
        }
        AppLog.d(BookmarksDb.LOG_TAG, "Quran_Groups_Content_Activity КОЛИЧЕСТВО СТРАНИЦ =  " + this.groupsList.size());
        this.sPref = getSharedPreferences(QURAN_GROUPS, 0);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(this);
        perviiPuskCheck();
        this.isPlayerON = this.sPref.getBoolean(PLAYER_TURN_O_, false);
        if (bundle == null && this.isPlayerON) {
            this.player = ((ReaderApp) getApplication()).player_Zubri;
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
        this.coordinLay.setBackgroundResource(getResources().getIdentifier(this.sPref.getString(QuickBackgroundActivity.KEY_FON, "back_24"), "drawable", "app.sakina.reader"));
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
        if (((ReaderApp) getApplication()).player_Zubri == null) {
            this.player = new RecitationController(this, this, this.groupsList, this.nomerPage, this.allPagesRepeatCounts);
            ((ReaderApp) getApplication()).player_Zubri = this.player;
        } else {
            this.player = ((ReaderApp) getApplication()).player_Zubri;
            this.player.restoreStatePlayQuran(this, this);
        }
    }

    private void killZubriPlayer() {
        PlayerFace playerZubriFace = this.player;
        if (playerZubriFace != null) {
            playerZubriFace.destroyPlayer();
            this.player = null;
            ((ReaderApp) getApplication()).player_Zubri = null;
        }
    }

    private void createRepeatAudioList() {
        this.allPagesRepeatCounts = new ArrayList();
        for (int i = 0; i < this.groupsList.size(); i++) {
            this.counterLIST = new ArrayList<>();
            int size = this.groupsList.get(i).getSpisokChildov().size();
            for (int i2 = 0; i2 < size; i2++) {
                CounterItem counter_Obj = new CounterItem();
                if (this.isPlayerON && i == this.nomerPage) {
                    counter_Obj.setCounter(1);
                }
                this.counterLIST.add(counter_Obj);
            }
            this.allPagesRepeatCounts.add(this.counterLIST);
        }
    }

    @Override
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

    @Override
    public void longToch(int i) {
        if (this.isPlayerON) {
            this.player.listItemLongClicked(1, i);
        } else {
            editDB(i);
        }
    }

    @Override
    public void editDBaction(int i) {
        editDB(i);
    }

    private void editDB(int i) {
        int suraNum = this.groupsList.get(this.nomerPage).getSpisokChildov().get(i).getSuraNum();
        int ayaNum = this.groupsList.get(this.nomerPage).getSpisokChildov().get(i).getAyaNum();
        int id = this.groupsList.get(this.nomerPage).getId();
        int id2 = this.groupsList.get(this.nomerPage).getSpisokChildov().get(i).getId();
        Intent intent = new Intent();
        intent.setClass(this, BookmarkDialogActivity.class);
        intent.putExtra("nomerSuri", suraNum);
        intent.putExtra("nomerAya", ayaNum);
        intent.putExtra("group_ID", id);
        intent.putExtra("child_ID", id2);
        intent.putExtra("isBookmarkStation", true);
        startActivityForResult(intent, 500);
    }

    @Override
    public void setPanelNormal() {
        this.mBottomSheetBehavior.setState(4);
    }

    @Override
    public void setPanelFull() {
        BottomSheetBehavior bottomSheetBehavior = this.mBottomSheetBehavior;
        if (bottomSheetBehavior != null) {
            bottomSheetBehavior.setState(3);
        }
    }

    @Override
    public void setPanelHidden() {
        this.mBottomSheetBehavior.setState(5);
    }

    @Override
    public void setPanel_Down() {
        if (this.mBottomSheetBehavior.getState() == 3) {
            setPanelNormal();
        } else {
            setPanelHidden();
        }
    }

    @Override
    public void showDialogRange() {
        Bundle bundle = new Bundle();
        bundle.putInt(DialogChooseRange.LENGHT_VALUE, this.groupsList.get(this.nomerPage).getSpisokChildov().size());
        this.dlgRange.setArguments(bundle);
        this.dlgRange.show(this.fragManager, "dlgRange");
    }

    @Override
    public void showDialogMushaf(String str) {
        showToast("Только для режима \"Заучить\"");
    }

    @Override
    public void showPowerFXdialog() {
        Intent intent = new Intent();
        intent.setClass(this, DialogSoundPWRFX.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_GROUPS);
        startActivity(intent);
    }

    @Override
    public void showChteciMenu() {
        Intent intent = new Intent();
        intent.setClass(this, AudioDialogActivity.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_GROUPS);
        startActivity(intent);
    }

    @Override
    public void restoreCounter(List<?> list) {
        this.allPagesRepeatCounts = (List<ArrayList<CounterItem>>) list;
    }

    @Override
    public void notifyDataSetChanged() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                AyahGroupsActivity.this.curentFragment.setAllCounter();
            }
        });
    }

    @Override
    public void changeVisualCounter(final int i) {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                AyahGroupsActivity.this.curentFragment.setCounter(i);
            }
        });
    }

    @Override
    public void refreshAllCountersUI() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                AyahGroupsActivity.this.curentFragment.setAllCounter();
                AyahGroupsActivity.this.adapterPager.notifyDataSetChanged();
            }
        });
    }

    @Override
    public void scrolLV(final int i) {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                AyahGroupsActivity.this.curentFragment.scrolLV(i);
            }
        });
    }

    @Override
    public void rangeSelected(int i, int i2, int i3) {
        this.player.setRange(1, i, i2);
    }

    private class MyFragmentPagerAdapter extends FragmentStatePagerAdapter {
        public MyFragmentPagerAdapter(FragmentManager fragmentManager) {
            super(fragmentManager);
        }

        @Override
        public Fragment getItem(int i) {
            AppLog.d(BookmarksDb.LOG_TAG, "MyFragmentPagerAdapter, pos = " + i);
            return QuranGroupsListFragment.newInstance(AyahGroupsActivity.this.groupsList, AyahGroupsActivity.this.allPagesRepeatCounts.get(i), i, AyahGroupsActivity.this.nomerListElement);
        }

        @Override
        public int getCount() {
            return AyahGroupsActivity.this.page_Mode == 1 ? AyahGroupsActivity.this.groupsList.size() : AyahGroupsActivity.this.page_Mode == 2 ? 1 : 0;
        }
    }

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.groups_content, menu);
        MenuItem findItem = menu.findItem(R.id.item_on_of_player_panel);
        findItem.setChecked(this.isPlayerON);
        if (this.isPlayerON) {
            findItem.setIcon(R.drawable.ic_groups_player_off);
        }
        return super.onCreateOptionsMenu(menu);
    }

    @Override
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
                intent.setClass(this, QuickBackgroundActivity.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_GROUPS);
                startActivity(intent);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                Intent intent2 = new Intent();
                intent2.setClass(this, QuickFontsActivity.class);
                intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, QURAN_GROUPS);
                intent2.putExtra(QuickFontsActivity.TITLES_SHORT, imenaSHORT);
                intent2.putExtra(QuickFontsActivity.TITLES_FULL, imenaFULL);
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
        PlayerFace playerZubriFace = this.player;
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

    @Override
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        AppLog.d(BookmarksDb.LOG_TAG, "Quran_Groups_Content_Activity onActivityResult ");
        if (i2 == -1 && i == 500) {
            AppLog.d(BookmarksDb.LOG_TAG, "Quran_Groups_Content_Activity БАЗА РЕДАКТИРОВАЛАСЬ");
            setCHAGESfromDB(true);
        }
    }

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        if (str.equals(QuickBackgroundActivity.KEY_FON)) {
            this.coordinLay.setBackgroundResource(getResources().getIdentifier(sharedPreferences.getString(QuickBackgroundActivity.KEY_FON, "back_24"), "drawable", "app.sakina.reader"));
        }
        if (str.equals(DialogSoundPWRFX.KEY_TEMPO)) {
            this.player.setNewValueTempo(this.sPref.getFloat(str, 0.0f));
            return;
        }
        PlayerFace playerZubriFace = this.player;
        if (playerZubriFace != null) {
            playerZubriFace.sPrefLoad();
            this.player.karetkaVisible_ON_OFF();
        }
        refresh_FStatePAdapter(true);
    }

    @Override
    public void onBackPressed() {
        killZubriPlayer();
        this.adapterPager = null;
        super.onBackPressed();
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        AppLog.d(BookmarksDb.LOG_TAG, "Quran_Groups_Content_Activity onDestroy");
        this.sPref.unregisterOnSharedPreferenceChangeListener(this);
    }

    @Override
    public void onResume() {
        super.onResume();
        AppLog.d(BookmarksDb.LOG_TAG, "Quran_Groups_Content_Activity onResume");
        if (isDbBookmarksEdited) {
            setCHAGESfromDB(true);
        }
        this.curentFragment = getCurrentFragment(this.nomerPage);
    }

    public void showToast(String str) {
        new ToastBar(this, str, 17, 100);
    }
}
