package ing.galgaev.quran.fragments;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.View;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.snackbar.Snackbar;
import ing.galgaev.quran.Notif.Notif_Scheduler;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.ReminderAll_List_Activity;
import ing.galgaev.quran.adapters.ReminderTaskAdapter;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.ReminderEditTaskDialogFragment;
import ing.galgaev.quran.intrface.ItemReminder;
import ing.galgaev.quran.objects.ModelTask;

/* loaded from: classes.dex */
public abstract class ReminderTaskFragment extends Fragment {
    public ReminderAll_List_Activity activity;
    protected ReminderTaskAdapter adapter;
    protected RecyclerView.LayoutManager layoutManager;
    protected RecyclerView recyclerView;

    public abstract void addTask(ModelTask modelTask, boolean z);

    public abstract void addTaskFromDB();

    public abstract void checkAdapter();

    public abstract void findTasks(String str);

    public abstract void moveTask(ModelTask modelTask);

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        if (getActivity() != null) {
            this.activity = (ReminderAll_List_Activity) getActivity();
        } else {
            Log.d(Log.MY_LOGS, " ReminderTaskFragment getActivity() == null");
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
            builder.setPositiveButton(R.string.dialog_ok, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.fragments.ReminderTaskFragment.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    ReminderTaskFragment.this.adapter.removeItem(i);
                    zArr[0] = true;
                    Snackbar make = Snackbar.make(ReminderTaskFragment.this.getActivity().findViewById(R.id.coordinator), R.string.dialog_removed, 0);
                    make.setAction(R.string.dialog_cancel, new View.OnClickListener() { // from class: ing.galgaev.quran.fragments.ReminderTaskFragment.1.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            ReminderTaskFragment.this.addTask(ReminderTaskFragment.this.activity.db_reminder.query().getTask(timeStamp), false);
                            zArr[0] = false;
                        }
                    });
                    make.getView().addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: ing.galgaev.quran.fragments.ReminderTaskFragment.1.2
                        @Override // android.view.View.OnAttachStateChangeListener
                        public void onViewAttachedToWindow(View view) {
                        }

                        @Override // android.view.View.OnAttachStateChangeListener
                        public void onViewDetachedFromWindow(View view) {
                            if (zArr[0]) {
                                Notif_Scheduler.removeAlarmTaskReminder(ReminderTaskFragment.this.getActivity(), timeStamp);
                                ReminderTaskFragment.this.activity.db_reminder.removeTask(timeStamp);
                            }
                        }
                    });
                    make.show();
                    dialogInterface.dismiss();
                }
            });
            builder.setNegativeButton(R.string.dialog_cancel, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.fragments.ReminderTaskFragment.2
                @Override // android.content.DialogInterface.OnClickListener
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
