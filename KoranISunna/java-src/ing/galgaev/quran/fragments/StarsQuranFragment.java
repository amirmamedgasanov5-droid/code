package ing.galgaev.quran.fragments;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.text.Html;
import android.view.ContextMenu;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ExpandableListView;
import android.widget.TextView;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranStarsExpListAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.DialogAddStarOldForPage;
import ing.galgaev.quran.dialog.DialogGoTo;
import ing.galgaev.quran.objects.Stars_Child;
import ing.galgaev.quran.objects.Stars_Group;
import java.util.ArrayList;
import java.util.Iterator;

/* loaded from: classes.dex */
public class StarsQuranFragment extends Fragment {
    String Comment;
    private QuranStarsExpListAdapter ExpAdapter;
    private ArrayList<Stars_Group> ExpListItems;
    private ExpandableListView ExpandList;
    int ayaNum;
    DialogFragment dlgGoTo;
    TextView head_tv;
    int lastAyaPos;
    int lastSuraPos;
    KoranResInst rKoran;
    SharedPreferences sp_Menu;
    int suraNum;
    ArrayList<String> arrayStarsFromPref = new ArrayList<>();
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() { // from class: ing.galgaev.quran.fragments.StarsQuranFragment.2
        @Override // android.widget.ExpandableListView.OnChildClickListener
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            StarsQuranFragment starsQuranFragment = StarsQuranFragment.this;
            starsQuranFragment.str_suraNum_z_ayaIndex_COMMENT(starsQuranFragment.arrayStarsFromPref.get(i));
            StarsQuranFragment starsQuranFragment2 = StarsQuranFragment.this;
            starsQuranFragment2.suraNum = starsQuranFragment2.rKoran.getSuraPos();
            StarsQuranFragment starsQuranFragment3 = StarsQuranFragment.this;
            starsQuranFragment3.ayaNum = starsQuranFragment3.rKoran.getAyaIndex();
            Bundle bundle = new Bundle();
            bundle.putInt("SuraNumber", StarsQuranFragment.this.suraNum);
            bundle.putInt("AyaNumber", StarsQuranFragment.this.ayaNum);
            StarsQuranFragment.this.dlgGoTo.setArguments(bundle);
            StarsQuranFragment.this.dlgGoTo.show(StarsQuranFragment.this.getChildFragmentManager(), "dlgGoTo");
            return false;
        }
    };

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        sPrefLoad();
        this.dlgGoTo = new DialogGoTo();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_list_expandable, viewGroup, false);
        this.ExpandList = (ExpandableListView) inflate.findViewById(R.id.Stars_exp_list);
        this.rKoran = KoranResInst.getInstance(getActivity());
        HeaderForELV(layoutInflater);
        this.ExpListItems = sozdaemGrupj();
        this.ExpAdapter = new QuranStarsExpListAdapter(getActivity(), this.ExpListItems);
        this.ExpandList.setAdapter(this.ExpAdapter);
        this.ExpandList.setOnChildClickListener(this.childClick);
        registerForContextMenu(this.ExpandList);
        return inflate;
    }

    private void HeaderForELV(LayoutInflater layoutInflater) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_header_item, (ViewGroup) null);
        this.head_tv = (TextView) inflate.findViewById(R.id.tv_lastpos_Names);
        inflate.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.fragments.StarsQuranFragment.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent();
                intent.setClass(StarsQuranFragment.this.getActivity(), Q_ListMiX.class);
                intent.putExtra("nomerSuri", StarsQuranFragment.this.sp_Menu.getInt("lastSura", 1));
                intent.putExtra("nomerAya", StarsQuranFragment.this.sp_Menu.getInt("lastAya", 1));
                StarsQuranFragment.this.startActivity(intent);
            }
        });
        this.ExpandList.addHeaderView(inflate);
    }

    public ArrayList<Stars_Group> sozdaemGrupj() {
        ArrayList<Stars_Group> arrayList = new ArrayList<>();
        Iterator<String> it = this.arrayStarsFromPref.iterator();
        while (it.hasNext()) {
            str_suraNum_z_ayaIndex_COMMENT(it.next());
            Stars_Group stars_Group = new Stars_Group();
            stars_Group.setName(m9get_omments_Sura_Aya_ChapterNames(this.rKoran.getSuraPos(), this.rKoran.getAyaIndex()));
            ArrayList<Stars_Child> arrayList2 = new ArrayList<>();
            Stars_Child stars_Child = new Stars_Child();
            stars_Child.setSuraNum(this.rKoran.getSuraPos());
            stars_Child.setAyaNum(this.rKoran.getAyaIndex());
            stars_Child.setAya(this.rKoran.getStringARABIC(true));
            stars_Child.setPerevod(this.rKoran.getStringPEREVOD());
            stars_Child.setTafsir(this.rKoran.getStringTAFSIR());
            arrayList2.add(stars_Child);
            stars_Group.setSpisokChildov(arrayList2);
            arrayList.add(stars_Group);
        }
        return arrayList;
    }

    public void str_suraNum_z_ayaIndex_COMMENT(String str) {
        this.Comment = null;
        int indexOf = str.indexOf("&");
        if (indexOf != -1) {
            this.Comment = str.substring(indexOf + 1, str.length());
            str_suraNum_z_ayaIndex(str.substring(0, indexOf));
        } else {
            str_suraNum_z_ayaIndex(str);
        }
    }

    public void str_suraNum_z_ayaIndex(String str) {
        int indexOf = str.indexOf(",");
        this.rKoran.setSuraPos(Integer.parseInt(str.substring(0, indexOf)));
        this.rKoran.setAyaIndex(Integer.parseInt(str.substring(indexOf + 1, str.length())));
    }

    /* renamed from: get_Сomments_Sura_Aya_ChapterNames, reason: contains not printable characters */
    public String m9get_omments_Sura_Aya_ChapterNames(int i, int i2) {
        int i3 = i - 1;
        String str = " : аят " + (i2 + 1);
        if (this.Comment == null) {
            return KoranResInst.getInstance(getActivity()).getSursTitles_Transliteration()[i3] + " - " + KoranResInst.getInstance(getActivity()).getSursTitles_Perevod()[i3] + str;
        }
        return "<![CDATA[<font color=\"#914951\">" + this.Comment + "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>" + KoranResInst.getInstance(getActivity()).getSursTitles_Transliteration()[i3] + " - " + KoranResInst.getInstance(getActivity()).getSursTitles_Perevod()[i3] + str + "</i></font></small></small>]]>";
    }

    @Override // androidx.fragment.app.Fragment, android.view.View.OnCreateContextMenuListener
    public void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
        super.onCreateContextMenu(contextMenu, view, contextMenuInfo);
        getActivity().getMenuInflater().inflate(R.menu.context_menu_q_stars, contextMenu);
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onContextItemSelected(MenuItem menuItem) {
        ExpandableListView.ExpandableListContextMenuInfo expandableListContextMenuInfo = (ExpandableListView.ExpandableListContextMenuInfo) menuItem.getMenuInfo();
        int packedPositionGroup = ExpandableListView.getPackedPositionGroup(expandableListContextMenuInfo.packedPosition);
        int packedPositionChild = ExpandableListView.getPackedPositionChild(expandableListContextMenuInfo.packedPosition);
        Log.d(DB_GBookmarks.LOG_TAG, "Позиция группы = " + packedPositionGroup);
        Log.d(DB_GBookmarks.LOG_TAG, "Позиция дитя = " + packedPositionChild);
        this.ExpListItems.get(packedPositionGroup).getSpisokChildov().get(0);
        if (menuItem.getItemId() == R.id.cntx_menu_stars_delete) {
            this.arrayStarsFromPref.remove(packedPositionGroup);
            zapis();
            this.ExpListItems.remove(packedPositionGroup);
            restartAdapter();
            return true;
        }
        return super.onContextItemSelected(menuItem);
    }

    void restartAdapter() {
        this.ExpAdapter.myRefreshAdapter(this.ExpListItems);
    }

    void zapis() {
        SharedPreferences.Editor edit = PreferenceManager.getDefaultSharedPreferences(getActivity()).edit();
        edit.putInt("Stars_size", this.arrayStarsFromPref.size());
        for (int i = 0; i < this.arrayStarsFromPref.size(); i++) {
            edit.remove(DialogAddStarOldForPage.SPREF_STARS + i);
            edit.putString(DialogAddStarOldForPage.SPREF_STARS + i, this.arrayStarsFromPref.get(i));
        }
        edit.commit();
    }

    void sPrefLoad() {
        this.arrayStarsFromPref.clear();
        int i = this.sp_Menu.getInt("Stars_size", 0);
        for (int i2 = 0; i2 < i; i2++) {
            this.arrayStarsFromPref.add(this.sp_Menu.getString(DialogAddStarOldForPage.SPREF_STARS + i2, null));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsQuranFragment onResume StarsFrag");
        if (this.sp_Menu.getBoolean("keyStarsChanged", false)) {
            SharedPreferences.Editor edit = this.sp_Menu.edit();
            edit.putBoolean("keyStarsChanged", false);
            edit.commit();
            sPrefLoad();
            this.ExpListItems = sozdaemGrupj();
            this.ExpAdapter.myRefreshAdapter(this.ExpListItems);
        }
        this.lastSuraPos = this.sp_Menu.getInt("lastSura", 1);
        this.lastAyaPos = this.sp_Menu.getInt("lastAya", 1);
        Log.d(DB_GBookmarks.LOG_TAG, "onResume StarsFrag lastSuraPos " + this.lastSuraPos);
        this.head_tv.setText(Html.fromHtml("<b>" + KoranResInst.getInstance(getActivity()).getSursTitles_Transliteration()[this.lastSuraPos - 1] + "</b> - " + KoranResInst.getInstance(getActivity()).getSursTitles_Perevod()[this.lastSuraPos - 1] + " : <small>аят</small> <b>" + (this.lastAyaPos + 1) + "</b>"));
    }
}
