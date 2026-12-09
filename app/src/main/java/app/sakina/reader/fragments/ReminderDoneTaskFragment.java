package app.sakina.reader.fragments;

import android.app.Activity;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.notifications.AlarmScheduler;
import app.sakina.reader.R;
import app.sakina.reader.screens.ReminderAllListActivity;
import app.sakina.reader.adapters.ReminderArchiveTaskAdapter;
import app.sakina.reader.storage.ReminderDb;
import app.sakina.reader.models.ModelTask;
import java.util.ArrayList;

public class ReminderDoneTaskFragment extends ReminderTaskFragment {
    OnTaskRestoreListener onTaskRestoreListener;

    public interface OnTaskRestoreListener {
        void onTaskRestore(ModelTask modelTask);
    }

    @Override
    public void onAttach(Activity activity) {
        super.onAttach(activity);
        try {
            this.onTaskRestoreListener = (OnTaskRestoreListener) activity;
        } catch (ClassCastException unused) {
            throw new ClassCastException(activity.toString() + " must implement OnTaskRestoreListener");
        }
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.reminder_done_task, viewGroup, false);
        this.recyclerView = (RecyclerView) inflate.findViewById(R.id.rvDoneTasks);
        this.layoutManager = new LinearLayoutManager(getActivity());
        this.recyclerView.setLayoutManager(this.layoutManager);
        this.adapter = new ReminderArchiveTaskAdapter(this);
        this.recyclerView.setAdapter(this.adapter);
        return inflate;
    }

    @Override
    public void addTask(ModelTask modelTask, boolean z) {
        checkAdapter();
        int i = 0;
        while (true) {
            if (i >= this.adapter.getItemCount()) {
                i = -1;
                break;
            }
            if (this.adapter.getItem(i).isTask()) {
                if (modelTask.getDate() < ((ModelTask) this.adapter.getItem(i)).getDate()) {
                    break;
                }
            }
            i++;
        }
        if (i != -1) {
            this.adapter.addItem(i, modelTask);
        } else {
            this.adapter.addItem(modelTask);
        }
        if (z) {
            this.activity.db_reminder.saveTask(modelTask);
        }
    }

    @Override
    public void findTasks(String str) {
        checkAdapter();
        this.adapter.removeAllItems();
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.activity.db_reminder.query().getTasks("rmd_status = ? AND rmd_title LIKE ?", new String[]{Integer.toString(2), "%" + str + "%"}, ReminderDb.TASK_DATE_COLUMN));
        for (int i = 0; i < arrayList.size(); i++) {
            addTask((ModelTask) arrayList.get(i), false);
        }
    }

    @Override
    public void checkAdapter() {
        if (this.adapter == null) {
            if (this.activity == null) {
                this.activity = (ReminderAllListActivity) getActivity();
                this.activity.db_reminder = new ReminderDb(this.activity.getApplicationContext());
            }
            this.adapter = new ReminderArchiveTaskAdapter(this);
            this.adapter.removeAllItems();
            addTaskFromDB();
        }
    }

    @Override
    public void addTaskFromDB() {
        checkAdapter();
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.activity.db_reminder.query().getTasks(ReminderDb.SELECTION_STATUS, new String[]{Integer.toString(2)}, ReminderDb.TASK_DATE_COLUMN));
        for (int i = 0; i < arrayList.size(); i++) {
            addTask((ModelTask) arrayList.get(i), false);
        }
    }

    @Override
    public void moveTask(ModelTask modelTask) {
        if (modelTask.getDate() != 0) {
            AlarmScheduler.setAlarmTaskReminder(getActivity(), modelTask);
        }
        this.onTaskRestoreListener.onTaskRestore(modelTask);
    }
}
