package app.sakina.reader.fragments;

import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import androidx.fragment.app.ListFragment;
import app.sakina.reader.R;
import app.sakina.reader.adapters.HadithMemorizeListAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.HadithPlayer;
import app.sakina.reader.models.CounterItem;
import java.util.ArrayList;

public class HadithMemorizeListFragmentLegacy extends ListFragment {
    private static final String ID_RES = "id_res_names";
    private static final String PAGE_NUM = "nomer_stranici";
    String[] hadis;
    ArrayList<CounterItem> hadisLIST;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() {
        @Override
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            HadithMemorizeListFragmentLegacy.this.audioHadisStart(i);
        }
    };
    int pageNum;
    HadithPlayer play;
    int resIntAdress;

    public static HadithMemorizeListFragmentLegacy newInstance(int i, int i2) {
        Bundle bundle = new Bundle();
        bundle.putInt("id_res_names", i);
        bundle.putInt(PAGE_NUM, i2);
        HadithMemorizeListFragmentLegacy hadisNaizustListFragmentOLD = new HadithMemorizeListFragmentLegacy();
        hadisNaizustListFragmentOLD.setArguments(bundle);
        return hadisNaizustListFragmentOLD;
    }

    @Override
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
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
            AppLog.d(BookmarksDb.LOG_TAG, "ListFragment дал адрес - " + getTag());
            AppLog.d(BookmarksDb.LOG_TAG, "ListFragment дал адрес - " + getTag() + " Pager " + R.id.common_pager);
            HadithMemorizeListAdapter hadisNaizustListAdapter = new HadithMemorizeListAdapter(getActivity(), this.hadis, this.hadisLIST);
            this.play = new HadithPlayer(getActivity(), getListView(), hadisNaizustListAdapter, this.pageNum, this.hadisLIST);
            setListAdapter(hadisNaizustListAdapter);
            getListView().setOnItemClickListener(this.itemListener);
        }
    }

    public void audioHadisStart(int i) {
        this.play.listItemClicked(this.pageNum + 1, i);
    }
}
