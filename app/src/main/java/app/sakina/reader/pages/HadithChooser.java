package app.sakina.reader.pages;

import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.Html;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import androidx.appcompat.widget.SearchView;
import androidx.core.view.MenuItemCompat;
import androidx.cursoradapter.widget.SimpleCursorAdapter;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentTransaction;
import app.sakina.reader.R;
import app.sakina.reader.screens.ArticlePageActivity;
import app.sakina.reader.screens.AzkarActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.fragments.CommonListExtendedFragment;
import app.sakina.reader.fragments.AzkarExListFragment;
import app.sakina.reader.fragments.AzkarGridFragment;
import app.sakina.reader.contracts.FragmentMenuActions;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.widgets.ToastBar;

public class HadithChooser extends Fragment implements View.OnClickListener {
    public static final String KREPOST = "pref_Krepost";
    String[] SUGGESTIONS;
    private Button btKrepAll;
    private Button btKrepGroup;
    private Button btKrepPicz;
    private ImageButton btKrepRabbana;
    private FragmentTransaction fTrans;
    private AzkarExListFragment fragBuhari;
    private AzkarGridFragment fragMuslim;
    private HadithNawawiFragment fragNavavi;
    private CommonListExtendedFragment fragRabbana;
    private SimpleCursorAdapter mAdapter;
    private int[] pageCorector;
    private SharedPreferences sPref;
    private Typeface tf;
    private final int HADIS_NAVAVI = 1;
    private final int HADIS_BUHARI = 2;
    private final int HADIS_MUSLIM = 3;
    private final int HADIS_STARS = 4;
    private final int KREP_RABBANA = 5;
    int color = R.drawable.krepost_groups_text_bottom_state_pressed;
    int defualtStyle = R.drawable.krepost_groups_bottom_states;

    @Override
    public void onCreate(Bundle bundle) {
        searchMenu();
        super.onCreate(bundle);
    }

    private void searchMenu() {
        this.SUGGESTIONS = getActivity().getResources().getStringArray(R.array.krepost_chapters_short);
        this.pageCorector = getActivity().getResources().getIntArray(R.array.krepost_pages_corrector);
        this.mAdapter = new SimpleCursorAdapter(getActivity(), android.R.layout.simple_list_item_1, null, new String[]{"Azkar"}, new int[]{android.R.id.text1}, 2);
    }

    @Override
    public void onResume() {
        super.onResume();
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        FragmentActivity activity = getActivity();
        getActivity();
        this.sPref = activity.getSharedPreferences("pref_Krepost", 0);
        this.fragBuhari = new AzkarExListFragment();
        this.fragMuslim = new AzkarGridFragment();
        this.fragNavavi = new HadithNawawiFragment();
        this.fragRabbana = CommonListExtendedFragment.newInstance(R.array.dua_shirk_exList_res_names);
        View inflate = layoutInflater.inflate(R.layout.krepost_box, viewGroup, false);
        this.tf = Typeface.createFromAsset(getActivity().getAssets(), SettingsFonts.RU_FONT_15);
        this.btKrepAll = (Button) inflate.findViewById(R.id.btnKrepAll);
        setButtomData(this.btKrepAll);
        this.btKrepGroup = (Button) inflate.findViewById(R.id.btnKrepGroup);
        setButtomData(this.btKrepGroup);
        this.btKrepPicz = (Button) inflate.findViewById(R.id.btnKrepPicz);
        setButtomData(this.btKrepPicz);
        this.btKrepRabbana = (ImageButton) inflate.findViewById(R.id.btnKrepRabbana);
        this.btKrepRabbana.setOnClickListener(this);
        firstVisualLoad();
        setHasOptionsMenu(true);
        return inflate;
    }

    private void setButtomData(Button button) {
        button.setOnClickListener(this);
        button.setTypeface(this.tf, 1);
    }

