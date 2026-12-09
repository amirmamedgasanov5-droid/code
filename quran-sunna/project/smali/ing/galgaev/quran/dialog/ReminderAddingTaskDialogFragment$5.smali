.class Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$5;
.super Ljava/lang/Object;
.source "ReminderAddingTaskDialogFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->uiOtherPreferences(Landroid/view/View;)V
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

    .line 374
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$5;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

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

    .line 378
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$5;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p1, p1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result p1

    shr-int/lit8 p1, p1, 0x6

    shl-int/lit8 p1, p1, 0x6

    .line 383
    invoke-static {p1, p3}, Ling/galgaev/quran/Notif/Notif_loader;->setTrueInDigit(II)I

    move-result p1

    .line 384
    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$5;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object p2, p2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->task:Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/objects/ModelTask;->setPreferences(I)V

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
