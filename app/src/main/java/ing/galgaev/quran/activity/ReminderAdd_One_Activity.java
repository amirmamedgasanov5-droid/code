package ing.galgaev.quran.activity;

import android.content.Intent;
import android.os.Bundle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.FragmentManager;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.database.DB_Reminder;
import ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment;
import ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment;
import ing.galgaev.quran.fragments.ReminderCurrentTaskFragment;
import ing.galgaev.quran.fragments.ReminderDoneTaskFragment;
import ing.galgaev.quran.objects.ModelTask;

/* loaded from: classes.dex */
public class ReminderAdd_One_Activity extends AppCompatActivity implements ReminderAddingTaskDialogFragment.AddingTaskListener, ReminderCurrentTaskFragment.OnTaskDoneListener, ReminderDoneTaskFragment.OnTaskRestoreListener, ReminderEditTaskDialogFragment.EditingTaskListener {
    private static String LOG_TAG = "myLogs";
    public DB_Reminder db_reminder;
    FragmentManager fragmentManager;
    String titleForDilog;

    @Override // ing.galgaev.quran.fragments.ReminderCurrentTaskFragment.OnTaskDoneListener
    public void onTaskDone(ModelTask modelTask) {
    }

    @Override // ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment.EditingTaskListener
    public void onTaskEdited(ModelTask modelTask) {
    }

    @Override // ing.galgaev.quran.fragments.ReminderDoneTaskFragment.OnTaskRestoreListener
    public void onTaskRestore(ModelTask modelTask) {
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Intent intent = getIntent();
        this.titleForDilog = intent.getStringExtra("title");
        int intExtra = intent.getIntExtra(ReminderAddingTaskDialogFragment.TYPE_KEY, 1);
        String stringExtra = intent.getStringExtra("link");
        this.db_reminder = new DB_Reminder(getApplicationContext());
        this.fragmentManager = getSupportFragmentManager();
        ReminderAddingTaskDialogFragment.newInstance(this.titleForDilog, intExtra, stringExtra).show(this.fragmentManager, "AddingTaskDialogFragment");
        setFinishOnTouchOutside(true);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        Log.d(LOG_TAG, "ReminderAdd_One_Activity: onStart()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
        Log.d(LOG_TAG, "ReminderAdd_One_Activity onBackPressed()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        Log.d(LOG_TAG, "ReminderAdd_One_Activity onResume()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        Log.d(LOG_TAG, "ReminderAdd_One_Activity: onPause()");
        super.onPause();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        Log.d(LOG_TAG, "ReminderAdd_One_Activity onSTOP()");
        super.onStop();
    }

    @Override // ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.AddingTaskListener
    public void onTaskAdded(ModelTask modelTask) {
        this.db_reminder.saveTask(modelTask);
    }

    @Override // ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment.AddingTaskListener
    public void onTaskAddingCancel() {
        finish();
    }
}
