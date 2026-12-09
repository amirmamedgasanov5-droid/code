package app.sakina.reader.screens;

import android.content.Intent;
import android.os.Bundle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.FragmentTransaction;
import com.google.android.material.appbar.AppBarLayout;
import app.sakina.reader.R;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.dialogs.DialogChooseTextAndDownload;
import app.sakina.reader.search.FindFragment;
import app.sakina.reader.fragments.FavoritesQuranGroupsChapFragment;
import app.sakina.reader.fragments.FavoritesQuranPageFragment;
import app.sakina.reader.fragments.SavedTabsColorsFragment;

public class SingleBoxFragment extends AppCompatActivity {
    private static final String MAIN_PAGE = "Закладки";
    private AppBarLayout appBarLayout;
    private CoordinatorLayout coordinLay;
    FragmentTransaction fTrans;
    private DrawerLayout mDrawerLayout;
    private String otKogoPrishol;
    private Toolbar toolbar;

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.ui_5be);
        getWindow().setFlags(1024, 1024);
        Intent intent = getIntent();
        String stringExtra = intent.getStringExtra("fragShow");
        this.otKogoPrishol = intent.getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        this.coordinLay = (CoordinatorLayout) findViewById(R.id.w_657);
        this.appBarLayout = (AppBarLayout) findViewById(R.id.w_7bc);
        this.toolbar = (Toolbar) findViewById(R.id.w_831);
        this.toolbar.setTitle("Группы");
        setSupportActionBar(this.toolbar);
        if (bundle == null) {
            if (stringExtra != null && stringExtra.contentEquals("oldStarsModelFrag")) {
                showFrag_OldStars();
            } else if (stringExtra != null && stringExtra.contentEquals("fragSelectText")) {
                openSelectText();
                this.toolbar.setTitle("Выберите текст");
            } else {
                showFrag_2();
            }
        }
    }

    private void openSelectText() {
        Bundle bundle = new Bundle();
        bundle.putString(StartQuranMode.WHAT_QURAN_KEY, this.otKogoPrishol);
        DialogChooseTextAndDownload dialogChooseTextAndDownload = new DialogChooseTextAndDownload();
        dialogChooseTextAndDownload.setArguments(bundle);
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.w_759, dialogChooseTextAndDownload);
        this.fTrans.commit();
    }

    private void showFrag_1() {
        SavedTabsColorsFragment zakladkiTabsColorsFragment = new SavedTabsColorsFragment();
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.w_759, zakladkiTabsColorsFragment);
        this.fTrans.commit();
    }

    private void showFrag_2() {
        FavoritesQuranGroupsChapFragment starsQuranGroupsChapFragment = new FavoritesQuranGroupsChapFragment();
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.w_759, starsQuranGroupsChapFragment);
        this.fTrans.commit();
    }

    private void showFrag_OldStars() {
        FavoritesQuranPageFragment starsQuranPageFragment = new FavoritesQuranPageFragment();
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.w_759, starsQuranPageFragment);
        this.fTrans.commit();
    }

    private void showFrag_Find() {
        FindFragment findFrag = new FindFragment();
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.w_759, findFrag);
        this.fTrans.commit();
    }
}
