.class Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$7;
.super Ljava/lang/Object;
.source "ReminderAddingTaskDialogFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->uiSpinnerRepeat(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V
    .locals 0

    .line 417
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$7;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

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

    .line 420
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$7;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-static {p1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->access$300(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 423
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, " TRUE "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$7;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-static {p1, p3}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->access$400(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;I)V

    .line 427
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

    .line 428
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$7;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->access$302(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;Z)Z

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
