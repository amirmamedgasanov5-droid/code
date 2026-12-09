package app.sakina.reader.fragments;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import android.widget.Toast;
import androidx.fragment.app.ListFragment;
import app.sakina.reader.R;
import app.sakina.reader.screens.ArticlePageActivity;
import app.sakina.reader.adapters.CommonListChaptersEffectAdapter;

public class CautionFragment extends ListFragment {
    String[] glavi;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() {
        @Override
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            Intent intent = new Intent();
            intent.setClass(CautionFragment.this.getActivity(), ArticlePageActivity.class);
            intent.putExtra("page", i);
            CautionFragment.this.startActivity(intent);
        }
    };
    AdapterView.OnItemLongClickListener itemlonglistner = new AdapterView.OnItemLongClickListener() {
        @Override
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            CautionFragment shirkFragment = CautionFragment.this;
            shirkFragment.showToast(shirkFragment.getListView(), i);
            return true;
        }
    };

    @Override
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        this.glavi = getResources().getStringArray(R.array.shirk_chap);
        setListAdapter(new CommonListChaptersEffectAdapter(getActivity(), this.glavi));
        getListView().setOnItemClickListener(this.itemListener);
        getListView().setOnItemLongClickListener(this.itemlonglistner);
    }

    public void showToast(View view, int i) {
        Toast makeText = Toast.makeText(getActivity().getApplicationContext(), this.glavi[i], 1);
        makeText.setGravity(17, 0, 0);
        makeText.show();
    }
}
