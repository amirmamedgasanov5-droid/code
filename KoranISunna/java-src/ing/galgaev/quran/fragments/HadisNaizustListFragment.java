package ing.galgaev.quran.fragments;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import android.widget.ListView;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.HadisNaizustListAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayHadis_Zubri;
import ing.galgaev.quran.objects.Counter_Obj;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class HadisNaizustListFragment extends Fragment {
    private static final String ID_RES = "id_res_names";
    private static final String PAGE_NUM = "nomer_stranici";
    String[] hadis;
    ArrayList<Counter_Obj> hadisLIST;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.fragments.HadisNaizustListFragment.1
        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            HadisNaizustListFragment.this.play.listItemClicked(HadisNaizustListFragment.this.pageNum + 1, i);
        }
    };
    AdapterView.OnItemLongClickListener itemLongListener = new AdapterView.OnItemLongClickListener() { // from class: ing.galgaev.quran.fragments.HadisNaizustListFragment.2
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            Log.d(DB_GBookmarks.LOG_TAG, "Догая Позиция= " + i + "   ID = " + j);
            return false;
        }
    };
    int pageNum;
    PlayHadis_Zubri play;
    int resIntAdress;

    public static HadisNaizustListFragment newInstance(int i, int i2) {
        Bundle bundle = new Bundle();
        bundle.putInt("id_res_names", i);
        bundle.putInt(PAGE_NUM, i2);
        HadisNaizustListFragment hadisNaizustListFragment = new HadisNaizustListFragment();
        hadisNaizustListFragment.setArguments(bundle);
        return hadisNaizustListFragment;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.hadis_zubri_main, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.resIntAdress = arguments.getInt("id_res_names");
            this.pageNum = arguments.getInt(PAGE_NUM);
            Log.d(DB_GBookmarks.LOG_TAG, "HadisNaizustListFragment лист создан");
            this.hadis = getActivity().getResources().getStringArray(this.resIntAdress);
            this.hadisLIST = new ArrayList<>();
            for (int i = 0; i < this.hadis.length / 3; i++) {
                this.hadisLIST.add(new Counter_Obj());
            }
            ListView listView = (ListView) view.findViewById(R.id.lvMain);
            Log.d(DB_GBookmarks.LOG_TAG, "StarsNamesFragment дал адрес - " + getTag());
            Log.d(DB_GBookmarks.LOG_TAG, "StarsNamesFragment дал адрес - " + getTag() + " Pager " + R.id.common_pager);
            HadisNaizustListAdapter hadisNaizustListAdapter = new HadisNaizustListAdapter(getActivity(), this.hadis, this.hadisLIST);
            this.play = new PlayHadis_Zubri(getActivity(), view, hadisNaizustListAdapter, this.pageNum, this.hadisLIST);
            listView.setAdapter((ListAdapter) hadisNaizustListAdapter);
            listView.setOnItemClickListener(this.itemListener);
            listView.setOnItemLongClickListener(this.itemLongListener);
        }
    }
}
