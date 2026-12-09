package ing.galgaev.quran;

import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.preference.PreferenceManager;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.widget.TextView;
import androidx.appcompat.app.ActionBarDrawerToggle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.app.AppCompatDialogFragment;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;
import androidx.core.view.GravityCompat;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.appbar.AppBarLayout;
import ing.galgaev.quran.Notif.AlarmReceiver;
import ing.galgaev.quran.Notif.Notif_Scheduler;
import ing.galgaev.quran.Notif.Notif_loader;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.activity.FileManager;
import ing.galgaev.quran.activity.ReminderAll_List_Activity;
import ing.galgaev.quran.activity.UlyamaSaid_Actitvity;
import ing.galgaev.quran.activity.VaiMessage;
import ing.galgaev.quran.adapters.MainLeftPanelRecycleAdapter;
import ing.galgaev.quran.bookmarks.BookmarksDBAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.database.DB_Local_Timings;
import ing.galgaev.quran.dialog.DialogExtractProgress;
import ing.galgaev.quran.dialog.DialogGoTo;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.fragments.NiceReadListFragment;
import ing.galgaev.quran.fragments.QuranNisposlanFragment;
import ing.galgaev.quran.fragments.ZakladkiTabsColorsFragment;
import ing.galgaev.quran.intrface.MyFragMenuButtomsAction;
import ing.galgaev.quran.menu.MenuF_About;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.menu.MenuMAIN;
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.tab_frags.HadisiNavaviFragment;
import ing.galgaev.quran.tab_frags.KrepostChooser;
import ing.galgaev.quran.tab_frags.NamesFragment;
import ing.galgaev.quran.tab_frags.QuranFragment;
import ing.galgaev.quran.tab_frags.StarsChooser;
import java.io.File;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class First_Main_Activity extends AppCompatActivity implements MyFragMenuButtomsAction {
    private static final String GUIDE_PAGE = "Указатели";
    private static final String HADISI_PAGE = "40 Хадисов";
    public static final String KEY_MAIN_THEME = "theme_ver";
    private static final String KREPOST_PAGE = "Крепость Мусульманина";
    private static final String MAIN_PAGE = "Ислам";
    private static final String NAMES_PAGE = "99 Имен Аллаха";
    private static final String NICE_READ_PAGE = "Красивое чтение";
    private static final String QURAN_PAGE = "Коран";
    private static final String STARS_PAGE = "Закладки";
    public static final String TAG = "MainActivity";
    public static final int THEME_BASE = 1;
    public static final int THEME_BASE_DEFAULT = 2;
    public static final int THEME_NIGHT = 2;
    private AppBarLayout appBarLayout;
    private CoordinatorLayout coordinLay;
    AppCompatDialogFragment dlgGoTo;
    FragmentManager fragManager;
    boolean isMainPage;
    Fragment last_inBoxFragment;
    private DrawerLayout mDrawerLayout;
    Menu optionsMenu;
    public RecyclerView recyclerview;
    First_SlidingTabs_Fragment slide_mainFragment;
    SharedPreferences sp_Menu;
    ActionBarDrawerToggle toggle;
    private Toolbar toolbar;
    final String firstStart = "perviipusk_40";
    final String refreshDB = "refreshDB_9";

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        int i;
        super.onCreate(bundle);
        Log.d(DB_GBookmarks.LOG_TAG, "-- ПРИЛОЖЕНИЕ СТАРТОНУЛО --");
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(this);
        if (this.sp_Menu.getInt(KEY_MAIN_THEME, 2) == 2) {
            setTheme(R.style.MyMaterialTheme_Night);
            i = R.color.black;
        } else {
            i = R.color.aslan_theme_color;
        }
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setNavigationBarColor(ContextCompat.getColor(this, i));
        }
        setContentView(R.layout.activity_main_base);
        this.coordinLay = (CoordinatorLayout) findViewById(R.id.CoordBaseLayout);
        this.appBarLayout = (AppBarLayout) findViewById(R.id.app_bar);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        this.toolbar.setTitle(MAIN_PAGE);
        setSupportActionBar(this.toolbar);
        bokovayaPanel();
        this.fragManager = getSupportFragmentManager();
        this.last_inBoxFragment = this.fragManager.findFragmentByTag(TAG);
        Fragment fragment = this.last_inBoxFragment;
        if (fragment == null) {
            this.isMainPage = true;
            this.slide_mainFragment = new First_SlidingTabs_Fragment();
            FragmentTransaction beginTransaction = this.fragManager.beginTransaction();
            beginTransaction.replace(R.id.frag_box_view, this.slide_mainFragment, TAG);
            beginTransaction.commit();
        } else if (fragment instanceof First_SlidingTabs_Fragment) {
            this.slide_mainFragment = (First_SlidingTabs_Fragment) fragment;
            Log.d(DB_GBookmarks.LOG_TAG, "Последний фрагмент Был slide_mainFragment ссылка восстановлена");
        } else {
            this.slide_mainFragment = new First_SlidingTabs_Fragment();
        }
        perviiPusk();
        this.dlgGoTo = new DialogGoTo();
        if (getExternalStorageFiles() == null) {
            requestMultiplePermissions();
        }
        setDefaultBookCheckedInNavigationMenu();
        try {
            startService(new Intent(this, (Class<?>) ScreenStateService.class));
        } catch (IllegalStateException unused) {
        }
    }

    public File[] getExternalStorageFiles() {
        File externalStorageDirectory;
        if (ContextCompat.checkSelfPermission(this, "android.permission.READ_EXTERNAL_STORAGE") != 0 || (externalStorageDirectory = Environment.getExternalStorageDirectory()) == null) {
            return null;
        }
        return externalStorageDirectory.listFiles();
    }

    public void requestMultiplePermissions() {
        ActivityCompat.requestPermissions(this, new String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.RECORD_AUDIO"}, 200);
    }

    private void bokovayaPanel() {
        this.mDrawerLayout = (DrawerLayout) findViewById(R.id.drawer_layout);
        this.toggle = new ActionBarDrawerToggle(this, this.mDrawerLayout, this.toolbar, R.string.drawer_open, R.string.drawer_close) { // from class: ing.galgaev.quran.First_Main_Activity.1
            @Override // androidx.appcompat.app.ActionBarDrawerToggle, androidx.drawerlayout.widget.DrawerLayout.DrawerListener
            public void onDrawerClosed(View view) {
            }

            @Override // androidx.appcompat.app.ActionBarDrawerToggle, androidx.drawerlayout.widget.DrawerLayout.DrawerListener
            public void onDrawerOpened(View view) {
            }
        };
        this.toggle.syncState();
        leftPanel();
    }

    private void leftPanel() {
        ((TextView) findViewById(R.id.tvDate)).setText(UtilsTime.getNowDateHijraDMY());
        this.recyclerview = (RecyclerView) findViewById(R.id.left_drawer_recycle);
        this.recyclerview.setLayoutManager(new LinearLayoutManager(this, 1, false));
        ArrayList arrayList = new ArrayList();
        MainLeftPanelRecycleAdapter.Item item = new MainLeftPanelRecycleAdapter.Item(0, "Книги");
        item.invisibleChildren = new ArrayList();
        item.invisibleChildren.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.BOOKS_ALL));
        item.invisibleChildren.add(new MainLeftPanelRecycleAdapter.Item("Коран"));
        item.invisibleChildren.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.BOOK_NAMES));
        item.invisibleChildren.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.BOOK_KREPOST));
        item.invisibleChildren.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.BOOK_NAVAVI_HADIS));
        item.invisibleChildren.add(new MainLeftPanelRecycleAdapter.Item("Закладки"));
        arrayList.add(item);
        arrayList.add(new MainLeftPanelRecycleAdapter.Item(0, Panel_Construction.MORE_SETTINGS));
        arrayList.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.QURAN_AUDIO_BEAUTIFUL));
        arrayList.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.ULYAMA_SAID));
        arrayList.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.REMINDER));
        arrayList.add(new MainLeftPanelRecycleAdapter.Item("Указатели"));
        arrayList.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.FAQ));
        arrayList.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.MESSAGE));
        arrayList.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.ABOUT_APP));
        arrayList.add(new MainLeftPanelRecycleAdapter.Item(Panel_Construction.SETTINGS_MAIN));
        this.recyclerview.setAdapter(new MainLeftPanelRecycleAdapter(this, arrayList));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public void leftPanelSelected(String str) {
        char c;
        switch (str.hashCode()) {
            case -1445545794:
                if (str.equals(Panel_Construction.MESSAGE)) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case -772325572:
                if (str.equals("Закладки")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case -559770105:
                if (str.equals(Panel_Construction.BOOK_NAMES)) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -519967253:
                if (str.equals(Panel_Construction.SETTINGS_MAIN)) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case -413537414:
                if (str.equals(Panel_Construction.FAQ)) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case -299449960:
                if (str.equals(Panel_Construction.QURAN_AUDIO_BEAUTIFUL)) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 261277331:
                if (str.equals(Panel_Construction.REMINDER)) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case 508469700:
                if (str.equals(Panel_Construction.ULYAMA_SAID)) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case 1003129961:
                if (str.equals("Коран")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 1333900505:
                if (str.equals(Panel_Construction.BOOK_NAVAVI_HADIS)) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 1337273309:
                if (str.equals(Panel_Construction.BOOK_KREPOST)) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 1462122754:
                if (str.equals("Указатели")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 1650985312:
                if (str.equals(Panel_Construction.BOOKS_ALL)) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 1800192941:
                if (str.equals(Panel_Construction.ABOUT_APP)) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                setNewFragment(MAIN_PAGE, this.slide_mainFragment);
                break;
            case 1:
                setNewFragment("Коран", new QuranNisposlanFragment());
                break;
            case 2:
                setNewFragment(NAMES_PAGE, new NamesFragment());
                break;
            case 3:
                setNewFragment(KREPOST_PAGE, new KrepostChooser());
                break;
            case 4:
                setNewFragment(HADISI_PAGE, new HadisiNavaviFragment());
                break;
            case 5:
                setNewFragment("Закладки", new StarsChooser());
                break;
            case 6:
                setNewFragment("Коран", new NiceReadListFragment());
                break;
            case 7:
                setNewFragment("Указатели", new ZakladkiTabsColorsFragment());
                break;
            case '\b':
                startMessage();
                break;
            case '\t':
                startActivity(new Intent(this, (Class<?>) MenuMAIN.class));
                break;
            case '\n':
                openHelp();
                break;
            case 11:
                Intent intent = new Intent(this, (Class<?>) MenuMAIN.class);
                intent.putExtra(":android:show_fragment", MenuF_About.class.getName());
                intent.putExtra(":android:no_headers", true);
                startActivity(intent);
                break;
            case '\f':
                Intent intent2 = new Intent();
                intent2.setClass(this, UlyamaSaid_Actitvity.class);
                startActivity(intent2);
                break;
            case '\r':
                startActivity(new Intent(this, (Class<?>) ReminderAll_List_Activity.class));
                break;
        }
        this.mDrawerLayout.closeDrawers();
    }

    private void openHelp() {
        startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://www.youtube.com/playlist?list=PL3BqNoBVlQ-ySUQ54tlUdbATA1tQCHB-A")));
    }

    void setNewFragment(String str, Fragment fragment) {
        this.isMainPage = false;
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putString("last_Frag", str);
        edit.apply();
        this.toolbar.setTitle(str);
        FragmentTransaction beginTransaction = this.fragManager.beginTransaction();
        beginTransaction.replace(R.id.frag_box_view, fragment, TAG);
        beginTransaction.commit();
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        this.optionsMenu = menu;
        getMenuInflater().inflate(R.menu.main, menu);
        if (menu != null) {
            int i = R.id.main_mode_read;
            String string = this.sp_Menu.getString(StartQuranMode.MAIN_QURAN_MODE_PREF_NAME, "ing.galgaev.quran_preferences");
            if (string.equals("pref_Quran_Zubri")) {
                i = R.id.main_mode_memorize;
            } else if (string.equals("pref_Quran_Visual")) {
                i = R.id.main_mode_player;
            } else if (string.equals("pref_QuranPapper")) {
                i = R.id.main_mode_page;
            }
            menu.findItem(i).setIcon(R.drawable.ic_menu_book2_black_24dp);
        }
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == R.id.item_prefer) {
            menuItem.setIntent(new Intent(this, (Class<?>) MenuMAIN.class));
        } else if (itemId != R.id.item_share_prog) {
            switch (itemId) {
                case R.id.item_go_to /* 2131296558 */:
                    Bundle bundle = new Bundle();
                    bundle.putInt("SuraNumber", 1);
                    this.dlgGoTo.setArguments(bundle);
                    this.dlgGoTo.show(this.fragManager, "dlgGoTo");
                    break;
                case R.id.item_help /* 2131296559 */:
                    openHelp();
                    break;
                default:
                    switch (itemId) {
                        case R.id.main_mode_memorize /* 2131296697 */:
                            setMainQuranMode("pref_Quran_Zubri");
                            menuItem.setIcon(R.drawable.ic_menu_book2_black_24dp);
                            break;
                        case R.id.main_mode_page /* 2131296698 */:
                            setMainQuranMode("pref_QuranPapper");
                            menuItem.setIcon(R.drawable.ic_menu_book2_black_24dp);
                            break;
                        case R.id.main_mode_player /* 2131296699 */:
                            setMainQuranMode("pref_Quran_Visual");
                            menuItem.setIcon(R.drawable.ic_menu_book2_black_24dp);
                            break;
                        case R.id.main_mode_read /* 2131296700 */:
                            setMainQuranMode("ing.galgaev.quran_preferences");
                            menuItem.setIcon(R.drawable.ic_menu_book2_black_24dp);
                            break;
                        case R.id.main_theme_night /* 2131296701 */:
                            this.sp_Menu.edit().putInt(KEY_MAIN_THEME, 2).apply();
                            recreate();
                            break;
                        case R.id.main_theme_start /* 2131296702 */:
                            this.sp_Menu.edit().putInt(KEY_MAIN_THEME, 1).apply();
                            recreate();
                            break;
                    }
            }
        } else {
            SharingCommon.shareAPP(this);
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void setMainQuranMode(String str) {
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putString(StartQuranMode.MAIN_QURAN_MODE_PREF_NAME, str);
        edit.putInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, getSharedPreferences(str, 0).getInt("lastSura", 1));
        edit.apply();
        this.optionsMenu.findItem(R.id.main_mode_read).setIcon(0);
        this.optionsMenu.findItem(R.id.main_mode_memorize).setIcon(0);
        this.optionsMenu.findItem(R.id.main_mode_page).setIcon(0);
        this.optionsMenu.findItem(R.id.main_mode_player).setIcon(0);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (this.mDrawerLayout.isDrawerOpen(GravityCompat.START)) {
            this.mDrawerLayout.closeDrawer(GravityCompat.START);
            return;
        }
        if (this.isMainPage) {
            super.onBackPressed();
            return;
        }
        this.isMainPage = true;
        FragmentTransaction beginTransaction = this.fragManager.beginTransaction();
        beginTransaction.replace(R.id.frag_box_view, this.slide_mainFragment, TAG);
        beginTransaction.commit();
        this.toolbar.setTitle(MAIN_PAGE);
        setDefaultBookCheckedInNavigationMenu();
    }

    private void setDefaultBookCheckedInNavigationMenu() {
        boolean z = this.isMainPage;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        this.mDrawerLayout.addDrawerListener(this.toggle);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        this.mDrawerLayout.removeDrawerListener(this.toggle);
        super.onPause();
    }

    private void exists_PNG_path() {
        if (new File(VaiFolder.getPath_vaiQuran(this) + "png/70_21.png").exists()) {
            return;
        }
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putBoolean(MenuF_Visibility.PNG_AYA_VIS, false);
        edit.apply();
    }

    private void checkDBver() {
        if (this.sp_Menu.getInt("ModifOld_NoGroup", -1) == -1) {
            SharedPreferences.Editor putInt = this.sp_Menu.edit().putInt("ModifOld_NoGroup", 1);
            new BookmarksDBAdapter(this).modifBookmarks_withoutTags();
            putInt.apply();
        }
        if (this.sp_Menu.getInt("refreshDB_9", -1) == -1) {
            this.sp_Menu.edit().putInt("refreshDB_9", 1).apply();
            deleteDatabase(getDatabasePath(DB_Local_Timings.DB_NAME).getName());
            Log.d(DB_GBookmarks.LOG_TAG, "*,*,* = Удалил пред. базу");
            DialogExtractProgress.newInstance().show(this.fragManager, "DialogExtractProgress");
        }
    }

    private void perviiPusk() {
        checkDBver();
        if (this.sp_Menu.getInt("perviipusk_40", -1) == -1) {
            SharedPreferences.Editor putInt = this.sp_Menu.edit().putInt("perviipusk_40", 1);
            putInt.putString("Choose_Quran_text", DialogMushaf.Mushaf.QW_WORDS_TRANS.key).putString(MenuF_Fonts.FONT_KEY_ARAB, DialogMushaf.Mushaf.QW_WORDS_TRANS.font).putInt(MenuF_Fonts.POSITION_KEY_ARAB, 0).putString(MenuF_Fonts.FONT_KEY_PEREVOD, MenuF_Fonts.RU_FONT_23).putBoolean(MenuF_Visibility.TRANSLATE_VIS, true);
            putInt.apply();
            startMessage();
        }
        if (this.sp_Menu.getInt("perviipusk_40", -1) == -1) {
            SharedPreferences.Editor edit = this.sp_Menu.edit();
            edit.putString("Choose_Quran_text", DialogMushaf.Mushaf.QW_WORDS_TRANS.key).putString(MenuF_Fonts.FONT_KEY_ARAB, DialogMushaf.Mushaf.QW_WORDS_TRANS.font).putInt(MenuF_Fonts.POSITION_KEY_ARAB, 0).putString(MenuF_Fonts.FONT_KEY_PEREVOD, MenuF_Fonts.RU_FONT_23).putBoolean(MenuF_Visibility.TRANSLATE_VIS, true);
            edit.putInt("perviipusk_40", 1).apply();
        }
        if (this.sp_Menu.getInt("perviipusk_35", -1) == -1) {
            setFirstNotif();
            this.sp_Menu.edit().putInt("perviipusk_35", 1).apply();
            new BookmarksDBAdapter(this).modifBookmarks_withoutTags();
        }
        if (this.sp_Menu.getInt("perviipusk_27", -1) == -1) {
            SharedPreferences.Editor edit2 = this.sp_Menu.edit();
            edit2.putInt("perviipusk_27", 1);
            makeChtecINDX(edit2, false);
            makeChtecINDX(edit2, true);
            edit2.apply();
        }
        if (this.sp_Menu.getInt("perviipusk_10", -1) == -1) {
            SharedPreferences.Editor edit3 = this.sp_Menu.edit();
            edit3.putInt("perviipusk_10", 1);
            new ThemeFontsConfig(this).chageTheme(3);
            edit3.putString(StartQuranMode.MAIN_QURAN_MODE_PREF_NAME, "ing.galgaev.quran_preferences");
            edit3.putInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, getSharedPreferences("ing.galgaev.quran_preferences", 0).getInt("lastSura", 1));
            edit3.apply();
            getSharedPreferences(Common_Page_Activity.COMMON, 0).edit().putInt("starsLastMenuInBox", 1).apply();
        }
    }

    private void setFirstNotif() {
        Notif_Scheduler.cancelReminder(this, AlarmReceiver.class, 1);
        Notif_Scheduler.cancelReminder(this, AlarmReceiver.class, 2);
        Notif_loader.setAllRemindNotifications(this);
    }

    private void makeChtecINDX(SharedPreferences.Editor editor, boolean z) {
        String string;
        String[] stringArray = getResources().getStringArray(z ? R.array.chteci_value_bezinterval : R.array.chteci_value);
        if (z) {
            string = this.sp_Menu.getString(AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL, AudioDlg_Activity.DEFAULT_CHTEC_BEZiNTRVL);
        } else {
            string = this.sp_Menu.getString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL);
        }
        int length = stringArray.length;
        int i = 0;
        for (int i2 = 0; i2 < length && !stringArray[i2].equals(string); i2++) {
            i++;
        }
        editor.putInt(z ? AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL_INDX : AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, i);
    }

    private void startMessage() {
        Intent intent = new Intent();
        intent.setClass(this, VaiMessage.class);
        startActivity(intent);
    }

    private void startFileManager() {
        Intent intent = new Intent();
        intent.setClass(this, FileManager.class);
        startActivity(intent);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        Log.d(DB_GBookmarks.LOG_TAG, "onDestroy First_SlidingTabsFragment");
    }

    @Override // ing.galgaev.quran.intrface.MyFragMenuButtomsAction
    public void showStarsFragment() {
        setNewFragment("Закладки", new StarsChooser());
    }
}
