package ing.galgaev.quran.fragments;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentPagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.example.android.common.view.SlidingTabLayoutMyMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.objects.ColorPagerItem;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class ZakladkiTabsColorsFragment extends Fragment {
    static final String LOG_TAG = "SlidingTabsColorsFragment";
    private SlidingTabLayoutMyMiX mSlidingTabLayoutMyMiX;
    private List<ColorPagerItem> mTabs = new ArrayList();
    private ViewPager mViewPager;

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (this.mTabs.size() == 0) {
            this.mTabs.add(new ColorPagerItem("Стр.", -16744448, 855638016));
            this.mTabs.add(new ColorPagerItem("Джуз", -16730956, 855638016));
            this.mTabs.add(new ColorPagerItem("Суджуд", -13312, 855638016));
            this.mTabs.add(new ColorPagerItem("Дуа", -6302720, 855638016));
            this.mTabs.add(new ColorPagerItem("Таухид", -1, 855638016));
            this.mTabs.add(new ColorPagerItem("Шахада", -10496, 855638016));
            this.mTabs.add(new ColorPagerItem("Ширк", -65536, 855638016));
            this.mTabs.add(new ColorPagerItem("Раскрытие груди", -16711681, 855638016));
            this.mTabs.add(new ColorPagerItem("Сира", -65281, 855638016));
            this.mTabs.add(new ColorPagerItem("Основы", -16711681, 855638016));
            setHasOptionsMenu(true);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.zakladki_main_color_fragment, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        this.mViewPager = (ViewPager) view.findViewById(R.id.viewpager);
        this.mViewPager.setAdapter(new SampleFragmentPagerAdapter(getChildFragmentManager()));
        this.mSlidingTabLayoutMyMiX = (SlidingTabLayoutMyMiX) view.findViewById(R.id.sliding_tabs);
        this.mSlidingTabLayoutMyMiX.setViewPager(this.mViewPager);
        this.mSlidingTabLayoutMyMiX.setCustomTabColorizer(new SlidingTabLayoutMyMiX.TabColorizer() { // from class: ing.galgaev.quran.fragments.ZakladkiTabsColorsFragment.1
            @Override // com.example.android.common.view.SlidingTabLayoutMyMiX.TabColorizer
            public int getIndicatorColor(int i) {
                return ((ColorPagerItem) ZakladkiTabsColorsFragment.this.mTabs.get(i)).getIndicatorColor();
            }

            @Override // com.example.android.common.view.SlidingTabLayoutMyMiX.TabColorizer
            public int getDividerColor(int i) {
                return ((ColorPagerItem) ZakladkiTabsColorsFragment.this.mTabs.get(i)).getDividerColor();
            }
        });
        this.mViewPager.setCurrentItem(this.mTabs.size() - 1);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menu.clear();
        super.onCreateOptionsMenu(menu, menuInflater);
    }

    class SampleFragmentPagerAdapter extends FragmentPagerAdapter {
        SampleFragmentPagerAdapter(FragmentManager fragmentManager) {
            super(fragmentManager);
        }

        @Override // androidx.fragment.app.FragmentPagerAdapter
        public Fragment getItem(int i) {
            if (i == 9) {
                return CommonListFragment.newInstance(R.array.osnoveri_chapt, R.array.osnoveri_cont_names);
            }
            if (i == 8) {
                return CommonListExtFragment.newInstance(R.array.sira_exList_res_names);
            }
            if (i == 7) {
                return CommonListFragment.newInstance(R.array.opengrud_chap, R.array.opengrud_cont_names);
            }
            if (i == 6) {
                return CommonListExtFragment.newInstance(R.array.shirk_exList_res_names);
            }
            if (i == 5) {
                return CommonListFragment.newInstance(R.array.shahada_chap, R.array.shahada_cont_names);
            }
            if (i == 4) {
                return CommonListFragment.newInstance(R.array.know_Tauhid_chap, R.array.know_Tauhid_cont_names);
            }
            if (i == 3) {
                return CommonListExtFragment.newInstance(R.array.dua_exList_res_names);
            }
            if (i == 2) {
                return CommonListFragment.newInstance(R.array.sudjud_quran_chap, R.array.sudjud_res_cont_names);
            }
            if (i == 1) {
                return new JuzeFragment();
            }
            if (i != 0) {
                return ((ColorPagerItem) ZakladkiTabsColorsFragment.this.mTabs.get(i)).createFragment();
            }
            return CommonListFragment.newInstance(R.array.stranica_chap, R.array.stranica_cont_names);
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public int getCount() {
            return ZakladkiTabsColorsFragment.this.mTabs.size();
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public CharSequence getPageTitle(int i) {
            return ((ColorPagerItem) ZakladkiTabsColorsFragment.this.mTabs.get(i)).getTitle();
        }
    }
}
