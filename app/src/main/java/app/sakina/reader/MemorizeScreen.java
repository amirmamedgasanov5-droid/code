package app.sakina.reader;

import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcelable;
import android.preference.PreferenceManager;
import android.text.SpannableStringBuilder;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.AdapterView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.core.view.GravityCompat;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.FragmentManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import app.sakina.reader.text.TLabel;
import com.nex3z.flowlayout.FlowLayout;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.screens.BookmarkDialogActivity;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.screens.ThemeListActivity;
import app.sakina.reader.adapters.QuranChapterRecyclerAdapter;
import app.sakina.reader.adapters.QuranMemorizeListAdapter;
import app.sakina.reader.adapters.LeftPaneAdapter;
import app.sakina.reader.adapters.RightPanelRecyclerAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.PlayerConstants;
import app.sakina.reader.core.RecitationController;
import app.sakina.reader.core.NativeRecitationController;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.UtilsTime;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.dialogs.DialogChooseRange;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.dialogs.DialogSoundPWRFX;
import app.sakina.reader.network.DownloadBoxFragment;
import app.sakina.reader.contracts.PlayerSyncUiFace;
import app.sakina.reader.contracts.PlayerFace;
import app.sakina.reader.contracts.PlayerPanelFace;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;
import app.sakina.reader.settings.SettingsMain;
import app.sakina.reader.models.CounterItem;
import app.sakina.reader.models.PanelLayout;
import app.sakina.reader.widgets.ToastBar;
import app.sakina.reader.pages.QuranFragment;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

