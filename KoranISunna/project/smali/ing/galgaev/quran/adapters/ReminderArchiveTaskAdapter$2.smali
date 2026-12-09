.class Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;
.super Ljava/lang/Object;
.source "ReminderArchiveTaskAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;

.field final synthetic val$itemView:Landroid/view/View;

.field final synthetic val$resources:Landroid/content/res/Resources;

.field final synthetic val$task:Ling/galgaev/quran/objects/ModelTask;

.field final synthetic val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;Ling/galgaev/quran/objects/ModelTask;Landroid/content/res/Resources;Landroid/view/View;)V
    .locals 0

    .line 92
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->this$0:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;

    iput-object p2, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iput-object p3, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$task:Ling/galgaev/quran/objects/ModelTask;

    iput-object p4, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$resources:Landroid/content/res/Resources;

    iput-object p5, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$itemView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 95
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 97
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/ModelTask;->setStatus(I)V

    .line 98
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->this$0:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;->getTaskFragment()Ling/galgaev/quran/fragments/ReminderTaskFragment;

    move-result-object p1

    iget-object p1, p1, Ling/galgaev/quran/fragments/ReminderTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object p1, p1, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {p1}, Ling/galgaev/quran/database/DB_Reminder;->update()Ling/galgaev/quran/database/DB_Reminder_UpdateManager;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2, v0}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->status(JI)V

    .line 102
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->title:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$resources:Landroid/content/res/Resources;

    const v1, 0x7f0600ce

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 103
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->date:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$resources:Landroid/content/res/Resources;

    const v1, 0x7f0600e2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 104
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$resources:Landroid/content/res/Resources;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getPriorityColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 106
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "rotationY"

    invoke-static {p1, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 107
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    const v1, 0x7f08016a

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 109
    new-instance v0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;-><init>(Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;)V

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 168
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x43340000    # 180.0f
        0x0
    .end array-data
.end method
