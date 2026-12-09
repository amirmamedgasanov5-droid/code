.class Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$8;
.super Ljava/lang/Object;
.source "ReminderEditTaskDialogFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 386
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$8;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 389
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$8;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p1

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 390
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$8;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->showDialogSelectDaysInWeek()V

    :cond_0
    return-void
.end method
