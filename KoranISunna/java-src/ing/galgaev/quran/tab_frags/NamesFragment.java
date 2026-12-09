package ing.galgaev.quran.tab_frags;

import android.content.Intent;
import android.content.SharedPreferences;
import android.media.MediaPlayer;
import android.os.Bundle;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.SearchView;
import androidx.core.view.MenuItemCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.activity.NamesQuizHomeActivity;
import ing.galgaev.quran.activity.Names_Activity;
import ing.galgaev.quran.adapters.NamesChapterAdapter;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.intrface.MyFragMenuButtomsAction;
import ing.galgaev.quran.objects.Chapter_item;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class NamesFragment extends Fragment implements MyAdapterClickListner, SearchView.OnQueryTextListener {
    public static String[] names_arabic;
    public static String[] names_perevod;
    public static String[] names_transcript;
    NamesChapterAdapter adapter;
    private List<Chapter_item> allItems;
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.tab_frags.NamesFragment.1
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            mediaPlayer.reset();
            mediaPlayer.release();
        }
    };

    @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
    public boolean onQueryTextSubmit(String str) {
        return false;
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void simpleClick(int i, View view) {
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        this.allItems = new ArrayList();
        getResourceForChapter();
        for (int i = 0; i < 99; i++) {
            Chapter_item chapter_item = new Chapter_item();
            chapter_item.setPos_num(i);
            chapter_item.setName_AR(names_arabic[i]);
            chapter_item.setName_RU(names_perevod[i]);
            chapter_item.setName_Trans(names_transcript[i]);
            this.allItems.add(chapter_item);
        }
        setupRecyclerView(recyclerView);
        setHasOptionsMenu(true);
        return recyclerView;
    }

    private void setupRecyclerView(RecyclerView recyclerView) {
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        this.adapter = new NamesChapterAdapter(getActivity(), this.allItems);
        recyclerView.setAdapter(this.adapter);
    }

    @Override // ing.galgaev.quran.intrface.MyAdapterClickListner
    public void longClick(int i, View view) {
        MediaPlayer create = MediaPlayer.create(getActivity(), getActivity().getResources().getIdentifier("n_" + (i + 1), "raw", "ing.galgaev.quran"));
        if (!create.isPlaying()) {
            create.start();
        }
        create.setOnCompletionListener(this.onCompletionListener);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.main_names, menu);
        SearchView searchView = (SearchView) MenuItemCompat.getActionView(menu.findItem(R.id.action_search));
        searchView.setQueryHint("Поиск");
        searchView.setOnQueryTextListener(this);
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
    public boolean onQueryTextChange(String str) {
        this.adapter.setChapList(filter(this.allItems, str));
        return true;
    }

    private static List<Chapter_item> filter(List<Chapter_item> list, String str) {
        String lowerCase = str.toLowerCase();
        ArrayList arrayList = new ArrayList();
        for (Chapter_item chapter_item : list) {
            String name_AR = chapter_item.getName_AR();
            String lowerCase2 = chapter_item.getName_RU().toLowerCase();
            String obj = Html.fromHtml(chapter_item.getName_Trans().toLowerCase()).toString();
            if (name_AR.contains(lowerCase) || lowerCase2.contains(lowerCase) || obj.contains(lowerCase)) {
                arrayList.add(chapter_item);
            }
        }
        return arrayList;
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        Intent intent = new Intent();
        int itemId = menuItem.getItemId();
        if (itemId == R.id.item_continue) {
            FragmentActivity activity = getActivity();
            getActivity();
            int i = activity.getSharedPreferences(Names_Activity.NAMES, 0).getInt("start_page_pos", 0);
            intent.setClass(getActivity(), Names_Activity.class);
            intent.putExtra("page", i);
            startActivity(intent);
        } else if (itemId == R.id.item_quiz_names) {
            intent.setClass(getActivity(), NamesQuizHomeActivity.class);
            startActivity(intent);
        } else if (itemId == R.id.item_stars && (getActivity() instanceof MyFragMenuButtomsAction)) {
            FragmentActivity activity2 = getActivity();
            getActivity();
            SharedPreferences.Editor edit = activity2.getSharedPreferences(Common_Page_Activity.COMMON, 0).edit();
            edit.putInt("starsLastMenuInBox", 3);
            edit.commit();
            ((MyFragMenuButtomsAction) getActivity()).showStarsFragment();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    void getResourceForChapter() {
        FragmentActivity activity = getActivity();
        names_transcript = activity.getResources().getStringArray(R.array.namesofGod_transcript);
        names_perevod = activity.getResources().getStringArray(R.array.namesofGod_rus);
        names_arabic = activity.getResources().getStringArray(R.array.namesofGod_arabic);
    }
}
