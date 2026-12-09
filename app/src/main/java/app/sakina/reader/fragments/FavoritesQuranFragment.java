package app.sakina.reader.fragments;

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
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.R;
import app.sakina.reader.adapters.QuranFavoritesExpandableListAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.dialogs.DialogAddFavoriteLegacyForPage;
import app.sakina.reader.dialogs.DialogGoTo;
import app.sakina.reader.models.FavoriteChild;
import app.sakina.reader.models.FavoriteGroup;
import java.util.ArrayList;
import java.util.Iterator;

public class FavoritesQuranFragment extends Fragment {
    String Comment;
    private QuranFavoritesExpandableListAdapter ExpAdapter;
    private ArrayList<FavoriteGroup> ExpListItems;
    private ExpandableListView ExpandList;
    int ayaNum;
    DialogFragment dlgGoTo;
    TextView head_tv;
    int lastAyaPos;
    int lastSuraPos;
    QuranTextProvider rKoran;
    SharedPreferences sp_Menu;
    int suraNum;
    ArrayList<String> arrayStarsFromPref = new ArrayList<>();
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() {
        @Override
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            FavoritesQuranFragment starsQuranFragment = FavoritesQuranFragment.this;
            starsQuranFragment.str_suraNum_z_ayaIndex_COMMENT(starsQuranFragment.arrayStarsFromPref.get(i));
            FavoritesQuranFragment starsQuranFragment2 = FavoritesQuranFragment.this;
            starsQuranFragment2.suraNum = starsQuranFragment2.rKoran.getSuraPos();
            FavoritesQuranFragment starsQuranFragment3 = FavoritesQuranFragment.this;
            starsQuranFragment3.ayaNum = starsQuranFragment3.rKoran.getAyaIndex();
            Bundle bundle = new Bundle();
            bundle.putInt("SuraNumber", FavoritesQuranFragment.this.suraNum);
            bundle.putInt("AyaNumber", FavoritesQuranFragment.this.ayaNum);
            FavoritesQuranFragment.this.dlgGoTo.setArguments(bundle);
            FavoritesQuranFragment.this.dlgGoTo.show(FavoritesQuranFragment.this.getChildFragmentManager(), "dlgGoTo");
            return false;
        }
    };

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        sPrefLoad();
        this.dlgGoTo = new DialogGoTo();
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_list_expandable, viewGroup, false);
        this.ExpandList = (ExpandableListView) inflate.findViewById(R.id.Stars_exp_list);
        this.rKoran = QuranTextProvider.getInstance(getActivity());
        HeaderForELV(layoutInflater);
        this.ExpListItems = sozdaemGrupj();
        this.ExpAdapter = new QuranFavoritesExpandableListAdapter(getActivity(), this.ExpListItems);
        this.ExpandList.setAdapter(this.ExpAdapter);
        this.ExpandList.setOnChildClickListener(this.childClick);
        registerForContextMenu(this.ExpandList);
        return inflate;
    }

    private void HeaderForELV(LayoutInflater layoutInflater) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_header_item, (ViewGroup) null);
        this.head_tv = (TextView) inflate.findViewById(R.id.tv_lastpos_Names);
        inflate.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                Intent intent = new Intent();
                intent.setClass(FavoritesQuranFragment.this.getActivity(), SurahListScreen.class);
                intent.putExtra("nomerSuri", FavoritesQuranFragment.this.sp_Menu.getInt("lastSura", 1));
                intent.putExtra("nomerAya", FavoritesQuranFragment.this.sp_Menu.getInt("lastAya", 1));
                FavoritesQuranFragment.this.startActivity(intent);
            }
        });
        this.ExpandList.addHeaderView(inflate);
    }

    public ArrayList<FavoriteGroup> sozdaemGrupj() {
        ArrayList<FavoriteGroup> arrayList = new ArrayList<>();
        Iterator<String> it = this.arrayStarsFromPref.iterator();
        while (it.hasNext()) {
            str_suraNum_z_ayaIndex_COMMENT(it.next());
            FavoriteGroup stars_Group = new FavoriteGroup();
            stars_Group.setName(m9get_omments_Sura_Aya_ChapterNames(this.rKoran.getSuraPos(), this.rKoran.getAyaIndex()));
            ArrayList<FavoriteChild> arrayList2 = new ArrayList<>();
            FavoriteChild stars_Child = new FavoriteChild();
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

    public String m9get_omments_Sura_Aya_ChapterNames(int i, int i2) {
        int i3 = i - 1;
        String str = " : аят " + (i2 + 1);
        if (this.Comment == null) {
            return QuranTextProvider.getInstance(getActivity()).getSursTitles_Transliteration()[i3] + " - " + QuranTextProvider.getInstance(getActivity()).getSursTitles_Perevod()[i3] + str;
        }
        return "<![CDATA[<font color=\"#914951\">" + this.Comment + "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>" + QuranTextProvider.getInstance(getActivity()).getSursTitles_Transliteration()[i3] + " - " + QuranTextProvider.getInstance(getActivity()).getSursTitles_Perevod()[i3] + str + "</i></font></small></small>]]>";
    }

    @Override
    public void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
        super.onCreateContextMenu(contextMenu, view, contextMenuInfo);
        getActivity().getMenuInflater().inflate(R.menu.context_menu_q_stars, contextMenu);
    }

    @Override
    public boolean onContextItemSelected(MenuItem menuItem) {
        ExpandableListView.ExpandableListContextMenuInfo expandableListContextMenuInfo = (ExpandableListView.ExpandableListContextMenuInfo) menuItem.getMenuInfo();
        int packedPositionGroup = ExpandableListView.getPackedPositionGroup(expandableListContextMenuInfo.packedPosition);
        int packedPositionChild = ExpandableListView.getPackedPositionChild(expandableListContextMenuInfo.packedPosition);
        AppLog.d(BookmarksDb.LOG_TAG, "Позиция группы = " + packedPositionGroup);
        AppLog.d(BookmarksDb.LOG_TAG, "Позиция дитя = " + packedPositionChild);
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
            edit.remove(DialogAddFavoriteLegacyForPage.SPREF_STARS + i);
            edit.putString(DialogAddFavoriteLegacyForPage.SPREF_STARS + i, this.arrayStarsFromPref.get(i));
        }
        edit.commit();
    }

    void sPrefLoad() {
        this.arrayStarsFromPref.clear();
        int i = this.sp_Menu.getInt("Stars_size", 0);
        for (int i2 = 0; i2 < i; i2++) {
            this.arrayStarsFromPref.add(this.sp_Menu.getString(DialogAddFavoriteLegacyForPage.SPREF_STARS + i2, null));
        }
    }

    @Override
    public void onResume() {
        super.onResume();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsQuranFragment onResume StarsFrag");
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
        AppLog.d(BookmarksDb.LOG_TAG, "onResume StarsFrag lastSuraPos " + this.lastSuraPos);
        this.head_tv.setText(Html.fromHtml("<b>" + QuranTextProvider.getInstance(getActivity()).getSursTitles_Transliteration()[this.lastSuraPos - 1] + "</b> - " + QuranTextProvider.getInstance(getActivity()).getSursTitles_Perevod()[this.lastSuraPos - 1] + " : <small>аят</small> <b>" + (this.lastAyaPos + 1) + "</b>"));
    }
}
