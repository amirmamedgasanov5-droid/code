.class public Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;
.super Ling/galgaev/quran/fragments/ReminderTaskFragment;
.source "ReminderDoneTaskFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/fragments/ReminderDoneTaskFragment$OnTaskRestoreListener;
    }
.end annotation


# instance fields
.field onTaskRestoreListener:Ling/galgaev/quran/fragments/ReminderDoneTaskFragment$OnTaskRestoreListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public addTask(Ling/galgaev/quran/objects/ModelTask;Z)V
    .locals 7

    .line 69
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->checkAdapter()V

    const/4 v0, 0x0

    .line 72
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result v1

    const/4 v2, -0x1

    if-ge v0, v1, :cond_1

    .line 73
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v1

    invoke-interface {v1}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 74
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ModelTask;

    .line 75
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v3

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_1
    if-eq v0, v2, :cond_2

    .line 83
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1, v0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->addItem(ILing/galgaev/quran/intrface/ItemReminder;)V

    goto :goto_2

    .line 85
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->addItem(Ling/galgaev/quran/intrface/ItemReminder;)V

    :goto_2
    if-eqz p2, :cond_3

    .line 89
    iget-object p2, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object p2, p2, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/database/DB_Reminder;->saveTask(Ling/galgaev/quran/objects/ModelTask;)V

    :cond_3
    return-void
.end method

.method public addTaskFromDB()V
    .locals 6

    .line 125
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->checkAdapter()V

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object v1, v1, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {v1}, Ling/galgaev/quran/database/DB_Reminder;->query()Ling/galgaev/quran/database/DB_Reminder_QueryManager;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x2

    .line 128
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "rmd_status = ?"

    const-string v5, "rmd_date"

    .line 127
    invoke-virtual {v1, v3, v2, v5}, Ling/galgaev/quran/database/DB_Reminder_QueryManager;->getTasks(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v1, 0x0

    .line 129
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 130
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p0, v2, v4}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->addTask(Ling/galgaev/quran/objects/ModelTask;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public checkAdapter()V
    .locals 3

    .line 110
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    if-nez v0, :cond_1

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    if-nez v0, :cond_0

    .line 112
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iput-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    .line 113
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    new-instance v1, Ling/galgaev/quran/database/DB_Reminder;

    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    invoke-virtual {v2}, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Ling/galgaev/quran/database/DB_Reminder;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    .line 115
    :cond_0
    new-instance v0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;-><init>(Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    .line 116
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->removeAllItems()V

    .line 117
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->addTaskFromDB()V

    :cond_1
    return-void
.end method

.method public findTasks(Ljava/lang/String;)V
    .locals 6

    .line 95
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->checkAdapter()V

    .line 97
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->removeAllItems()V

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 99
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object v1, v1, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {v1}, Ling/galgaev/quran/database/DB_Reminder;->query()Ling/galgaev/quran/database/DB_Reminder_QueryManager;

    move-result-object v1

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    .line 101
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v3, v4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "%"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    aput-object p1, v3, v2

    const-string p1, "rmd_status = ? AND rmd_title LIKE ?"

    const-string v2, "rmd_date"

    .line 99
    invoke-virtual {v1, p1, v3, v2}, Ling/galgaev/quran/database/DB_Reminder_QueryManager;->getTasks(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x0

    .line 102
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 103
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p0, v1, v4}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->addTask(Ling/galgaev/quran/objects/ModelTask;Z)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public moveTask(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 5

    .line 137
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 138
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1}, Ling/galgaev/quran/Notif/Notif_Scheduler;->setAlarmTaskReminder(Landroid/content/Context;Ling/galgaev/quran/objects/ModelTask;)V

    .line 140
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->onTaskRestoreListener:Ling/galgaev/quran/fragments/ReminderDoneTaskFragment$OnTaskRestoreListener;

    invoke-interface {v0, p1}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment$OnTaskRestoreListener;->onTaskRestore(Ling/galgaev/quran/objects/ModelTask;)V

    return-void
.end method

.method public onAttach(Landroid/app/Activity;)V
    .locals 2

    .line 38
    invoke-super {p0, p1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->onAttach(Landroid/app/Activity;)V

    .line 40
    :try_start_0
    move-object v0, p1

    check-cast v0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment$OnTaskRestoreListener;

    iput-object v0, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->onTaskRestoreListener:Ling/galgaev/quran/fragments/ReminderDoneTaskFragment$OnTaskRestoreListener;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 42
    :catch_0
    new-instance v0, Ljava/lang/ClassCastException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " must implement OnTaskRestoreListener"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c00dd

    const/4 v0, 0x0

    .line 53
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090271

    .line 55
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 57
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-direct {p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 58
    iget-object p2, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 60
    new-instance p2, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;

    invoke-direct {p2, p0}, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;-><init>(Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;)V

    iput-object p2, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    .line 61
    iget-object p2, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-object p1
.end method
