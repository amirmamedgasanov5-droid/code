package ing.galgaev.quran.find;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.preference.PreferenceManager;
import android.text.Html;
import android.view.View;
import android.widget.ImageView;
import android.widget.SearchView;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.gms.actions.SearchIntents;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranSearchAdapteRecyle;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.menu.MenuF_Search;
import ing.galgaev.quran.menu.MenuMAIN;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.LinkedList;
import java.util.Set;
import java.util.TreeSet;

/* loaded from: classes.dex */
public class QSearchAll extends Activity implements SearchView.OnQueryTextListener, SharedPreferences.OnSharedPreferenceChangeListener, MyAdapterClickListner {
    static final String DOTS = "...";
    static final String END_BEGIN = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font color=\"";
    static final String END_BEGIN_SMALL = "\"><small><i>";
    static final String END_CLOSE_ALL = " ]</small></font> <br/>";
    static final String END_D = " : ";
    static final String END_Z = " [ ";
    static final String FIND_COLOR_CLOSE = "</font>";
    static final String FIND_COLOR_OPEN = "<font color=\"#b8860b\">";
    public static final String FIND_IN_TEXTS_KEY = "lahal_ukaz";
    static final String PROBEL = " ";
    public static final String SEARCH_MODEL = "QSearchAll_model";
    static final String TEXT_BR = "<br/>";
    private QuranSearchAdapteRecyle adapter;
    int ayapos;
    int chetNaidennogo;
    int dlinaIskomogoSlova;
    private Set<String> findInTextSet;
    int findProbel;
    boolean findSlovoCelikom;
    boolean findSlovoSRegistr;
    String infaWhatText;
    boolean isArabicQuery;
    private boolean isMustStoppedThread;
    boolean isTxtFileProblem;
    private int kolGnig;
    String oneAYA;
    String[] preEnds;
    String query;
    private KoranResInst resInst;
    private RecyclerView rv;
    private SearchView searchView;
    ImageView settingsIV;
    SharedPreferences sp_Menu;
    int surapos;
    String[] suri_names_perevod;
    String[] suri_names_transcription;
    TextView tvKolFaindov;
    String txtVer;
    public static final String[] SET_DEF_VALUES = {DialogMushaf.Mushaf.Q_CLEAN.key, DialogMushaf.Mushaf.P_KULIEV_OLD.key, DialogMushaf.Mushaf.T_SAADI_RU.key};
    static int nSrartSura = 1;
    static int nEndSura = 115;
    ArrayList<String> sborFaindsovForList = new ArrayList<>();
    LinkedList<String> sborFaindsovBuffer = new LinkedList<>();
    LinkedList<Integer> goToSura = new LinkedList<>();
    LinkedList<Integer> goToAya = new LinkedList<>();
    boolean isCharsNotRU = false;

