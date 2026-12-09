package app.sakina.reader;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.viewpager.widget.ViewPager;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.tabs.SlidingTabLayout;
import app.sakina.reader.adapters.TabsPagerAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;

public class HomeTabsFragment extends Fragment {
    private int curentPagePos;
    private SlidingTabLayout mSlidingTabLayout;
    private ViewPager mViewPager;
    SharedPreferences sp_Menu;

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.ui_5db, viewGroup, false);
    }

    @Override
    public void onViewCreated(View view, Bundle bundle) {
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        this.curentPagePos = this.sp_Menu.getInt("start_page_pos", 0);
        this.mViewPager = (ViewPager) view.findViewById(R.id.w_5a8);
        ViewPager viewPager = this.mViewPager;
        if (viewPager != null) {
            viewPager.setAdapter(new TabsPagerAdapter(getChildFragmentManager()));
            slushaemPager(this.mViewPager);
        }
        mySlidingTabs(view, this.mViewPager);
        ViewPager viewPager2 = this.mViewPager;
        if (viewPager2 != null) {
            viewPager2.setCurrentItem(this.curentPagePos);
        }
    }

    private void mySlidingTabs(View view, ViewPager viewPager) {
        this.mSlidingTabLayout = (SlidingTabLayout) view.findViewById(R.id.w_6d4);
        this.mSlidingTabLayout.setDistributeEvenly(true);
        this.mSlidingTabLayout.setLightStyle();
        this.mSlidingTabLayout.setViewPager(viewPager);
    }

    private void slushaemPager(ViewPager viewPager) {
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() {
            @Override
            public void onPageScrollStateChanged(int i) {
            }

            @Override
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override
            public void onPageSelected(int i) {
                HomeTabsFragment.this.curentPagePos = i;
                SharedPreferences.Editor edit = HomeTabsFragment.this.sp_Menu.edit();
                edit.putInt("start_page_pos", HomeTabsFragment.this.curentPagePos);
                edit.apply();
            }
        });
    }

    @Override
    public void onDestroy() {
        super.onDestroy();
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putInt("start_page_pos", this.curentPagePos);
        edit.apply();
        AppLog.d(BookmarksDb.LOG_TAG, "onDestroy First_SlidingTabsFragment");
    }
}
