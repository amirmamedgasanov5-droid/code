package ing.galgaev.quran.fragments;

import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.adapters.CommonListGlaviRecyclerAdapter;
import ing.galgaev.quran.intrface.MyAdapterClickListner;

/* loaded from: classes.dex */
public class CommonListFragment extends Fragment implements MyAdapterClickListner {
    public static final String GLAVI_NAMES = "glavi";
    public static final String ID_RES = "id_res_names";
    String[] glavi;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.fragments.CommonListFragment.1
        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            Intent intent = new Intent();
            intent.setClass(CommonListFragment.this.getActivity(), Common_Page_Activity.class);
            intent.putExtra("page", i);
            intent.putExtra("id_res_names", CommonListFragment.this.resIntAdress);
            intent.putExtra("glavi", CommonListFragment.this.resNamesGlavi);
            CommonListFragment.this.startActivity(intent);
        }
    };
    AdapterView.OnItemLongClickListener itemlonglistner = new AdapterView.OnItemLongClickListener() { // from class: ing.galgaev.quran.fragments.CommonListFragment.2
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            return true;
        }
    };
    int resIntAdress;
    int resNamesGlavi;
    RecyclerView rv;

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void longClick(int i, View view) {
    }

    public static CommonListFragment newInstance(int i, int i2) {
        Bundle bundle = new Bundle();
        bundle.putInt("glavi", i);
        bundle.putInt("id_res_names", i2);
        CommonListFragment commonListFragment = new CommonListFragment();
        commonListFragment.setArguments(bundle);
        return commonListFragment;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.resNamesGlavi = arguments.getInt("glavi");
            this.resIntAdress = arguments.getInt("id_res_names");
            this.glavi = getActivity().getResources().getStringArray(this.resNamesGlavi);
            RecyclerView recyclerView = (RecyclerView) view;
            recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
            recyclerView.setAdapter(new CommonListGlaviRecyclerAdapter(getActivity(), this.glavi, this));
        }
    }

    public void showToast(View view, int i) {
        Toast makeText = Toast.makeText(getActivity().getApplicationContext(), this.glavi[i], 1);
        makeText.setGravity(17, 0, 0);
        makeText.show();
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void simpleClick(int i, View view) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), Common_Page_Activity.class);
        intent.putExtra("page", i);
        intent.putExtra("id_res_names", this.resIntAdress);
        intent.putExtra("glavi", this.resNamesGlavi);
        startActivity(intent);
    }
}