    private void firstVisualLoad() {
        this.fTrans = getChildFragmentManager().beginTransaction();
        int i = this.sPref.getInt("krepostLastMenuType", 2);
        if (i == 1) {
            allStyle();
            this.fTrans.replace(R.id.frgmCont, this.fragNavavi);
        } else if (i == 2) {
            this.fTrans.replace(R.id.frgmCont, this.fragBuhari);
            groupStyle();
        } else if (i == 3) {
            piczStyle();
            this.fTrans.replace(R.id.frgmCont, this.fragMuslim);
        } else if (i == 5) {
            fromQuranStyle();
            this.fTrans.replace(R.id.frgmCont, this.fragRabbana);
        }
        this.fTrans.commit();
    }

    @Override
    public void onClick(View view) {
        this.fTrans = getChildFragmentManager().beginTransaction();
        SharedPreferences.Editor edit = this.sPref.edit();
        switch (view.getId()) {
            case R.id.btnKrepAll /* 2131296363 */:
                allStyle();
                this.fTrans.replace(R.id.frgmCont, this.fragNavavi);
                edit.putInt("krepostLastMenuType", 1);
                break;
            case R.id.btnKrepGroup /* 2131296364 */:
                groupStyle();
                this.fTrans.replace(R.id.frgmCont, this.fragBuhari);
                edit.putInt("krepostLastMenuType", 2);
                break;
            case R.id.btnKrepPicz /* 2131296365 */:
                piczStyle();
                this.fTrans.replace(R.id.frgmCont, this.fragMuslim);
                edit.putInt("krepostLastMenuType", 3);
                break;
            case R.id.btnKrepRabbana /* 2131296366 */:
                showToast();
                fromQuranStyle();
                this.fTrans.replace(R.id.frgmCont, this.fragRabbana);
                edit.putInt("krepostLastMenuType", 5);
                break;
        }
        this.fTrans.commit();
        edit.commit();
    }

    private void allStyle() {
        styleRESET();
        this.btKrepAll.setBackgroundResource(this.color);
    }

    private void groupStyle() {
        styleRESET();
        this.btKrepGroup.setBackgroundResource(this.color);
    }

    private void piczStyle() {
        styleRESET();
        this.btKrepPicz.setBackgroundResource(this.color);
    }

    private void fromQuranStyle() {
        styleRESET();
        this.btKrepRabbana.setBackgroundResource(R.drawable.quran_nisposlan_bottom_state_press);
    }

    private void styleRESET() {
        this.btKrepAll.setBackgroundResource(this.defualtStyle);
        this.btKrepGroup.setBackgroundResource(this.defualtStyle);
        this.btKrepPicz.setBackgroundResource(this.defualtStyle);
        this.btKrepRabbana.setBackgroundResource(this.defualtStyle);
    }

    @Override
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.main_krepost, menu);
        super.onCreateOptionsMenu(menu, menuInflater);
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
                Cursor cursor = (Cursor) HadithChooser.this.mAdapter.getItem(i);
                String string = cursor.getString(cursor.getColumnIndex("_id"));
                Intent intent = new Intent();
                intent.setClass(HadithChooser.this.getActivity(), AzkarActivity.class);
                intent.putExtra("page", HadithChooser.this.pageCorector[Integer.valueOf(string).intValue()]);
                HadithChooser.this.getActivity().startActivity(intent);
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
                HadithChooser.this.populateAdapter(str);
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

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == R.id.item_continue) {
            int i = this.sPref.getInt("start_page_pos", 0);
            Intent intent = new Intent();
            intent.setClass(getActivity(), AzkarActivity.class);
            intent.putExtra("page", i);
            startActivity(intent);
        } else if (itemId == R.id.item_stars && (getActivity() instanceof FragmentMenuActions)) {
            FragmentActivity activity = getActivity();
            getActivity();
            SharedPreferences.Editor edit = activity.getSharedPreferences(ArticlePageActivity.COMMON, 0).edit();
            edit.putInt("starsLastMenuInBox", 2);
            edit.commit();
            ((FragmentMenuActions) getActivity()).showStarsFragment();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    public void showToast() {
        new ToastBar(getActivity(), "Ду'а", 80, 200);
    }
}
