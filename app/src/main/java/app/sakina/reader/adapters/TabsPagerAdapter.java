package app.sakina.reader.adapters;

import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentPagerAdapter;
import app.sakina.reader.models.PanelLayout;
import app.sakina.reader.pages.HadithNawawiFragment;
import app.sakina.reader.pages.AzkarChooser;
import app.sakina.reader.pages.NamesFragment;
import app.sakina.reader.pages.QuranFragment;

public class TabsPagerAdapter extends FragmentPagerAdapter {
    private String[] names;

    @Override
    public int getCount() {
        return 5;
    }

    public TabsPagerAdapter(FragmentManager fragmentManager) {
        super(fragmentManager);
        this.names = new String[]{"Сегодня", PanelLayout.BOOK_QURAN, "Азкары", "Имена", "Хадис"};
    }

    @Override
    public CharSequence getPageTitle(int i) {
        return this.names[i];
    }

    @Override
    public Fragment getItem(int i) {
        if (i == 0) {
            return new app.sakina.reader.pages.TodayFragment();
        }
        i--;
        if (i == 0) {
            return new QuranFragment();
        }
        if (i == 1) {
            return new AzkarChooser();
        }
        if (i == 2) {
            return new NamesFragment();
        }
        if (i != 3) {
            return null;
        }
        return new HadithNawawiFragment();
    }
}
