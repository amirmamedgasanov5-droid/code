package app.sakina.reader.fragments;

import android.content.Intent;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.R;
import app.sakina.reader.screens.AzkarActivity;
import app.sakina.reader.screens.AzkarUserContentActivity;
import app.sakina.reader.adapters.FavoritesListRecyclerAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.PreferenceFavoritesCommon;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.models.FavoriteType;
import app.sakina.reader.widgets.ToastBar;
import java.util.ArrayList;
import java.util.Set;

public class FavoritesAzkarFragment extends Fragment implements AdapterClickListener {
    FavoritesListRecyclerAdapter adapter;
    private Resources res;
    private PreferenceFavoritesCommon starsHelperAddMore;
    private PreferenceFavoritesCommon starsHelperMain;
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    ArrayList<FavoriteType> starsList = new ArrayList<>();

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.res = getActivity().getResources();
        makeAdapterList();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsKrepostFragment onCreate");
    }

    private void makeAdapterList() {
        this.starsList.clear();
        readMainKrepost();
        readAddMoreKrepost();
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new FavoritesListRecyclerAdapter(getActivity(), this.starsList, this);
        recyclerView.setAdapter(this.adapter);
        return recyclerView;
    }

    public void showToast(int i) {
        new ToastBar(getActivity(), this.starsList.get(i).getName() + "<br/> <big>Закладка Удалена</big>", 80, 30);
    }

    private void readAddMoreKrepost() {
        this.starsHelperAddMore = new PreferenceFavoritesCommon(getActivity(), AzkarUserContentActivity.PREF_ADD_DUA);
        Set<String> starsPagesSet = this.starsHelperAddMore.getStarsPagesSet();
        int[] starsPagesNums = this.starsHelperAddMore.getStarsPagesNums();
        if (starsPagesSet.size() != 0) {
            sobiraemMore(starsPagesNums);
        }
    }

    private void sobiraemMore(int[] iArr) {
        for (int i : iArr) {
            FavoriteType stars_Type = new FavoriteType();
            stars_Type.setName("Мольбы пророка ﷺ " + (i + 1));
            stars_Type.setType(2);
            stars_Type.setOpenPage(i);
            this.starsList.add(stars_Type);
        }
    }

    private void readMainKrepost() {
        this.starsHelperMain = new PreferenceFavoritesCommon(getActivity(), "pref_Krepost");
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
            FavoriteType stars_Type = new FavoriteType();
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

    @Override
    public void onStart() {
        super.onStart();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsKrepostFragment onStart");
    }

    @Override
    public void onResume() {
        super.onResume();
        refreshUI();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsKrepostFragment onResume");
    }

    private void refreshUI() {
        makeAdapterList();
        this.adapter.myRefreshAdapter(this.starsList);
    }

    @Override
    public void onPause() {
        super.onPause();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsKrepostFragment onPause");
    }

    @Override
    public void onStop() {
        super.onStop();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsKrepostFragment onStop");
    }

    @Override
    public void onDestroy() {
        super.onDestroy();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsKrepostFragment onDestroy");
    }

    @Override
    public void simpleClick(int i, View view) {
        Intent intent = new Intent();
        if (this.starsList.get(i).getType() == 1) {
            intent.setClass(getActivity(), AzkarActivity.class);
        } else if (this.starsList.get(i).getType() == 2) {
            intent.setClass(getActivity(), AzkarUserContentActivity.class);
        }
        intent.putExtra("page", this.starsList.get(i).getOpenPage());
        startActivity(intent);
    }

    @Override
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