public class MemorizeScreen extends AppCompatActivity implements AbsListView.OnScrollListener, DialogChooseRange.OnRangeSelectedListener, SharedPreferences.OnSharedPreferenceChangeListener, PlayerPanelFace, PlayerSyncUiFace {
    public static final int CENTRE_POS = 1;
    public static int NONE_SELECTED = -1518831496;
    public static final String QURAN_ZUBRI_PREF = "pref_Quran_Zubri";
    private static final int REQUEST_EXTERNAL_STORAGE_RESULT = 3;
    public static final int RIGHT_POS = 2;
    public static final String SECOND_MPANEL = "SecondMPanel";
    public static int SELECTED;
    public QuranMemorizeListAdapter adapter;
    private int ayaNum;
    View baclLayout;
    private LinearLayout bottomSheetLayout;
    private int colorDividerC;
    private int colorDividerL;
    private int colorDividerR;
    private ArrayList<CounterItem> counterLIST;
    RelativeLayout custAppBat;
    private int custAppHight;
    DialogFragment dlgMushaf;
    DialogSoundPWRFX dlgPowerFX;
    DialogFragment dlgRange;
    private FragmentManager fragManager;
    private int heightDivider;
    private boolean isResumedShowSuraName;
    private boolean isSuperpowered;
    private ImageView ivTitle;
    private int lastPosElement;
    private ListView letList;
    float lis;
    private ListView lvMain;
    public DrawerLayout mBokovoiLayout;
    private BottomSheetBehavior mBottomSheetBehavior;
    private PlayerFace play;
    public RecyclerView recyclerview;
    SharedPreferences sPref;
    RelativeLayout secPanel;
    int[] snamePix;
    Parcelable state;
    int sumAyaInSura;
    private int suraNum;
    private TextView tvTitle;
    private int txtOtstup;
    RelativeLayout wordBoxOld;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", "Трансл."};
    public static final String[] imenaFULL = {"Арабский", "Перевод", "Транслитера́ция"};
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() {
        @Override
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            if (MemorizeScreen.this.play != null) {
                MemorizeScreen.this.play.listItemClicked(MemorizeScreen.this.suraNum, i);
            } else {
                MemorizeScreen q_Naizust = MemorizeScreen.this;
                q_Naizust.play = q_Naizust.getNewPlayer();
            }
        }
    };
    AdapterView.OnItemLongClickListener itemLongListener = new AdapterView.OnItemLongClickListener() {
        @Override
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            AppLog.d(BookmarksDb.LOG_TAG, "Догая Позиция= " + i + "   ID = " + j);
            MemorizeScreen.this.play.listItemLongClicked(MemorizeScreen.this.suraNum, i);
            return true;
        }
    };
    private float start_Y = -1.0f;
    private float y = -1.0f;
    private boolean isFirstTouch = true;

    @Override
    public void onScroll(AbsListView absListView, int i, int i2, int i3) {
    }

    @Override
    public void resetAllListUI() {
    }

    @Override
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i == 3) {
            if (iArr[0] == 0) {
                return;
            }
            Toast.makeText(getApplicationContext(), "Нет разрешения на сохранение файла, Аудио не может быть загружено", 0).show();
            return;
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    private void checkPermissonsForPlay() {
        if (Build.VERSION.SDK_INT < 23 || ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
            return;
        }
        if (shouldShowRequestPermissionRationale("android.permission.WRITE_EXTERNAL_STORAGE")) {
            Toast.makeText(getApplicationContext(), "Требуется разрешение на запись", 0).show();
        }
        requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 3);
    }

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        AppLog.d(BookmarksDb.LOG_TAG, "onCreate");
        setContentView(R.layout.quran_zubri_base);
        this.fragManager = getSupportFragmentManager();
        this.snamePix = QuranChapterRecyclerAdapter.SNAME_WHITE_ADR;
        this.baclLayout = findViewById(R.id.FlBackZubri);
        this.custAppBat = (RelativeLayout) findViewById(R.id.customAppBar);
        this.custAppBat.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                MemorizeScreen.this.hideCustAppBar();
            }
        });
        this.tvTitle = (TextView) findViewById(R.id.tvAppTitle);
        this.ivTitle = (ImageView) findViewById(R.id.ivTitle);
        getWindow().setFlags(1024, 1024);
        this.sPref = getSharedPreferences("pref_Quran_Zubri", 0);
        if (this.sPref.getBoolean("ScreenOnAlways", false)) {
            getWindow().addFlags(128);
        }
        perviiPuskCheck();
        AppLog.d(BookmarksDb.LOG_TAG, "perviiPuskCheck");
        this.sPref.registerOnSharedPreferenceChangeListener(this);
        zagruz();
        Intent intent = getIntent();
        this.suraNum = intent.getIntExtra("nomerSuri", 1);
        this.ayaNum = intent.getIntExtra("nomerAya", 1);
        if (bundle != null && bundle.containsKey("saveSuraNum")) {
            this.suraNum = bundle.getInt("saveSuraNum");
            this.ayaNum = bundle.getInt("saveAyaNum");
            AppLog.d(BookmarksDb.LOG_TAG, "onCreate восстановление при повороте экрана" + this.suraNum);
        }
        killOtherPlayers();
        setBackground();
        this.ivTitle.setImageResource(this.snamePix[this.suraNum - 1]);
        this.tvTitle.setText(QuranTextProvider.getInstance(this).getSursTitles_Transliteration()[this.suraNum - 1]);
        this.dlgRange = new DialogChooseRange();
        this.dlgMushaf = new DialogMushaf();
        createCounterList();
        this.lvMain = (ListView) findViewById(R.id.lvMain);
        setListMargins(this.txtOtstup);
        lvDividerStyle();
        AppLog.d(BookmarksDb.LOG_TAG, "adapter");
        this.adapter = new QuranMemorizeListAdapter(this, this.counterLIST, this.suraNum);
        checkPermissonsForPlay();
        chekPlayerInst();
        this.lvMain.setAdapter((ListAdapter) this.adapter);
        this.lvMain.setOnScrollListener(this);
        this.lvMain.setOnItemClickListener(this.itemListener);
        this.lvMain.setOnItemLongClickListener(this.itemLongListener);
        this.lvMain.setSelection(this.ayaNum);
        exists_PNG_path();
        playerPanelInit();
        bokovayaPanel();
        this.dlgPowerFX = new DialogSoundPWRFX();
        perviiPusk(this.ayaNum);
    }

    private void setListMargins(int i) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.lvMain.getLayoutParams();
        marginLayoutParams.setMargins(i, 0, i, 0);
        this.lvMain.setLayoutParams(marginLayoutParams);
    }

    private void perviiPusk(int i) {
        if (this.sPref.getInt("openDrawerFirst", 0) == 0) {
            this.mBokovoiLayout.openDrawer(this.letList);
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putInt("openDrawerFirst", 1);
            edit.apply();
            this.lvMain.setSelection(i);
        }
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviipusk6", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putInt("perviipusk6", 1);
            edit.putBoolean(AudioDialogActivity.IS_BEZiNTERVAL_MODE, false);
            edit.putBoolean(SettingsVisibility.TRANSLATE_VIS, true);
            edit.putBoolean(SettingsVisibility.TAFSIR_VIS, false);
            edit.putInt(SettingsFonts.POSITION_KEY_ARAB, 2);
            edit.putString(AudioDialogActivity.SELECTED_CHTEC_INTERVAL, AudioDialogActivity.DEFAULT_CHTEC_INTERVAL);
            edit.putInt(AudioDialogActivity.SELECTED_CHTEC_INTRVL_INDX, 17).putString("Choose_Quran_text", DialogMushaf.Mushaf.QW_WORDS_TRANS.key).putString(SettingsFonts.FONT_KEY_ARAB, DialogMushaf.Mushaf.QW_WORDS_TRANS.font).putInt(SettingsFonts.SIZE_KEY_ARAB, 29).putInt(SettingsFonts.SIZE_KEY_PEREVOD, 14).putString(SettingsFonts.FONT_KEY_PEREVOD, SettingsFonts.RU_FONT_23).putBoolean(SettingsVisibility.TRANSLATE_VIS, true).apply();
            new PlayerConstants(this).findBadSampleRate();
        }
    }

    private void chekPlayerInst() {
        AppLog.d(BookmarksDb.LOG_TAG, "chekPlayerInst");
        if (((ReaderApp) getApplication()).player_Zubri == null) {
            this.play = getNewPlayer();
            ((ReaderApp) getApplication()).player_Zubri = this.play;
        } else {
            this.play = ((ReaderApp) getApplication()).player_Zubri;
            this.play.restoreStatePlayQuran(this, this);
        }
    }

    PlayerFace getNewPlayer() {
        if (this.isSuperpowered) {
            return new RecitationController(this, this, this.suraNum, this.counterLIST);
        }
        return new NativeRecitationController(this, this, this.suraNum, this.counterLIST);
    }

    private void zagruz() {
        this.isSuperpowered = this.sPref.getBoolean("PWR_Player_ON", true);
        this.txtOtstup = this.sPref.getInt(SettingsFonts.FONT_KEY_INDENT_GROUP, 30);
        this.colorDividerC = this.sPref.getInt("colorDividerCentr", -1776412);
        this.colorDividerL = this.sPref.getInt("colorDividerLeft", -1776416);
        this.colorDividerR = this.sPref.getInt("colorDividerRight", -1776416);
        this.heightDivider = this.sPref.getInt("heightDivider", 1);
    }

    public void createCounterList() {
        this.counterLIST = new ArrayList<>();
        this.sumAyaInSura = getResources().getIntArray(R.array.kol_ayatov)[this.suraNum - 1];
        for (int i = 0; i < this.sumAyaInSura; i++) {
            CounterItem counter_Obj = new CounterItem();
            if (this.sumAyaInSura < 20) {
                counter_Obj.setCounter(99999);
            }
            this.counterLIST.add(counter_Obj);
        }
    }

    private void lvDividerStyle() {
        zagruz();
        this.lvMain.setDivider(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{this.colorDividerL, this.colorDividerC, this.colorDividerR}));
        this.lvMain.setDividerHeight(this.heightDivider);
    }

    @Override
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("saveSuraNum", this.suraNum);
        bundle.putInt("saveAyaNum", this.lvMain.getFirstVisiblePosition());
        AppLog.d(BookmarksDb.LOG_TAG, "onSaveInstanceState");
    }

    private void playerPanelInit() {
        this.secPanel = (RelativeLayout) findViewById(R.id.secondPanel);
        this.bottomSheetLayout = (LinearLayout) findViewById(R.id.bottomSheet);
        this.mBottomSheetBehavior = BottomSheetBehavior.from(this.bottomSheetLayout);
        boolean z = this.sPref.getBoolean(SECOND_MPANEL, false);
        this.bottomSheetLayout.setVisibility(z ? 8 : 0);
        this.secPanel.setVisibility(z ? 0 : 8);
    }

    private void bokovayaPanel() {
        this.mBokovoiLayout = (DrawerLayout) findViewById(R.id.drawer_layout);
        leftPanel();
        rightPanel();
    }

    private void leftPanel() {
        this.letList = (ListView) findViewById(R.id.left_drawer);
        this.letList.setAdapter((ListAdapter) new LeftPaneAdapter(this));
        this.letList.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            @Override
            public void onItemClick(AdapterView adapterView, View view, int i, long j) {
                MemorizeScreen.this.leftListItemSelected(view, i);
            }
        });
    }

    private void rightPanel() {
        this.recyclerview = (RecyclerView) findViewById(R.id.right_drawer_recycle);
        this.recyclerview.setLayoutManager(new LinearLayoutManager(this, 1, false));
        ArrayList arrayList = new ArrayList();
        RightPanelRecyclerAdapter.Item item = new RightPanelRecyclerAdapter.Item(0, "Суры");
        item.invisibleChildren = new ArrayList();
        String[] sursTitles_Transliteration = QuranTextProvider.getInstance(this).getSursTitles_Transliteration();
        int i = 0;
        while (i < 114) {
            List<RightPanelRecyclerAdapter.Item> list = item.invisibleChildren;
            StringBuilder sb = new StringBuilder();
            int i2 = i + 1;
            sb.append(i2);
            sb.append(UtilsTime.PROBEL);
            sb.append(sursTitles_Transliteration[i]);
            list.add(new RightPanelRecyclerAdapter.Item(sb.toString(), this.snamePix[i]));
            i = i2;
        }
        arrayList.add(item);
        arrayList.add(new RightPanelRecyclerAdapter.Item(0, PanelLayout.PREFS_THEME));
        arrayList.add(new RightPanelRecyclerAdapter.Item(PanelLayout.INTERFACE_THEME, R.drawable.ic_menu_theme_white_24dp));
        arrayList.add(new RightPanelRecyclerAdapter.Item(PanelLayout.QURAN_FONT_SETUP, R.drawable.ic_menu_text_settings_white_24dp));
        arrayList.add(new RightPanelRecyclerAdapter.Item(PanelLayout.INTERFACE_BACKGROUND, R.drawable.ic_menu_background_white_24dp));
        arrayList.add(new RightPanelRecyclerAdapter.Item(PanelLayout.INTERFACE_DAY_NIGHT, R.drawable.ic_menu_day_night_white2_24dp));
        arrayList.add(new RightPanelRecyclerAdapter.Item(PanelLayout.SETTINGS, R.drawable.ic_menu_settings_gears_white_24dp));
        arrayList.add(new RightPanelRecyclerAdapter.Item(PanelLayout.QURAN_PLAYER_PANEL_CHANGE, R.drawable.ic_menu_mp_zubri_panel_white_24dp));
        arrayList.add(new RightPanelRecyclerAdapter.Item(PanelLayout.QURAN_PLAYER_PANEL, R.drawable.ic_direction_up_white_24dp));
        RightPanelRecyclerAdapter.Item item2 = new RightPanelRecyclerAdapter.Item(0, "Режим");
        item2.invisibleChildren = new ArrayList();
        item2.invisibleChildren.add(new RightPanelRecyclerAdapter.Item(PanelLayout.QURAN_VISUAL_PLAYER, R.drawable.ic_menu_visual_player_white_24dp));
        item2.invisibleChildren.add(new RightPanelRecyclerAdapter.Item(PanelLayout.QURAN_PAGE, R.drawable.ic_menu_papper_white_24dp));
        item2.invisibleChildren.add(new RightPanelRecyclerAdapter.Item(PanelLayout.QURAN_LISTMiX, R.drawable.ic_menu_books_white_24dp));
        arrayList.add(item2);
        this.recyclerview.setAdapter(new RightPanelRecyclerAdapter(this, arrayList));
    }

    public void leftListItemSelected(View view, int i) {
        Intent intent;
        SharedPreferences.Editor edit;
        String charSequence = ((TextView) view.findViewById(R.id.tvLMlleftPanel)).getText().toString();
        if (charSequence.equals("NE_ZAKRIVAI")) {
            return;
        }
        intent = new Intent();
        edit = this.sPref.edit();
        switch (charSequence) {
            case "Сменить Мусхаф":
                showDialogMushaf("Choose_Quran_text");
                break;
            case "Сменить текст":
                showDialogMushaf("Choose_Perevod");
                break;
            case "Изображения Аятов":
                if (exists_PNG_path()) {
                    edit.putBoolean(SettingsVisibility.PNG_AYA_VIS, !this.sPref.getBoolean(SettingsVisibility.PNG_AYA_VIS, false));
                    break;
                } else {
                    intent.setClass(this, DownloadBoxFragment.class).putExtra("openFrag", 2);
                    startActivity(intent);
                    break;
                }
            case "Cтраница":
                intent.setClass(this, MushafPageScreen.class);
                intent.putExtra("nomerSuri", this.suraNum);
                intent.putExtra("nomerAya", this.lvMain.getFirstVisiblePosition() + 1);
                startActivity(intent);
                break;
            case "Плеер":
                intent.setClass(this, ImmersiveScreen.class);
                intent.putExtra("nomerSuri", this.suraNum);
                intent.putExtra("nomerAya", this.lvMain.getFirstVisiblePosition());
                startActivity(intent);
                break;
            case "Сменить тему":
                intent.setClass(this, ThemeListActivity.class);
                startActivity(intent);
                break;
            case "Все Настройки":
                startActivity(new Intent(this, (Class<?>) SettingsMain.class));
                break;
            case "Закладки":
                intent.setClass(this, BookmarkDialogActivity.class);
                intent.putExtra("nomerSuri", this.suraNum);
                intent.putExtra("nomerAya", getAyaNum());
                startActivity(intent);
                break;
            case "Как пользоваться":
                try {
                    startActivity(new Intent("android.intent.action.VIEW", Uri.parse("")));
                    break;
                } catch (ActivityNotFoundException e) {
                    e.printStackTrace();
                    startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://youtu.be/hnKDqqoLQEU")));
                    break;
                }
            case "Дополнительно":
                this.mBokovoiLayout.openDrawer(GravityCompat.END);
                break;
        }
        edit.apply();
        this.mBokovoiLayout.closeDrawer(this.letList);
    }

    public int getSuraNum() {
        return this.suraNum;
    }

    public int getAyaNum() {
        return this.lvMain.getFirstVisiblePosition() + 1;
    }

    private void setBackground() {
        String string = this.sPref.getString(QuickBackgroundActivity.KEY_FON, "back_15");
        AppLog.d(BookmarksDb.LOG_TAG, "FragmentZubri setBackground " + string);
        this.baclLayout.setBackgroundResource(getResources().getIdentifier(string, "drawable", "app.sakina.reader"));
    }

    private boolean exists_PNG_path() {
        if (new File(AppFolders.getPath_vaiQuran(this) + "png/70_21.png").exists()) {
            return true;
        }
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putBoolean(SettingsVisibility.PNG_AYA_VIS, false);
        edit.apply();
        return false;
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

    public void setPanel_Hide_Unhide() {
        if (this.mBottomSheetBehavior.getState() == 5) {
            setPanelFull();
        } else {
            setPanelHidden();
        }
    }

    @Override
    public void setPanel_Down() {
        if (this.mBottomSheetBehavior.getState() == 3) {
            setPanelNormal();
        } else {
            setPanelHidden();
        }
        hideCustAppBar();
    }

    @Override
    public void showRightPanel() {
        this.mBokovoiLayout.openDrawer(GravityCompat.START);
    }

    private void killOtherPlayers() {
        AppLog.d(BookmarksDb.LOG_TAG, "MAIN playerSD_!=null");
        if (((ReaderApp) getApplication()).playerSD_Quran != null) {
            ((ReaderApp) getApplication()).playerSD_Quran.killPlayer();
        }
        if (((ReaderApp) getApplication()).playerSD_Others != null) {
            ((ReaderApp) getApplication()).playerSD_Others.killServiceBonusPlayer();
        }
        if (((ReaderApp) getApplication()).visualAya != null) {
            ((ReaderApp) getApplication()).visualAya.playerSD.destroyPlayer();
        }
    }

    @Override
    public void showDialogRange() {
        Bundle bundle = new Bundle();
        bundle.putInt(DialogChooseRange.LENGHT_VALUE, this.sumAyaInSura);
        this.dlgRange.setArguments(bundle);
        this.dlgRange.show(getSupportFragmentManager(), "dlgRange");
    }

    @Override
    public void showPowerFXdialog() {
        Intent intent = new Intent();
        intent.setClass(this, DialogSoundPWRFX.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
        startActivity(intent);
    }

    @Override
    public void showChteciMenu() {
        Intent intent = new Intent();
        intent.setClass(this, AudioDialogActivity.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
        startActivity(intent);
    }

    @Override
    public void showDialogMushaf(String str) {
        Bundle bundle = new Bundle();
        bundle.putString(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
        bundle.putString(DialogMushaf.TEXT_CHANGE_VER, str);
        this.dlgMushaf.setArguments(bundle);
        this.dlgMushaf.show(getSupportFragmentManager(), "dlgMushaf");
    }

    public void showToast(String str) {
        new ToastBar(this, str, 48, 100);
    }

    private void killZubriPlayer() {
        PlayerFace playerZubriFace = this.play;
        if (playerZubriFace != null) {
            playerZubriFace.destroyPlayer();
            this.play = null;
            ((ReaderApp) getApplication()).player_Zubri = null;
        }
    }

    @Override
    public void onBackPressed() {
        killZubriPlayer();
        this.adapter = null;
        super.onBackPressed();
    }

    @Override
    protected void onStart() {
        super.onStart();
        AppLog.d(BookmarksDb.LOG_TAG, "Q_Naizust onStart");
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (this.isSuperpowered && ((ReaderApp) getApplication()).player_Zubri == null) {
            this.play = getNewPlayer();
            ((ReaderApp) getApplication()).player_Zubri = this.play;
        }
        this.isResumedShowSuraName = true;
        AppLog.d(BookmarksDb.LOG_TAG, "Q_Naizust onResume");
    }

    @Override
    protected void onPause() {
        saveLastSuraAyaNum();
        super.onPause();
        AppLog.d(BookmarksDb.LOG_TAG, "Q_Naizust onPause");
    }

    @Override
    protected void onStop() {
        super.onStop();
        AppLog.d(BookmarksDb.LOG_TAG, "Q_Naizust onStop");
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        this.sPref.unregisterOnSharedPreferenceChangeListener(this);
        AppLog.d(BookmarksDb.LOG_TAG, "Q_Naizust onDestroy");
    }

    @Override
    public void rangeSelected(int i, int i2, int i3) {
        this.play.setRange(this.suraNum, i, i2);
        this.lvMain.setSelection(i - 1);
    }

    public void saveLastSuraAyaNum() {
        AppLog.d(BookmarksDb.LOG_TAG, "FragmentZubri saveSuraAyaNum");
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt("lastSura", this.suraNum);
        edit.putInt("lastAya", this.lvMain.getFirstVisiblePosition());
        edit.apply();
        PreferenceManager.getDefaultSharedPreferences(this).edit().putString(StartQuranMode.LAST_QURAN_MODE_KEY, "pref_Quran_Zubri").putInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, this.suraNum).apply();
    }

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        PlayerFace playerZubriFace;
        AppLog.d(BookmarksDb.LOG_TAG, "Frag NAIZUST pref " + str);
        if ((str.equals("lastSura") | str.equals("lastAya")) || str.equals(AudioDialogActivity.SELECTED_CHTEC_INTERVAL)) {
            return;
        }
        if (str.equals(SettingsFonts.FONT_KEY_INDENT_GROUP)) {
            setListMargins(sharedPreferences.getInt(str, 0));
            return;
        }
        if (str.equals(DialogSoundPWRFX.KEY_TEMPO)) {
            this.play.setNewValueTempo(sharedPreferences.getFloat(str, 0.0f));
        }
        if (str.equals(SettingsVisibility.TAFSIR_VIS)) {
            transliterationIsON();
        }
        if (str.equals("Choose_Quran_text") && DialogMushaf.Mushaf.QW_WORDS_TRANS.key.equals(sharedPreferences.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_UTHMAN.key)) && (playerZubriFace = this.play) != null) {
            playerZubriFace.setStopPlayer();
        }
        if (str.equals(SECOND_MPANEL)) {
            boolean z = sharedPreferences.getBoolean(SECOND_MPANEL, false);
            this.bottomSheetLayout.setVisibility(z ? 8 : 0);
            this.secPanel.setVisibility(z ? 0 : 8);
            if (z) {
                PlayerFace playerZubriFace2 = this.play;
                if (playerZubriFace2 != null) {
                    playerZubriFace2.setSecondPlayer();
                }
            } else {
                setPanelFull();
                PlayerFace playerZubriFace3 = this.play;
                if (playerZubriFace3 != null) {
                    playerZubriFace3.setFirstPlayer();
                }
            }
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
        if (this.adapter != null && (str.equals("Choose_Quran_text") | str.equals("Choose_Perevod") | str.equals("Choose_Tafsir"))) {
            this.adapter.changeVISIBILITY();
            this.adapter.getSuraFromResourcesToString(this.suraNum);
        }
        if (str.equals(QuickBackgroundActivity.KEY_FON)) {
            setBackground();
        }
        if (sharedPreferences.getBoolean("Group_Loading", false)) {
            return;
        }
        refresh_list_View();
        lvDividerStyle();
        PlayerFace playerZubriFace4 = this.play;
        if (playerZubriFace4 != null) {
            playerZubriFace4.sPrefLoad();
            this.play.karetkaVisible_ON_OFF();
        }
    }

    private void wordByWordIsON() {
        showToast("<br/>Используйте <b>только</b> для облегчения заучивания или увеличения словарного запаса.<br/>");
    }

    void transliterationIsON() {
        if (this.sPref.getBoolean(SettingsVisibility.TAFSIR_VIS, false)) {
            showToast("<br/><big>Мусульманин,<br/><big>Изучай ТАДЖВИД!!!</big></big><br/> <br/><br/>Нежелательно пользоваться Транслитерацией!<br/>");
        }
    }

    public void refresh_list_View() {
        this.state = this.lvMain.onSaveInstanceState();
        QuranMemorizeListAdapter quranNaizustListAdapter = this.adapter;
        if (quranNaizustListAdapter != null) {
            quranNaizustListAdapter.changeVISIBILITY();
        }
        this.lvMain.setAdapter((ListAdapter) this.adapter);
        this.lvMain.onRestoreInstanceState(this.state);
    }

    public void perehodSura(int i, int i2) {
        AppLog.d(BookmarksDb.LOG_TAG, "Q_NAIZUST  ПЕРЕХОД");
        this.suraNum = i;
        hideCustAppBar();
        this.ivTitle.setImageResource(this.snamePix[this.suraNum - 1]);
        this.tvTitle.setText(QuranTextProvider.getInstance(this).getSursTitles_Transliteration()[this.suraNum - 1]);
        showCustAppBar();
        this.lvMain.post(new Runnable() {
            @Override
            public void run() {
                MemorizeScreen.this.counterLIST.clear();
                MemorizeScreen.this.createCounterList();
                MemorizeScreen q_Naizust = MemorizeScreen.this;
                q_Naizust.adapter = new QuranMemorizeListAdapter(q_Naizust, q_Naizust.counterLIST, MemorizeScreen.this.suraNum);
                if (MemorizeScreen.this.play != null) {
                    MemorizeScreen.this.play.stateStop();
                    MemorizeScreen.this.play.destroyPlayer();
                }
                MemorizeScreen q_Naizust2 = MemorizeScreen.this;
                q_Naizust2.play = q_Naizust2.getNewPlayer();
                MemorizeScreen.this.lvMain.setAdapter((ListAdapter) MemorizeScreen.this.adapter);
            }
        });
    }

    @Override
    public void onScrollStateChanged(AbsListView absListView, int i) {
        absListView.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View view, MotionEvent motionEvent) {
                MemorizeScreen.this.y = motionEvent.getY();
                if (MemorizeScreen.this.isFirstTouch && MemorizeScreen.this.start_Y == -1.0f) {
                    MemorizeScreen q_Naizust = MemorizeScreen.this;
                    q_Naizust.start_Y = q_Naizust.y;
                    MemorizeScreen q_Naizust2 = MemorizeScreen.this;
                    q_Naizust2.lis = q_Naizust2.y;
                    MemorizeScreen.this.isFirstTouch = false;
                }
                int action = motionEvent.getAction();
                if (action == 0) {
                    MemorizeScreen q_Naizust3 = MemorizeScreen.this;
                    q_Naizust3.lis = q_Naizust3.y;
                    MemorizeScreen q_Naizust4 = MemorizeScreen.this;
                    q_Naizust4.start_Y = q_Naizust4.y;
                } else if (action == 2) {
                    if (MemorizeScreen.this.lis > MemorizeScreen.this.y) {
                        if (MemorizeScreen.this.start_Y - 50.0f > MemorizeScreen.this.y) {
                            MemorizeScreen.this.crutimUpActions();
                        }
                    } else if (MemorizeScreen.this.start_Y + 50.0f < MemorizeScreen.this.y) {
                        MemorizeScreen.this.crutimDownActions();
                    }
                }
                MemorizeScreen q_Naizust5 = MemorizeScreen.this;
                q_Naizust5.lis = q_Naizust5.y;
                return false;
            }
        });
    }

    public void crutimUpActions() {
        hideCustAppBar();
    }

    public void crutimDownActions() {
        showCustAppBar();
        setPanelNormal();
    }

    @Override
    public void hideCustAppBar() {
        if (this.isResumedShowSuraName) {
            this.custAppHight = this.custAppBat.getHeight() * (-1);
            this.custAppBat.animate().translationY(this.custAppHight);
            this.isResumedShowSuraName = false;
        }
    }

    private void showCustAppBar() {
        if (!this.isResumedShowSuraName || this.play.isPlayingNow()) {
            return;
        }
        this.custAppBat.animate().translationY(0.0f);
    }

    @Override
    public void restoreCounter(List<?> list) {
        this.counterLIST = (ArrayList) list.get(0);
        this.adapter.setCounter(this.counterLIST);
    }

    @Override
    public void setPlayingAyaNow(int i) {
        QuranMemorizeListAdapter quranNaizustListAdapter = this.adapter;
        if (quranNaizustListAdapter != null) {
            quranNaizustListAdapter.setPlayingAyaNow(i);
        }
    }

    @Override
    public void notifyDataSetChanged() {
        this.adapter.notifyDataSetChanged();
    }

    @Override
    public void setWordIndx(int i, int i2) {
        this.adapter.setWordIndx(i, i2);
    }

    @Override
    public void changeWordColor(int i, int i2, SpannableStringBuilder spannableStringBuilder) {
        int firstVisiblePosition = i - this.lvMain.getFirstVisiblePosition();
        int childCount = this.lvMain.getChildCount();
        if (firstVisiblePosition < 0 || firstVisiblePosition >= childCount) {
            AppLog.w(BookmarksDb.LOG_TAG, "Нужная позиция (Visual), вне видимости экрана.");
            return;
        }
        View childAt = this.lvMain.getChildAt(firstVisiblePosition);
        if (spannableStringBuilder != null) {
            ((TLabel) childAt.findViewById(R.id.tvArabicTL)).setSpanned(spannableStringBuilder);
            return;
        }
        FlowLayout flowLayout = (FlowLayout) childAt.findViewById(R.id.linlay_words_frame);
        RelativeLayout relativeLayout = this.wordBoxOld;
        if (relativeLayout != null) {
            relativeLayout.setBackgroundResource(0);
        }
        RelativeLayout relativeLayout2 = (RelativeLayout) flowLayout.findViewWithTag("" + (i + 1) + i2);
        if (relativeLayout2 != null) {
            relativeLayout2.setBackgroundResource(R.drawable.zubri_shadow20);
        }
        this.wordBoxOld = relativeLayout2;
    }

    @Override
    public void coloringListItem(final int i) {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                MemorizeScreen.this.lvMain.post(new Runnable() {
                    @Override
                    public void run() {
                        int firstVisiblePosition = i - MemorizeScreen.this.lvMain.getFirstVisiblePosition();
                        int childCount = MemorizeScreen.this.lvMain.getChildCount();
                        MemorizeScreen.this.lastPosElement = i;
                        if (firstVisiblePosition < 0 || firstVisiblePosition >= childCount) {
                            AppLog.d(BookmarksDb.LOG_TAG, "Нужная позиция, вне видимости экрана.");
                        } else {
                            MemorizeScreen.this.lvMain.getChildAt(firstVisiblePosition).setBackgroundColor(MemorizeScreen.SELECTED);
                        }
                    }
                });
            }
        });
    }

    @Override
    public void setGreyBackAllListItems() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                MemorizeScreen.this.lvMain.post(new Runnable() {
                    @Override
                    public void run() {
                        int childCount = MemorizeScreen.this.lvMain.getChildCount();
                        for (int i = 0; i < childCount; i++) {
                            MemorizeScreen.this.lvMain.getChildAt(i).setBackgroundColor(MemorizeScreen.NONE_SELECTED);
                        }
                    }
                });
            }
        });
    }

    @Override
    public void removeColorListItem(final int i, final SpannableStringBuilder spannableStringBuilder) {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                int firstVisiblePosition = MemorizeScreen.this.lvMain.getFirstVisiblePosition();
                int i2 = i - firstVisiblePosition;
                int childCount = MemorizeScreen.this.lvMain.getChildCount();
                if (i2 >= 0 && i2 < childCount) {
                    int i3 = MemorizeScreen.this.lastPosElement - firstVisiblePosition;
                    if ((i3 < childCount) && (i3 >= 0)) {
                        View childAt = MemorizeScreen.this.lvMain.getChildAt(i3);
                        childAt.setBackgroundColor(MemorizeScreen.NONE_SELECTED);
                        if (spannableStringBuilder != null) {
                            ((TLabel) childAt.findViewById(R.id.tvArabicTL)).setSpanned(spannableStringBuilder);
                            return;
                        }
                        return;
                    }
                    return;
                }
                AppLog.d(BookmarksDb.LOG_TAG, "Нужная позиция, вне видимости экрана.");
            }
        });
    }

    @Override
    public void changeVisualCounter(final int i) {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                int firstVisiblePosition = i - MemorizeScreen.this.lvMain.getFirstVisiblePosition();
                int childCount = MemorizeScreen.this.lvMain.getChildCount();
                if (firstVisiblePosition < 0 || firstVisiblePosition >= childCount) {
                    AppLog.w(BookmarksDb.LOG_TAG, "Нужная позиция (Visual), вне видимости экрана.");
                } else {
                    MemorizeScreen.this.setCounterInTextView((TextView) MemorizeScreen.this.lvMain.getChildAt(firstVisiblePosition).findViewById(R.id.tvCounter), i);
                }
            }
        });
    }

    @Override
    public void wordBoxClear() {
        RelativeLayout relativeLayout = this.wordBoxOld;
        if (relativeLayout != null) {
            relativeLayout.setBackgroundResource(0);
        }
    }

    @Override
    public void refreshAllCountersUI() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                int firstVisiblePosition = MemorizeScreen.this.lvMain.getFirstVisiblePosition();
                int childCount = MemorizeScreen.this.lvMain.getChildCount();
                for (int i = 0; i < childCount; i++) {
                    MemorizeScreen.this.setCounterInTextView((TextView) MemorizeScreen.this.lvMain.getChildAt(i).findViewById(R.id.tvCounter), firstVisiblePosition + i);
                }
            }
        });
    }

    public void setCounterInTextView(TextView textView, int i) {
        int counter = this.counterLIST.get(i).getCounter();
        AppLog.d(BookmarksDb.LOG_TAG, "Меняем коунтер(UI) аята " + (i + 1) + ", на значение " + counter);
        if (counter > 0) {
            textView.setVisibility(0);
            if (counter >= 99999) {
                textView.setText("∞");
                return;
            }
            textView.setText(counter + "");
            return;
        }
        textView.setVisibility(8);
    }

    @Override
    public void scrolLV(final int i) {
        this.lvMain.post(new Runnable() {
            @Override
            public void run() {
                MemorizeScreen.this.lvMain.smoothScrollToPositionFromTop(i, 0);
            }
        });
    }
}
