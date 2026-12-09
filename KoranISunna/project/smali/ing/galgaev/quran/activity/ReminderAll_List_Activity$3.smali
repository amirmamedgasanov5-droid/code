.class Ling/galgaev/quran/activity/ReminderAll_List_Activity$3;
.super Ljava/lang/Object;
.source "ReminderAll_List_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/ReminderAll_List_Activity;->setUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/ReminderAll_List_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/ReminderAll_List_Activity;)V
    .locals 0

    .line 185
    iput-object p1, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity$3;->this$0:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 188
    new-instance p1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;-><init>()V

    .line 189
    iget-object v0, p0, Ling/galgaev/quran/activity/ReminderAll_List_Activity$3;->this$0:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    const-string v1, "AddingTaskDialogFragment"

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method
