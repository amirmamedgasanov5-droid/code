package app.sakina.reader.fragments;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import android.widget.ListView;
import androidx.fragment.app.Fragment;
import app.sakina.reader.R;
import app.sakina.reader.adapters.HadithMemorizeListAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.HadithPlayer;
import app.sakina.reader.models.CounterItem;
import java.util.ArrayList;

public class HadithMemorizeListFragment extends Fragment {
    private static final String ID_RES = "id_res_names";
    private static final String PAGE_NUM = "nomer_stranici";
    String[] hadis;
    ArrayList<CounterItem> hadisLIST;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() {
        @Override
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            HadithMemorizeListFragment.this.play.listItemClicked(HadithMemorizeListFragment.this.pageNum + 1, i);
        }
    };
    AdapterView.OnItemLongClickListener itemLongListener = new AdapterView.OnItemLongClickListener() {
        @Override
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            AppLog.d(BookmarksDb.LOG_TAG, "Догая Позиция= " + i + "   ID = " + j);
            return false;
        }
    };
    int pageNum;
    HadithPlayer play;
    int resIntAdress;

    public static HadithMemorizeListFragment newInstance(int i, int i2) {
        Bundle bundle = new Bundle();
        bundle.putInt("id_res_names", i);
        bundle.putInt(PAGE_NUM, i2);
        HadithMemorizeListFragment hadisNaizustListFragment = new HadithMemorizeListFragment();
        hadisNaizustListFragment.setArguments(bundle);
        return hadisNaizustListFragment;
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.hadis_zubri_main, viewGroup, false);
    }

    @Override
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.resIntAdress = arguments.getInt("id_res_names");
            this.pageNum = arguments.getInt(PAGE_NUM);
            AppLog.d(BookmarksDb.LOG_TAG, "HadisNaizustListFragment лист создан");
            this.hadis = getActivity().getResources().getStringArray(this.resIntAdress);
            this.hadisLIST = new ArrayList<>();
            for (int i = 0; i < this.hadis.length / 3; i++) {
                this.hadisLIST.add(new CounterItem());
            }
            ListView listView = (ListView) view.findViewById(R.id.lvMain);
            AppLog.d(BookmarksDb.LOG_TAG, "StarsNamesFragment дал адрес - " + getTag());
            AppLog.d(BookmarksDb.LOG_TAG, "StarsNamesFragment дал адрес - " + getTag() + " Pager " + R.id.common_pager);
            HadithMemorizeListAdapter hadisNaizustListAdapter = new HadithMemorizeListAdapter(getActivity(), this.hadis, this.hadisLIST);
            this.play = new HadithPlayer(getActivity(), view, hadisNaizustListAdapter, this.pageNum, this.hadisLIST);
            listView.setAdapter((ListAdapter) hadisNaizustListAdapter);
            listView.setOnItemClickListener(this.itemListener);
            listView.setOnItemLongClickListener(this.itemLongListener);
        }
    }
}
