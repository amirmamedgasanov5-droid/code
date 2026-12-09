package ing.galgaev.quran.find;

import android.content.Intent;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.os.Bundle;
import android.text.Html;
import android.view.Menu;
import android.view.MenuInflater;
import androidx.appcompat.widget.SearchView;
import androidx.core.view.MenuItemCompat;
import androidx.cursoradapter.widget.SimpleCursorAdapter;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Krepost_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class FindFrag extends Fragment {
    String[] SUGGESTIONS;
    private SimpleCursorAdapter mAdapter;
    private int[] pageCorector;

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.SUGGESTIONS = getActivity().getResources().getStringArray(R.array.krepost_chapters_short);
        this.pageCorector = getActivity().getResources().getIntArray(R.array.krepost_pages_corrector);
        this.mAdapter = new SimpleCursorAdapter(getActivity(), android.R.layout.simple_list_item_1, null, new String[]{"Azkar"}, new int[]{android.R.id.text1}, 2);
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        setHasOptionsMenu(true);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        super.onCreateOptionsMenu(menu, menuInflater);
        menuInflater.inflate(R.menu.menu_search, menu);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPrepareOptionsMenu(Menu menu) {
        super.onPrepareOptionsMenu(menu);
        SearchView searchView = (SearchView) MenuItemCompat.getActionView(menu.findItem(R.id.action_search));
        searchView.setSuggestionsAdapter(this.mAdapter);
        searchView.setIconifiedByDefault(false);
        searchView.setOnSuggestionListener(new SearchView.OnSuggestionListener() { // from class: ing.galgaev.quran.find.FindFrag.1
            @Override // androidx.appcompat.widget.SearchView.OnSuggestionListener
            public boolean onSuggestionClick(int i) {
                Cursor cursor = (Cursor) FindFrag.this.mAdapter.getItem(i);
                String string = cursor.getString(cursor.getColumnIndex("_id"));
                Intent intent = new Intent();
                intent.setClass(FindFrag.this.getActivity(), Krepost_Activity.class);
                intent.putExtra("page", FindFrag.this.pageCorector[Integer.valueOf(string).intValue()]);
                FindFrag.this.getActivity().startActivity(intent);
                Log.d(DB_GBookmarks.LOG_TAG, "onSuggestionClick Suggestion clicked: " + string);
                return true;
            }

            @Override // androidx.appcompat.widget.SearchView.OnSuggestionListener
            public boolean onSuggestionSelect(int i) {
                Log.d(DB_GBookmarks.LOG_TAG, "onSuggestionSelect");
                return true;
            }
        });
        searchView.setOnQueryTextListener(new SearchView.OnQueryTextListener() { // from class: ing.galgaev.quran.find.FindFrag.2
            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextSubmit(String str) {
                return false;
            }

            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextChange(String str) {
                FindFrag.this.populateAdapter(str);
                return false;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void populateAdapter(String str) {
        MatrixCursor matrixCursor = new MatrixCursor(new String[]{"_id", "Azkar"});
        int i = 0;
        while (true) {
            String[] strArr = this.SUGGESTIONS;
            if (i < strArr.length) {
                if (strArr[i].toLowerCase().indexOf(str.toLowerCase()) != -1) {
                    matrixCursor.addRow(new Object[]{Integer.valueOf(i), Html.fromHtml(this.SUGGESTIONS[i])});
                }
                i++;
            } else {
                this.mAdapter.changeCursor(matrixCursor);
                return;
            }
        }
    }
}
