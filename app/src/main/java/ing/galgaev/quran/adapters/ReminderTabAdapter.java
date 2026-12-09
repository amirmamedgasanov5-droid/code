package ing.galgaev.quran.adapters;

import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentStatePagerAdapter;
import ing.galgaev.quran.fragments.ReminderCurrentTaskFragment;
import ing.galgaev.quran.fragments.ReminderDoneTaskFragment;

/* loaded from: classes.dex */
public class ReminderTabAdapter extends FragmentStatePagerAdapter {
    public static final int CURRENT_TASK_FRAGMENT_POSITION = 0;
    public static final int DONE_TASK_FRAGMENT_POSITION = 1;
    private ReminderCurrentTaskFragment currentTaskFragment;
    private ReminderDoneTaskFragment doneTaskFragment;
    private int numberOfTabs;

    public ReminderTabAdapter(FragmentManager fragmentManager, int i) {
        super(fragmentManager);
        this.numberOfTabs = i;
        this.currentTaskFragment = new ReminderCurrentTaskFragment();
        this.doneTaskFragment = new ReminderDoneTaskFragment();
    }

    @Override // androidx.fragment.app.FragmentStatePagerAdapter
    public Fragment getItem(int i) {
        if (i == 0) {
            return this.currentTaskFragment;
        }
        if (i != 1) {
            return null;
        }
        return this.doneTaskFragment;
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return this.numberOfTabs;
    }
}
