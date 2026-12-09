package app.sakina.reader.fragments;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.R;
import app.sakina.reader.screens.NawawiHadithActivity;
import app.sakina.reader.adapters.CommonListChaptersRecyclerAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.widgets.ToastBar;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;

public class FavoritesHadithFragment extends Fragment implements AdapterClickListener {
    CommonListChaptersRecyclerAdapter adapter;
    String[] glavi;
    String[] gotovieImenaDlyaAdaptera;
    SharedPreferences sPref;
    Set<String> stars;
    Integer[] starsINT;
    ArrayList<String> araySobiraem = new ArrayList<>();
    StringBuilder allNamesInPage = new StringBuilder();
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() {
        @Override
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            Intent intent = new Intent();
            intent.setClass(FavoritesHadithFragment.this.getActivity(), NawawiHadithActivity.class);
            intent.putExtra("page", FavoritesHadithFragment.this.starsINT[i]);
            FavoritesHadithFragment.this.startActivity(intent);
        }
    };

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.glavi = getResources().getStringArray(R.array.hadis_names_chapter);
        FragmentActivity activity = getActivity();
        getActivity();
        this.sPref = activity.getSharedPreferences(NawawiHadithActivity.HADISI, 0);
        chitaemNastroikiDlyaAdaptera();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsHadisiFragment onCreate");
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
        new ToastBar(getActivity(), this.araySobiraem.get(i) + ". <br/> <big>Закладка <font color=\"#FFA3A4\">Удалена</font></big>", 80, 30);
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
        this.araySobiraem.add(this.glavi[i]);
    }

    @Override
    public void onStart() {
        super.onStart();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsHadisiFragment onStart");
    }

    @Override
    public void onResume() {
        super.onResume();
        refreshUI();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsHadisiFragment onResume");
    }

    private void refreshUI() {
        chitaemNastroikiDlyaAdaptera();
        this.adapter.myRefreshAdapter(this.gotovieImenaDlyaAdaptera);
    }

    @Override
    public void onPause() {
        super.onPause();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsHadisiFragment onPause");
    }

    @Override
    public void onStop() {
        super.onStop();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsHadisiFragment onStop");
    }

    @Override
    public void onDestroy() {
        super.onDestroy();
        AppLog.d(BookmarksDb.LOG_TAG, "StarsHadisiFragment onDestroy");
    }

    @Override
    public void simpleClick(int i, View view) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), NawawiHadithActivity.class);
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
