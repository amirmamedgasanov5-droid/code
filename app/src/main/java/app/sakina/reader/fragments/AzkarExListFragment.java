package app.sakina.reader.fragments;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ExpandableListView;
import androidx.fragment.app.Fragment;
import app.sakina.reader.R;
import app.sakina.reader.screens.AzkarActivity;
import app.sakina.reader.adapters.AzkarAddDuaAdapter;
import app.sakina.reader.adapters.AzkarExpandableListAdapter;
import app.sakina.reader.widgets.ToastBar;
import java.util.ArrayList;

public class AzkarExListFragment extends Fragment {
    private AzkarExpandableListAdapter adapter;
    String[] glaviFullName;
    ExpandableListView listView;
    int[] pageCorector;
    int[] childsPOS_ID = {R.array.kr_utro_vecher, R.array.kr_dom_semia, R.array.kr_eda_pitie, R.array.kr_radost_bespokoistvo, R.array.kr_putishesvie, R.array.kr_namaz, R.array.kr_molba, R.array.kr_hadzh_umra, R.array.kr_pravila, R.array.kr_priroda, R.array.kr_bolezn_smert, R.array.kr_add_more};
    ExpandableListView.OnGroupClickListener groupClick = new ExpandableListView.OnGroupClickListener() {
        @Override
        public boolean onGroupClick(ExpandableListView expandableListView, View view, int i, long j) {
            if (i != AzkarExListFragment.this.childsPOS_ID.length - 1) {
                return false;
            }
            AzkarAddDuaAdapter.openAzkarMoreMiniList(AzkarExListFragment.this.getActivity());
            return true;
        }
    };
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() {
        @Override
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            int[] intArray = AzkarExListFragment.this.getResources().getIntArray(AzkarExListFragment.this.childsPOS_ID[i]);
            Intent intent = new Intent();
            intent.setClass(AzkarExListFragment.this.getActivity(), AzkarActivity.class);
            intent.putExtra("page", AzkarExListFragment.this.pageCorector[intArray[i2] - 1]);
            AzkarExListFragment.this.startActivity(intent);
            return false;
        }
    };
    AdapterView.OnItemLongClickListener longClick = new AdapterView.OnItemLongClickListener() {
        @Override
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            int packedPositionType = ExpandableListView.getPackedPositionType(j);
            if (packedPositionType != 1) {
                if (packedPositionType != 0) {
                    return false;
                }
                ExpandableListView.getPackedPositionGroup(j);
                return true;
            }
            int packedPositionChild = ExpandableListView.getPackedPositionChild(j);
            AzkarExListFragment.this.showToast(view, AzkarExListFragment.this.getResources().getIntArray(AzkarExListFragment.this.childsPOS_ID[ExpandableListView.getPackedPositionGroup(j)])[packedPositionChild] - 1);
            return true;
        }
    };

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.krepost_list_expandable, viewGroup, false);
        this.listView = (ExpandableListView) inflate.findViewById(R.id.listExpan_Krepost);
        String[] stringArray = getResources().getStringArray(R.array.krepost_exList_groups);
        ArrayList arrayList = new ArrayList();
        new ArrayList();
        this.pageCorector = getResources().getIntArray(R.array.krepost_pages_corrector);
        this.glaviFullName = getResources().getStringArray(R.array.krepost_chapters);
        for (int i = 1; i <= stringArray.length; i++) {
            ArrayList arrayList2 = new ArrayList();
            int[] intArray = getResources().getIntArray(this.childsPOS_ID[i - 1]);
            for (int i2 = 1; i2 <= intArray.length; i2++) {
                if (intArray.length > 0) {
                    arrayList2.add(Integer.valueOf(intArray[i2 - 1]));
                }
            }
            arrayList.add(arrayList2);
        }
        this.adapter = new AzkarExpandableListAdapter(getActivity(), arrayList, stringArray);
        this.listView.setAdapter(this.adapter);
        this.listView.setOnGroupClickListener(this.groupClick);
        this.listView.setOnChildClickListener(this.childClick);
        this.listView.setOnItemLongClickListener(this.longClick);
        this.listView.setGroupIndicator(null);
        if (Build.VERSION.SDK_INT >= 21) {
            this.listView.setNestedScrollingEnabled(true);
        }
        return inflate;
    }

    public void showToast(View view, int i) {
        new ToastBar(getActivity(), this.glaviFullName[i], 80, 1000);
    }
}
