.class Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;
.super Ljava/lang/Object;
.source "ReminderEditTaskDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->showDialogSelectDaysInWeek()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

.field final synthetic val$isDaysInWeek:[Z


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;[Z)V
    .locals 0

    .line 585
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    iput-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;->val$isDaysInWeek:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 587
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;->val$isDaysInWeek:[Z

    invoke-virtual {p2, v0}, Ling/galgaev/quran/objects/ModelTask;->convert_setWeekBoolArrToInt([Z)V

    .line 588
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p2

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelTask;->getIntDaysWeek()I

    move-result p2

    if-eqz p2, :cond_0

    .line 589
    sget-object p2, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {v1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getIntDaysWeek()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0414\u043d\u0438 \u043d\u0435\u0434\u0435\u043b\u0438 \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u043e\u0442\u043c\u0435\u0442\u0438\u043b\u0438 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {v1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getBoolArrWeekDays()[Z

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 590
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    goto :goto_0

    .line 592
    :cond_0
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$13;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u043d\u0438 \u043d\u0435\u0434\u0435\u043b\u0438"

    invoke-direct {p1, p2, v0}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
