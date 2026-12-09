.class Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$1;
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

.field final synthetic val$task:Ling/galgaev/quran/objects/ModelTask;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;Ling/galgaev/quran/objects/ModelTask;)V
    .locals 0

    .line 91
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$1;->this$0:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;

    iput-object p2, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$1;->val$task:Ling/galgaev/quran/objects/ModelTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 94
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$1;->this$0:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;->getTaskFragment()Ling/galgaev/quran/fragments/ReminderTaskFragment;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$1;->val$task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->showTaskEditDialog(Ling/galgaev/quran/objects/ModelTask;)V

    return-void
.end method
