package app.sakina.reader.screens;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.SearchView;
import androidx.appcompat.widget.Toolbar;
import androidx.fragment.app.FragmentManager;
import androidx.viewpager.widget.ViewPager;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.google.android.material.tabs.TabLayout;
import app.sakina.reader.R;
import app.sakina.reader.ScreenStateReceiver;
import app.sakina.reader.adapters.ReminderTabAdapter;
import app.sakina.reader.storage.ReminderDb;
import app.sakina.reader.dialogs.ReminderAddingTaskDialogFragment;
import app.sakina.reader.dialogs.ReminderEditTaskDialogFragment;
import app.sakina.reader.fragments.ReminderCurrentTaskFragment;
import app.sakina.reader.fragments.ReminderDoneTaskFragment;
import app.sakina.reader.fragments.ReminderTaskFragment;
import app.sakina.reader.models.ModelTask;
import app.sakina.reader.widgets.ToastBar;

public class ReminderAllListActivity extends AppCompatActivity implements ReminderAddingTaskDialogFragment.AddingTaskListener, ReminderCurrentTaskFragment.OnTaskDoneListener, ReminderDoneTaskFragment.OnTaskRestoreListener, ReminderEditTaskDialogFragment.EditingTaskListener {
    ReminderTaskFragment currentTaskFragment;
    public ReminderDb db_reminder;
    ReminderTaskFragment doneTaskFragment;
    FragmentManager fragmentManager;
    private boolean isScreenDetectorON;
    private MenuItem menuScreenDetect;
    private SharedPreferences sPref;
    SearchView searchView;
    ReminderTabAdapter tabAdapter;

    void checkDataAfterRestoreActivity() {
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.reminder_main);
        setSupportActionBar((Toolbar) findViewById(R.id.toolbar));
        this.db_reminder = new ReminderDb(getApplicationContext());
        this.fragmentManager = getSupportFragmentManager();
        this.searchView = (SearchView) findViewById(R.id.searchView);
        this.sPref = PreferenceManager.getDefaultSharedPreferences(this);
        this.isScreenDetectorON = this.sPref.getBoolean(ScreenStateReceiver.SCREEN_REMINDER_TURN_ON_PREF_KEY, ScreenStateReceiver.SCREEN_REMINDER_TURN_ON_PREF_VALUE);
        setUI();
    }

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.reminder, menu);
        this.menuScreenDetect = menu.findItem(R.id.screen_reminder_ON_OFF);
        this.menuScreenDetect.setChecked(this.isScreenDetectorON);
        return super.onCreateOptionsMenu(menu);
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() == R.id.screen_reminder_ON_OFF) {
            this.isScreenDetectorON = !this.isScreenDetectorON;
            menuItem.setChecked(this.isScreenDetectorON);
            this.sPref.edit().putBoolean(ScreenStateReceiver.SCREEN_REMINDER_TURN_ON_PREF_KEY, this.isScreenDetectorON).apply();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void setUI() {
        Toolbar toolbar = (Toolbar) findViewById(R.id.toolbar);
        if (toolbar != null) {
            toolbar.setTitleTextColor(getResources().getColor(R.color.white));
            setSupportActionBar(toolbar);
        }
        TabLayout tabLayout = (TabLayout) findViewById(R.id.tab_layout);
        tabLayout.addTab(tabLayout.newTab().setText(R.string.current_task));
        tabLayout.addTab(tabLayout.newTab().setText(R.string.done_task));
        final ViewPager viewPager = (ViewPager) findViewById(R.id.pager);
        this.tabAdapter = new ReminderTabAdapter(this.fragmentManager, 2);
        viewPager.setAdapter(this.tabAdapter);
        viewPager.addOnPageChangeListener(new TabLayout.TabLayoutOnPageChangeListener(tabLayout));
        tabLayout.addOnTabSelectedListener(new TabLayout.OnTabSelectedListener() {
            @Override
            public void onTabReselected(TabLayout.Tab tab) {
            }

            @Override
            public void onTabUnselected(TabLayout.Tab tab) {
            }

            @Override
            public void onTabSelected(TabLayout.Tab tab) {
                viewPager.setCurrentItem(tab.getPosition());
            }
        });
        this.searchView.setOnQueryTextListener(new SearchView.OnQueryTextListener() {
            @Override
            public boolean onQueryTextSubmit(String str) {
                return false;
            }

            @Override
            public boolean onQueryTextChange(String str) {
                if (str.length() == 0) {
                    return false;
                }
                ReminderAllListActivity.this.currentTaskFragment.findTasks(str);
                ReminderAllListActivity.this.doneTaskFragment.findTasks(str);
                return false;
            }
        });
        this.currentTaskFragment = (ReminderCurrentTaskFragment) this.tabAdapter.getItem(0);
        this.doneTaskFragment = (ReminderDoneTaskFragment) this.tabAdapter.getItem(1);
        ((FloatingActionButton) findViewById(R.id.fab)).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                new ReminderAddingTaskDialogFragment().show(ReminderAllListActivity.this.fragmentManager, "AddingTaskDialogFragment");
            }
        });
    }

    @Override
    protected void onResume() {
        super.onResume();
    }

    @Override
    protected void onStart() {
        super.onStart();
        checkDataAfterRestoreActivity();
    }

    @Override
    public void onTaskAdded(ModelTask modelTask) {
        this.currentTaskFragment.addTask(modelTask, true);
    }

    @Override
    public void onTaskAddingCancel() {
        new ToastBar(this, "Напоминание не создано", 48, 100);
    }

    @Override
    public void onTaskDone(ModelTask modelTask) {
        this.doneTaskFragment.addTask(modelTask, false);
    }

    @Override
    public void onTaskRestore(ModelTask modelTask) {
        this.currentTaskFragment.addTask(modelTask, false);
    }

    @Override
    public void onBackPressed() {
        if (!this.searchView.isIconified()) {
            this.searchView.setIconified(true);
        } else {
            super.onBackPressed();
        }
    }

    @Override
    public void onTaskEdited(ModelTask modelTask) {
        this.currentTaskFragment.updateTask(modelTask);
        this.db_reminder.update().task(modelTask);
    }
}
