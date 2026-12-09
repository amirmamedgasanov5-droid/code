.class public abstract Ling/galgaev/quran/adapters/ReminderTaskAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ReminderTaskAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/ReminderTaskAdapter$SeparatorViewHolder;,
        Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field public containsSeparatorDayInWeek:Z

.field public containsSeparatorEveryDay:Z

.field public containsSeparatorFuture:Z

.field public containsSeparatorOneTime:Z

.field public containsSeparatorOverdue:Z

.field public containsSeparatorToday:Z

.field public containsSeparatorTomorrow:Z

.field items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/intrface/ItemReminder;",
            ">;"
        }
    .end annotation
.end field

.field taskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/fragments/ReminderTaskFragment;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 35
    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->taskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    .line 36
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->items:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addItem(ILing/galgaev/quran/intrface/ItemReminder;)V
    .locals 1

    .line 61
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 62
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->notifyItemInserted(I)V

    return-void
.end method

.method public addItem(Ling/galgaev/quran/intrface/ItemReminder;)V
    .locals 1

    .line 56
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->notifyItemInserted(I)V

    return-void
.end method

.method public checkSeparators(I)V
    .locals 1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 109
    :pswitch_0
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorTomorrow:Z

    goto :goto_0

    .line 106
    :pswitch_1
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorToday:Z

    goto :goto_0

    .line 103
    :pswitch_2
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorOverdue:Z

    goto :goto_0

    .line 98
    :pswitch_3
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorOneTime:Z

    goto :goto_0

    .line 112
    :pswitch_4
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorFuture:Z

    goto :goto_0

    .line 92
    :pswitch_5
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorEveryDay:Z

    goto :goto_0

    .line 95
    :pswitch_6
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorDayInWeek:Z

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f1001aa
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getItem(I)Ling/galgaev/quran/intrface/ItemReminder;
    .locals 1

    .line 52
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/intrface/ItemReminder;

    return-object p1
.end method

.method public getItemCount()I
    .locals 1

    .line 140
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getTaskFragment()Ling/galgaev/quran/fragments/ReminderTaskFragment;
    .locals 1

    .line 171
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->taskFragment:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    return-object v0
.end method

.method public removeAllItems()V
    .locals 1

    .line 119
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->items:Ljava/util/List;

    .line 121
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->notifyDataSetChanged()V

    const/4 v0, 0x0

    .line 123
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorEveryDay:Z

    .line 124
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorDayInWeek:Z

    .line 125
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorOneTime:Z

    .line 128
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorOverdue:Z

    .line 129
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorToday:Z

    .line 130
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorTomorrow:Z

    .line 131
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorFuture:Z

    :cond_0
    return-void
.end method

.method public removeItem(I)V
    .locals 2

    if-ltz p1, :cond_1

    .line 66
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-gt p1, v0, :cond_1

    .line 67
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 68
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->notifyItemRemoved(I)V

    add-int/lit8 v0, p1, -0x1

    if-ltz v0, :cond_0

    .line 70
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt p1, v1, :cond_0

    .line 71
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object p1

    invoke-interface {p1}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object p1

    invoke-interface {p1}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result p1

    if-nez p1, :cond_1

    .line 72
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ModelTaskSeparator;

    .line 73
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTaskSeparator;->getType()I

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->checkSeparators(I)V

    .line 74
    iget-object p1, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->items:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 75
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->notifyItemRemoved(I)V

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_1

    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object p1

    invoke-interface {p1}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result p1

    if-nez p1, :cond_1

    .line 78
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/ModelTaskSeparator;

    .line 79
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTaskSeparator;->getType()I

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->checkSeparators(I)V

    .line 81
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 82
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 83
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->notifyItemRemoved(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public updateTask(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 40
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 41
    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v2

    invoke-interface {v2}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 42
    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/ModelTask;

    .line 43
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v3

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v5

    cmp-long v2, v3, v5

    if-nez v2, :cond_0

    .line 44
    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->removeItem(I)V

    .line 45
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getTaskFragment()Ling/galgaev/quran/fragments/ReminderTaskFragment;

    move-result-object v2

    invoke-virtual {v2, p1, v0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->addTask(Ling/galgaev/quran/objects/ModelTask;Z)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
