package ing.galgaev.quran.tab_frags;

import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.os.Bundle;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import androidx.appcompat.widget.SearchView;
import androidx.core.view.MenuItemCompat;
import androidx.cursoradapter.widget.SimpleCursorAdapter;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.activity.Hadis_Navavi_Activity;
import ing.galgaev.quran.activity.Hadis_Zubri_Activity;
import ing.galgaev.quran.adapters.HadisGlaviEffAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.download.Frag_box_Download;
import ing.galgaev.quran.intrface.MyFragMenuButtomsAction;

/* loaded from: classes.dex */
public class HadisiNavaviFragment extends Fragment {
    String[] glavi;
    private SimpleCursorAdapter mAdapter;
    String[] nomerGlaviArab;
    String[] nomerGlaviRus;
    String[] FROM = {"Hadis"};
    AdapterView.OnItemClickListener itemListener = new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.tab_frags.HadisiNavaviFragment.1
        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            Intent intent = new Intent();
            intent.setClass(HadisiNavaviFragment.this.getActivity(), Hadis_Navavi_Activity.class);
            intent.putExtra("page", i);
            HadisiNavaviFragment.this.startActivity(intent);
        }
    };
    AdapterView.OnItemLongClickListener itemlonglistner = new AdapterView.OnItemLongClickListener() { // from class: ing.galgaev.quran.tab_frags.HadisiNavaviFragment.2
        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i, long j) {
            Intent intent = new Intent();
            intent.setClass(HadisiNavaviFragment.this.getActivity(), Hadis_Zubri_Activity.class);
            intent.putExtra("page", i);
            HadisiNavaviFragment.this.startActivity(intent);
            return true;
        }
    };

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        searchMenu();
        super.onCreate(bundle);
    }

    private void searchMenu() {
        this.glavi = getResources().getStringArray(R.array.hadis_names_chapter);
        this.mAdapter = new SimpleCursorAdapter(getActivity(), android.R.layout.simple_list_item_1, null, this.FROM, new int[]{android.R.id.text1}, 2);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RecyclerView recyclerView = (RecyclerView) layoutInflater.inflate(R.layout.common_recycle_list, viewGroup, false);
        this.nomerGlaviRus = getResources().getStringArray(R.array.hadis_rus_counter);
        this.nomerGlaviArab = getResources().getStringArray(R.array.hadis_arabic_counter);
        recyclerView.setLayoutManager(new LinearLayoutManager(recyclerView.getContext()));
        recyclerView.setAdapter(new HadisGlaviEffAdapter(getActivity(), this.glavi));
        setHasOptionsMenu(true);
        return recyclerView;
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.main_hadis_navavi, menu);
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_continue /* 2131296547 */:
                FragmentActivity activity = getActivity();
                getActivity();
                startHadisAct(Integer.valueOf(activity.getSharedPreferences(Hadis_Navavi_Activity.HADISI, 0).getInt("start_page_pos", 0)));
                break;
            case R.id.item_download_all_audio /* 2131296551 */:
                Intent intent = new Intent();
                intent.setClass(getActivity(), Frag_box_Download.class);
                intent.putExtra("openFrag", 4);
                intent.putExtra("version", 4);
                startActivity(intent);
                break;
            case R.id.item_mode_memorize /* 2131296565 */:
                Intent intent2 = new Intent();
                intent2.setClass(getActivity(), Hadis_Zubri_Activity.class);
                intent2.putExtra("page", 1);
                getActivity().startActivity(intent2);
                break;
            case R.id.item_stars /* 2131296600 */:
                if (getActivity() instanceof MyFragMenuButtomsAction) {
                    FragmentActivity activity2 = getActivity();
                    getActivity();
                    SharedPreferences.Editor edit = activity2.getSharedPreferences(Common_Page_Activity.COMMON, 0).edit();
                    edit.putInt("starsLastMenuInBox", 4);
                    edit.commit();
                    ((MyFragMenuButtomsAction) getActivity()).showStarsFragment();
                    break;
                }
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPrepareOptionsMenu(Menu menu) {
        super.onPrepareOptionsMenu(menu);
        SearchView searchView = (SearchView) MenuItemCompat.getActionView(menu.findItem(R.id.action_search));
        searchView.setSuggestionsAdapter(this.mAdapter);
        searchView.setIconifiedByDefault(false);
        searchView.setOnSuggestionListener(new SearchView.OnSuggestionListener() { // from class: ing.galgaev.quran.tab_frags.HadisiNavaviFragment.3
            @Override // androidx.appcompat.widget.SearchView.OnSuggestionListener
            public boolean onSuggestionClick(int i) {
                Cursor cursor = (Cursor) HadisiNavaviFragment.this.mAdapter.getItem(i);
                HadisiNavaviFragment.this.startHadisAct(Integer.valueOf(cursor.getString(cursor.getColumnIndex("_id"))));
                return true;
            }

            @Override // androidx.appcompat.widget.SearchView.OnSuggestionListener
            public boolean onSuggestionSelect(int i) {
                Log.d(DB_GBookmarks.LOG_TAG, "onSuggestionSelect");
                return true;
            }
        });
        searchView.setOnQueryTextListener(new SearchView.OnQueryTextListener() { // from class: ing.galgaev.quran.tab_frags.HadisiNavaviFragment.4
            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextSubmit(String str) {
                return false;
            }

            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextChange(String str) {
                HadisiNavaviFragment.this.populateAdapter(str);
                return false;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startHadisAct(Integer num) {
        Intent intent = new Intent();
        intent.setClass(getActivity(), Hadis_Navavi_Activity.class);
        intent.putExtra("page", num);
        startActivity(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void populateAdapter(String str) {
        MatrixCursor matrixCursor = new MatrixCursor(new String[]{"_id", this.FROM[0]});
        int i = 0;
        while (true) {
            String[] strArr = this.glavi;
            if (i < strArr.length) {
                if (strArr[i].toLowerCase().indexOf(str.toLowerCase()) != -1) {
                    matrixCursor.addRow(new Object[]{Integer.valueOf(i), Html.fromHtml(this.glavi[i])});
                }
                i++;
            } else {
                this.mAdapter.changeCursor(matrixCursor);
                return;
            }
        }
    }
}
