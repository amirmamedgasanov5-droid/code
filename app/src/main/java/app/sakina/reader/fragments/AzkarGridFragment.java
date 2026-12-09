package app.sakina.reader.fragments;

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
import app.sakina.reader.R;
import app.sakina.reader.screens.AzkarActivity;
import app.sakina.reader.adapters.AzkarImageAdapter;
import app.sakina.reader.widgets.ToastBar;

public class AzkarGridFragment extends Fragment {
    ArrayAdapter<String> adapter;
    String[] glaviFullName;
    GridView gridview;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() {
        @Override
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            Intent intent = new Intent();
            intent.setClass(AzkarGridFragment.this.getActivity(), AzkarActivity.class);
            intent.putExtra("page", AzkarGridFragment.this.pageOpenCorector[AzkarImageAdapter.PIC_TITLES[i * 2] - 1]);
            AzkarGridFragment.this.startActivity(intent);
        }
    };
    AdapterView.OnItemLongClickListener longClick = new AdapterView.OnItemLongClickListener() {
        @Override
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            AzkarGridFragment.this.showToast(view, i);
            return true;
        }
    };
    int[] pageOpenCorector;

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.krepost_grid, viewGroup, false);
        this.pageOpenCorector = getResources().getIntArray(R.array.krepost_pages_corrector);
        this.glaviFullName = getResources().getStringArray(R.array.krepost_chapters);
        this.gridview = (GridView) inflate.findViewById(R.id.grid_Krepost);
        this.gridview.setAdapter((ListAdapter) new AzkarImageAdapter(getActivity()));
        this.gridview.setOnItemLongClickListener(this.longClick);
        this.gridview.setOnItemClickListener(this.itemListener);
        if (Build.VERSION.SDK_INT >= 21) {
            this.gridview.setNestedScrollingEnabled(true);
        }
        return inflate;
    }

    public void showToast(View view, int i) {
        new ToastBar(getActivity(), this.glaviFullName[AzkarImageAdapter.PIC_TITLES[i * 2] - 1], 48, 100);
    }
}
