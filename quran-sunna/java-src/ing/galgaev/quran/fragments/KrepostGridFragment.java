package ing.galgaev.quran.fragments;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.GridView;
import android.widget.ListAdapter;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Krepost_Activity;
import ing.galgaev.quran.adapters.KrepostImageAdapter;
import ing.galgaev.quran.saview.VaiToast;

/* loaded from: classes.dex */
public class KrepostGridFragment extends Fragment {
    ArrayAdapter<String> adapter;
    String[] glaviFullName;
    GridView gridview;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.fragments.KrepostGridFragment.1
        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            Intent intent = new Intent();
            intent.setClass(KrepostGridFragment.this.getActivity(), Krepost_Activity.class);
            intent.putExtra("page", KrepostGridFragment.this.pageOpenCorector[KrepostImageAdapter.PIC_TITLES[i * 2] - 1]);
            KrepostGridFragment.this.startActivity(intent);
        }
    };
    AdapterView.OnItemLongClickListener longClick = new AdapterView.OnItemLongClickListener() { // from class: ing.galgaev.quran.fragments.KrepostGridFragment.2
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            KrepostGridFragment.this.showToast(view, i);
            return true;
        }
    };
    int[] pageOpenCorector;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.krepost_grid, viewGroup, false);
        this.pageOpenCorector = getResources().getIntArray(R.array.krepost_pages_corrector);
        this.glaviFullName = getResources().getStringArray(R.array.krepost_chapters);
        this.gridview = (GridView) inflate.findViewById(R.id.grid_Krepost);
        this.gridview.setAdapter((ListAdapter) new KrepostImageAdapter(getActivity()));
        this.gridview.setOnItemLongClickListener(this.longClick);
        this.gridview.setOnItemClickListener(this.itemListener);
        if (Build.VERSION.SDK_INT >= 21) {
            this.gridview.setNestedScrollingEnabled(true);
        }
        return inflate;
    }

    public void showToast(View view, int i) {
        new VaiToast(getActivity(), this.glaviFullName[KrepostImageAdapter.PIC_TITLES[i * 2] - 1], 48, 100);
    }
}
