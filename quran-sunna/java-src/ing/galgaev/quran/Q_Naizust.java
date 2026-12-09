package ing.galgaev.quran;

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
import com.mta.tehreer.widget.TLabel;
import com.nex3z.flowlayout.FlowLayout;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.activity.BookmarkDlg_Activity;
import ing.galgaev.quran.activity.PrefFastBack;
import ing.galgaev.quran.activity.PreferThemeList;
import ing.galgaev.quran.adapters.QuranChapterRecyclerAdapter;
import ing.galgaev.quran.adapters.QuranNaizustListAdapter;
import ing.galgaev.quran.adapters.ZubriLeftPaneAdapter;
import ing.galgaev.quran.adapters.ZubriRightPanelRecycleAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_Constant;
import ing.galgaev.quran.common.PlayQuran_Zubri;
import ing.galgaev.quran.common.PlayQuran_Zubri_Native;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.dialog.DialogChooseRange;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.dialog.DialogSoundPWRFX;
import ing.galgaev.quran.download.Frag_box_Download;
import ing.galgaev.quran.intrface.PlayerSyncUiFace;
import ing.galgaev.quran.intrface.PlayerZubriFace;
import ing.galgaev.quran.intrface.PlayerZubriPanelFace;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.menu.MenuMAIN;
import ing.galgaev.quran.objects.Counter_Obj;
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.tab_frags.QuranFragment;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class Q_Naizust extends AppCompatActivity implements AbsListView.OnScrollListener, DialogChooseRange.OnRangeSelectedListener, SharedPreferences.OnSharedPreferenceChangeListener, PlayerZubriPanelFace, PlayerSyncUiFace {
    public static final int CENTRE_POS = 1;
    public static int NONE_SELECTED = -1518831496;
    public static final String QURAN_ZUBRI_PREF = "pref_Quran_Zubri";
    private static final int REQUEST_EXTERNAL_STORAGE_RESULT = 3;
    public static final int RIGHT_POS = 2;
    public static final String SECOND_MPANEL = "SecondMPanel";
    public static int SELECTED;
    public QuranNaizustListAdapter adapter;
    private int ayaNum;
    View baclLayout;
    private LinearLayout bottomSheetLayout;
    private int colorDividerC;
    private int colorDividerL;
    private int colorDividerR;
    private ArrayList<Counter_Obj> counterLIST;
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
    private PlayerZubriFace play;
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
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.Q_Naizust.3
        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            if (Q_Naizust.this.play != null) {
                Q_Naizust.this.play.listItemClicked(Q_Naizust.this.suraNum, i);
            } else {
                Q_Naizust q_Naizust = Q_Naizust.this;
                q_Naizust.play = q_Naizust.getNewPlayer();
            }
        }
    };
    AdapterView.OnItemLongClickListener itemLongListener = new AdapterView.OnItemLongClickListener() { // from class: ing.galgaev.quran.Q_Naizust.4
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            Log.d(DB_GBookmarks.LOG_TAG, "Догая Позиция= " + i + "   ID = " + j);
            Q_Naizust.this.play.listItemLongClicked(Q_Naizust.this.suraNum, i);
            return true;
        }
    };
    private float start_Y = -1.0f;
    private float y = -1.0f;
    private boolean isFirstTouch = true;

    @Override // android.widget.AbsListView.OnScrollListener
    public void onScroll(AbsListView absListView, int i, int i2, int i3) {
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void resetAllListUI() {
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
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

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Log.d(DB_GBookmarks.LOG_TAG, "onCreate");
        setContentView(R.layout.quran_zubri_base);
        this.fragManager = getSupportFragmentManager();
        this.snamePix = QuranChapterRecyclerAdapter.SNAME_WHITE_ADR;
        this.baclLayout = findViewById(R.id.FlBackZubri);
        this.custAppBat = (RelativeLayout) findViewById(R.id.customAppBar);
        this.custAppBat.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.Q_Naizust.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Q_Naizust.this.hideCustAppBar();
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
        Log.d(DB_GBookmarks.LOG_TAG, "perviiPuskCheck");
        this.sPref.registerOnSharedPreferenceChangeListener(this);
        zagruz();
        Intent intent = getIntent();
        this.suraNum = intent.getIntExtra("nomerSuri", 1);
        this.ayaNum = intent.getIntExtra("nomerAya", 1);
        if (bundle != null && bundle.containsKey("saveSuraNum")) {
            this.suraNum = bundle.getInt("saveSuraNum");
            this.ayaNum = bundle.getInt("saveAyaNum");
            Log.d(DB_GBookmarks.LOG_TAG, "onCreate восстановление при повороте экрана" + this.suraNum);
        }
        killOtherPlayers();
        setBackground();
        this.ivTitle.setImageResource(this.snamePix[this.suraNum - 1]);
        this.tvTitle.setText(KoranResInst.getInstance(this).getSursTitles_Transliteration()[this.suraNum - 1]);
        this.dlgRange = new DialogChooseRange();
        this.dlgMushaf = new DialogMushaf();
        createCounterList();
        this.lvMain = (ListView) findViewById(R.id.lvMain);
        setListMargins(this.txtOtstup);
        lvDividerStyle();
        Log.d(DB_GBookmarks.LOG_TAG, "adapter");
        this.adapter = new QuranNaizustListAdapter(this, this.counterLIST, this.suraNum);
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
            edit.putBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, false);
            edit.putBoolean(MenuF_Visibility.TRANSLATE_VIS, true);
            edit.putBoolean(MenuF_Visibility.TAFSIR_VIS, false);
            edit.putInt(MenuF_Fonts.POSITION_KEY_ARAB, 2);
            edit.putString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL);
            edit.putInt(AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, 17).putString("Choose_Quran_text", DialogMushaf.Mushaf.QW_WORDS_TRANS.key).putString(MenuF_Fonts.FONT_KEY_ARAB, DialogMushaf.Mushaf.QW_WORDS_TRANS.font).putInt(MenuF_Fonts.SIZE_KEY_ARAB, 29).putInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 14).putString(MenuF_Fonts.FONT_KEY_PEREVOD, MenuF_Fonts.RU_FONT_23).putBoolean(MenuF_Visibility.TRANSLATE_VIS, true).apply();
            new PlayQuran_Constant(this).findBadSampleRate();
        }
    }

    private void chekPlayerInst() {
        Log.d(DB_GBookmarks.LOG_TAG, "chekPlayerInst");
        if (((MyApp) getApplication()).player_Zubri == null) {
            this.play = getNewPlayer();
            ((MyApp) getApplication()).player_Zubri = this.play;
        } else {
            this.play = ((MyApp) getApplication()).player_Zubri;
            this.play.restoreStatePlayQuran(this, this);
        }
    }

    PlayerZubriFace getNewPlayer() {
        if (this.isSuperpowered) {
            return new PlayQuran_Zubri(this, this, this.suraNum, this.counterLIST);
        }
        return new PlayQuran_Zubri_Native(this, this, this.suraNum, this.counterLIST);
    }

    private void zagruz() {
        this.isSuperpowered = this.sPref.getBoolean("PWR_Player_ON", true);
        this.txtOtstup = this.sPref.getInt(MenuF_Fonts.FONT_KEY_INDENT_GROUP, 30);
        this.colorDividerC = this.sPref.getInt("colorDividerCentr", -1776412);
        this.colorDividerL = this.sPref.getInt("colorDividerLeft", -1776416);
        this.colorDividerR = this.sPref.getInt("colorDividerRight", -1776416);
        this.heightDivider = this.sPref.getInt("heightDivider", 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createCounterList() {
        this.counterLIST = new ArrayList<>();
        this.sumAyaInSura = getResources().getIntArray(R.array.kol_ayatov)[this.suraNum - 1];
        for (int i = 0; i < this.sumAyaInSura; i++) {
            Counter_Obj counter_Obj = new Counter_Obj();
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

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("saveSuraNum", this.suraNum);
        bundle.putInt("saveAyaNum", this.lvMain.getFirstVisiblePosition());
        Log.d(DB_GBookmarks.LOG_TAG, "onSaveInstanceState");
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
        this.letList.setAdapter((ListAdapter) new ZubriLeftPaneAdapter(this));
        this.letList.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.Q_Naizust.2
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView adapterView, View view, int i, long j) {
                Q_Naizust.this.leftListItemSelected(view, i);
            }
        });
    }

    private void rightPanel() {
        this.recyclerview = (RecyclerView) findViewById(R.id.right_drawer_recycle);
        this.recyclerview.setLayoutManager(new LinearLayoutManager(this, 1, false));
        ArrayList arrayList = new ArrayList();
        ZubriRightPanelRecycleAdapter.Item item = new ZubriRightPanelRecycleAdapter.Item(0, "Суры");
        item.invisibleChildren = new ArrayList();
        String[] sursTitles_Transliteration = KoranResInst.getInstance(this).getSursTitles_Transliteration();
        int i = 0;
        while (i < 114) {
            List<ZubriRightPanelRecycleAdapter.Item> list = item.invisibleChildren;
            StringBuilder sb = new StringBuilder();
            int i2 = i + 1;
            sb.append(i2);
            sb.append(UtilsTime.PROBEL);
            sb.append(sursTitles_Transliteration[i]);
            list.add(new ZubriRightPanelRecycleAdapter.Item(sb.toString(), this.snamePix[i]));
            i = i2;
        }
        arrayList.add(item);
        arrayList.add(new ZubriRightPanelRecycleAdapter.Item(0, Panel_Construction.PREFS_THEME));
        arrayList.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.INTERFACE_THEME, R.drawable.ic_menu_theme_white_24dp));
        arrayList.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.QURAN_FONT_SETUP, R.drawable.ic_menu_text_settings_white_24dp));
        arrayList.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.INTERFACE_BACKGROUND, R.drawable.ic_menu_background_white_24dp));
        arrayList.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.INTERFACE_DAY_NIGHT, R.drawable.ic_menu_day_night_white2_24dp));
        arrayList.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.SETTINGS, R.drawable.ic_menu_settings_gears_white_24dp));
        arrayList.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.QURAN_PLAYER_PANEL_CHANGE, R.drawable.ic_menu_mp_zubri_panel_white_24dp));
        arrayList.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.QURAN_PLAYER_PANEL, R.drawable.ic_direction_up_white_24dp));
        ZubriRightPanelRecycleAdapter.Item item2 = new ZubriRightPanelRecycleAdapter.Item(0, "Режим");
        item2.invisibleChildren = new ArrayList();
        item2.invisibleChildren.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.QURAN_VISUAL_PLAYER, R.drawable.ic_menu_visual_player_white_24dp));
        item2.invisibleChildren.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.QURAN_PAGE, R.drawable.ic_menu_papper_white_24dp));
        item2.invisibleChildren.add(new ZubriRightPanelRecycleAdapter.Item(Panel_Construction.QURAN_LISTMiX, R.drawable.ic_menu_books_white_24dp));
        arrayList.add(item2);
        this.recyclerview.setAdapter(new ZubriRightPanelRecycleAdapter(this, arrayList));
    }

    /* JADX INFO: Access modifiers changed from: private */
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
                    edit.putBoolean(MenuF_Visibility.PNG_AYA_VIS, !this.sPref.getBoolean(MenuF_Visibility.PNG_AYA_VIS, false));
                    break;
                } else {
                    intent.setClass(this, Frag_box_Download.class).putExtra("openFrag", 2);
                    startActivity(intent);
                    break;
                }
            case "Cтраница":
                intent.setClass(this, Q_PaperPage.class);
                intent.putExtra("nomerSuri", this.suraNum);
                intent.putExtra("nomerAya", this.lvMain.getFirstVisiblePosition() + 1);
                startActivity(intent);
                break;
            case "Плеер":
                intent.setClass(this, Q_VisualAya.class);
                intent.putExtra("nomerSuri", this.suraNum);
                intent.putExtra("nomerAya", this.lvMain.getFirstVisiblePosition());
                startActivity(intent);
                break;
            case "Сменить тему":
                intent.setClass(this, PreferThemeList.class);
                startActivity(intent);
                break;
            case "Все Настройки":
                startActivity(new Intent(this, (Class<?>) MenuMAIN.class));
                break;
            case "Закладки":
                intent.setClass(this, BookmarkDlg_Activity.class);
                intent.putExtra("nomerSuri", this.suraNum);
                intent.putExtra("nomerAya", getAyaNum());
                startActivity(intent);
                break;
            case "Как пользоваться":
                try {
                    startActivity(new Intent("android.intent.action.VIEW", Uri.parse("vnd.youtube://hnKDqqoLQEU")));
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
        String string = this.sPref.getString(PrefFastBack.KEY_FON, "back_15");
        Log.d(DB_GBookmarks.LOG_TAG, "FragmentZubri setBackground " + string);
        this.baclLayout.setBackgroundResource(getResources().getIdentifier(string, "drawable", "ing.galgaev.quran"));
    }

    private boolean exists_PNG_path() {
        if (new File(VaiFolder.getPath_vaiQuran(this) + "png/70_21.png").exists()) {
            return true;
        }
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putBoolean(MenuF_Visibility.PNG_AYA_VIS, false);
        edit.apply();
        return false;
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

    public void setPanel_Hide_Unhide() {
        if (this.mBottomSheetBehavior.getState() == 5) {
            setPanelFull();
        } else {
            setPanelHidden();
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void setPanel_Down() {
        if (this.mBottomSheetBehavior.getState() == 3) {
            setPanelNormal();
        } else {
            setPanelHidden();
        }
        hideCustAppBar();
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showRightPanel() {
        this.mBokovoiLayout.openDrawer(GravityCompat.START);
    }

    private void killOtherPlayers() {
        Log.d(DB_GBookmarks.LOG_TAG, "MAIN playerSD_!=null");
        if (((MyApp) getApplication()).playerSD_Quran != null) {
            ((MyApp) getApplication()).playerSD_Quran.killPlayer();
        }
        if (((MyApp) getApplication()).playerSD_Others != null) {
            ((MyApp) getApplication()).playerSD_Others.killServiceBonusPlayer();
        }
        if (((MyApp) getApplication()).visualAya != null) {
            ((MyApp) getApplication()).visualAya.playerSD.destroyPlayer();
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showDialogRange() {
        Bundle bundle = new Bundle();
        bundle.putInt(DialogChooseRange.LENGHT_VALUE, this.sumAyaInSura);
        this.dlgRange.setArguments(bundle);
        this.dlgRange.show(getSupportFragmentManager(), "dlgRange");
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showPowerFXdialog() {
        Intent intent = new Intent();
        intent.setClass(this, DialogSoundPWRFX.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
        startActivity(intent);
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showChteciMenu() {
        Intent intent = new Intent();
        intent.setClass(this, AudioDlg_Activity.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
        startActivity(intent);
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
    public void showDialogMushaf(String str) {
        Bundle bundle = new Bundle();
        bundle.putString(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
        bundle.putString(DialogMushaf.TEXT_CHANGE_VER, str);
        this.dlgMushaf.setArguments(bundle);
        this.dlgMushaf.show(getSupportFragmentManager(), "dlgMushaf");
    }

    public void showToast(String str) {
        new VaiToast(this, str, 48, 100);
    }

    private void killZubriPlayer() {
        PlayerZubriFace playerZubriFace = this.play;
        if (playerZubriFace != null) {
            playerZubriFace.destroyPlayer();
            this.play = null;
            ((MyApp) getApplication()).player_Zubri = null;
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        killZubriPlayer();
        this.adapter = null;
        super.onBackPressed();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        Log.d(DB_GBookmarks.LOG_TAG, "Q_Naizust onStart");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        if (this.isSuperpowered && ((MyApp) getApplication()).player_Zubri == null) {
            this.play = getNewPlayer();
            ((MyApp) getApplication()).player_Zubri = this.play;
        }
        this.isResumedShowSuraName = true;
        Log.d(DB_GBookmarks.LOG_TAG, "Q_Naizust onResume");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        saveLastSuraAyaNum();
        super.onPause();
        Log.d(DB_GBookmarks.LOG_TAG, "Q_Naizust onPause");
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
        Log.d(DB_GBookmarks.LOG_TAG, "Q_Naizust onStop");
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.sPref.unregisterOnSharedPreferenceChangeListener(this);
        Log.d(DB_GBookmarks.LOG_TAG, "Q_Naizust onDestroy");
    }

    @Override // ing.galgaev.quran.dialog.DialogChooseRange.OnRangeSelectedListener
    public void rangeSelected(int i, int i2, int i3) {
        this.play.setRange(this.suraNum, i, i2);
        this.lvMain.setSelection(i - 1);
    }

    public void saveLastSuraAyaNum() {
        Log.d(DB_GBookmarks.LOG_TAG, "FragmentZubri saveSuraAyaNum");
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt("lastSura", this.suraNum);
        edit.putInt("lastAya", this.lvMain.getFirstVisiblePosition());
        edit.apply();
        PreferenceManager.getDefaultSharedPreferences(this).edit().putString(StartQuranMode.LAST_QURAN_MODE_KEY, "pref_Quran_Zubri").putInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, this.suraNum).apply();
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        PlayerZubriFace playerZubriFace;
        Log.d(DB_GBookmarks.LOG_TAG, "Frag NAIZUST pref " + str);
        if ((str.equals("lastSura") | str.equals("lastAya")) || str.equals(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL)) {
            return;
        }
        if (str.equals(MenuF_Fonts.FONT_KEY_INDENT_GROUP)) {
            setListMargins(sharedPreferences.getInt(str, 0));
            return;
        }
        if (str.equals(DialogSoundPWRFX.KEY_TEMPO)) {
            this.play.setNewValueTempo(sharedPreferences.getFloat(str, 0.0f));
        }
        if (str.equals(MenuF_Visibility.TAFSIR_VIS)) {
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
                PlayerZubriFace playerZubriFace2 = this.play;
                if (playerZubriFace2 != null) {
                    playerZubriFace2.setSecondPlayer();
                }
            } else {
                setPanelFull();
                PlayerZubriFace playerZubriFace3 = this.play;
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
        if (str.equals(PrefFastBack.KEY_FON)) {
            setBackground();
        }
        if (sharedPreferences.getBoolean("Group_Loading", false)) {
            return;
        }
        refresh_list_View();
        lvDividerStyle();
        PlayerZubriFace playerZubriFace4 = this.play;
        if (playerZubriFace4 != null) {
            playerZubriFace4.sPrefLoad();
            this.play.karetkaVisible_ON_OFF();
        }
    }

    private void wordByWordIsON() {
        showToast("<br/>Используйте <b>только</b> для облегчения заучивания или увеличения словарного запаса.<br/>");
    }

    void transliterationIsON() {
        if (this.sPref.getBoolean(MenuF_Visibility.TAFSIR_VIS, false)) {
            showToast("<br/><big>Мусульманин,<br/><big>Изучай ТАДЖВИД!!!</big></big><br/> <a href=\"http://www.madaris.ru\">madaris.ru</a> <br/><br/>Нежелательно пользоваться Транслитерацией!<br/>");
        }
    }

    public void refresh_list_View() {
        this.state = this.lvMain.onSaveInstanceState();
        QuranNaizustListAdapter quranNaizustListAdapter = this.adapter;
        if (quranNaizustListAdapter != null) {
            quranNaizustListAdapter.changeVISIBILITY();
        }
        this.lvMain.setAdapter((ListAdapter) this.adapter);
        this.lvMain.onRestoreInstanceState(this.state);
    }

    public void perehodSura(int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, "Q_NAIZUST  ПЕРЕХОД");
        this.suraNum = i;
        hideCustAppBar();
        this.ivTitle.setImageResource(this.snamePix[this.suraNum - 1]);
        this.tvTitle.setText(KoranResInst.getInstance(this).getSursTitles_Transliteration()[this.suraNum - 1]);
        showCustAppBar();
        this.lvMain.post(new Runnable() { // from class: ing.galgaev.quran.Q_Naizust.5
            @Override // java.lang.Runnable
            public void run() {
                Q_Naizust.this.counterLIST.clear();
                Q_Naizust.this.createCounterList();
                Q_Naizust q_Naizust = Q_Naizust.this;
                q_Naizust.adapter = new QuranNaizustListAdapter(q_Naizust, q_Naizust.counterLIST, Q_Naizust.this.suraNum);
                if (Q_Naizust.this.play != null) {
                    Q_Naizust.this.play.stateStop();
                    Q_Naizust.this.play.destroyPlayer();
                }
                Q_Naizust q_Naizust2 = Q_Naizust.this;
                q_Naizust2.play = q_Naizust2.getNewPlayer();
                Q_Naizust.this.lvMain.setAdapter((ListAdapter) Q_Naizust.this.adapter);
            }
        });
    }

    @Override // android.widget.AbsListView.OnScrollListener
    public void onScrollStateChanged(AbsListView absListView, int i) {
        absListView.setOnTouchListener(new View.OnTouchListener() { // from class: ing.galgaev.quran.Q_Naizust.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                Q_Naizust.this.y = motionEvent.getY();
                if (Q_Naizust.this.isFirstTouch && Q_Naizust.this.start_Y == -1.0f) {
                    Q_Naizust q_Naizust = Q_Naizust.this;
                    q_Naizust.start_Y = q_Naizust.y;
                    Q_Naizust q_Naizust2 = Q_Naizust.this;
                    q_Naizust2.lis = q_Naizust2.y;
                    Q_Naizust.this.isFirstTouch = false;
                }
                int action = motionEvent.getAction();
                if (action == 0) {
                    Q_Naizust q_Naizust3 = Q_Naizust.this;
                    q_Naizust3.lis = q_Naizust3.y;
                    Q_Naizust q_Naizust4 = Q_Naizust.this;
                    q_Naizust4.start_Y = q_Naizust4.y;
                } else if (action == 2) {
                    if (Q_Naizust.this.lis > Q_Naizust.this.y) {
                        if (Q_Naizust.this.start_Y - 50.0f > Q_Naizust.this.y) {
                            Q_Naizust.this.crutimUpActions();
                        }
                    } else if (Q_Naizust.this.start_Y + 50.0f < Q_Naizust.this.y) {
                        Q_Naizust.this.crutimDownActions();
                    }
                }
                Q_Naizust q_Naizust5 = Q_Naizust.this;
                q_Naizust5.lis = q_Naizust5.y;
                return false;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void crutimUpActions() {
        hideCustAppBar();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void crutimDownActions() {
        showCustAppBar();
        setPanelNormal();
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriPanelFace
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

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void restoreCounter(List<?> list) {
        this.counterLIST = (ArrayList) list.get(0);
        this.adapter.setCounter(this.counterLIST);
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void setPlayingAyaNow(int i) {
        QuranNaizustListAdapter quranNaizustListAdapter = this.adapter;
        if (quranNaizustListAdapter != null) {
            quranNaizustListAdapter.setPlayingAyaNow(i);
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void notifyDataSetChanged() {
        this.adapter.notifyDataSetChanged();
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void setWordIndx(int i, int i2) {
        this.adapter.setWordIndx(i, i2);
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void changeWordColor(int i, int i2, SpannableStringBuilder spannableStringBuilder) {
        int firstVisiblePosition = i - this.lvMain.getFirstVisiblePosition();
        int childCount = this.lvMain.getChildCount();
        if (firstVisiblePosition < 0 || firstVisiblePosition >= childCount) {
            Log.w(DB_GBookmarks.LOG_TAG, "Нужная позиция (Visual), вне видимости экрана.");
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

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void coloringListItem(final int i) {
        runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.Q_Naizust.7
            @Override // java.lang.Runnable
            public void run() {
                Q_Naizust.this.lvMain.post(new Runnable() { // from class: ing.galgaev.quran.Q_Naizust.7.1
                    @Override // java.lang.Runnable
                    public void run() {
                        int firstVisiblePosition = i - Q_Naizust.this.lvMain.getFirstVisiblePosition();
                        int childCount = Q_Naizust.this.lvMain.getChildCount();
                        Q_Naizust.this.lastPosElement = i;
                        if (firstVisiblePosition < 0 || firstVisiblePosition >= childCount) {
                            Log.d(DB_GBookmarks.LOG_TAG, "Нужная позиция, вне видимости экрана.");
                        } else {
                            Q_Naizust.this.lvMain.getChildAt(firstVisiblePosition).setBackgroundColor(Q_Naizust.SELECTED);
                        }
                    }
                });
            }
        });
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void setGreyBackAllListItems() {
        runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.Q_Naizust.8
            @Override // java.lang.Runnable
            public void run() {
                Q_Naizust.this.lvMain.post(new Runnable() { // from class: ing.galgaev.quran.Q_Naizust.8.1
                    @Override // java.lang.Runnable
                    public void run() {
                        int childCount = Q_Naizust.this.lvMain.getChildCount();
                        for (int i = 0; i < childCount; i++) {
                            Q_Naizust.this.lvMain.getChildAt(i).setBackgroundColor(Q_Naizust.NONE_SELECTED);
                        }
                    }
                });
            }
        });
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void removeColorListItem(final int i, final SpannableStringBuilder spannableStringBuilder) {
        runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.Q_Naizust.9
            @Override // java.lang.Runnable
            public void run() {
                int firstVisiblePosition = Q_Naizust.this.lvMain.getFirstVisiblePosition();
                int i2 = i - firstVisiblePosition;
                int childCount = Q_Naizust.this.lvMain.getChildCount();
                if (i2 >= 0 && i2 < childCount) {
                    int i3 = Q_Naizust.this.lastPosElement - firstVisiblePosition;
                    if ((i3 < childCount) && (i3 >= 0)) {
                        View childAt = Q_Naizust.this.lvMain.getChildAt(i3);
                        childAt.setBackgroundColor(Q_Naizust.NONE_SELECTED);
                        if (spannableStringBuilder != null) {
                            ((TLabel) childAt.findViewById(R.id.tvArabicTL)).setSpanned(spannableStringBuilder);
                            return;
                        }
                        return;
                    }
                    return;
                }
                Log.d(DB_GBookmarks.LOG_TAG, "Нужная позиция, вне видимости экрана.");
            }
        });
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void changeVisualCounter(final int i) {
        runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.Q_Naizust.10
            @Override // java.lang.Runnable
            public void run() {
                int firstVisiblePosition = i - Q_Naizust.this.lvMain.getFirstVisiblePosition();
                int childCount = Q_Naizust.this.lvMain.getChildCount();
                if (firstVisiblePosition < 0 || firstVisiblePosition >= childCount) {
                    Log.w(DB_GBookmarks.LOG_TAG, "Нужная позиция (Visual), вне видимости экрана.");
                } else {
                    Q_Naizust.this.setCounterInTextView((TextView) Q_Naizust.this.lvMain.getChildAt(firstVisiblePosition).findViewById(R.id.tvCounter), i);
                }
            }
        });
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void wordBoxClear() {
        RelativeLayout relativeLayout = this.wordBoxOld;
        if (relativeLayout != null) {
            relativeLayout.setBackgroundResource(0);
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void refreshAllCountersUI() {
        runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.Q_Naizust.11
            @Override // java.lang.Runnable
            public void run() {
                int firstVisiblePosition = Q_Naizust.this.lvMain.getFirstVisiblePosition();
                int childCount = Q_Naizust.this.lvMain.getChildCount();
                for (int i = 0; i < childCount; i++) {
                    Q_Naizust.this.setCounterInTextView((TextView) Q_Naizust.this.lvMain.getChildAt(i).findViewById(R.id.tvCounter), firstVisiblePosition + i);
                }
            }
        });
    }

    public void setCounterInTextView(TextView textView, int i) {
        int counter = this.counterLIST.get(i).getCounter();
        Log.d(DB_GBookmarks.LOG_TAG, "Меняем коунтер(UI) аята " + (i + 1) + ", на значение " + counter);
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

    @Override // ing.galgaev.quran.intrface.PlayerSyncUiFace
    public void scrolLV(final int i) {
        this.lvMain.post(new Runnable() { // from class: ing.galgaev.quran.Q_Naizust.12
            @Override // java.lang.Runnable
            public void run() {
                Q_Naizust.this.lvMain.smoothScrollToPositionFromTop(i, 0);
            }
        });
    }
}
