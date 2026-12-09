.class Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$14;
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


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;)V
    .locals 0

    .line 598
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$14;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 600
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
