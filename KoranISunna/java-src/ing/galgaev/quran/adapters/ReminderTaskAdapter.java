package ing.galgaev.quran.adapters;

import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.fragments.ReminderTaskFragment;
import ing.galgaev.quran.intrface.ItemReminder;
import ing.galgaev.quran.objects.ModelTask;
import ing.galgaev.quran.objects.ModelTaskSeparator;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public abstract class ReminderTaskAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    public boolean containsSeparatorDayInWeek;
    public boolean containsSeparatorEveryDay;
    public boolean containsSeparatorFuture;
    public boolean containsSeparatorOneTime;
    public boolean containsSeparatorOverdue;
    public boolean containsSeparatorToday;
    public boolean containsSeparatorTomorrow;
    List<ItemReminder> items = new ArrayList();
    ReminderTaskFragment taskFragment;

    public ReminderTaskAdapter(ReminderTaskFragment reminderTaskFragment) {
        this.taskFragment = reminderTaskFragment;
    }

    public void updateTask(ModelTask modelTask) {
        for (int i = 0; i < getItemCount(); i++) {
            if (getItem(i).isTask()) {
                if (modelTask.getTimeStamp() == ((ModelTask) getItem(i)).getTimeStamp()) {
                    removeItem(i);
                    getTaskFragment().addTask(modelTask, false);
                }
            }
        }
    }

    public ItemReminder getItem(int i) {
        return this.items.get(i);
    }

    public void addItem(ItemReminder itemReminder) {
        this.items.add(itemReminder);
        notifyItemInserted(getItemCount() - 1);
    }

    public void addItem(int i, ItemReminder itemReminder) {
        this.items.add(i, itemReminder);
        notifyItemInserted(i);
    }

    public void removeItem(int i) {
        if (i < 0 || i > getItemCount() - 1) {
            return;
        }
        this.items.remove(i);
        notifyItemRemoved(i);
        int i2 = i - 1;
        if (i2 >= 0 && i <= getItemCount() - 1) {
            if (getItem(i).isTask() || getItem(i2).isTask()) {
                return;
            }
            checkSeparators(((ModelTaskSeparator) getItem(i2)).getType());
            this.items.remove(i2);
            notifyItemRemoved(i2);
            return;
        }
        if (getItemCount() - 1 < 0 || getItem(getItemCount() - 1).isTask()) {
            return;
        }
        checkSeparators(((ModelTaskSeparator) getItem(getItemCount() - 1)).getType());
        int itemCount = getItemCount() - 1;
        this.items.remove(itemCount);
        notifyItemRemoved(itemCount);
    }

    public void checkSeparators(int i) {
        switch (i) {
            case R.string.separator_dayinweek /* 2131755434 */:
                this.containsSeparatorDayInWeek = false;
                break;
            case R.string.separator_everyday /* 2131755435 */:
                this.containsSeparatorEveryDay = false;
                break;
            case R.string.separator_future /* 2131755436 */:
                this.containsSeparatorFuture = false;
                break;
            case R.string.separator_onetime /* 2131755437 */:
                this.containsSeparatorOneTime = false;
                break;
            case R.string.separator_overdue /* 2131755438 */:
                this.containsSeparatorOverdue = false;
                break;
            case R.string.separator_today /* 2131755439 */:
                this.containsSeparatorToday = false;
                break;
            case R.string.separator_tomorrow /* 2131755440 */:
                this.containsSeparatorTomorrow = false;
                break;
        }
    }

    public void removeAllItems() {
        if (getItemCount() != 0) {
            this.items = new ArrayList();
            notifyDataSetChanged();
            this.containsSeparatorEveryDay = false;
            this.containsSeparatorDayInWeek = false;
            this.containsSeparatorOneTime = false;
            this.containsSeparatorOverdue = false;
            this.containsSeparatorToday = false;
            this.containsSeparatorTomorrow = false;
            this.containsSeparatorFuture = false;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.items.size();
    }

    protected class TaskViewHolder extends RecyclerView.ViewHolder {
        protected TextView date;
        protected ImageView priority;
        protected TextView title;

        public TaskViewHolder(View view, TextView textView, TextView textView2, ImageView imageView) {
            super(view);
            this.title = textView;
            this.date = textView2;
            this.priority = imageView;
        }
    }

    protected class SeparatorViewHolder extends RecyclerView.ViewHolder {
        protected TextView type;

        public SeparatorViewHolder(View view, TextView textView) {
            super(view);
            this.type = textView;
        }
    }

    public ReminderTaskFragment getTaskFragment() {
        return this.taskFragment;
    }
}
