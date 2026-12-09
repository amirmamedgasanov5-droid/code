.class Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2$1;
.super Ljava/lang/Object;
.source "ReminderCurrentTasksAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;)V
    .locals 0

    .line 104
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 108
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;->this$0:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;->getTaskFragment()Ling/galgaev/quran/fragments/ReminderTaskFragment;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2$1;->this$1:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;

    iget-object v1, v1, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->getLayoutPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->removeTaskDialog(I)V

    return-void
.end method
