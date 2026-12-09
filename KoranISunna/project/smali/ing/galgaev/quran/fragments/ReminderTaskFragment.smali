.class public abstract Ling/galgaev/quran/fragments/ReminderTaskFragment;
.super Landroidx/fragment/app/Fragment;
.source "ReminderTaskFragment.java"


# instance fields
.field public activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

.field protected adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

.field protected layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

.field protected recyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract addTask(Ling/galgaev/quran/objects/ModelTask;Z)V
.end method

.method public abstract addTaskFromDB()V
.end method

.method public abstract checkAdapter()V
.end method

.method public abstract findTasks(Ljava/lang/String;)V
.end method

.method public abstract moveTask(Ling/galgaev/quran/objects/ModelTask;)V
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 36
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 38
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 39
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iput-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    goto :goto_0

    .line 41
    :cond_0
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v0, " ReminderTaskFragment getActivity() == null"

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->addTaskFromDB()V

    return-void
.end method

.method public removeTaskDialog(I)V
    .locals 9

    .line 54
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1000f4

    .line 56
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 58
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v1

    .line 60
    invoke-interface {v1}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 62
    check-cast v1, Ling/galgaev/quran/objects/ModelTask;

    .line 64
    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v6

    const/4 v1, 0x1

    new-array v5, v1, [Z

    const/4 v1, 0x0

    aput-boolean v1, v5, v1

    const v1, 0x7f1000f2

    .line 67
    new-instance v8, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    move-object v2, v8

    move-object v3, p0

    move v4, p1

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;-><init>(Ling/galgaev/quran/fragments/ReminderTaskFragment;I[ZJ)V

    invoke-virtual {v0, v1, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f1000ed

    .line 112
    new-instance v1, Ling/galgaev/quran/fragments/ReminderTaskFragment$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment$2;-><init>(Ling/galgaev/quran/fragments/ReminderTaskFragment;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 121
    :cond_0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public showTaskEditDialog(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 2

    .line 125
    invoke-static {p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->newInstance(Ling/galgaev/quran/objects/ModelTask;)Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    move-result-object p1

    .line 126
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const-string v1, "ReminderEditTaskDialogFragment"

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public updateTask(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 1

    .line 50
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->updateTask(Ling/galgaev/quran/objects/ModelTask;)V

    return-void
.end method
