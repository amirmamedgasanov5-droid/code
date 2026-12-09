.class Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;
.super Ljava/lang/Object;
.source "ReminderAddingTaskDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

.field final synthetic val$etTitle:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;Landroid/widget/EditText;)V
    .locals 0

    .line 176
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iput-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->val$etTitle:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 180
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p2, p2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-eqz p2, :cond_0

    .line 181
    new-instance p2, Ling/galgaev/quran/saview/VaiToast;

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-virtual {v0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/16 v1, 0x30

    const/16 v2, 0x64

    const-string v3, "\u041d\u0430\u043f\u043e\u043c\u0438\u043d\u0430\u043d\u0438\u0435 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u043e"

    invoke-direct {p2, v0, v3, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 182
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p2, p2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-static {v0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->access$100(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ling/galgaev/quran/objects/ModelTask;->setDate(J)V

    .line 183
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object v0, v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-static {p2, v0}, Ling/galgaev/quran/Notif/Notif_loader;->setOneNotification(Landroid/content/Context;Ling/galgaev/quran/objects/ModelTask;)V

    goto :goto_0

    .line 185
    :cond_0
    new-instance p2, Ling/galgaev/quran/saview/VaiToast;

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-virtual {v0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "\u041d\u0435 \u0443\u043a\u0430\u0437\u0430\u043d\u043e \u0432\u0440\u0435\u043c\u044f!"

    invoke-direct {p2, v0, v1}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 186
    :goto_0
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p2, p2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p2, p2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelTask;->getIntDaysWeek()I

    move-result p2

    if-nez p2, :cond_1

    .line 187
    new-instance p2, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-virtual {v1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "\u0412\u044b \u043d\u0435 \u0443\u043a\u0430\u0437\u0430\u043b\u0438 - \u0414\u043d\u0438 \u043d\u0435\u0434\u0435\u043b\u0438"

    invoke-direct {p2, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 190
    :cond_1
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p2, p2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->val$etTitle:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ling/galgaev/quran/objects/ModelTask;->setTitle(Ljava/lang/String;)V

    .line 191
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p2, p2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p2, v0}, Ling/galgaev/quran/objects/ModelTask;->setStatus(I)V

    .line 194
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$2;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object v0, v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-interface {p2, v0}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$AddingTaskListener;->onTaskAdded(Ling/galgaev/quran/objects/ModelTask;)V

    .line 195
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
