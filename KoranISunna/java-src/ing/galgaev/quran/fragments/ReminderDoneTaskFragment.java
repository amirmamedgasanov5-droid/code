package ing.galgaev.quran.fragments;

import android.app.Activity;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.Notif.Notif_Scheduler;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.ReminderAll_List_Activity;
import ing.galgaev.quran.adapters.ReminderArchiveTaskAdapter;
import ing.galgaev.quran.database.DB_Reminder;
import ing.galgaev.quran.objects.ModelTask;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class ReminderDoneTaskFragment extends ReminderTaskFragment {
    OnTaskRestoreListener onTaskRestoreListener;

    public interface OnTaskRestoreListener {
        void onTaskRestore(ModelTask modelTask);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.fragment.app.Fragment
    public void onAttach(Activity activity) {
        super.onAttach(activity);
        try {
            this.onTaskRestoreListener = (OnTaskRestoreListener) activity;
        } catch (ClassCastException unused) {
            throw new ClassCastException(activity.toString() + " must implement OnTaskRestoreListener");
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.reminder_done_task, viewGroup, false);
        this.recyclerView = (RecyclerView) inflate.findViewById(R.id.rvDoneTasks);
        this.layoutManager = new LinearLayoutManager(getActivity());
        this.recyclerView.setLayoutManager(this.layoutManager);
        this.adapter = new ReminderArchiveTaskAdapter(this);
        this.recyclerView.setAdapter(this.adapter);
        return inflate;
    }

    @Override // ing.galgaev.quran.fragments.ReminderTaskFragment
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

    @Override // ing.galgaev.quran.fragments.ReminderTaskFragment
    public void findTasks(String str) {
        checkAdapter();
        this.adapter.removeAllItems();
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.activity.db_reminder.query().getTasks("rmd_status = ? AND rmd_title LIKE ?", new String[]{Integer.toString(2), "%" + str + "%"}, DB_Reminder.TASK_DATE_COLUMN));
        for (int i = 0; i < arrayList.size(); i++) {
            addTask((ModelTask) arrayList.get(i), false);
        }
    }

    @Override // ing.galgaev.quran.fragments.ReminderTaskFragment
    public void checkAdapter() {
        if (this.adapter == null) {
            if (this.activity == null) {
                this.activity = (ReminderAll_List_Activity) getActivity();
                this.activity.db_reminder = new DB_Reminder(this.activity.getApplicationContext());
            }
            this.adapter = new ReminderArchiveTaskAdapter(this);
            this.adapter.removeAllItems();
            addTaskFromDB();
        }
    }

    @Override // ing.galgaev.quran.fragments.ReminderTaskFragment
    public void addTaskFromDB() {
        checkAdapter();
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.activity.db_reminder.query().getTasks(DB_Reminder.SELECTION_STATUS, new String[]{Integer.toString(2)}, DB_Reminder.TASK_DATE_COLUMN));
        for (int i = 0; i < arrayList.size(); i++) {
            addTask((ModelTask) arrayList.get(i), false);
        }
    }

    @Override // ing.galgaev.quran.fragments.ReminderTaskFragment
    public void moveTask(ModelTask modelTask) {
        if (modelTask.getDate() != 0) {
            Notif_Scheduler.setAlarmTaskReminder(getActivity(), modelTask);
        }
        this.onTaskRestoreListener.onTaskRestore(modelTask);
    }
}
