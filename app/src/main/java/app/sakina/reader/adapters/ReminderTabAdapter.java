package app.sakina.reader.adapters;

import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentStatePagerAdapter;
import app.sakina.reader.fragments.ReminderCurrentTaskFragment;
import app.sakina.reader.fragments.ReminderDoneTaskFragment;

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

    @Override
    public Fragment getItem(int i) {
        if (i == 0) {
            return this.currentTaskFragment;
        }
        if (i != 1) {
            return null;
        }
        return this.doneTaskFragment;
    }

    @Override
    public int getCount() {
        return this.numberOfTabs;
    }
}
