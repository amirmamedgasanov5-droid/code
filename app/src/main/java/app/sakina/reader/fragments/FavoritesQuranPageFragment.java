package app.sakina.reader.fragments;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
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
import app.sakina.reader.MushafPageScreen;
import app.sakina.reader.R;
import app.sakina.reader.adapters.QuranFavoritesExpandableListAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.dialogs.DialogAddFavoriteLegacyForPage;
import app.sakina.reader.dialogs.DialogGoTo;
import app.sakina.reader.models.FavoriteChild;
import app.sakina.reader.models.FavoriteGroup;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;

public class FavoritesQuranPageFragment extends Fragment {
    private QuranFavoritesExpandableListAdapter ExpAdapter;
    private ArrayList<FavoriteGroup> ExpListItems;
    private ExpandableListView ExpandList;
    String comment;
    DialogFragment dlgGoTo;
    TextView head_tv;
    int lastPagePos;
    int pageNumber;
    Set<String> setStarsFromPref;
    SharedPreferences sp_Menu;
    ArrayList<String> editbleArrayStars = new ArrayList<>();
    ExpandableListView.OnGroupClickListener groupClick = new ExpandableListView.OnGroupClickListener() {
        @Override
        public boolean onGroupClick(ExpandableListView expandableListView, View view, int i, long j) {
            FavoritesQuranPageFragment starsQuranPageFragment = FavoritesQuranPageFragment.this;
            starsQuranPageFragment.str_suraNum_z_ayaIndex_COMMENT(starsQuranPageFragment.editbleArrayStars.get(i));
            Intent intent = new Intent();
            intent.setClass(FavoritesQuranPageFragment.this.getActivity(), MushafPageScreen.class);
            intent.putExtra(MushafPageScreen.OPEN_PAGE_QURAN, FavoritesQuranPageFragment.this.pageNumber);
            FavoritesQuranPageFragment.this.startActivity(intent);
            FavoritesQuranPageFragment.this.getActivity().finish();
            return true;
        }
    };
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() {
        @Override
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            return false;
        }
    };

    int reverseNumPager(int i) {
        return (i - 605) * (-1);
    }

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.sp_Menu = getActivity().getSharedPreferences("pref_QuranPapper", 0);
        sPrefLoad();
        this.dlgGoTo = new DialogGoTo();
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_list_expandable, viewGroup, false);
        this.ExpandList = (ExpandableListView) inflate.findViewById(R.id.Stars_exp_list);
        HeaderForELV(layoutInflater);
        this.ExpListItems = sozdaemGrupj();
        this.ExpAdapter = new QuranFavoritesExpandableListAdapter(getActivity(), this.ExpListItems);
        this.ExpandList.setAdapter(this.ExpAdapter);
        this.ExpandList.setOnGroupClickListener(this.groupClick);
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
                intent.setClass(FavoritesQuranPageFragment.this.getActivity(), MushafPageScreen.class);
                intent.putExtra("nomerPage", 100);
                FavoritesQuranPageFragment.this.startActivity(intent);
            }
        });
        this.ExpandList.addHeaderView(inflate);
    }

    public ArrayList<FavoriteGroup> sozdaemGrupj() {
        ArrayList<FavoriteGroup> arrayList = new ArrayList<>();
        Iterator<String> it = this.editbleArrayStars.iterator();
        while (it.hasNext()) {
            str_suraNum_z_ayaIndex_COMMENT(it.next());
            FavoriteGroup stars_Group = new FavoriteGroup();
            stars_Group.setName(m10get_Titleomments());
            ArrayList<FavoriteChild> arrayList2 = new ArrayList<>();
            FavoriteChild stars_Child = new FavoriteChild();
            stars_Child.setSuraNum(this.pageNumber);
            stars_Child.setAyaNum(1);
            stars_Child.setAya("Группа");
            stars_Child.setPerevod("Группа");
            stars_Child.setTafsir("Группа");
            arrayList2.add(stars_Child);
            stars_Group.setSpisokChildov(arrayList2);
            arrayList.add(stars_Group);
        }
        return arrayList;
    }

    public void str_suraNum_z_ayaIndex_COMMENT(String str) {
        this.comment = null;
        int indexOf = str.indexOf("&");
        if (indexOf != -1) {
            this.comment = str.substring(indexOf + 1, str.length());
            str_suraNum_z_ayaIndex(str.substring(0, indexOf));
        } else {
            str_suraNum_z_ayaIndex(str);
        }
    }

    public void str_suraNum_z_ayaIndex(String str) {
        this.pageNumber = Integer.parseInt(str);
    }

    public String m10get_Titleomments() {
        if (this.comment == null) {
            return "Страница " + reverseNumPager(this.pageNumber + 1);
        }
        return "<![CDATA[<font color=\"#914951\">" + this.comment + "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>Страница " + reverseNumPager(this.pageNumber + 1) + "</i></font></small></small>]]>";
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
            this.editbleArrayStars.remove(packedPositionGroup);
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
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putStringSet(DialogAddFavoriteLegacyForPage.SPREF_STARS, new LinkedHashSet(this.editbleArrayStars));
        edit.commit();
    }

    void sPrefLoad() {
        this.setStarsFromPref = this.sp_Menu.getStringSet(DialogAddFavoriteLegacyForPage.SPREF_STARS, new LinkedHashSet());
        this.editbleArrayStars = new ArrayList<>(this.setStarsFromPref);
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
        this.lastPagePos = this.sp_Menu.getInt(MushafPageScreen.LAST_PAPPER_QURAN, 1);
        AppLog.d(BookmarksDb.LOG_TAG, "onResume StarsFrag lastPagePos " + this.lastPagePos);
        this.head_tv.setText(Html.fromHtml("<b>" + reverseNumPager(this.lastPagePos + 1) + "</b> - страница"));
    }
}
