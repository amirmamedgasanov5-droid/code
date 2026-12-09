package ing.galgaev.quran.fragments;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.KrepostAllListAdapter;
import ing.galgaev.quran.common.StartQuranMode;

/* loaded from: classes.dex */
public class KrepostAllListFragment extends Fragment {
    public static KrepostAllListFragment newInstance(String str) {
        Bundle bundle = new Bundle();
        bundle.putString(StartQuranMode.WHAT_QURAN_KEY, str);
        KrepostAllListFragment krepostAllListFragment = new KrepostAllListFragment();
        krepostAllListFragment.setArguments(bundle);
        return krepostAllListFragment;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        Bundle arguments = getArguments();
        String string = arguments != null ? arguments.getString(StartQuranMode.WHAT_QURAN_KEY) : "pref_Krepost";
        RecyclerView recyclerView = (RecyclerView) view;
        recyclerView.setLayoutManager(new LinearLayoutManager(view.getContext()));
        recyclerView.setAdapter(new KrepostAllListAdapter(getActivity(), string));
    }
}
