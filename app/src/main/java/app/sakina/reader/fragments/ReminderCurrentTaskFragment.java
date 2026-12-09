package app.sakina.reader.fragments;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import app.sakina.reader.notifications.AlarmScheduler;
import app.sakina.reader.R;
import app.sakina.reader.adapters.ReminderCurrentTasksAdapter;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.storage.ReminderDb;
import app.sakina.reader.models.ModelTask;
import app.sakina.reader.models.ModelTaskSeparator;
import java.util.ArrayList;

public class ReminderCurrentTaskFragment extends ReminderTaskFragment {
    OnTaskDoneListener onTaskDoneListener;

    public interface OnTaskDoneListener {
        void onTaskDone(ModelTask modelTask);
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.reminder_fragment_current_task, viewGroup, false);
        this.recyclerView = (RecyclerView) inflate.findViewById(R.id.rvCurrentTasks);
        this.layoutManager = new LinearLayoutManager(getActivity());
        this.recyclerView.setLayoutManager(this.layoutManager);
        this.adapter = new ReminderCurrentTasksAdapter(this);
        this.recyclerView.setAdapter(this.adapter);
        this.onTaskDoneListener = (OnTaskDoneListener) getActivity();
        return inflate;
    }

    @Override
    public void checkAdapter() {
        if (this.adapter == null) {
            if (this.activity.db_reminder == null) {
                this.activity.db_reminder = new ReminderDb(getActivity().getApplicationContext());
            }
            this.adapter = new ReminderCurrentTasksAdapter(this);
            addTaskFromDB();
        }
    }

    @Override
    public void addTask(ModelTask modelTask, boolean z) {
        ModelTaskSeparator modelTaskSeparator = null;
        checkAdapter();
        int i2 = 0;
        while (true) {
            if (i2 >= this.adapter.getItemCount()) {
                i2 = -1;
                break;
            }
            if (this.adapter.getItem(i2).isTask()) {
                if (modelTask.getRepeatMode() == ((ModelTask) this.adapter.getItem(i2)).getRepeatMode()) {
                    break;
                }
            }
            i2++;
        }
        if (i2 != -1) {
            int i3 = i2;
            while (true) {
                if (i3 >= this.adapter.getItemCount()) {
                    break;
                }
                if (this.adapter.getItem(i3).isTask()) {
                    ModelTask modelTask2 = (ModelTask) this.adapter.getItem(i3);
                    if (modelTask.getRepeatMode() == modelTask2.getRepeatMode() && modelTask.getDate() < modelTask2.getDate()) {
                        i2 = i3;
                        break;
                    }
                }
                i3++;
            }
        }
        AppLog.d(AppLog.MY_LOGS, "Добавить НАШЕЛ позицию - " + i2);
        if (modelTask.getRepeatMode() == 0) {
            modelTask.setDateStatus(R.string.separator_everyday);
            if (!this.adapter.containsSeparatorEveryDay) {
                this.adapter.containsSeparatorEveryDay = true;
                modelTaskSeparator = new ModelTaskSeparator(R.string.separator_everyday);
            }
        } else if (modelTask.getRepeatMode() == 1) {
            modelTask.setDateStatus(R.string.separator_dayinweek);
            if (!this.adapter.containsSeparatorDayInWeek) {
                this.adapter.containsSeparatorDayInWeek = true;
                modelTaskSeparator = new ModelTaskSeparator(R.string.separator_dayinweek);
            }
        } else {
            if (modelTask.getRepeatMode() == 2) {
                modelTask.setDateStatus(R.string.separator_onetime);
                if (!this.adapter.containsSeparatorOneTime) {
                    this.adapter.containsSeparatorOneTime = true;
                    modelTaskSeparator = new ModelTaskSeparator(R.string.separator_onetime);
                }
            }
        }
        if (i2 != -1) {
            if (!this.adapter.getItem(i2 - 1).isTask() && i2 - 2 >= 0 && this.adapter.getItem(i2 - 2).isTask()) {
                AppLog.d(AppLog.MY_LOGS, "от найденной  на 2 позиции  назад Напоминание? " + i2);
                if (((ModelTask) this.adapter.getItem(i2 - 2)).getDateStatus() == modelTask.getDateStatus()) {
                    i2--;
                    AppLog.d(AppLog.MY_LOGS, "Статусы сошлись " + i2);
                }
            }
            if (modelTaskSeparator != null) {
                this.adapter.addItem(i2 - 1, modelTaskSeparator);
            }
            this.adapter.addItem(i2, modelTask);
        } else {
            if (modelTaskSeparator != null) {
                this.adapter.addItem(modelTaskSeparator);
            }
            this.adapter.addItem(modelTask);
            AppLog.d(AppLog.MY_LOGS, "Просто добавил в конец " + i2);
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
        arrayList.addAll(this.activity.db_reminder.query().getTasks("rmd_title LIKE ? AND rmd_status = ? OR rmd_status = ?", new String[]{"%" + str + "%", Integer.toString(1), Integer.toString(0)}, ReminderDb.TASK_DATE_COLUMN));
        for (int i = 0; i < arrayList.size(); i++) {
            AppLog.d("data", "Title = " + ((ModelTask) arrayList.get(i)).getTitle());
            addTask((ModelTask) arrayList.get(i), false);
        }
    }

    @Override
    public void addTaskFromDB() {
        checkAdapter();
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.activity.db_reminder.query().getTasks("rmd_status = ? OR rmd_status = ?", new String[]{Integer.toString(1), Integer.toString(0)}, ReminderDb.TASK_REPEAT_MODE_COLUMN));
        for (int i = 0; i < arrayList.size(); i++) {
            myAddTask((ModelTask) arrayList.get(i));
        }
    }

    private void myAddTask(ModelTask modelTask) {
        ModelTaskSeparator modelTaskSeparator = null;
        if (modelTask.getRepeatMode() == 0) {
            modelTask.setDateStatus(R.string.separator_everyday);
            if (!this.adapter.containsSeparatorEveryDay) {
                this.adapter.containsSeparatorEveryDay = true;
                modelTaskSeparator = new ModelTaskSeparator(R.string.separator_everyday);
            }
        } else if (modelTask.getRepeatMode() == 1) {
            modelTask.setDateStatus(R.string.separator_dayinweek);
            if (!this.adapter.containsSeparatorDayInWeek) {
                this.adapter.containsSeparatorDayInWeek = true;
                modelTaskSeparator = new ModelTaskSeparator(R.string.separator_dayinweek);
            }
        } else {
            if (modelTask.getRepeatMode() == 2) {
                modelTask.setDateStatus(R.string.separator_onetime);
                if (!this.adapter.containsSeparatorOneTime) {
                    this.adapter.containsSeparatorOneTime = true;
                    modelTaskSeparator = new ModelTaskSeparator(R.string.separator_onetime);
                }
            }
        }
        if (modelTaskSeparator != null) {
            this.adapter.addItem(modelTaskSeparator);
        }
        this.adapter.addItem(modelTask);
    }

    @Override
    public void moveTask(ModelTask modelTask) {
        AlarmScheduler.removeAlarmTaskReminder(getActivity(), modelTask.getTimeStamp());
        this.onTaskDoneListener.onTaskDone(modelTask);
    }
}
