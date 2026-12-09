package app.sakina.reader.fragments;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ExpandableListView;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import app.sakina.reader.R;
import app.sakina.reader.screens.ArticlePageActivity;
import app.sakina.reader.adapters.CommontListExpandableAdapter;
import app.sakina.reader.adapters.AzkarAddDuaAdapter;

public class CommonListExtendedFragment extends Fragment {
    private static final String EXlist_RES_Names = "EXlist_res";
    public static final String GLAVI_NAMES = "glavi";
    public static final String ID_CONT_RES_NAMES = "id_res_names";
    public static final String PAGE_POS = "page";
    CommontListExpandableAdapter adapter;
    int[] pageCorector;
    int resExListResID;
    int resIntAdress;
    String[] res_names;
    ExpandableListView.OnGroupClickListener groupClick = new ExpandableListView.OnGroupClickListener() {
        @Override
        public boolean onGroupClick(ExpandableListView expandableListView, View view, int i, long j) {
            if (CommonListExtendedFragment.this.adapter.getChildrenCount(i) != 1) {
                return false;
            }
            CommonListExtendedFragment.this.openCommonBook(i, 0);
            return true;
        }
    };
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() {
        @Override
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            if (CommonListExtendedFragment.this.resExListResID != R.array.dua_shirk_exList_res_names || i != 0) {
                CommonListExtendedFragment.this.openCommonBook(i, i2);
                return false;
            }
            AzkarAddDuaAdapter.openAzkarMoreAct(CommonListExtendedFragment.this.getActivity(), i2);
            return false;
        }
    };

    public static CommonListExtendedFragment newInstance(int i) {
        Bundle bundle = new Bundle();
        bundle.putInt(EXlist_RES_Names, i);
        CommonListExtendedFragment commonListExtFragment = new CommonListExtendedFragment();
        commonListExtFragment.setArguments(bundle);
        return commonListExtFragment;
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.common_list_expandable, viewGroup, false);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.resExListResID = arguments.getInt(EXlist_RES_Names);
            this.res_names = getActivity().getResources().getStringArray(this.resExListResID);
            ExpandableListView expandableListView = (ExpandableListView) inflate.findViewById(R.id.listExpan_Krepost);
            this.adapter = new CommontListExpandableAdapter(getActivity(), this.res_names);
            expandableListView.setAdapter(this.adapter);
            expandableListView.setOnGroupClickListener(this.groupClick);
            expandableListView.setOnChildClickListener(this.childClick);
            expandableListView.setGroupIndicator(null);
            if (Build.VERSION.SDK_INT >= 21) {
                expandableListView.setNestedScrollingEnabled(true);
            }
        }
        return inflate;
    }

    public void openCommonBook(int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), ArticlePageActivity.class);
        intent.putExtra("page", i2);
        intent.putExtra("glavi", myGetChaptersFromResNames(i));
        intent.putExtra("id_res_names", myGetIDFromResNames(i));
        startActivity(intent);
    }

    private int myGetIDFromResNames(int i) {
        return getID_byName(this.res_names[((i + 1) * 2) + 1]);
    }

    private int myGetChaptersFromResNames(int i) {
        return getID_byName(this.res_names[(i + 1) * 2]);
    }

    int getID_byName(String str) {
        return getResources().getIdentifier(str, "array", "app.sakina.reader");
    }

    public void showToast(View view, int i) {
        Toast makeText = Toast.makeText(getActivity().getApplicationContext(), this.res_names[i], 1);
        makeText.setGravity(17, 0, 0);
        makeText.show();
    }
}
