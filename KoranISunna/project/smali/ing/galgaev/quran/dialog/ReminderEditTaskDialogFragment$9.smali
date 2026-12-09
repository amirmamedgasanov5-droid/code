.class Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$9;
.super Ljava/lang/Object;
.source "ReminderEditTaskDialogFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->uiSpinnerRepeat(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V
    .locals 0

    .line 400
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$9;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 403
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$9;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$500(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 406
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, " TRUE "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$9;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p1, p3}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$600(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;I)V

    .line 410
    :cond_0
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, " POS "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$9;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$502(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;Z)Z

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
