package app.sakina.reader.pages;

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
import app.sakina.reader.R;
import app.sakina.reader.screens.ArticlePageActivity;
import app.sakina.reader.screens.NamesQuizHomeActivity;
import app.sakina.reader.screens.NamesActivity;
import app.sakina.reader.adapters.NamesChapterAdapter;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.contracts.FragmentMenuActions;
import app.sakina.reader.models.ChapterItem;
import java.util.ArrayList;
import java.util.List;

public class NamesFragment extends Fragment implements AdapterClickListener, SearchView.OnQueryTextListener {
    public static String[] names_arabic;
    public static String[] names_perevod;
    public static String[] names_transcript;
    NamesChapterAdapter adapter;
    private List<ChapterItem> allItems;
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() {
        @Override
        public void onCompletion(MediaPlayer mediaPlayer) {
            mediaPlayer.reset();
            mediaPlayer.release();
        }
    };

    @Override
    public boolean onQueryTextSubmit(String str) {
        return false;
    }

    @Override
    public void simpleClick(int i, View view) {
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        this.allItems = new ArrayList();
        getResourceForChapter();
        for (int i = 0; i < 99; i++) {
            ChapterItem chapter_item = new ChapterItem();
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

    @Override
    public void longClick(int i, View view) {
        MediaPlayer create = MediaPlayer.create(getActivity(), getActivity().getResources().getIdentifier("n_" + (i + 1), "raw", "app.sakina.reader"));
        if (!create.isPlaying()) {
            create.start();
        }
        create.setOnCompletionListener(this.onCompletionListener);
    }

    @Override
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.main_names, menu);
        SearchView searchView = (SearchView) MenuItemCompat.getActionView(menu.findItem(R.id.action_search));
        searchView.setQueryHint("Поиск");
        searchView.setOnQueryTextListener(this);
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    @Override
    public boolean onQueryTextChange(String str) {
        this.adapter.setChapList(filter(this.allItems, str));
        return true;
    }

    private static List<ChapterItem> filter(List<ChapterItem> list, String str) {
        String lowerCase = str.toLowerCase();
        ArrayList arrayList = new ArrayList();
        for (ChapterItem chapter_item : list) {
            String name_AR = chapter_item.getName_AR();
            String lowerCase2 = chapter_item.getName_RU().toLowerCase();
            String obj = Html.fromHtml(chapter_item.getName_Trans().toLowerCase()).toString();
            if (name_AR.contains(lowerCase) || lowerCase2.contains(lowerCase) || obj.contains(lowerCase)) {
                arrayList.add(chapter_item);
            }
        }
        return arrayList;
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        Intent intent = new Intent();
        int itemId = menuItem.getItemId();
        if (itemId == R.id.item_continue) {
            FragmentActivity activity = getActivity();
            getActivity();
            int i = activity.getSharedPreferences(NamesActivity.NAMES, 0).getInt("start_page_pos", 0);
            intent.setClass(getActivity(), NamesActivity.class);
            intent.putExtra("page", i);
            startActivity(intent);
        } else if (itemId == R.id.item_quiz_names) {
            intent.setClass(getActivity(), NamesQuizHomeActivity.class);
            startActivity(intent);
        } else if (itemId == R.id.item_stars && (getActivity() instanceof FragmentMenuActions)) {
            FragmentActivity activity2 = getActivity();
            getActivity();
            SharedPreferences.Editor edit = activity2.getSharedPreferences(ArticlePageActivity.COMMON, 0).edit();
            edit.putInt("starsLastMenuInBox", 3);
            edit.commit();
            ((FragmentMenuActions) getActivity()).showStarsFragment();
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
