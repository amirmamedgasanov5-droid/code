package app.sakina.reader.screens;

import android.content.Intent;
import android.os.Bundle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.FragmentManager;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.storage.ReminderDb;
import app.sakina.reader.dialogs.ReminderAddingTaskDialogFragment;
import app.sakina.reader.dialogs.ReminderEditTaskDialogFragment;
import app.sakina.reader.fragments.ReminderCurrentTaskFragment;
import app.sakina.reader.fragments.ReminderDoneTaskFragment;
import app.sakina.reader.models.ModelTask;

public class ReminderAddOneActivity extends AppCompatActivity implements ReminderAddingTaskDialogFragment.AddingTaskListener, ReminderCurrentTaskFragment.OnTaskDoneListener, ReminderDoneTaskFragment.OnTaskRestoreListener, ReminderEditTaskDialogFragment.EditingTaskListener {
    private static String LOG_TAG = "myLogs";
    public ReminderDb db_reminder;
    FragmentManager fragmentManager;
    String titleForDilog;

    @Override
    public void onTaskDone(ModelTask modelTask) {
    }

    @Override
    public void onTaskEdited(ModelTask modelTask) {
    }

    @Override
    public void onTaskRestore(ModelTask modelTask) {
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Intent intent = getIntent();
        this.titleForDilog = intent.getStringExtra("title");
        int intExtra = intent.getIntExtra(ReminderAddingTaskDialogFragment.TYPE_KEY, 1);
        String stringExtra = intent.getStringExtra("link");
        this.db_reminder = new ReminderDb(getApplicationContext());
        this.fragmentManager = getSupportFragmentManager();
        ReminderAddingTaskDialogFragment.newInstance(this.titleForDilog, intExtra, stringExtra).show(this.fragmentManager, "AddingTaskDialogFragment");
        setFinishOnTouchOutside(true);
    }

    @Override
    protected void onStart() {
        super.onStart();
        AppLog.d(LOG_TAG, "ReminderAdd_One_Activity: onStart()");
    }

    @Override
    public void onBackPressed() {
        super.onBackPressed();
        AppLog.d(LOG_TAG, "ReminderAdd_One_Activity onBackPressed()");
    }

    @Override
    protected void onResume() {
        super.onResume();
        AppLog.d(LOG_TAG, "ReminderAdd_One_Activity onResume()");
    }

    @Override
    protected void onPause() {
        AppLog.d(LOG_TAG, "ReminderAdd_One_Activity: onPause()");
        super.onPause();
    }

    @Override
    protected void onStop() {
        AppLog.d(LOG_TAG, "ReminderAdd_One_Activity onSTOP()");
        super.onStop();
    }

    @Override
    public void onTaskAdded(ModelTask modelTask) {
        this.db_reminder.saveTask(modelTask);
    }

    @Override
    public void onTaskAddingCancel() {
        finish();
    }
}
