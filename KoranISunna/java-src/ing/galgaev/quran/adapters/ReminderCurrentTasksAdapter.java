package ing.galgaev.quran.adapters;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.res.Resources;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.ReminderTaskAdapter;
import ing.galgaev.quran.fragments.ReminderCurrentTaskFragment;
import ing.galgaev.quran.intrface.ItemReminder;
import ing.galgaev.quran.objects.ModelTask;
import ing.galgaev.quran.objects.ModelTaskSeparator;
import java.util.Calendar;

/* loaded from: classes.dex */
public class ReminderCurrentTasksAdapter extends ReminderTaskAdapter {
    private static final int TYPE_SEPARATOR = 1;
    private static final int TYPE_TASK = 0;

    public ReminderCurrentTasksAdapter(ReminderCurrentTaskFragment reminderCurrentTaskFragment) {
        super(reminderCurrentTaskFragment);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        if (i == 0) {
            View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.reminder_model_task, viewGroup, false);
            return new ReminderTaskAdapter.TaskViewHolder(inflate, (TextView) inflate.findViewById(R.id.tvTaskTitle), (TextView) inflate.findViewById(R.id.tvTaskDate), (ImageView) inflate.findViewById(R.id.cvTaskPriority));
        }
        if (i != 1) {
            return null;
        }
        View inflate2 = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.reminder_separator, viewGroup, false);
        return new ReminderTaskAdapter.SeparatorViewHolder(inflate2, (TextView) inflate2.findViewById(R.id.tvSeparatorName));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder viewHolder, int i) {
        ItemReminder itemReminder = this.items.get(i);
        Resources resources = viewHolder.itemView.getResources();
        if (itemReminder.isTask()) {
            viewHolder.itemView.setEnabled(true);
            final ModelTask modelTask = (ModelTask) itemReminder;
            final ReminderTaskAdapter.TaskViewHolder taskViewHolder = (ReminderTaskAdapter.TaskViewHolder) viewHolder;
            View view = taskViewHolder.itemView;
            taskViewHolder.title.setText(modelTask.getTitle());
            taskViewHolder.date.setText(modelTask.getDataDescription(resources));
            view.setVisibility(0);
            taskViewHolder.priority.setEnabled(true);
            if (modelTask.getRepeatMode() == 2) {
                if (modelTask.getDate() != 0 && modelTask.getDate() < Calendar.getInstance().getTimeInMillis()) {
                    view.setAlpha(0.3f);
                } else {
                    view.setBackgroundColor(resources.getColor(R.color.gray_50));
                }
            }
            taskViewHolder.title.setTextColor(resources.getColor(R.color.primary_text_default_material_light));
            taskViewHolder.date.setTextColor(resources.getColor(R.color.secondary_text_default_material_light));
            taskViewHolder.priority.setColorFilter(resources.getColor(modelTask.getPriorityColor()));
            taskViewHolder.priority.setImageResource(R.drawable.ic_checkbox_blank_circle_white_48dp);
            view.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.ReminderCurrentTasksAdapter.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    ReminderCurrentTasksAdapter.this.getTaskFragment().showTaskEditDialog(modelTask);
                }
            });
            view.setOnLongClickListener(new View.OnLongClickListener() { // from class: ing.galgaev.quran.adapters.ReminderCurrentTasksAdapter.2
                @Override // android.view.View.OnLongClickListener
                public boolean onLongClick(View view2) {
                    new Handler().postDelayed(new Runnable() { // from class: ing.galgaev.quran.adapters.ReminderCurrentTasksAdapter.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            ReminderCurrentTasksAdapter.this.getTaskFragment().removeTaskDialog(taskViewHolder.getLayoutPosition());
                        }
                    }, 700L);
                    return true;
                }
            });
            taskViewHolder.priority.setOnClickListener(new AnonymousClass3(taskViewHolder, modelTask, resources, view));
            return;
        }
        ((ReminderTaskAdapter.SeparatorViewHolder) viewHolder).type.setText(resources.getString(((ModelTaskSeparator) itemReminder).getType()));
    }

    /* renamed from: ing.galgaev.quran.adapters.ReminderCurrentTasksAdapter$3, reason: invalid class name */
    class AnonymousClass3 implements View.OnClickListener {
        final /* synthetic */ View val$itemView;
        final /* synthetic */ Resources val$resources;
        final /* synthetic */ ModelTask val$task;
        final /* synthetic */ ReminderTaskAdapter.TaskViewHolder val$taskViewHolder;

        AnonymousClass3(ReminderTaskAdapter.TaskViewHolder taskViewHolder, ModelTask modelTask, Resources resources, View view) {
            this.val$taskViewHolder = taskViewHolder;
            this.val$task = modelTask;
            this.val$resources = resources;
            this.val$itemView = view;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.val$taskViewHolder.priority.setEnabled(false);
            this.val$task.setStatus(2);
            ReminderCurrentTasksAdapter.this.getTaskFragment().activity.db_reminder.update().status(this.val$task.getTimeStamp(), 2);
            this.val$taskViewHolder.title.setTextColor(this.val$resources.getColor(R.color.primary_text_disabled_material_light));
            this.val$taskViewHolder.date.setTextColor(this.val$resources.getColor(R.color.secondary_text_disabled_material_light));
            this.val$taskViewHolder.priority.setColorFilter(this.val$resources.getColor(this.val$task.getPriorityColor()));
            ObjectAnimator ofFloat = ObjectAnimator.ofFloat(this.val$taskViewHolder.priority, "rotationY", -180.0f, 0.0f);
            ofFloat.addListener(new Animator.AnimatorListener() { // from class: ing.galgaev.quran.adapters.ReminderCurrentTasksAdapter.3.1
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    if (AnonymousClass3.this.val$task.getStatus() == 2) {
                        ObjectAnimator ofFloat2 = ObjectAnimator.ofFloat(AnonymousClass3.this.val$itemView, "translationX", 0.0f, AnonymousClass3.this.val$itemView.getWidth());
                        ObjectAnimator ofFloat3 = ObjectAnimator.ofFloat(AnonymousClass3.this.val$itemView, "translationX", AnonymousClass3.this.val$itemView.getWidth(), 0.0f);
                        ofFloat2.addListener(new Animator.AnimatorListener() { // from class: ing.galgaev.quran.adapters.ReminderCurrentTasksAdapter.3.1.1
                            @Override // android.animation.Animator.AnimatorListener
                            public void onAnimationCancel(Animator animator2) {
                            }

                            @Override // android.animation.Animator.AnimatorListener
                            public void onAnimationRepeat(Animator animator2) {
                            }

                            @Override // android.animation.Animator.AnimatorListener
                            public void onAnimationStart(Animator animator2) {
                            }

                            @Override // android.animation.Animator.AnimatorListener
                            public void onAnimationEnd(Animator animator2) {
                                AnonymousClass3.this.val$itemView.setVisibility(8);
                                ReminderCurrentTasksAdapter.this.getTaskFragment().moveTask(AnonymousClass3.this.val$task);
                                ReminderCurrentTasksAdapter.this.removeItem(AnonymousClass3.this.val$taskViewHolder.getLayoutPosition());
                            }
                        });
                        AnimatorSet animatorSet = new AnimatorSet();
                        animatorSet.play(ofFloat2).before(ofFloat3);
                        animatorSet.start();
                    }
                }
            });
            ofFloat.start();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        return getItem(i).isTask() ? 0 : 1;
    }
}
