.class Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;
.super Ljava/lang/Object;
.source "ReminderEditTaskDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

.field final synthetic val$etTitle:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;Landroid/widget/EditText;)V
    .locals 0

    .line 184
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    iput-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->val$etTitle:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 189
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p2

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-eqz p2, :cond_0

    .line 190
    new-instance p2, Ling/galgaev/quran/saview/VaiToast;

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-virtual {v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/16 v1, 0x30

    const/16 v2, 0x64

    const-string v3, "\u041d\u0430\u043f\u043e\u043c\u0438\u043d\u0430\u043d\u0438\u0435 \u043f\u0435\u0440\u0435\u0441\u0442\u0440\u043e\u0435\u043d\u043e"

    invoke-direct {p2, v0, v3, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 191
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$300(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ling/galgaev/quran/objects/ModelTask;->setDate(J)V

    .line 192
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object v0

    invoke-static {p2, v0}, Ling/galgaev/quran/Notif/Notif_loader;->setOneNotification(Landroid/content/Context;Ling/galgaev/quran/objects/ModelTask;)V

    goto :goto_0

    .line 194
    :cond_0
    new-instance p2, Ling/galgaev/quran/saview/VaiToast;

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-virtual {v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "\u041d\u0435 \u0443\u043a\u0430\u0437\u0430\u043d\u043e \u0432\u0440\u0435\u043c\u044f!"

    invoke-direct {p2, v0, v1}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 196
    :goto_0
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p2

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p2

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelTask;->getIntDaysWeek()I

    move-result p2

    if-nez p2, :cond_1

    .line 197
    new-instance p2, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-virtual {v1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "\u0412\u044b \u043d\u0435 \u0443\u043a\u0430\u0437\u0430\u043b\u0438 - \u0414\u043d\u0438 \u043d\u0435\u0434\u0435\u043b\u0438"

    invoke-direct {p2, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 201
    :cond_1
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p2

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->val$etTitle:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ling/galgaev/quran/objects/ModelTask;->setTitle(Ljava/lang/String;)V

    .line 202
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p2

    invoke-virtual {p2, v0}, Ling/galgaev/quran/objects/ModelTask;->setStatus(I)V

    .line 204
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$400(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object v0

    invoke-interface {p2, v0}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$EditingTaskListener;->onTaskEdited(Ling/galgaev/quran/objects/ModelTask;)V

    .line 206
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
