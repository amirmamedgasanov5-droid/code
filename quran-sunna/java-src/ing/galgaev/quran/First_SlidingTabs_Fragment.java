package ing.galgaev.quran;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.viewpager.widget.ViewPager;
import com.example.android.common.logger.Log;
import com.example.android.common.view.SlidingTabLayout;
import ing.galgaev.quran.adapters.TabsPagerAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;

/* loaded from: classes.dex */
public class First_SlidingTabs_Fragment extends Fragment {
    private int curentPagePos;
    private SlidingTabLayout mSlidingTabLayout;
    private ViewPager mViewPager;
    SharedPreferences sp_Menu;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.activitymain_sliding_tabs_layout, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        this.curentPagePos = this.sp_Menu.getInt("start_page_pos", 0);
        this.mViewPager = (ViewPager) view.findViewById(R.id.viewpager);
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
        this.mSlidingTabLayout = (SlidingTabLayout) view.findViewById(R.id.sliding_tabs);
        this.mSlidingTabLayout.setDistributeEvenly(true);
        this.mSlidingTabLayout.setViewPager(viewPager);
    }

    private void slushaemPager(ViewPager viewPager) {
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.First_SlidingTabs_Fragment.1
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                First_SlidingTabs_Fragment.this.curentPagePos = i;
                SharedPreferences.Editor edit = First_SlidingTabs_Fragment.this.sp_Menu.edit();
                edit.putInt("start_page_pos", First_SlidingTabs_Fragment.this.curentPagePos);
                edit.apply();
            }
        });
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putInt("start_page_pos", this.curentPagePos);
        edit.apply();
        Log.d(DB_GBookmarks.LOG_TAG, "onDestroy First_SlidingTabsFragment");
    }
}
