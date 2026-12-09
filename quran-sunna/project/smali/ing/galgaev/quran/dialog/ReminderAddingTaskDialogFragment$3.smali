.class Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;
.super Ljava/lang/Object;
.source "ReminderAddingTaskDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

.field final synthetic val$etTitle:Landroid/widget/EditText;

.field final synthetic val$tilTime:Lcom/google/android/material/textfield/TextInputLayout;

.field final synthetic val$tilTitle:Lcom/google/android/material/textfield/TextInputLayout;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;Landroid/widget/EditText;Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/textfield/TextInputLayout;)V
    .locals 0

    .line 209
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iput-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->val$etTitle:Landroid/widget/EditText;

    iput-object p3, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->val$tilTitle:Lcom/google/android/material/textfield/TextInputLayout;

    iput-object p4, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->val$tilTime:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 4

    .line 212
    check-cast p1, Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    .line 213
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->val$etTitle:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 214
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 215
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->val$tilTitle:Lcom/google/android/material/textfield/TextInputLayout;

    iget-object v2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-virtual {v2}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1000f1

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/google/android/material/textfield/TextInputLayout;->setError(Ljava/lang/CharSequence;)V

    .line 218
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object v0, v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etTime:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 219
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 220
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->val$tilTime:Lcom/google/android/material/textfield/TextInputLayout;

    iget-object v1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-virtual {v1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1000f0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputLayout;->setError(Ljava/lang/CharSequence;)V

    .line 223
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    iget-object v0, v0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->etTime:Landroid/widget/EditText;

    new-instance v1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$1;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$1;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 247
    iget-object v0, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->val$etTitle:Landroid/widget/EditText;

    new-instance v1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;-><init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method
