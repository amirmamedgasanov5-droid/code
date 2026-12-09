package ing.galgaev.quran.fragments;

import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import androidx.fragment.app.ListFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.HadisNaizustListAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayHadis_Zubri;
import ing.galgaev.quran.objects.Counter_Obj;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class HadisNaizustListFragmentOLD extends ListFragment {
    private static final String ID_RES = "id_res_names";
    private static final String PAGE_NUM = "nomer_stranici";
    String[] hadis;
    ArrayList<Counter_Obj> hadisLIST;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.fragments.HadisNaizustListFragmentOLD.1
        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            HadisNaizustListFragmentOLD.this.audioHadisStart(i);
        }
    };
    int pageNum;
    PlayHadis_Zubri play;
    int resIntAdress;

    public static HadisNaizustListFragmentOLD newInstance(int i, int i2) {
        Bundle bundle = new Bundle();
        bundle.putInt("id_res_names", i);
        bundle.putInt(PAGE_NUM, i2);
        HadisNaizustListFragmentOLD hadisNaizustListFragmentOLD = new HadisNaizustListFragmentOLD();
        hadisNaizustListFragmentOLD.setArguments(bundle);
        return hadisNaizustListFragmentOLD;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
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
            Log.d(DB_GBookmarks.LOG_TAG, "ListFragment дал адрес - " + getTag());
            Log.d(DB_GBookmarks.LOG_TAG, "ListFragment дал адрес - " + getTag() + " Pager " + R.id.common_pager);
            HadisNaizustListAdapter hadisNaizustListAdapter = new HadisNaizustListAdapter(getActivity(), this.hadis, this.hadisLIST);
            this.play = new PlayHadis_Zubri(getActivity(), getListView(), hadisNaizustListAdapter, this.pageNum, this.hadisLIST);
            setListAdapter(hadisNaizustListAdapter);
            getListView().setOnItemClickListener(this.itemListener);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void audioHadisStart(int i) {
        this.play.listItemClicked(this.pageNum + 1, i);
    }
}
