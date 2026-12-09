package app.sakina.reader.screens;

import android.os.Bundle;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentPagerAdapter;
import androidx.viewpager.widget.ViewPager;
import app.sakina.reader.R;
import app.sakina.reader.fragments.CommonListExtendedFragment;
import app.sakina.reader.fragments.FocusReadingListFragment;
import app.sakina.reader.fragments.FavoritesQuranFragment;
import app.sakina.reader.pages.HadithNawawiFragment;
import app.sakina.reader.pages.AzkarChooser;
import app.sakina.reader.pages.NamesFragment;

public class BoxPagerActivity extends FragmentActivity {
    private MyAdapter mAdapter;
    private ViewPager mPager;

    @Override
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
        @Override
        public int getCount() {
            return 6;
        }

        public MyAdapter(FragmentManager fragmentManager) {
            super(fragmentManager);
        }

        @Override
        public Fragment getItem(int i) {
            if (i == 0) {
                return CommonListExtendedFragment.newInstance(R.array.about_tafsir_exList_res_names);
            }
            if (i == 1) {
                return new FavoritesQuranFragment();
            }
            if (i == 2) {
                return new AzkarChooser();
            }
            if (i == 3) {
                return new NamesFragment();
            }
            if (i == 4) {
                return new HadithNawawiFragment();
            }
            if (i != 5) {
                return null;
            }
            return new FocusReadingListFragment();
        }
    }
}
