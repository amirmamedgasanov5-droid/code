.class Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;
.super Ljava/lang/Object;
.source "ReminderEditTaskDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

.field final synthetic val$etTitle:Landroid/widget/EditText;

.field final synthetic val$tilTitle:Lcom/google/android/material/textfield/TextInputLayout;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;Landroid/widget/EditText;Lcom/google/android/material/textfield/TextInputLayout;)V
    .locals 0

    .line 221
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    iput-object p2, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;->val$etTitle:Landroid/widget/EditText;

    iput-object p3, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;->val$tilTitle:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 3

    .line 224
    check-cast p1, Landroidx/appcompat/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    .line 225
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;->val$etTitle:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 226
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 227
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;->val$tilTitle:Lcom/google/android/material/textfield/TextInputLayout;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;->this$0:Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;

    invoke-virtual {v1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1000f1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputLayout;->setError(Ljava/lang/CharSequence;)V

    .line 230
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;->val$etTitle:Landroid/widget/EditText;

    new-instance v1, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5$1;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5$1;-><init>(Ling/galgaev/quran/dialog/ReminderEditTaskDialogFragment$5;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method
