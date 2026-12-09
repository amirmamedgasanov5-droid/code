package app.sakina.reader.fragments;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.View;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.snackbar.Snackbar;
import app.sakina.reader.notifications.AlarmScheduler;
import app.sakina.reader.R;
import app.sakina.reader.screens.ReminderAllListActivity;
import app.sakina.reader.adapters.ReminderTaskAdapter;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.dialogs.ReminderEditTaskDialogFragment;
import app.sakina.reader.contracts.ItemReminder;
import app.sakina.reader.models.ModelTask;

public abstract class ReminderTaskFragment extends Fragment {
    public ReminderAllListActivity activity;
    protected ReminderTaskAdapter adapter;
    protected RecyclerView.LayoutManager layoutManager;
    protected RecyclerView recyclerView;

    public abstract void addTask(ModelTask modelTask, boolean z);

    public abstract void addTaskFromDB();

    public abstract void checkAdapter();

    public abstract void findTasks(String str);

    public abstract void moveTask(ModelTask modelTask);

    @Override
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        if (getActivity() != null) {
            this.activity = (ReminderAllListActivity) getActivity();
        } else {
            AppLog.d(AppLog.MY_LOGS, " ReminderTaskFragment getActivity() == null");
        }
        addTaskFromDB();
    }

    public void updateTask(ModelTask modelTask) {
        this.adapter.updateTask(modelTask);
    }

    public void removeTaskDialog(final int i) {
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setMessage(R.string.dialog_removing_message);
        ItemReminder item = this.adapter.getItem(i);
        if (item.isTask()) {
            final long timeStamp = ((ModelTask) item).getTimeStamp();
            final boolean[] zArr = {false};
            builder.setPositiveButton(R.string.dialog_ok, new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface dialogInterface, int i2) {
                    ReminderTaskFragment.this.adapter.removeItem(i);
                    zArr[0] = true;
                    Snackbar make = Snackbar.make(ReminderTaskFragment.this.getActivity().findViewById(R.id.coordinator), R.string.dialog_removed, 0);
                    make.setAction(R.string.dialog_cancel, new View.OnClickListener() {
                        @Override
                        public void onClick(View view) {
                            ReminderTaskFragment.this.addTask(ReminderTaskFragment.this.activity.db_reminder.query().getTask(timeStamp), false);
                            zArr[0] = false;
                        }
                    });
                    make.getView().addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                        @Override
                        public void onViewAttachedToWindow(View view) {
                        }

                        @Override
                        public void onViewDetachedFromWindow(View view) {
                            if (zArr[0]) {
                                AlarmScheduler.removeAlarmTaskReminder(ReminderTaskFragment.this.getActivity(), timeStamp);
                                ReminderTaskFragment.this.activity.db_reminder.removeTask(timeStamp);
                            }
                        }
                    });
                    make.show();
                    dialogInterface.dismiss();
                }
            });
            builder.setNegativeButton(R.string.dialog_cancel, new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface dialogInterface, int i2) {
                    dialogInterface.cancel();
                }
            });
        }
        builder.show();
    }

    public void showTaskEditDialog(ModelTask modelTask) {
        ReminderEditTaskDialogFragment.newInstance(modelTask).show(getFragmentManager(), "ReminderEditTaskDialogFragment");
    }
}
