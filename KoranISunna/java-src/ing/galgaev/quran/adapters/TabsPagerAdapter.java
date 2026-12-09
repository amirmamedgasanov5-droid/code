package ing.galgaev.quran.adapters;

import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentPagerAdapter;
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.tab_frags.HadisiNavaviFragment;
import ing.galgaev.quran.tab_frags.KrepostChooser;
import ing.galgaev.quran.tab_frags.NamesFragment;
import ing.galgaev.quran.tab_frags.QuranFragment;

/* loaded from: classes.dex */
public class TabsPagerAdapter extends FragmentPagerAdapter {
    private String[] names;

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return 4;
    }

    public TabsPagerAdapter(FragmentManager fragmentManager) {
        super(fragmentManager);
        this.names = new String[]{Panel_Construction.BOOK_QURAN, "Азкары", "Имена", "Хадис"};
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public CharSequence getPageTitle(int i) {
        return this.names[i];
    }

    @Override // androidx.fragment.app.FragmentPagerAdapter
    public Fragment getItem(int i) {
        if (i == 0) {
            return new QuranFragment();
        }
        if (i == 1) {
            return new KrepostChooser();
        }
        if (i == 2) {
            return new NamesFragment();
        }
        if (i != 3) {
            return null;
        }
        return new HadisiNavaviFragment();
    }
}
