package app.sakina.reader;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.tabs.SlidingTabLayout;

public class BasicTabsFragment extends Fragment {
    static final String LOG_TAG = "SlidingTabsBasicFragment";
    private SlidingTabLayout mSlidingTabLayout;
    private ViewPager mViewPager;

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.ui_562, viewGroup, false);
    }

    @Override
    public void onViewCreated(View view, Bundle bundle) {
        this.mViewPager = (ViewPager) view.findViewById(R.id.w_5a8);
        this.mViewPager.setAdapter(new SamplePagerAdapter());
        this.mSlidingTabLayout = (SlidingTabLayout) view.findViewById(R.id.w_6d4);
        this.mSlidingTabLayout.setViewPager(this.mViewPager);
    }

    class SamplePagerAdapter extends PagerAdapter {
        @Override
        public int getCount() {
            return 10;
        }

        @Override
        public boolean isViewFromObject(View view, Object obj) {
            return obj == view;
        }

        SamplePagerAdapter() {
        }

        @Override
        public CharSequence getPageTitle(int i) {
            return "Глава " + (i + 1);
        }

        @Override
        public Object instantiateItem(ViewGroup viewGroup, int i) {
            View inflate = BasicTabsFragment.this.getActivity().getLayoutInflater().inflate(R.layout.ui_5c3, viewGroup, false);
            viewGroup.addView(inflate);
            ((TextView) inflate.findViewById(R.id.w_73a)).setText(String.valueOf(i + 1));
            AppLog.i(BasicTabsFragment.LOG_TAG, "instantiateItem() [position: " + i + "]");
            return inflate;
        }

        @Override
        public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
            viewGroup.removeView((View) obj);
            AppLog.i(BasicTabsFragment.LOG_TAG, "destroyItem() [position: " + i + "]");
        }
    }
}
