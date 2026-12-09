.class Ling/galgaev/quran/fragments/ReminderTaskFragment$1$2;
.super Ljava/lang/Object;
.source "ReminderTaskFragment.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/ReminderTaskFragment$1;)V
    .locals 0

    .line 88
    iput-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$2;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 2

    .line 96
    iget-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$2;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    iget-object p1, p1, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$isRemoved:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-eqz p1, :cond_0

    .line 97
    iget-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$2;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    iget-object p1, p1, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$2;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    iget-wide v0, v0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$timeStamp:J

    invoke-static {p1, v0, v1}, Ling/galgaev/quran/Notif/Notif_Scheduler;->removeAlarmTaskReminder(Landroid/content/Context;J)V

    .line 98
    iget-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$2;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    iget-object p1, p1, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    iget-object p1, p1, Ling/galgaev/quran/fragments/ReminderTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object p1, p1, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$2;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    iget-wide v0, v0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$timeStamp:J

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/database/DB_Reminder;->removeTask(J)V

    :cond_0
    return-void
.end method
