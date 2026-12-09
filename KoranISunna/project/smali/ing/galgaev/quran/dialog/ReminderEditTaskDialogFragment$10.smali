.class Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$10;
.super Ljava/lang/Object;
.source "ReminderEditTaskDialogFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$rlMorePrefer:Landroid/widget/RelativeLayout;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;Landroid/widget/RelativeLayout;)V
    .locals 0

    .line 462
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$10;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    iput-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$10;->val$rlMorePrefer:Landroid/widget/RelativeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 465
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$10;->val$rlMorePrefer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    .line 466
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$10;->val$rlMorePrefer:Landroid/widget/RelativeLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_0

    .line 468
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$10;->val$rlMorePrefer:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method
