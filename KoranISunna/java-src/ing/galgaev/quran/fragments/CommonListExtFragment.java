package ing.galgaev.quran.fragments;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ExpandableListView;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.adapters.CommontListExpAdapter;
import ing.galgaev.quran.adapters.KrepostAddDuaAdapter;

/* loaded from: classes.dex */
public class CommonListExtFragment extends Fragment {
    private static final String EXlist_RES_Names = "EXlist_res";
    public static final String GLAVI_NAMES = "glavi";
    public static final String ID_CONT_RES_NAMES = "id_res_names";
    public static final String PAGE_POS = "page";
    CommontListExpAdapter adapter;
    int[] pageCorector;
    int resExListResID;
    int resIntAdress;
    String[] res_names;
    ExpandableListView.OnGroupClickListener groupClick = new ExpandableListView.OnGroupClickListener() { // from class: ing.galgaev.quran.fragments.CommonListExtFragment.1
        @Override // android.widget.ExpandableListView.OnGroupClickListener
        public boolean onGroupClick(ExpandableListView expandableListView, View view, int i, long j) {
            if (CommonListExtFragment.this.adapter.getChildrenCount(i) != 1) {
                return false;
            }
            CommonListExtFragment.this.openCommonBook(i, 0);
            return true;
        }
    };
    ExpandableListView.OnChildClickListener childClick = new ExpandableListView.OnChildClickListener() { // from class: ing.galgaev.quran.fragments.CommonListExtFragment.2
        @Override // android.widget.ExpandableListView.OnChildClickListener
        public boolean onChildClick(ExpandableListView expandableListView, View view, int i, int i2, long j) {
            if (CommonListExtFragment.this.resExListResID != R.array.dua_shirk_exList_res_names || i != 0) {
                CommonListExtFragment.this.openCommonBook(i, i2);
                return false;
            }
            KrepostAddDuaAdapter.openAzkarMoreAct(CommonListExtFragment.this.getActivity(), i2);
            return false;
        }
    };

    public static CommonListExtFragment newInstance(int i) {
        Bundle bundle = new Bundle();
        bundle.putInt(EXlist_RES_Names, i);
        CommonListExtFragment commonListExtFragment = new CommonListExtFragment();
        commonListExtFragment.setArguments(bundle);
        return commonListExtFragment;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.common_list_expandable, viewGroup, false);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.resExListResID = arguments.getInt(EXlist_RES_Names);
            this.res_names = getActivity().getResources().getStringArray(this.resExListResID);
            ExpandableListView expandableListView = (ExpandableListView) inflate.findViewById(R.id.listExpan_Krepost);
            this.adapter = new CommontListExpAdapter(getActivity(), this.res_names);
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

    /* JADX INFO: Access modifiers changed from: private */
    public void openCommonBook(int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), Common_Page_Activity.class);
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
        return getResources().getIdentifier(str, "array", "ing.galgaev.quran");
    }

    public void showToast(View view, int i) {
        Toast makeText = Toast.makeText(getActivity().getApplicationContext(), this.res_names[i], 1);
        makeText.setGravity(17, 0, 0);
        makeText.show();
    }
}
