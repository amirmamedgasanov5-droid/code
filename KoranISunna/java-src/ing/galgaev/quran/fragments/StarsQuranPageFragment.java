package ing.galgaev.quran.fragments;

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
import ing.galgaev.quran.Q_PaperPage;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranStarsExpListAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.DialogAddStarOldForPage;
import ing.galgaev.quran.dialog.DialogGoTo;
import ing.galgaev.quran.objects.Stars_Child;
import ing.galgaev.quran.objects.Stars_Group;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;

/* loaded from: classes.dex */
public class StarsQuranPageFragment extends Fragment {
    private QuranStarsExpListAdapter ExpAdapter;
    private ArrayList<Stars_Group> ExpListItems;
    private ExpandableListView ExpandList;
    String comment;
    DialogFragment dlgGoTo;
    TextView head_tv;
    int lastPagePos;
    int pageNumber;
    Set<String> setStarsFromPref;
    SharedPreferences sp_Menu;
    ArrayList<String> editbleArrayStars = new ArrayList<>();
    ExpandableListView.OnGroupClickListener groupClick = new ExpandableListView.OnGroupClickListener() { // from class: ing.galgaev.quran.fragments.StarsQuranPageFragment.2
        @Override // android.widget.ExpandableListView.OnGroupClickListener
        public boolean onGroupClick(ExpandableListView expandableListView, View view, int i, long j) {
            StarsQuranPageFragment starsQuranPageFragment = StarsQuranPageFragment.this;
            starsQuranPageFragment.str_suraNum_z_ayaIndex_COMMENT(starsQuranPageFragment.editbleArrayStars.get(i));
            Intent intent = new Intent();
            intent.setClass(StarsQuranPageFragment.this.getActivity(), Q_PaperPage.class);
            intent.putExtra(Q_PaperPage.OPEN_PAGE_QURAN, StarsQuranPageFragment.this.pageNumber);
            StarsQuranPageFragment.this.startActivity(intent);
            StarsQuranPageFragment.this.getActivity().finish();
            return true;
        }
    };
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() { // from class: ing.galgaev.quran.fragments.StarsQuranPageFragment.3
        @Override // android.widget.ExpandableListView.OnChildClickListener
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            return false;
        }
    };

    int reverseNumPager(int i) {
        return (i - 605) * (-1);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.sp_Menu = getActivity().getSharedPreferences("pref_QuranPapper", 0);
        sPrefLoad();
        this.dlgGoTo = new DialogGoTo();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_list_expandable, viewGroup, false);
        this.ExpandList = (ExpandableListView) inflate.findViewById(R.id.Stars_exp_list);
        HeaderForELV(layoutInflater);
        this.ExpListItems = sozdaemGrupj();
        this.ExpAdapter = new QuranStarsExpListAdapter(getActivity(), this.ExpListItems);
        this.ExpandList.setAdapter(this.ExpAdapter);
        this.ExpandList.setOnGroupClickListener(this.groupClick);
        registerForContextMenu(this.ExpandList);
        return inflate;
    }

    private void HeaderForELV(LayoutInflater layoutInflater) {
        View inflate = layoutInflater.inflate(R.layout.stars_quran_header_item, (ViewGroup) null);
        this.head_tv = (TextView) inflate.findViewById(R.id.tv_lastpos_Names);
        inflate.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.fragments.StarsQuranPageFragment.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent();
                intent.setClass(StarsQuranPageFragment.this.getActivity(), Q_PaperPage.class);
                intent.putExtra("nomerPage", 100);
                StarsQuranPageFragment.this.startActivity(intent);
            }
        });
        this.ExpandList.addHeaderView(inflate);
    }

    public ArrayList<Stars_Group> sozdaemGrupj() {
        ArrayList<Stars_Group> arrayList = new ArrayList<>();
        Iterator<String> it = this.editbleArrayStars.iterator();
        while (it.hasNext()) {
            str_suraNum_z_ayaIndex_COMMENT(it.next());
            Stars_Group stars_Group = new Stars_Group();
            stars_Group.setName(m10get_Titleomments());
            ArrayList<Stars_Child> arrayList2 = new ArrayList<>();
            Stars_Child stars_Child = new Stars_Child();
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

    /* renamed from: get_TitleСomments, reason: contains not printable characters */
    public String m10get_Titleomments() {
        if (this.comment == null) {
            return "Страница " + reverseNumPager(this.pageNumber + 1);
        }
        return "<![CDATA[<font color=\"#914951\">" + this.comment + "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>Страница " + reverseNumPager(this.pageNumber + 1) + "</i></font></small></small>]]>";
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
        edit.putStringSet(DialogAddStarOldForPage.SPREF_STARS, new LinkedHashSet(this.editbleArrayStars));
        edit.commit();
    }

    void sPrefLoad() {
        this.setStarsFromPref = this.sp_Menu.getStringSet(DialogAddStarOldForPage.SPREF_STARS, new LinkedHashSet());
        this.editbleArrayStars = new ArrayList<>(this.setStarsFromPref);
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
        this.lastPagePos = this.sp_Menu.getInt(Q_PaperPage.LAST_PAPPER_QURAN, 1);
        Log.d(DB_GBookmarks.LOG_TAG, "onResume StarsFrag lastPagePos " + this.lastPagePos);
        this.head_tv.setText(Html.fromHtml("<b>" + reverseNumPager(this.lastPagePos + 1) + "</b> - страница"));
    }
}
