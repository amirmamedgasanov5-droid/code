.class Ling/galgaev/quran/fragments/ReminderTaskFragment$1;
.super Ljava/lang/Object;
.source "ReminderTaskFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/fragments/ReminderTaskFragment;->removeTaskDialog(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;

.field final synthetic val$isRemoved:[Z

.field final synthetic val$location:I

.field final synthetic val$timeStamp:J


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/ReminderTaskFragment;I[ZJ)V
    .locals 0

    .line 67
    iput-object p1, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    iput p2, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$location:I

    iput-object p3, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$isRemoved:[Z

    iput-wide p4, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$timeStamp:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 71
    iget-object p2, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    iget-object p2, p2, Ling/galgaev/quran/fragments/ReminderTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iget v0, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$location:I

    invoke-virtual {p2, v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->removeItem(I)V

    .line 72
    iget-object p2, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->val$isRemoved:[Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    aput-boolean v1, p2, v0

    .line 74
    iget-object p2, p0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1;->this$0:Ling/galgaev/quran/fragments/ReminderTaskFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/fragments/ReminderTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const v1, 0x7f0900c3

    invoke-virtual {p2, v1}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const v1, 0x7f1000f3

    invoke-static {p2, v1, v0}, Lcom/google/android/material/snackbar/Snackbar;->make(Landroid/view/View;II)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object p2

    .line 78
    new-instance v0, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$1;-><init>(Ling/galgaev/quran/fragments/ReminderTaskFragment$1;)V

    const v1, 0x7f1000ed

    invoke-virtual {p2, v1, v0}, Lcom/google/android/material/snackbar/Snackbar;->setAction(ILandroid/view/View$OnClickListener;)Lcom/google/android/material/snackbar/Snackbar;

    .line 88
    invoke-virtual {p2}, Lcom/google/android/material/snackbar/Snackbar;->getView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment$1$2;-><init>(Ling/galgaev/quran/fragments/ReminderTaskFragment$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 104
    invoke-virtual {p2}, Lcom/google/android/material/snackbar/Snackbar;->show()V

    .line 107
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
