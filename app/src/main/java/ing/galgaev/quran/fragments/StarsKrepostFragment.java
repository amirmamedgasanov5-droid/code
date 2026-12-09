package ing.galgaev.quran.fragments;

import android.content.Intent;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Krepost_Activity;
import ing.galgaev.quran.activity.Krepost_UserContentActivity;
import ing.galgaev.quran.adapters.StarsListiRecyclerAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PrefStarsCommon;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.objects.Stars_Type;
import ing.galgaev.quran.saview.VaiToast;
import java.util.ArrayList;
import java.util.Set;

/* loaded from: classes.dex */
public class StarsKrepostFragment extends Fragment implements MyAdapterClickListner {
    StarsListiRecyclerAdapter adapter;
    private Resources res;
    private PrefStarsCommon starsHelperAddMore;
    private PrefStarsCommon starsHelperMain;
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    ArrayList<Stars_Type> starsList = new ArrayList<>();

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.res = getActivity().getResources();
        makeAdapterList();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsKrepostFragment onCreate");
    }

    private void makeAdapterList() {
        this.starsList.clear();
        readMainKrepost();
        readAddMoreKrepost();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new StarsListiRecyclerAdapter(getActivity(), this.starsList, this);
        recyclerView.setAdapter(this.adapter);
        return recyclerView;
    }

    public void showToast(int i) {
        new VaiToast(getActivity(), this.starsList.get(i).getName() + "<br/> <big>Закладка Удалена</big>", 80, 30);
    }

    private void readAddMoreKrepost() {
        this.starsHelperAddMore = new PrefStarsCommon(getActivity(), Krepost_UserContentActivity.PREF_ADD_DUA);
        Set<String> starsPagesSet = this.starsHelperAddMore.getStarsPagesSet();
        int[] starsPagesNums = this.starsHelperAddMore.getStarsPagesNums();
        if (starsPagesSet.size() != 0) {
            sobiraemMore(starsPagesNums);
        }
    }

    private void sobiraemMore(int[] iArr) {
        for (int i : iArr) {
            Stars_Type stars_Type = new Stars_Type();
            stars_Type.setName("Мольбы пророка ﷺ " + (i + 1));
            stars_Type.setType(2);
            stars_Type.setOpenPage(i);
            this.starsList.add(stars_Type);
        }
    }

    private void readMainKrepost() {
        this.starsHelperMain = new PrefStarsCommon(getActivity(), "pref_Krepost");
        Set<String> starsPagesSet = this.starsHelperMain.getStarsPagesSet();
        int[] starsPagesNums = this.starsHelperMain.getStarsPagesNums();
        if (starsPagesSet.size() != 0) {
            sobiraemImya(starsPagesNums);
        }
    }

    private void sobiraemImya(int[] iArr) {
        String[] stringArray = this.res.getStringArray(R.array.krepost_string_array_adr_name);
        int[] intArray = this.res.getIntArray(R.array.krepost_chap_lenght);
        String[] stringArray2 = this.res.getStringArray(R.array.krepost_chapters_short);
        for (int i : iArr) {
            Stars_Type stars_Type = new Stars_Type();
            String str = stringArray[i];
            int lastIndexOf = str.lastIndexOf("_");
            int intValue = Integer.valueOf(str.substring(str.lastIndexOf("t") + 1, lastIndexOf)).intValue();
            int intValue2 = Integer.valueOf(str.substring(lastIndexOf + 1, str.length())).intValue();
            if (intArray[i] > 1) {
                stars_Type.setName("<br/>" + stringArray2[intValue - 1] + " <font color=\"#00ff66\">" + intValue2 + "</font>/<font color=\"#8a0000\">" + intArray[i] + "</font><br/>");
            } else {
                stars_Type.setName("<br/>" + stringArray2[intValue - 1] + "<br/>");
            }
            stars_Type.setType(1);
            stars_Type.setOpenPage(i);
            this.starsList.add(stars_Type);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsKrepostFragment onStart");
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        refreshUI();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsKrepostFragment onResume");
    }

    private void refreshUI() {
        makeAdapterList();
        this.adapter.myRefreshAdapter(this.starsList);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsKrepostFragment onPause");
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsKrepostFragment onStop");
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsKrepostFragment onDestroy");
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void simpleClick(int i, View view) {
        Intent intent = new Intent();
        if (this.starsList.get(i).getType() == 1) {
            intent.setClass(getActivity(), Krepost_Activity.class);
        } else if (this.starsList.get(i).getType() == 2) {
            intent.setClass(getActivity(), Krepost_UserContentActivity.class);
        }
        intent.putExtra("page", this.starsList.get(i).getOpenPage());
        startActivity(intent);
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void longClick(int i, View view) {
        showToast(i);
        if (this.starsList.get(i).getType() == 1) {
            this.starsHelperMain.removeStarInList(i);
        }
        if (this.starsList.get(i).getType() == 2) {
            this.starsHelperAddMore.removeStarInList(i - this.starsHelperMain.getStarsPagesNums().length);
        }
        refreshUI();
    }
}
