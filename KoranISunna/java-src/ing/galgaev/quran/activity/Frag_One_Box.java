package ing.galgaev.quran.activity;

import android.content.Intent;
import android.os.Bundle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.FragmentTransaction;
import com.google.android.material.appbar.AppBarLayout;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.dialog.DialogChooseTextAndDownload;
import ing.galgaev.quran.find.FindFrag;
import ing.galgaev.quran.fragments.StarsQuranGroupsChapFragment;
import ing.galgaev.quran.fragments.StarsQuranPageFragment;
import ing.galgaev.quran.fragments.ZakladkiTabsColorsFragment;

/* loaded from: classes.dex */
public class Frag_One_Box extends AppCompatActivity {
    private static final String MAIN_PAGE = "Закладки";
    private AppBarLayout appBarLayout;
    private CoordinatorLayout coordinLay;
    FragmentTransaction fTrans;
    private DrawerLayout mDrawerLayout;
    private String otKogoPrishol;
    private Toolbar toolbar;

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.frag_one_box);
        getWindow().setFlags(1024, 1024);
        Intent intent = getIntent();
        String stringExtra = intent.getStringExtra("fragShow");
        this.otKogoPrishol = intent.getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        this.coordinLay = (CoordinatorLayout) findViewById(R.id.CoordBaseLayout);
        this.appBarLayout = (AppBarLayout) findViewById(R.id.app_bar);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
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
        this.fTrans.add(R.id.frgmBox, dialogChooseTextAndDownload);
        this.fTrans.commit();
    }

    private void showFrag_1() {
        ZakladkiTabsColorsFragment zakladkiTabsColorsFragment = new ZakladkiTabsColorsFragment();
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.frgmBox, zakladkiTabsColorsFragment);
        this.fTrans.commit();
    }

    private void showFrag_2() {
        StarsQuranGroupsChapFragment starsQuranGroupsChapFragment = new StarsQuranGroupsChapFragment();
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.frgmBox, starsQuranGroupsChapFragment);
        this.fTrans.commit();
    }

    private void showFrag_OldStars() {
        StarsQuranPageFragment starsQuranPageFragment = new StarsQuranPageFragment();
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.frgmBox, starsQuranPageFragment);
        this.fTrans.commit();
    }

    private void showFrag_Find() {
        FindFrag findFrag = new FindFrag();
        this.fTrans = getSupportFragmentManager().beginTransaction();
        this.fTrans.add(R.id.frgmBox, findFrag);
        this.fTrans.commit();
    }
}
