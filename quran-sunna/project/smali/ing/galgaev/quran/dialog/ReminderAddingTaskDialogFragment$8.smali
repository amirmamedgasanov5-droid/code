.class Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$8;
.super Ljava/lang/Object;
.source "ReminderAddingTaskDialogFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$rlMorePrefer:Landroid/widget/RelativeLayout;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;Landroid/widget/RelativeLayout;)V
    .locals 0

    .line 479
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$8;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iput-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$8;->val$rlMorePrefer:Landroid/widget/RelativeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 482
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$8;->val$rlMorePrefer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    .line 483
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$8;->val$rlMorePrefer:Landroid/widget/RelativeLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_0

    .line 485
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$8;->val$rlMorePrefer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method
