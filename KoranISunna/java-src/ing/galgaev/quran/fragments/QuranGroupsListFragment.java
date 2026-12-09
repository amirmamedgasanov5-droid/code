package ing.galgaev.quran.fragments;

import android.os.Bundle;
import android.os.Parcelable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranGBookmarksRecyclerAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.intrface.BookmarksTransDataInterface;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.objects.Counter_Obj;
import ing.galgaev.quran.objects.Stars_Child;
import ing.galgaev.quran.objects.Stars_Group;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class QuranGroupsListFragment extends Fragment implements MyAdapterClickListner {
    private static final String ARRAY_LIST_CONTER = "arrlist_Counter";
    private static final String ARRAY_LIST_GROUPS = "arrlist_Groups";
    private static final String LIST_ELEMENT = "nomer_lvElementa";
    private static final String PAGE_NUM = "nomer_stranici";
    public static boolean isFirstStart = true;
    public static boolean isStartAdapterRefresh = false;
    public QuranGBookmarksRecyclerAdapter adapter;
    ArrayList<Stars_Group> allGroupsList;
    ArrayList<Counter_Obj> ayaConterArray;
    List<Stars_Child> deti;
    private int elementNum;
    LinearLayoutManager llManager;
    Stars_Group oneGroup;
    private int pageNum;
    private RecyclerView rvList;
    private Parcelable state;

    public static QuranGroupsListFragment newInstance(ArrayList<Stars_Group> arrayList, ArrayList<Counter_Obj> arrayList2, int i, int i2) {
        Bundle bundle = new Bundle();
        bundle.putParcelableArrayList(ARRAY_LIST_GROUPS, arrayList);
        bundle.putParcelableArrayList(ARRAY_LIST_CONTER, arrayList2);
        bundle.putInt(PAGE_NUM, i);
        if (isFirstStart) {
            bundle.putInt(LIST_ELEMENT, i2);
            isFirstStart = false;
        }
        QuranGroupsListFragment quranGroupsListFragment = new QuranGroupsListFragment();
        quranGroupsListFragment.setArguments(bundle);
        return quranGroupsListFragment;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.quran_groups_recycle_content, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.allGroupsList = arguments.getParcelableArrayList(ARRAY_LIST_GROUPS);
            this.ayaConterArray = arguments.getParcelableArrayList(ARRAY_LIST_CONTER);
            this.pageNum = arguments.getInt(PAGE_NUM);
            this.elementNum = arguments.getInt(LIST_ELEMENT, -1);
            view.setTag("myQGroupPage" + this.pageNum);
            this.oneGroup = this.allGroupsList.get(this.pageNum);
            this.deti = this.oneGroup.getSpisokChildov();
            if (this.deti.size() > 0) {
                Log.d(DB_GBookmarks.LOG_TAG, "Tag, Сура:Аят= " + this.deti.get(0).getSuraNum() + UtilsTime.PROBEL + this.deti.get(0).getAyaNum());
            }
            this.rvList = (RecyclerView) view.findViewById(R.id.recyclerView);
            setupRecyclerView(this.rvList);
        }
    }

    private void setupRecyclerView(RecyclerView recyclerView) {
        this.llManager = new LinearLayoutManager(recyclerView.getContext());
        recyclerView.setLayoutManager(this.llManager);
        this.adapter = new QuranGBookmarksRecyclerAdapter(getActivity(), this, this.oneGroup, this.ayaConterArray);
        recyclerView.setAdapter(this.adapter);
        int i = this.elementNum;
        if (i != -1) {
            this.llManager.scrollToPositionWithOffset(i, 0);
            this.elementNum = -1;
        }
    }

    public void refresh_CURRENT_Page() {
        Log.d(DB_GBookmarks.LOG_TAG, "Обновление видемого фрагмента с recyclerView");
        this.state = this.llManager.onSaveInstanceState();
        setupRecyclerView(this.rvList);
        this.llManager.onRestoreInstanceState(this.state);
    }

    public void refreshContent(Stars_Group stars_Group, ArrayList<Counter_Obj> arrayList) {
        Log.d(DB_GBookmarks.LOG_TAG, "Обновление контент данных для адаптера");
        this.oneGroup = stars_Group;
        this.deti = stars_Group.getSpisokChildov();
        this.ayaConterArray = arrayList;
        QuranGBookmarksRecyclerAdapter quranGBookmarksRecyclerAdapter = this.adapter;
        if (quranGBookmarksRecyclerAdapter != null) {
            quranGBookmarksRecyclerAdapter.refreshAdapter(stars_Group, arrayList);
            this.adapter.notifyDataSetChanged();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void simpleClick(int i, View view) {
        if (view.getId() == R.id.iv_menu) {
            ((BookmarksTransDataInterface) getActivity()).editDBaction(i);
        } else {
            ((BookmarksTransDataInterface) getActivity()).simleToch(this.pageNum, i);
        }
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void longClick(int i, View view) {
        ((BookmarksTransDataInterface) getActivity()).longToch(i);
    }

    public void setCounter(int i) {
        QuranGBookmarksRecyclerAdapter quranGBookmarksRecyclerAdapter = this.adapter;
        if (quranGBookmarksRecyclerAdapter != null) {
            quranGBookmarksRecyclerAdapter.notifyItemChanged(i);
        }
    }

    public void setAllCounter() {
        this.adapter.notifyDataSetChanged();
    }

    public void refreshCounter(ArrayList<Counter_Obj> arrayList) {
        this.ayaConterArray = arrayList;
    }

    public void scrolLV(int i) {
        this.llManager.scrollToPositionWithOffset(i, 20);
    }
}
