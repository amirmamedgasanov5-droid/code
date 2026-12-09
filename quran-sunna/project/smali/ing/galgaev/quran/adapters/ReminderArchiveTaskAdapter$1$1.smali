.class Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1$1;
.super Ljava/lang/Object;
.source "ReminderArchiveTaskAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;)V
    .locals 0

    .line 80
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1$1;->this$1:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 83
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1$1;->this$1:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;

    iget-object v0, v0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;->this$0:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;->getTaskFragment()Ling/galgaev/quran/fragments/ReminderTaskFragment;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1$1;->this$1:Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;

    iget-object v1, v1, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->getLayoutPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->removeTaskDialog(I)V

    return-void
.end method
