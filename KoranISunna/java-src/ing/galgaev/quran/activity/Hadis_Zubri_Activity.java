package ing.galgaev.quran.activity;

import android.os.Bundle;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentPagerAdapter;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.fragments.HadisNaizustListFragment;

/* loaded from: classes.dex */
public class Hadis_Zubri_Activity extends FragmentActivity {
    static final int PAGE_COUNT = 42;
    int[] adrsHadisNaizustContent = {R.array.hadis_naizust_cont1, R.array.hadis_naizust_cont2, R.array.hadis_naizust_cont3, R.array.hadis_naizust_cont4, R.array.hadis_naizust_cont5, R.array.hadis_naizust_cont6, R.array.hadis_naizust_cont7, R.array.hadis_naizust_cont8, R.array.hadis_naizust_cont9, R.array.hadis_naizust_cont10, R.array.hadis_naizust_cont11, R.array.hadis_naizust_cont12, R.array.hadis_naizust_cont13, R.array.hadis_naizust_cont14, R.array.hadis_naizust_cont15, R.array.hadis_naizust_cont16, R.array.hadis_naizust_cont17, R.array.hadis_naizust_cont18, R.array.hadis_naizust_cont19, R.array.hadis_naizust_cont20, R.array.hadis_naizust_cont21, R.array.hadis_naizust_cont22, R.array.hadis_naizust_cont23, R.array.hadis_naizust_cont24, R.array.hadis_naizust_cont25, R.array.hadis_naizust_cont26, R.array.hadis_naizust_cont27, R.array.hadis_naizust_cont28, R.array.hadis_naizust_cont29, R.array.hadis_naizust_cont30, R.array.hadis_naizust_cont31, R.array.hadis_naizust_cont32, R.array.hadis_naizust_cont33, R.array.hadis_naizust_cont34, R.array.hadis_naizust_cont35, R.array.hadis_naizust_cont36, R.array.hadis_naizust_cont37, R.array.hadis_naizust_cont38, R.array.hadis_naizust_cont39, R.array.hadis_naizust_cont40, R.array.hadis_naizust_cont41, R.array.hadis_naizust_cont42};
    int nomerPage;
    ViewPager pager;
    PagerAdapter pagerAdapter;

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.common_main_pager);
        getWindow().setFlags(1024, 1024);
        this.nomerPage = getIntent().getIntExtra("page", 0);
        this.pager = (ViewPager) findViewById(R.id.common_pager);
        this.pagerAdapter = new MyFragmentPagerAdapter(getSupportFragmentManager());
        this.pager.setAdapter(this.pagerAdapter);
        this.pager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.Hadis_Zubri_Activity.1
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                Log.d(DB_GBookmarks.LOG_TAG, "onPageSelected, position = " + i);
            }
        });
        this.pager.setCurrentItem(this.nomerPage);
    }

    private class MyFragmentPagerAdapter extends FragmentPagerAdapter {
        @Override // androidx.viewpager.widget.PagerAdapter
        public int getCount() {
            return 42;
        }

        public MyFragmentPagerAdapter(FragmentManager fragmentManager) {
            super(fragmentManager);
        }

        @Override // androidx.fragment.app.FragmentPagerAdapter
        public Fragment getItem(int i) {
            return HadisNaizustListFragment.newInstance(Hadis_Zubri_Activity.this.adrsHadisNaizustContent[i], i);
        }
    }
}
