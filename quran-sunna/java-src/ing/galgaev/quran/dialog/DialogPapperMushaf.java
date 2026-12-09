package ing.galgaev.quran.dialog;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.DialogFragment;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.Q_PaperPage;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.PapperMushafChooseRecyclerAdapter;
import ing.galgaev.quran.saview.VaiToast;

/* loaded from: classes.dex */
public class DialogPapperMushaf extends DialogFragment implements PapperMushafChooseRecyclerAdapter.ItemClickListener {
    private PapperMushafChooseRecyclerAdapter adapter;
    private int[] data = {R.drawable.krep_svg_quran, R.drawable.krep_svg_quran, R.drawable.krep_svg_quran, R.drawable.krep_svg_quran, R.drawable.krep_svg_quran, R.drawable.krep_svg_quran};
    private SharedPreferences sPref;
    String[] titles;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle(getString(R.string.menu_item_change_mushaf));
        this.titles = getActivity().getResources().getStringArray(R.array.page_mushaf_choose);
        View inflate = layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        RecyclerView recyclerView = (RecyclerView) inflate.findViewById(R.id.recyclerview);
        recyclerView.setLayoutManager(new GridLayoutManager(getActivity(), 3));
        this.adapter = new PapperMushafChooseRecyclerAdapter(getActivity(), this.data, this.titles);
        this.adapter.setClickListener(this);
        recyclerView.setAdapter(this.adapter);
        this.sPref = getActivity().getSharedPreferences("pref_QuranPapper", 0);
        return inflate;
    }

    @Override // ing.galgaev.quran.adapters.PapperMushafChooseRecyclerAdapter.ItemClickListener
    public void onItemClick(View view, int i) {
        this.sPref.edit().putInt(Q_PaperPage.PAPPER_QURAN_MUSHAF_KEY, i + 1).apply();
        showToast(this.titles[i]);
    }

    public void showToast(String str) {
        new VaiToast(getActivity(), str, 17, 100, 0);
    }
}
