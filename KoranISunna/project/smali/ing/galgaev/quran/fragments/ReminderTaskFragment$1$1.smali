.class Ling/galgaev/quran/fragments/ReminderTaskFragment$1$1;
.super Ljava/lang/Object;
.source "ReminderTaskFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 78
    iput-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$1;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 81
    iget-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$1;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    iget-object p1, p1, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$1;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    iget-object v0, v0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    iget-object v0, v0, Ling/galgaev/quran/fragments/ReminderTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Reminder;->query()Ling/galgaev/quran/database/DB_Reminder_QueryManager;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$1;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    iget-wide v1, v1, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$timeStamp:J

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_QueryManager;->getTask(J)Ling/galgaev/quran/objects/ModelTask;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->addTask(Ling/galgaev/quran/objects/ModelTask;Z)V

    .line 82
    iget-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$1;->this$1:Ling/galgaev/quran/fragments/ReminderTaskFragment$1;

    iget-object p1, p1, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$isRemoved:[Z

    aput-boolean v1, p1, v1

    return-void
.end method
