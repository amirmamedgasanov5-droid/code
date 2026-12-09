.class Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$9;
.super Ljava/lang/Object;
.source "ReminderAddingTaskDialogFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->uiSpinnerType(Landroid/view/View;)V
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

    .line 500
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$9;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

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

    .line 505
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$9;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p1, p1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p1, p3}, Ling/galgaev/quran/objects/ModelTask;->setType(I)V

    .line 506
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$9;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p1, p1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ling/galgaev/quran/objects/ModelTask;->setLink(Ljava/lang/String;)V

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
