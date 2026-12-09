.class Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$11;
.super Ljava/lang/Object;
.source "ReminderEditTaskDialogFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->uiSpinnerType(Landroid/view/View;)V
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

    .line 483
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$11;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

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

    .line 488
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$11;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p1

    invoke-virtual {p1, p3}, Ling/galgaev/quran/objects/ModelTask;->setType(I)V

    .line 489
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$11;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-static {p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->access$200(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)Ling/galgaev/quran/objects/ModelTask;

    move-result-object p1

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
