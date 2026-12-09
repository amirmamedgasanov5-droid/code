package ing.galgaev.quran.fragments;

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
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Names_Activity;
import ing.galgaev.quran.adapters.CommonListGlaviRecyclerAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.saview.VaiToast;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;

/* loaded from: classes.dex */
public class StarsNamesFragment extends Fragment implements MyAdapterClickListner {
    CommonListGlaviRecyclerAdapter adapter;
    String[] glavi;
    String[] gotovieImenaDlyaAdaptera;
    String[] imenaRus;
    String[] imenaTranscript;
    SharedPreferences sPref;
    Set<String> stars;
    Integer[] starsINT;
    ArrayList<String> araySobiraem = new ArrayList<>();
    StringBuilder allNamesInPage = new StringBuilder();
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.imenaTranscript = getActivity().getResources().getStringArray(R.array.namesofGod_transcript);
        this.imenaRus = getActivity().getResources().getStringArray(R.array.namesofGod_rus);
        this.glavi = getResources().getStringArray(R.array.krepost_chapters_short);
        FragmentActivity activity = getActivity();
        getActivity();
        this.sPref = activity.getSharedPreferences(Names_Activity.NAMES, 0);
        chitaemNastroikiDlyaAdaptera();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsNamesFragment onCreate");
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new CommonListGlaviRecyclerAdapter(getActivity(), this.gotovieImenaDlyaAdaptera, this);
        recyclerView.setAdapter(this.adapter);
        return recyclerView;
    }

    public void showToast(int i) {
        new VaiToast(getActivity(), this.araySobiraem.get(i) + "<br/> <big>Закладка <font color=\"#FFA3A4\">Удалена</font></big>", 80, 30);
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
        int[] intArray = getActivity().getResources().getIntArray(getActivity().getResources().getIdentifier("names_dev_" + (i + 1), "array", "ing.galgaev.quran"));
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

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsNamesFragment onStart");
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        refreshUI();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsNamesFragment onResume");
    }

    private void refreshUI() {
        chitaemNastroikiDlyaAdaptera();
        this.adapter.myRefreshAdapter(this.gotovieImenaDlyaAdaptera);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsNamesFragment onPause");
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsNamesFragment onStop");
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        Log.d(DB_GBookmarks.LOG_TAG, "StarsNamesFragment onDestroy");
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void simpleClick(int i, View view) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), Names_Activity.class);
        intent.putExtra("page", this.starsINT[i]);
        startActivity(intent);
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void longClick(int i, View view) {
        showToast(i);
        this.stars.remove(this.starsINT[i].toString());
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putStringSet("stars", this.stars);
        edit.commit();
        refreshUI();
    }
}
