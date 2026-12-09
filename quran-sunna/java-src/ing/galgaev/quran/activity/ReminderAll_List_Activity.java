package ing.galgaev.quran.activity;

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
import ing.galgaev.quran.R;
import ing.galgaev.quran.ScreenReceiver;
import ing.galgaev.quran.adapters.ReminderTabAdapter;
import ing.galgaev.quran.database.DB_Reminder;
import ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment;
import ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment;
import ing.galgaev.quran.fragments.ReminderCurrentTaskFragment;
import ing.galgaev.quran.fragments.ReminderDoneTaskFragment;
import ing.galgaev.quran.fragments.ReminderTaskFragment;
import ing.galgaev.quran.objects.ModelTask;
import ing.galgaev.quran.saview.VaiToast;

/* loaded from: classes.dex */
public class ReminderAll_List_Activity extends AppCompatActivity implements ReminderAddingTaskDialogFragment.AddingTaskListener, ReminderCurrentTaskFragment.OnTaskDoneListener, ReminderDoneTaskFragment.OnTaskRestoreListener, ReminderEditTaskDialogFragment.EditingTaskListener {
    ReminderTaskFragment currentTaskFragment;
    public DB_Reminder db_reminder;
    ReminderTaskFragment doneTaskFragment;
    FragmentManager fragmentManager;
    private boolean isScreenDetectorON;
    private MenuItem menuScreenDetect;
    private SharedPreferences sPref;
    SearchView searchView;
    ReminderTabAdapter tabAdapter;

    void checkDataAfterRestoreActivity() {
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.reminder_main);
        setSupportActionBar((Toolbar) findViewById(R.id.toolbar));
        this.db_reminder = new DB_Reminder(getApplicationContext());
        this.fragmentManager = getSupportFragmentManager();
        this.searchView = (SearchView) findViewById(R.id.searchView);
        this.sPref = PreferenceManager.getDefaultSharedPreferences(this);
        this.isScreenDetectorON = this.sPref.getBoolean(ScreenReceiver.SCREEN_REMINDER_TURN_ON_PREF_KEY, ScreenReceiver.SCREEN_REMINDER_TURN_ON_PREF_VALUE);
        setUI();
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.reminder, menu);
        this.menuScreenDetect = menu.findItem(R.id.screen_reminder_ON_OFF);
        this.menuScreenDetect.setChecked(this.isScreenDetectorON);
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() == R.id.screen_reminder_ON_OFF) {
            this.isScreenDetectorON = !this.isScreenDetectorON;
            menuItem.setChecked(this.isScreenDetectorON);
            this.sPref.edit().putBoolean(ScreenReceiver.SCREEN_REMINDER_TURN_ON_PREF_KEY, this.isScreenDetectorON).apply();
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
        tabLayout.addOnTabSelectedListener(new TabLayout.OnTabSelectedListener() { // from class: ing.galgaev.quran.activity.ReminderAll_List_Activity.1
            @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
            public void onTabReselected(TabLayout.Tab tab) {
            }

            @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
            public void onTabUnselected(TabLayout.Tab tab) {
            }

            @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
            public void onTabSelected(TabLayout.Tab tab) {
                viewPager.setCurrentItem(tab.getPosition());
            }
        });
        this.searchView.setOnQueryTextListener(new SearchView.OnQueryTextListener() { // from class: ing.galgaev.quran.activity.ReminderAll_List_Activity.2
            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextSubmit(String str) {
                return false;
            }

            @Override // androidx.appcompat.widget.SearchView.OnQueryTextListener
            public boolean onQueryTextChange(String str) {
                if (str.length() == 0) {
                    return false;
                }
                ReminderAll_List_Activity.this.currentTaskFragment.findTasks(str);
                ReminderAll_List_Activity.this.doneTaskFragment.findTasks(str);
                return false;
            }
        });
        this.currentTaskFragment = (ReminderCurrentTaskFragment) this.tabAdapter.getItem(0);
        this.doneTaskFragment = (ReminderDoneTaskFragment) this.tabAdapter.getItem(1);
        ((FloatingActionButton) findViewById(R.id.fab)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.ReminderAll_List_Activity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                new ReminderAddingTaskDialogFragment().show(ReminderAll_List_Activity.this.fragmentManager, "AddingTaskDialogFragment");
            }
        });
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        checkDataAfterRestoreActivity();
    }

    @Override // ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.AddingTaskListener
    public void onTaskAdded(ModelTask modelTask) {
        this.currentTaskFragment.addTask(modelTask, true);
    }

    @Override // ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.AddingTaskListener
    public void onTaskAddingCancel() {
        new VaiToast(this, "Напоминание не создано", 48, 100);
    }

    @Override // ing.galgaev.quran.fragments.ReminderCurrentTaskFragment.OnTaskDoneListener
    public void onTaskDone(ModelTask modelTask) {
        this.doneTaskFragment.addTask(modelTask, false);
    }

    @Override // ing.galgaev.quran.fragments.ReminderDoneTaskFragment.OnTaskRestoreListener
    public void onTaskRestore(ModelTask modelTask) {
        this.currentTaskFragment.addTask(modelTask, false);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (!this.searchView.isIconified()) {
            this.searchView.setIconified(true);
        } else {
            super.onBackPressed();
        }
    }

    @Override // ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.EditingTaskListener
    public void onTaskEdited(ModelTask modelTask) {
        this.currentTaskFragment.updateTask(modelTask);
        this.db_reminder.update().task(modelTask);
    }
}
