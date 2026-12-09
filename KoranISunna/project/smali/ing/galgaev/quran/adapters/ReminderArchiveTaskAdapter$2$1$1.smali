.class Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1$1;
.super Ljava/lang/Object;
.source "ReminderArchiveTaskAdapter.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;)V
    .locals 0

    .line 126
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1$1;->this$2:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 134
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1$1;->this$2:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$itemView:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 135
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1$1;->this$2:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->this$0:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;->getTaskFragment()Ling/galgaev/quran/fragments/ReminderTaskFragment;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1$1;->this$2:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->moveTask(Ling/galgaev/quran/objects/ModelTask;)V

    .line 136
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1$1;->this$2:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;

    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->this$0:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;

    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1$1;->this$2:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->getLayoutPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;->removeItem(I)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method
