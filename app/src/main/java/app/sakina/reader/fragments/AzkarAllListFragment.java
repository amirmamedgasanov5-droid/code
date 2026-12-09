package app.sakina.reader.fragments;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.R;
import app.sakina.reader.adapters.AzkarAllListAdapter;
import app.sakina.reader.core.StartQuranMode;

public class AzkarAllListFragment extends Fragment {
    public static AzkarAllListFragment newInstance(String str) {
        Bundle bundle = new Bundle();
        bundle.putString(StartQuranMode.WHAT_QURAN_KEY, str);
        AzkarAllListFragment krepostAllListFragment = new AzkarAllListFragment();
        krepostAllListFragment.setArguments(bundle);
        return krepostAllListFragment;
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
    }

    @Override
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        Bundle arguments = getArguments();
        String string = arguments != null ? arguments.getString(StartQuranMode.WHAT_QURAN_KEY) : "pref_Krepost";
        RecyclerView recyclerView = (RecyclerView) view;
        recyclerView.setLayoutManager(new LinearLayoutManager(view.getContext()));
        recyclerView.setAdapter(new AzkarAllListAdapter(getActivity(), string));
    }
}
