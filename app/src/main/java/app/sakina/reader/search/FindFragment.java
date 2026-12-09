package app.sakina.reader.search;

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
import app.sakina.reader.R;
import app.sakina.reader.screens.AzkarActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;

public class FindFragment extends Fragment {
    String[] SUGGESTIONS;
    private SimpleCursorAdapter mAdapter;
    private int[] pageCorector;

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.SUGGESTIONS = getActivity().getResources().getStringArray(R.array.krepost_chapters_short);
        this.pageCorector = getActivity().getResources().getIntArray(R.array.krepost_pages_corrector);
        this.mAdapter = new SimpleCursorAdapter(getActivity(), android.R.layout.simple_list_item_1, null, new String[]{"Azkar"}, new int[]{android.R.id.text1}, 2);
    }

    @Override
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        setHasOptionsMenu(true);
    }

    @Override
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        super.onCreateOptionsMenu(menu, menuInflater);
        menuInflater.inflate(R.menu.menu_search, menu);
    }

    @Override
    public void onPrepareOptionsMenu(Menu menu) {
        super.onPrepareOptionsMenu(menu);
        SearchView searchView = (SearchView) MenuItemCompat.getActionView(menu.findItem(R.id.action_search));
        searchView.setSuggestionsAdapter(this.mAdapter);
        searchView.setIconifiedByDefault(false);
        searchView.setOnSuggestionListener(new SearchView.OnSuggestionListener() {
            @Override
            public boolean onSuggestionClick(int i) {
                Cursor cursor = (Cursor) FindFragment.this.mAdapter.getItem(i);
                String string = cursor.getString(cursor.getColumnIndex("_id"));
                Intent intent = new Intent();
                intent.setClass(FindFragment.this.getActivity(), AzkarActivity.class);
                intent.putExtra("page", FindFragment.this.pageCorector[Integer.valueOf(string).intValue()]);
                FindFragment.this.getActivity().startActivity(intent);
                AppLog.d(BookmarksDb.LOG_TAG, "onSuggestionClick Suggestion clicked: " + string);
                return true;
            }

            @Override
            public boolean onSuggestionSelect(int i) {
                AppLog.d(BookmarksDb.LOG_TAG, "onSuggestionSelect");
                return true;
            }
        });
        searchView.setOnQueryTextListener(new SearchView.OnQueryTextListener() {
            @Override
            public boolean onQueryTextSubmit(String str) {
                return false;
            }

            @Override
            public boolean onQueryTextChange(String str) {
                FindFragment.this.populateAdapter(str);
                return false;
            }
        });
    }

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
