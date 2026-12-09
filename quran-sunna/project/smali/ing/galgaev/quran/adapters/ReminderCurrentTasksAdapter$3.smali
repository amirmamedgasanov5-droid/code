.class Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;
.super Ljava/lang/Object;
.source "ReminderCurrentTasksAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;

.field final synthetic val$itemView:Landroid/view/View;

.field final synthetic val$resources:Landroid/content/res/Resources;

.field final synthetic val$task:Ling/galgaev/quran/objects/ModelTask;

.field final synthetic val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;Ling/galgaev/quran/objects/ModelTask;Landroid/content/res/Resources;Landroid/view/View;)V
    .locals 0

    .line 118
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->this$0:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;

    iput-object p2, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iput-object p3, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$task:Ling/galgaev/quran/objects/ModelTask;

    iput-object p4, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$resources:Landroid/content/res/Resources;

    iput-object p5, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$itemView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 122
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 124
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$task:Ling/galgaev/quran/objects/ModelTask;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/ModelTask;->setStatus(I)V

    .line 125
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->this$0:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;->getTaskFragment()Ling/galgaev/quran/fragments/ReminderTaskFragment;

    move-result-object p1

    iget-object p1, p1, Ling/galgaev/quran/fragments/ReminderTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object p1, p1, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {p1}, Ling/galgaev/quran/database/DB_Reminder;->update()Ling/galgaev/quran/database/DB_Reminder_UpdateManager;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2, v0}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->status(JI)V

    .line 129
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->title:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$resources:Landroid/content/res/Resources;

    const v2, 0x7f0600d0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 130
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->date:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$resources:Landroid/content/res/Resources;

    const v2, 0x7f0600e4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 131
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$resources:Landroid/content/res/Resources;

    iget-object v2, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelTask;->getPriorityColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 133
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotationY"

    invoke-static {p1, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 135
    new-instance v0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3$1;-><init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;)V

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 194
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        -0x3ccc0000    # -180.0f
        0x0
    .end array-data
.end method