    /* renamed from: сhapterNameInResourceSB, reason: contains not printable characters */
    StringBuilder f3hapterNameInResourceSB = new StringBuilder();
    StringBuilder allQuerysInAYA_SB = new StringBuilder();
    StringBuilder editFindListSB = new StringBuilder();
    StringBuilder sobiraemElementAyaSB = new StringBuilder();
    Runnable myRunnable = new Runnable() { // from class: ing.galgaev.quran.find.QSearchAll.2
        @Override // java.lang.Runnable
        public void run() {
            QSearchAll.this.poiskStart();
        }
    };
    Runnable waitRun = new Runnable() { // from class: ing.galgaev.quran.find.QSearchAll.3
        @Override // java.lang.Runnable
        public void run() {
            QSearchAll.this.isMustStoppedThread = false;
            QSearchAll.this.findInThread();
        }
    };
    Handler myHandler = new Handler();
    int inxTxt = 0;

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void longClick(int i, View view) {
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.find_list);
        this.tvKolFaindov = (TextView) findViewById(R.id.tv_list_kol);
        this.searchView = (SearchView) findViewById(R.id.searchView);
        this.settingsIV = (ImageView) findViewById(R.id.ic_settings);
        this.settingsIV.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.find.QSearchAll.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                QSearchAll.this.settings();
            }
        });
        this.rv = (RecyclerView) findViewById(R.id.recycleSearchrView);
        RecyclerView recyclerView = this.rv;
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new QuranSearchAdapteRecyle(this, this.sborFaindsovForList, this);
        this.rv.setAdapter(this.adapter);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(this);
        checkProblemFiles();
        loadPref();
        this.resInst = KoranResInst.getInstance(this);
        this.suri_names_transcription = this.resInst.getSursTitles_Transliteration();
        this.suri_names_perevod = this.resInst.getSursTitles_Perevod();
        Intent intent = getIntent();
        if ("android.intent.action.SEARCH".equals(intent.getAction())) {
            this.query = intent.getStringExtra(SearchIntents.EXTRA_QUERY);
            this.searchView.setQuery(this.query, false);
            findInThread();
        }
        setupSearchView();
        this.sp_Menu.registerOnSharedPreferenceChangeListener(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void findInThread() {
        new Thread(this.myRunnable).start();
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void simpleClick(int i, View view) {
        Intent intent = new Intent();
        intent.setClass(this, Q_ListMiX.class);
        intent.putExtra("nomerSuri", this.goToSura.get(i));
        intent.putExtra("nomerAya", this.goToAya.get(i));
        startActivity(intent);
    }

    private void refreshRV() {
        runOnUiThread(new Thread(new Runnable() { // from class: ing.galgaev.quran.find.QSearchAll.4
            @Override // java.lang.Runnable
            public void run() {
                QSearchAll.this.tvKolFaindov.setText(QSearchAll.this.kolGnig + " книгах ищу - " + QSearchAll.this.chetNaidennogo);
                QSearchAll.this.adapter.notifyItemInserted(QSearchAll.this.sborFaindsovForList.size());
            }
        }));
    }

    public void clear() {
        this.myHandler.removeCallbacks(this.myRunnable);
        final int size = this.sborFaindsovForList.size();
        this.sborFaindsovForList.clear();
        this.goToSura.clear();
        this.goToAya.clear();
        runOnUiThread(new Thread(new Runnable() { // from class: ing.galgaev.quran.find.QSearchAll.5
            @Override // java.lang.Runnable
            public void run() {
                QSearchAll.this.adapter.searchNewQuery();
                QSearchAll.this.adapter.notifyItemRangeRemoved(0, size);
            }
        }));
    }

    public static void FIND_InAllQURAN() {
        nSrartSura = 1;
        nEndSura = 115;
    }

    public static void FIND_InOneSURA(int i) {
        nSrartSura = i;
        nEndSura = i + 1;
    }

    void checkProblemFiles() {
        this.findInTextSet = prefLoadFindInText(this);
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (String str : this.findInTextSet) {
            DialogMushaf.Mushaf byKey = DialogMushaf.Mushaf.getByKey(str);
            if (DialogMushaf.isExistDB(this, str)) {
                arrayList.add(byKey);
            } else {
                this.isTxtFileProblem = true;
                arrayList2.add(byKey);
            }
        }
        if (this.isTxtFileProblem) {
            Iterator it = arrayList2.iterator();
            while (it.hasNext()) {
                this.findInTextSet.remove(((DialogMushaf.Mushaf) it.next()).key);
            }
            prefSaveFindInText(this, this.findInTextSet);
            this.isTxtFileProblem = false;
        }
    }

    private void loadPref() {
        this.findInTextSet = prefLoadFindInText(this);
        ArrayList arrayList = new ArrayList();
        for (String str : this.findInTextSet) {
            DialogMushaf.Mushaf byKey = DialogMushaf.Mushaf.getByKey(str);
            if (DialogMushaf.isExistDB(this, str)) {
                arrayList.add(byKey);
            }
        }
        Collections.sort(arrayList, new Comparator<DialogMushaf.Mushaf>() { // from class: ing.galgaev.quran.find.QSearchAll.6
            @Override // java.util.Comparator
            public int compare(DialogMushaf.Mushaf mushaf, DialogMushaf.Mushaf mushaf2) {
                return QSearchAll.this.getString(mushaf.tit_id).compareTo(QSearchAll.this.getString(mushaf2.tit_id));
            }
        });
        this.findInTextSet = new LinkedHashSet();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            this.findInTextSet.add(((DialogMushaf.Mushaf) it.next()).key);
        }
        makePreEndByTextKey(this.findInTextSet);
        this.kolGnig = this.findInTextSet.size();
        this.findSlovoCelikom = this.sp_Menu.getBoolean("SlovoCelikom", false);
        this.findSlovoSRegistr = this.sp_Menu.getBoolean("UchetRigistra", true);
    }

    public static Set<String> prefLoadFindInText(Context context) {
        Set<String> stringSet = PreferenceManager.getDefaultSharedPreferences(context).getStringSet(FIND_IN_TEXTS_KEY, new HashSet(Arrays.asList(SET_DEF_VALUES)));
        Log.d(Log.MY_LOGS, " - Тексты ЗАГРУЗИЛ--------" + stringSet);
        TreeSet treeSet = new TreeSet();
        treeSet.addAll(stringSet);
        return treeSet;
    }

    public static void prefSaveFindInText(Context context, Set<String> set) {
        SharedPreferences.Editor edit = PreferenceManager.getDefaultSharedPreferences(context).edit();
        edit.putStringSet(FIND_IN_TEXTS_KEY, set);
        edit.apply();
        Log.d(Log.MY_LOGS, " - Тексты SAVE --------" + set);
    }

    private void setupSearchView() {
        this.searchView.setIconifiedByDefault(false);
        this.searchView.setOnQueryTextListener(this);
        this.searchView.setSubmitButtonEnabled(true);
        this.searchView.setQueryHint("Искать");
    }

    @Override // android.widget.SearchView.OnQueryTextListener
    public boolean onQueryTextSubmit(String str) {
        this.isMustStoppedThread = true;
        this.myHandler.removeCallbacks(this.waitRun);
        this.query = str;
        this.myHandler.postDelayed(this.waitRun, 200L);
        return false;
    }

    @Override // android.widget.SearchView.OnQueryTextListener
    public boolean onQueryTextChange(String str) {
        this.isMustStoppedThread = true;
        this.myHandler.removeCallbacks(this.waitRun);
        if (str.length() > 3) {
            this.query = str;
            this.myHandler.postDelayed(this.waitRun, 700L);
            return false;
        }
        this.tvKolFaindov.setText("Уточните ... ");
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void poiskStart() {
        this.isCharsNotRU = this.query.matches("[a-zA-Z0-9<>!@#$%^&*()_~:]+");
        this.isArabicQuery = this.query.matches("\\p{InArabic}+");
        if (this.findSlovoCelikom) {
            this.query = " " + this.query + " ";
        }
        this.chetNaidennogo = 0;
        this.dlinaIskomogoSlova = this.query.length();
        clear();
        for (int i = nSrartSura; i < nEndSura; i++) {
            if (this.isMustStoppedThread) {
                return;
            }
            this.surapos = i;
            this.inxTxt = 0;
            for (String str : this.findInTextSet) {
                String[] strArr = this.preEnds;
                int i2 = this.inxTxt;
                this.infaWhatText = strArr[i2];
                this.inxTxt = i2 + 1;
                this.txtVer = str;
                if (this.isArabicQuery || !DialogMushaf.isArabicText(str)) {
                    if (find_in_One_Sura(str, i)) {
                        this.sborFaindsovForList.addAll(this.sborFaindsovBuffer);
                    }
                }
            }
            refreshRV();
        }
        afterAllFind();
    }

    private boolean find_in_One_Sura(String str, int i) {
        StringBuilder sb = this.allQuerysInAYA_SB;
        sb.delete(0, sb.length());
        this.sborFaindsovBuffer.clear();
        this.f3hapterNameInResourceSB.delete(0, Integer.MAX_VALUE);
        StringBuilder sb2 = this.f3hapterNameInResourceSB;
        sb2.append(str);
        sb2.append(i);
        String[] textByNameKey = this.resInst.getTextByNameKey(str, i);
        int length = textByNameKey.length;
        int i2 = 0;
        boolean z = false;
        while (i2 < length) {
            if (this.isMustStoppedThread) {
                return false;
            }
            int i3 = i2 + 1;
            this.ayapos = i3;
            this.oneAYA = textByNameKey[i2];
            if (this.isCharsNotRU && this.oneAYA.indexOf(this.query) != -1) {
                this.oneAYA = Html.fromHtml(this.oneAYA).toString();
            }
            int indexOf = this.oneAYA.indexOf(this.query);
            if (indexOf != -1) {
                RezimKrasimTekst(indexOf);
                this.sborFaindsovBuffer.add(this.sobiraemElementAyaSB.toString());
                this.goToSura.add(Integer.valueOf(this.surapos));
                this.goToAya.add(Integer.valueOf(this.ayapos - 1));
                z = true;
            }
            i2 = i3;
        }
        return z;
    }

    private void RezimKrasimTekst(int i) {
        int i2;
        StringBuilder sb = this.sobiraemElementAyaSB;
        sb.delete(0, sb.length());
        while (i >= 0) {
            if (this.isMustStoppedThread) {
                return;
            }
            this.chetNaidennogo++;
            StringBuilder sb2 = this.editFindListSB;
            sb2.delete(0, sb2.length());
            if (i > 50) {
                this.editFindListSB.append(this.oneAYA.substring(i - 50));
                this.findProbel = this.editFindListSB.indexOf(" ");
                this.editFindListSB.delete(0, this.findProbel);
                this.editFindListSB.insert(0, DOTS);
            } else {
                this.editFindListSB.append(this.oneAYA.substring(0));
            }
            if (this.editFindListSB.length() > 120) {
                StringBuilder sb3 = this.editFindListSB;
                sb3.delete(120, sb3.length());
                this.findProbel = this.editFindListSB.lastIndexOf(" ");
                StringBuilder sb4 = this.editFindListSB;
                sb4.delete(this.findProbel + 1, sb4.length());
                this.editFindListSB.append(DOTS);
            }
            int indexOf = this.editFindListSB.indexOf(this.query);
            if (indexOf != -1) {
                this.editFindListSB.insert(indexOf, FIND_COLOR_OPEN);
                this.editFindListSB.insert(this.dlinaIskomogoSlova + indexOf + 22, FIND_COLOR_CLOSE);
                int indexOf2 = this.editFindListSB.indexOf(this.query, indexOf + this.dlinaIskomogoSlova + 27);
                if (indexOf2 > 0) {
                    i2 = 0;
                    while (indexOf2 > 0) {
                        if (this.isMustStoppedThread) {
                            return;
                        }
                        this.chetNaidennogo++;
                        this.editFindListSB.insert(indexOf2, FIND_COLOR_OPEN);
                        this.editFindListSB.insert(this.dlinaIskomogoSlova + indexOf2 + 22, FIND_COLOR_CLOSE);
                        int i3 = this.dlinaIskomogoSlova;
                        int i4 = indexOf2 + i3 + 27;
                        indexOf2 = this.editFindListSB.indexOf(this.query, indexOf2 + i3 + 27);
                        i2 = i4;
                    }
                    this.editFindListSB.append(TEXT_BR);
                    i = this.oneAYA.indexOf(this.query, i + this.dlinaIskomogoSlova + i2);
                    this.sobiraemElementAyaSB.append(this.editFindListSB.toString());
                }
            }
            i2 = 0;
            this.editFindListSB.append(TEXT_BR);
            i = this.oneAYA.indexOf(this.query, i + this.dlinaIskomogoSlova + i2);
            this.sobiraemElementAyaSB.append(this.editFindListSB.toString());
        }
        colorEnd();
    }

    private void makePreEndByTextKey(Set<String> set) {
        this.preEnds = new String[set.size()];
        Iterator<String> it = set.iterator();
        int i = 0;
        while (it.hasNext()) {
            DialogMushaf.Mushaf byKey = DialogMushaf.Mushaf.getByKey(it.next());
            this.preEnds[i] = END_BEGIN + byKey.color + END_BEGIN_SMALL + byKey.getTitle(this) + "</i> - ";
            i++;
        }
    }

    void setEndColorText() {
        if (this.isMustStoppedThread) {
            return;
        }
        StringBuilder sb = this.sobiraemElementAyaSB;
        sb.append(this.infaWhatText);
        sb.append(this.suri_names_perevod[this.surapos - 1]);
        sb.append(END_Z);
        sb.append(this.surapos);
        sb.append(END_D);
        sb.append(this.ayapos);
        sb.append(END_CLOSE_ALL);
    }

    private void colorEnd() {
        setEndColorText();
    }

    private void afterAllFind() {
        runOnUiThread(new Thread(new Runnable() { // from class: ing.galgaev.quran.find.QSearchAll.7
            @Override // java.lang.Runnable
            public void run() {
                QSearchAll.this.tvKolFaindov.setText("Количество совпадений - " + QSearchAll.this.chetNaidennogo);
            }
        }));
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "QSearchAll onSharedPreferenceChanged  key = " + str);
        loadPref();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void settings() {
        Intent intent = new Intent(this, (Class<?>) MenuMAIN.class);
        intent.putExtra(":android:show_fragment", MenuF_Search.class.getName());
        intent.putExtra(":android:no_headers", true);
        startActivity(intent);
    }
}
