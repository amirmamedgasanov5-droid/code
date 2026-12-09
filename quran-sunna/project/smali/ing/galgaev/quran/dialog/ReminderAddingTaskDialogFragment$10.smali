.class Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;
.super Ljava/lang/Object;
.source "ReminderAddingTaskDialogFragment.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->showDialogSelectDaysInWeek()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

.field final synthetic val$isDaysInWeek:[Z


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;[Z)V
    .locals 0

    .line 542
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iput-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;->val$isDaysInWeek:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 544
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 564
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;->val$isDaysInWeek:[Z

    const/4 v0, 0x0

    aput-boolean p2, p1, v0

    goto :goto_0

    .line 561
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;->val$isDaysInWeek:[Z

    const/4 v0, 0x6

    aput-boolean p2, p1, v0

    goto :goto_0

    .line 558
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;->val$isDaysInWeek:[Z

    const/4 v0, 0x5

    aput-boolean p2, p1, v0

    goto :goto_0

    .line 555
    :pswitch_3
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;->val$isDaysInWeek:[Z

    const/4 v0, 0x4

    aput-boolean p2, p1, v0

    goto :goto_0

    .line 552
    :pswitch_4
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;->val$isDaysInWeek:[Z

    const/4 v0, 0x3

    aput-boolean p2, p1, v0

    goto :goto_0

    .line 549
    :pswitch_5
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;->val$isDaysInWeek:[Z

    const/4 v0, 0x2

    aput-boolean p2, p1, v0

    goto :goto_0

    .line 546
    :pswitch_6
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$10;->val$isDaysInWeek:[Z

    const/4 v0, 0x1

    aput-boolean p2, p1, v0

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f090087
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
