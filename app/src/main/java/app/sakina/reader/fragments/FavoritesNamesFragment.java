package app.sakina.reader.fragments;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.R;
import app.sakina.reader.screens.NamesActivity;
import app.sakina.reader.adapters.CommonListChaptersRecyclerAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.widgets.ToastBar;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;

public class FavoritesNamesFragment extends Fragment implements AdapterClickListener {
    CommonListChaptersRecyclerAdapter adapter;
    String[] glavi;
    String[] gotovieImenaDlyaAdaptera;
    String[] imenaRus;
    String[] imenaTranscript;
    SharedPreferences sPref;
    Set<String> stars;
    Integer[] starsINT;
    ArrayList<String> araySobiraem = new ArrayList<>();
    StringBuilder allNamesInPage = new StringBuilder();
    final String LOG_TAG = BookmarksDb.LOG_TAG;

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.imenaTranscript = getActivity().getResources().getStringArray(R.array.namesofGod_transcript);
        this.imenaRus = getActivity().getResources().getStringArray(R.array.namesofGod_rus);
        this.glavi = getResources().getStringArray(R.array.krepost_chapters_short);
        FragmentActivity activity = getActivity();
        getActivity();
        this.sPref = activity.getSharedPreferences(NamesActivity.NAMES, 0);
        chitaemNastroikiDlyaAdaptera();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsNamesFragment onCreate");
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new CommonListChaptersRecyclerAdapter(getActivity(), this.gotovieImenaDlyaAdaptera, this);
        recyclerView.setAdapter(this.adapter);
        return recyclerView;
    }

    public void showToast(int i) {
        new ToastBar(getActivity(), this.araySobiraem.get(i) + "<br/> <big>Закладка <font color=\"#FFA3A4\">Удалена</font></big>", 80, 30);
    }

    private void chitaemNastroikiDlyaAdaptera() {
        this.stars = this.sPref.getStringSet("stars", new LinkedHashSet());
        int i = 0;
        if (this.stars.size() != 0) {
            Iterator<String> it = this.stars.iterator();
            this.starsINT = new Integer[this.stars.size()];
            this.araySobiraem.clear();
            while (it.hasNext()) {
                this.starsINT[i] = Integer.valueOf(Integer.parseInt(it.next()));
                sobiraemImya(this.starsINT[i].intValue());
                i++;
            }
            ArrayList<String> arrayList = this.araySobiraem;
            this.gotovieImenaDlyaAdaptera = (String[]) arrayList.toArray(new String[arrayList.size()]);
            return;
        }
        this.gotovieImenaDlyaAdaptera = new String[0];
    }

    private void sobiraemImya(int i) {
        int[] intArray = getActivity().getResources().getIntArray(getActivity().getResources().getIdentifier("names_dev_" + (i + 1), "array", "app.sakina.reader"));
        int length = intArray.length;
        StringBuilder sb = this.allNamesInPage;
        sb.delete(0, sb.length());
        for (int i2 = 0; i2 < length; i2++) {
            int i3 = intArray[i2] - 1;
            this.allNamesInPage.append("<small><font face=\"serif\">" + this.imenaTranscript[i3] + "</font></tt> - " + this.imenaRus[i3] + "</small>");
            if (i2 < length - 1) {
                this.allNamesInPage.append("<br/>");
            }
        }
        this.araySobiraem.add(this.allNamesInPage.toString());
    }

    @Override
    public void onStart() {
        super.onStart();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsNamesFragment onStart");
    }

    @Override
    public void onResume() {
        super.onResume();
        refreshUI();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsNamesFragment onResume");
    }

    private void refreshUI() {
        chitaemNastroikiDlyaAdaptera();
        this.adapter.myRefreshAdapter(this.gotovieImenaDlyaAdaptera);
    }

    @Override
    public void onPause() {
        super.onPause();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsNamesFragment onPause");
    }

    @Override
    public void onStop() {
        super.onStop();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsNamesFragment onStop");
    }

    @Override
    public void onDestroy() {
        super.onDestroy();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsNamesFragment onDestroy");
    }

    @Override
    public void simpleClick(int i, View view) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), NamesActivity.class);
        intent.putExtra("page", this.starsINT[i]);
        startActivity(intent);
    }

    @Override
    public void longClick(int i, View view) {
        showToast(i);
        this.stars.remove(this.starsINT[i].toString());
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putStringSet("stars", this.stars);
        edit.commit();
        refreshUI();
    }
}
