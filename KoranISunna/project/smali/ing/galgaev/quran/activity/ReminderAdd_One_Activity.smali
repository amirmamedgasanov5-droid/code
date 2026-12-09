.class public Ling/galgaev/quran/activity/ReminderAdd_One_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ReminderAdd_One_Activity.java"

# interfaces
.implements Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;
.implements Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment$OnTaskDoneListener;
.implements Ling/galgaev/quran/fragments/ReminderDoneTaskFragment$OnTaskRestoreListener;
.implements Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;


# static fields
.field private static LOG_TAG:Ljava/lang/String; = "myLogs"


# instance fields
.field public db_reminder:Ling/galgaev/quran/database/DB_Reminder;

.field fragmentManager:Landroidx/fragment/app/FragmentManager;

.field titleForDilog:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 2

    .line 64
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    .line 65
    sget-object v0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ReminderAdd_One_Activity onBackPressed()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 31
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "title"

    .line 36
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->titleForDilog:Ljava/lang/String;

    const/4 v0, 0x1

    const-string v1, "reminder_format"

    .line 37
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "link"

    .line 38
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 45
    new-instance v2, Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {p0}, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Ling/galgaev/quran/database/DB_Reminder;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    .line 46
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    .line 50
    iget-object v2, p0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->titleForDilog:Ljava/lang/String;

    invoke-static {v2, v1, p1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->newInstance(Ljava/lang/CharSequence;ILjava/lang/String;)Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    move-result-object p1

    .line 51
    iget-object v1, p0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    const-string v2, "AddingTaskDialogFragment"

    invoke-virtual {p1, v1, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 53
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->setFinishOnTouchOutside(Z)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 77
    sget-object v0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ReminderAdd_One_Activity: onPause()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 70
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 72
    sget-object v0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ReminderAdd_One_Activity onResume()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 58
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 59
    sget-object v0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ReminderAdd_One_Activity: onStart()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 83
    sget-object v0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ReminderAdd_One_Activity onSTOP()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method public onTaskAdded(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 1

    .line 89
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/database/DB_Reminder;->saveTask(Ling/galgaev/quran/objects/ModelTask;)V

    return-void
.end method

.method public onTaskAddingCancel()V
    .locals 0

    .line 96
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;->finish()V

    return-void
.end method

.method public onTaskDone(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 0

    return-void
.end method

.method public onTaskEdited(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 0

    return-void
.end method

.method public onTaskRestore(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 0

    return-void
.end method
