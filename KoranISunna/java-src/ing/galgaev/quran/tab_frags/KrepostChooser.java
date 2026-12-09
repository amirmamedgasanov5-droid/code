package ing.galgaev.quran.tab_frags;

import android.content.Context;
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
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.activity.KrepostAddDua_Activity;
import ing.galgaev.quran.activity.Krepost_Activity;
import ing.galgaev.quran.adapters.KrepostAddDuaAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.fragments.CommonListExtFragment;
import ing.galgaev.quran.fragments.KrepostAllListFragment;
import ing.galgaev.quran.fragments.KrepostExListFragment;
import ing.galgaev.quran.fragments.KrepostGridFragment;
import ing.galgaev.quran.intrface.MyFragMenuButtomsAction;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.BonusPlayerService;

/* loaded from: classes.dex */
public class KrepostChooser extends Fragment implements View.OnClickListener {
    public static final String KREPOST = "pref_Krepost";
    String[] SUGGESTIONS;
    private Button btKrepAll;
    private Button btKrepGroup;
    private Button btKrepPicz;
    private ImageButton btKrepRabbana;
    private FragmentTransaction fTrans;
    private KrepostExListFragment fragExList;
    private KrepostGridFragment fragGrid;
    private KrepostAllListFragment fragList;
    private CommonListExtFragment fragRabbana;
    private SimpleCursorAdapter mAdapter;
    private int[] pageCorector;
    private SharedPreferences sPref;
    private Typeface tf;
    private final int KREP_ALL = 1;
    private final int KREP_GROUP = 2;
    private final int KREP_PICZ = 3;
    private final int KREP_STARS = 4;
    private final int KREP_RABBANA = 5;
    int pressedStateBackStyle = R.drawable.krepost_groups_text_bottom_state_pressed;
    int normalStateBackStyle = R.drawable.krepost_groups_bottom_states;

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        searchMenu();
        super.onCreate(bundle);
    }

    private void searchMenu() {
        this.SUGGESTIONS = getActivity().getResources().getStringArray(R.array.krepost_chapters_short);
        this.pageCorector = getActivity().getResources().getIntArray(R.array.krepost_pages_corrector);
        this.mAdapter = new SimpleCursorAdapter(getActivity(), android.R.layout.simple_list_item_1, null, new String[]{"Azkar"}, new int[]{android.R.id.text1}, 2);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        FragmentActivity activity = getActivity();
        getActivity();
        this.sPref = activity.getSharedPreferences("pref_Krepost", 0);
        this.fragExList = new KrepostExListFragment();
        this.fragGrid = new KrepostGridFragment();
        this.fragList = new KrepostAllListFragment();
        this.fragRabbana = CommonListExtFragment.newInstance(R.array.dua_shirk_exList_res_names);
        View inflate = layoutInflater.inflate(R.layout.krepost_box, viewGroup, false);
        this.tf = Typeface.createFromAsset(getActivity().getAssets(), MenuF_Fonts.RU_FONT_15);
        this.btKrepAll = (Button) inflate.findViewById(R.id.btnKrepAll);
        setButtomData(this.btKrepAll);
        this.btKrepGroup = (Button) inflate.findViewById(R.id.btnKrepGroup);
        setButtomData(this.btKrepGroup);
        this.btKrepPicz = (Button) inflate.findViewById(R.id.btnKrepPicz);
        setButtomData(this.btKrepPicz);
        this.btKrepRabbana = (ImageButton) inflate.findViewById(R.id.btnKrepRabbana);
        this.btKrepRabbana.setOnClickListener(this);
        this.normalStateBackStyle = themeAttributeToColor(R.attr.themeBoxFragChooserBackDraw_normal, getActivity(), R.drawable.krepost_groups_bottom_states);
        this.pressedStateBackStyle = themeAttributeToColor(R.attr.themeBoxFragChooserBackDraw_pressed, getActivity(), R.drawable.krepost_groups_text_bottom_state_pressed);
        firstVisualLoad();
        setHasOptionsMenu(true);
        return inflate;
    }

    public static int themeAttributeToColor(int i, Context context, int i2) {
        return context.obtainStyledAttributes(new int[]{i}).getResourceId(0, android.R.color.black);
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
            this.fTrans.replace(R.id.frgmCont, this.fragList);
        } else if (i == 2) {
            this.fTrans.replace(R.id.frgmCont, this.fragExList);
            groupStyle();
        } else if (i == 3) {
            piczStyle();
            this.fTrans.replace(R.id.frgmCont, this.fragGrid);
        } else if (i == 5) {
            fromQuranStyle();
            this.fTrans.replace(R.id.frgmCont, this.fragRabbana);
        }
        this.fTrans.commit();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.fTrans = getChildFragmentManager().beginTransaction();
        SharedPreferences.Editor edit = this.sPref.edit();
        switch (view.getId()) {
            case R.id.btnKrepAll /* 2131296363 */:
                allStyle();
                this.fTrans.replace(R.id.frgmCont, this.fragList);
                edit.putInt("krepostLastMenuType", 1);
                break;
            case R.id.btnKrepGroup /* 2131296364 */:
                groupStyle();
                this.fTrans.replace(R.id.frgmCont, this.fragExList);
                edit.putInt("krepostLastMenuType", 2);
                break;
            case R.id.btnKrepPicz /* 2131296365 */:
                piczStyle();
                this.fTrans.replace(R.id.frgmCont, this.fragGrid);
                edit.putInt("krepostLastMenuType", 3);
                break;
            case R.id.btnKrepRabbana /* 2131296366 */:
                showToast("Ду'а", 200);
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
        this.btKrepAll.setBackgroundResource(this.pressedStateBackStyle);
    }

    private void groupStyle() {
        styleRESET();
        this.btKrepGroup.setBackgroundResource(this.pressedStateBackStyle);
    }

    private void piczStyle() {
        styleRESET();
        this.btKrepPicz.setBackgroundResource(this.pressedStateBackStyle);
    }

    private void fromQuranStyle() {
        styleRESET();
        this.btKrepRabbana.setBackgroundResource(R.drawable.quran_nisposlan_bottom_state_press);
    }

    private void styleRESET() {
        this.btKrepAll.setBackgroundResource(this.normalStateBackStyle);
        this.btKrepGroup.setBackgroundResource(this.normalStateBackStyle);
        this.btKrepPicz.setBackgroundResource(this.normalStateBackStyle);
        this.btKrepRabbana.setBackgroundResource(this.normalStateBackStyle);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(R.menu.main_krepost, menu);
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPrepareOptionsMenu(Menu menu) {
        super.onPrepareOptionsMenu(menu);
        SearchView searchView = (SearchView) MenuItemCompat.getActionView(menu.findItem(R.id.action_search));
        searchView.setSuggestionsAdapter(this.mAdapter);
        searchView.setIconifiedByDefault(false);
        searchView.setOnSuggestionListener(new SearchView.OnSuggestionListener() { // from class: ing.galgaev.quran.tab_frags.KrepostChooser.1
            @Override // androidx.appcompat.widget.SearchView.OnSuggestionListener
            public boolean onSuggestionClick(int i) {
                Cursor cursor = (Cursor) KrepostChooser.this.mAdapter.getItem(i);
                int intValue = Integer.valueOf(cursor.getString(cursor.getColumnIndex("_id"))).intValue();
                if (intValue > 131) {
                    KrepostAddDuaAdapter.openAzkarMoreAct(KrepostChooser.this.getActivity(), 0);
                    return true;
                }
                Intent intent = new Intent();
                intent.setClass(KrepostChooser.this.getActivity(), Krepost_Activity.class);
                intent.putExtra("page", KrepostChooser.this.pageCorector[intValue]);
                KrepostChooser.this.getActivity().startActivity(intent);
                return true;
            }

            @Override // androidx.appcompat.widget.SearchView.OnSuggestionListener
            public boolean onSuggestionSelect(int i) {
                Log.d(DB_GBookmarks.LOG_TAG, "onSuggestionSelect");
                return true;
            }
        });
        searchView.setOnQueryTextListener(new SearchView.OnQueryTextListener() { // from class: ing.galgaev.quran.tab_frags.KrepostChooser.2
            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextSubmit(String str) {
                return false;
            }

            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextChange(String str) {
                KrepostChooser.this.populateAdapter(str);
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

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == R.id.item_add_dua) {
            FragmentActivity activity = getActivity();
            getActivity();
            if (activity.getSharedPreferences("ing.galgaev.quran_preferences", 0).getBoolean("isUserAddDuaEnable", false)) {
                startActivity(new Intent(getActivity(), (Class<?>) KrepostAddDua_Activity.class));
            } else {
                showToast("Находится в разработке", BonusPlayerService.PLAYER_REPEAT_OFF_STATUS);
            }
        } else if (itemId == R.id.item_continue) {
            int i = this.sPref.getInt("start_page_pos", 0);
            Intent intent = new Intent();
            intent.setClass(getActivity(), Krepost_Activity.class);
            intent.putExtra("page", i);
            startActivity(intent);
        } else if (itemId == R.id.item_stars && (getActivity() instanceof MyFragMenuButtomsAction)) {
            FragmentActivity activity2 = getActivity();
            getActivity();
            SharedPreferences.Editor edit = activity2.getSharedPreferences(Common_Page_Activity.COMMON, 0).edit();
            edit.putInt("starsLastMenuInBox", 2);
            edit.commit();
            ((MyFragMenuButtomsAction) getActivity()).showStarsFragment();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    public void showToast(String str, int i) {
        new VaiToast(getActivity(), str, 80, i);
    }
}
