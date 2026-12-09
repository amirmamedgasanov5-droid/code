package ing.galgaev.quran.tab_frags;

import android.app.DialogFragment;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ExpandableListView;
import androidx.appcompat.app.AppCompatDialogFragment;
import androidx.appcompat.widget.SearchView;
import androidx.core.view.MenuItemCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.Q_Naizust;
import ing.galgaev.quran.Q_PaperPage;
import ing.galgaev.quran.Q_VisualAya;
import ing.galgaev.quran.R;
import ing.galgaev.quran.Widget;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.activity.JuzeExt;
import ing.galgaev.quran.adapters.QuranChapterRecyclerAdapter;
import ing.galgaev.quran.adapters.QuranJuzeExpChapterAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.dialog.DialogExtendedJuze;
import ing.galgaev.quran.dialog.DialogGoToAya;
import ing.galgaev.quran.download.Frag_box_Download;
import ing.galgaev.quran.find.QSearchAll;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.intrface.MyFragMenuButtomsAction;
import ing.galgaev.quran.objects.Chapter_item;
import ing.galgaev.quran.objects.Juze_Child;
import ing.galgaev.quran.objects.Juze_Group;
import ing.galgaev.quran.saview.VaiToast;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class QuranFragment extends Fragment implements MyAdapterClickListner, SharedPreferences.OnSharedPreferenceChangeListener, SearchView.OnQueryTextListener {
    public static final String LAST_SURA_QURAN_MODE_KEY = "lastSuraInQuranMode";
    private QuranChapterRecyclerAdapter adapter;
    private List<Chapter_item> allItems;
    DialogFragment dlgExtendedJuze;
    AppCompatDialogFragment dlgGoToAya;
    ExpandableListView explvJuzeChapter;
    String lastQuranMode;
    int lastSura;
    RecyclerView lvMainChapter;
    SharedPreferences sp_Menu;
    private String[] sur_names_arab;
    private String[] sur_names_rus;
    private String[] sur_names_transcript;
    static final String[] parts = {null, Widget.WG_QURAN, Widget.WG_QURAN_STARS, Widget.WG_ULYAMA, Widget.WG_AZKAR_STAR, null, Widget.WG_QURAN, Widget.WG_QURAN_STARS, Widget.WG_ULYAMA, Widget.WG_AZKAR_STAR};
    static final int[] hisbRubImages = {R.drawable.hisb_0, R.drawable.hisb_1, R.drawable.hisb_2, R.drawable.hisb_3, R.drawable.hisb_4, R.drawable.hisb_5, R.drawable.hisb_6, R.drawable.hisb_7, R.drawable.hisb_8, R.drawable.hisb_9};
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() { // from class: ing.galgaev.quran.tab_frags.QuranFragment.1
        @Override // android.widget.ExpandableListView.OnChildClickListener
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            int identifier;
            if ((i2 == 0) | (i2 == 5)) {
                int i3 = i2 == 5 ? 2 : 1;
                identifier = QuranFragment.this.getResources().getIdentifier("hisb_" + ((i * 2) + i3), "array", "ing.galgaev.quran");
            } else {
                if (i2 >= 5) {
                    i2--;
                }
                identifier = QuranFragment.this.getResources().getIdentifier("rub_" + ((i * 8) + i2), "array", "ing.galgaev.quran");
            }
            int[] intArray = QuranFragment.this.getResources().getIntArray(identifier);
            Log.d(DB_GBookmarks.LOG_TAG, "nomerSuri = " + intArray[0] + " nomerAya = " + intArray[1]);
            Intent intent = new Intent();
            intent.setClass(QuranFragment.this.getActivity(), Q_ListMiX.class);
            intent.putExtra("nomerSuri", intArray[0]);
            intent.putExtra("nomerAya", intArray[1] - 1);
            QuranFragment.this.startActivity(intent);
            return false;
        }
    };
    AdapterView.OnItemLongClickListener juzeItemlonglistner = new AdapterView.OnItemLongClickListener() { // from class: ing.galgaev.quran.tab_frags.QuranFragment.2
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            int packedPositionGroup = ExpandableListView.getPackedPositionGroup(j);
            Intent intent = new Intent();
            intent.putExtra("pos", packedPositionGroup);
            intent.setClass(QuranFragment.this.getActivity(), JuzeExt.class);
            QuranFragment.this.startActivity(intent);
            return true;
        }
    };

    @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
    public boolean onQueryTextSubmit(String str) {
        return false;
    }

    private void suraNames() {
        this.sur_names_arab = KoranResInst.getInstance(getActivity()).getSursTitles_Arabic();
        this.sur_names_rus = KoranResInst.getInstance(getActivity()).getSursTitles_Perevod();
        this.sur_names_transcript = KoranResInst.getInstance(getActivity()).getSursTitles_Transliteration();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        suraNames();
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        this.sp_Menu.registerOnSharedPreferenceChangeListener(this);
        this.dlgGoToAya = new DialogGoToAya();
        this.dlgExtendedJuze = new DialogExtendedJuze();
        View inflate = layoutInflater.inflate(R.layout.quran_chapter_two_listview_expand, viewGroup, false);
        this.allItems = new ArrayList();
        for (int i = 0; i < 114; i++) {
            Chapter_item chapter_item = new Chapter_item();
            chapter_item.setPos_num(i);
            chapter_item.setName_AR(this.sur_names_arab[i]);
            chapter_item.setName_RU(this.sur_names_rus[i]);
            chapter_item.setName_Trans(this.sur_names_transcript[i]);
            this.allItems.add(chapter_item);
        }
        this.lvMainChapter = (RecyclerView) inflate.findViewById(R.id.mainChapter);
        RecyclerView recyclerView = this.lvMainChapter;
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new QuranChapterRecyclerAdapter(getActivity(), this.allItems, this, this.sp_Menu);
        this.lvMainChapter.setAdapter(this.adapter);
        this.lvMainChapter.scrollToPosition(this.sp_Menu.getInt(LAST_SURA_QURAN_MODE_KEY, 0) - 3);
        juzeContent(inflate);
        setHasOptionsMenu(true);
        return inflate;
    }

    private void juzeContent(View view) {
        this.explvJuzeChapter = (ExpandableListView) view.findViewById(R.id.juzeChapter_exp_list);
        ArrayList arrayList = new ArrayList();
        int i = 1;
        int i2 = 1;
        while (i <= 30) {
            Juze_Group juze_Group = new Juze_Group();
            ArrayList<Juze_Child> arrayList2 = new ArrayList<>();
            int i3 = i2;
            int i4 = 1;
            while (i4 <= 10) {
                Juze_Child juze_Child = new Juze_Child();
                if ((i4 == 6) || (i4 == 1)) {
                    if (i4 == 1) {
                        juze_Child.setJuzeName("Хизб 1 (" + i3 + ")");
                    }
                    if (i4 == 6) {
                        juze_Child.setJuzeName("Хизб 2 (" + i3 + ")");
                    }
                    i3++;
                } else {
                    juze_Child.setJuzeName(parts[i4 - 1]);
                }
                juze_Child.setImage(hisbRubImages[i4 - 1]);
                arrayList2.add(juze_Child);
                juze_Group.setSpisokChildov(arrayList2);
                i4++;
            }
            arrayList.add(juze_Group);
            i++;
            i2 = i3;
        }
        this.explvJuzeChapter.setAdapter(new QuranJuzeExpChapterAdapter(getActivity(), arrayList));
        this.explvJuzeChapter.setOnChildClickListener(this.childClick);
        this.explvJuzeChapter.setOnItemLongClickListener(this.juzeItemlonglistner);
        if (Build.VERSION.SDK_INT >= 21) {
            this.explvJuzeChapter.setNestedScrollingEnabled(true);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.main_quran, menu);
        SearchView searchView = (SearchView) MenuItemCompat.getActionView(menu.findItem(R.id.action_search));
        searchView.setQueryHint("Название Суры");
        searchView.setOnQueryTextListener(this);
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
    public boolean onQueryTextChange(String str) {
        this.adapter.setChapList(filter(this.allItems, str));
        return true;
    }

    private static List<Chapter_item> filter(List<Chapter_item> list, String str) {
        String lowerCase = str.toLowerCase();
        ArrayList arrayList = new ArrayList();
        for (Chapter_item chapter_item : list) {
            String name_AR = chapter_item.getName_AR();
            String lowerCase2 = chapter_item.getName_RU().toLowerCase();
            String lowerCase3 = chapter_item.getName_Trans().toLowerCase();
            if (name_AR.contains(lowerCase) || lowerCase2.contains(lowerCase) || lowerCase3.contains(lowerCase)) {
                arrayList.add(chapter_item);
            }
        }
        return arrayList;
    }

    @Override // androidx.fragment.app.Fragment
    public void onPrepareOptionsMenu(Menu menu) {
        int i;
        this.lastQuranMode = this.sp_Menu.getString(StartQuranMode.LAST_QURAN_MODE_KEY, "ing.galgaev.quran_preferences");
        if (this.lastQuranMode.equals("pref_QuranPapper")) {
            i = R.id.last_mode_page;
        } else if (this.lastQuranMode.equals("pref_Quran_Visual")) {
            i = R.id.last_mode_player;
        } else {
            i = this.lastQuranMode.equals("pref_Quran_Zubri") ? R.id.last_mode_memorize : R.id.last_mode_read;
        }
        menu.findItem(i).setIcon(R.drawable.ic_menu_bookmark_black_24dp);
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        Intent intent = new Intent();
        switch (menuItem.getItemId()) {
            case R.id.item_continue /* 2131296547 */:
                showToastCentre(getResources().getString(R.string.continue_reading));
                break;
            case R.id.item_download /* 2131296550 */:
                Intent intent2 = new Intent();
                intent2.setClass(getActivity(), Frag_box_Download.class).putExtra("openFrag", 1);
                startActivity(intent2);
                break;
            case R.id.item_find /* 2131296557 */:
                QSearchAll.FIND_InAllQURAN();
                getActivity().onSearchRequested();
                break;
            case R.id.item_stars /* 2131296600 */:
                if (getActivity() instanceof MyFragMenuButtomsAction) {
                    FragmentActivity activity = getActivity();
                    getActivity();
                    activity.getSharedPreferences(Common_Page_Activity.COMMON, 0).edit().putInt("starsLastMenuInBox", 1).apply();
                    ((MyFragMenuButtomsAction) getActivity()).showStarsFragment();
                    break;
                }
                break;
            case R.id.last_mode_memorize /* 2131296655 */:
                SharedPreferences sharedPreferences = getActivity().getSharedPreferences("pref_Quran_Zubri", 0);
                int i = sharedPreferences.getInt("lastAya", 1);
                int i2 = sharedPreferences.getInt("lastSura", 1);
                intent.setClass(getActivity(), Q_Naizust.class);
                intent.putExtra("nomerSuri", i2);
                intent.putExtra("nomerAya", i);
                startActivity(intent);
                break;
            case R.id.last_mode_page /* 2131296656 */:
                int i3 = getActivity().getSharedPreferences("pref_QuranPapper", 0).getInt(Q_PaperPage.LAST_PAPPER_QURAN, 1);
                intent.setClass(getActivity(), Q_PaperPage.class);
                intent.putExtra(Q_PaperPage.OPEN_PAGE_QURAN, i3);
                startActivity(intent);
                break;
            case R.id.last_mode_player /* 2131296657 */:
                SharedPreferences sharedPreferences2 = getActivity().getSharedPreferences("pref_Quran_Visual", 0);
                int i4 = sharedPreferences2.getInt("lastAya", 1);
                int i5 = sharedPreferences2.getInt("lastSura", 1);
                intent.setClass(getActivity(), Q_VisualAya.class);
                intent.putExtra("nomerSuri", i5);
                intent.putExtra("nomerAya", i4 - 1);
                startActivity(intent);
                break;
            case R.id.last_mode_read /* 2131296658 */:
                int i6 = this.sp_Menu.getInt("lastAya", 1);
                int i7 = this.sp_Menu.getInt("lastSura", 1);
                intent.setClass(getActivity(), Q_ListMiX.class);
                intent.putExtra("nomerSuri", i7);
                intent.putExtra("nomerAya", i6);
                startActivity(intent);
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void showToastCentre(String str) {
        new VaiToast(getActivity(), str, 48, 100, 0);
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void simpleClick(int i, View view) {
        new StartQuranMode(getActivity(), i + 1, 0);
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void longClick(int i, View view) {
        Bundle bundle = new Bundle();
        bundle.putInt("SuraNumber", i);
        this.dlgGoToAya.setArguments(bundle);
        this.dlgGoToAya.show(getActivity().getSupportFragmentManager(), "dlgGoToAya");
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "QuranFragment onSharedPreferenceChanged  key = " + str);
        if (str.equals(LAST_SURA_QURAN_MODE_KEY)) {
            this.lastSura = this.sp_Menu.getInt(str, 1);
            this.adapter.setLastSura();
            this.adapter.notifyDataSetChanged();
            this.lvMainChapter.scrollToPosition(this.lastSura - 1);
        }
        if (str.equals(StartQuranMode.LAST_QURAN_MODE_KEY)) {
            try {
                getActivity().invalidateOptionsMenu();
            } catch (NullPointerException unused) {
            }
        }
    }
}
