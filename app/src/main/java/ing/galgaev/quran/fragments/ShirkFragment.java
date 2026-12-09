package ing.galgaev.quran.fragments;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import android.widget.Toast;
import androidx.fragment.app.ListFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.adapters.CommonListGlaviEffAdapter;

/* loaded from: classes.dex */
public class ShirkFragment extends ListFragment {
    String[] glavi;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.fragments.ShirkFragment.1
        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            Intent intent = new Intent();
            intent.setClass(ShirkFragment.this.getActivity(), Common_Page_Activity.class);
            intent.putExtra("page", i);
            ShirkFragment.this.startActivity(intent);
        }
    };
    AdapterView.OnItemLongClickListener itemlonglistner = new AdapterView.OnItemLongClickListener() { // from class: ing.galgaev.quran.fragments.ShirkFragment.2
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            ShirkFragment shirkFragment = ShirkFragment.this;
            shirkFragment.showToast(shirkFragment.getListView(), i);
            return true;
        }
    };

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        this.glavi = getResources().getStringArray(R.array.shirk_chap);
        setListAdapter(new CommonListGlaviEffAdapter(getActivity(), this.glavi));
        getListView().setOnItemClickListener(this.itemListener);
        getListView().setOnItemLongClickListener(this.itemlonglistner);
    }

    public void showToast(View view, int i) {
        Toast makeText = Toast.makeText(getActivity().getApplicationContext(), this.glavi[i], 1);
        makeText.setGravity(17, 0, 0);
        makeText.show();
    }
}
