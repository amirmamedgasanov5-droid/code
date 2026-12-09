.class Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;
.super Ljava/lang/Object;
.source "ReminderCurrentTasksAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

.field final synthetic val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;)V
    .locals 0

    .line 99
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;->this$0:Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;

    iput-object p2, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;->val$taskViewHolder:Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 103
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 104
    new-instance v0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2$1;-><init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;)V

    const-wide/16 v1, 0x2bc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    return p1
.end method
