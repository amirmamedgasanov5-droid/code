.class Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$12;
.super Ljava/lang/Object;
.source "ReminderAddingTaskDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;)V
    .locals 0

    .line 615
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$12;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 617
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
