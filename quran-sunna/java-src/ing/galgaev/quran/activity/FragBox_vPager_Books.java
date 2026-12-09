package ing.galgaev.quran.activity;

import android.os.Bundle;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentPagerAdapter;
import androidx.viewpager.widget.ViewPager;
import ing.galgaev.quran.R;
import ing.galgaev.quran.fragments.CommonListExtFragment;
import ing.galgaev.quran.fragments.NiceReadListFragment;
import ing.galgaev.quran.fragments.StarsQuranFragment;
import ing.galgaev.quran.tab_frags.HadisiNavaviFragment;
import ing.galgaev.quran.tab_frags.KrepostChooser;
import ing.galgaev.quran.tab_frags.NamesFragment;

/* loaded from: classes.dex */
public class FragBox_vPager_Books extends FragmentActivity {
    private MyAdapter mAdapter;
    private ViewPager mPager;

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.common_main_pager);
        getWindow().setFlags(1024, 1024);
        int intExtra = getIntent().getIntExtra("openFragment", 0);
        this.mAdapter = new MyAdapter(getSupportFragmentManager());
        this.mPager = (ViewPager) findViewById(R.id.common_pager);
        this.mPager.setAdapter(this.mAdapter);
        this.mPager.setCurrentItem(intExtra);
    }

    public static class MyAdapter extends FragmentPagerAdapter {
        @Override // androidx.viewpager.widget.PagerAdapter
        public int getCount() {
            return 6;
        }

        public MyAdapter(FragmentManager fragmentManager) {
            super(fragmentManager);
        }

        @Override // androidx.fragment.app.FragmentPagerAdapter
        public Fragment getItem(int i) {
            if (i == 0) {
                return CommonListExtFragment.newInstance(R.array.about_tafsir_exList_res_names);
            }
            if (i == 1) {
                return new StarsQuranFragment();
            }
            if (i == 2) {
                return new KrepostChooser();
            }
            if (i == 3) {
                return new NamesFragment();
            }
            if (i == 4) {
                return new HadisiNavaviFragment();
            }
            if (i != 5) {
                return null;
            }
            return new NiceReadListFragment();
        }
    }
}
