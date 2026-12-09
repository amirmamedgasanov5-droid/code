.class Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;
.super Ljava/lang/Object;
.source "ReminderAddingTaskDialogFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;

.field final synthetic val$positiveButton:Landroid/widget/Button;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;Landroid/widget/Button;)V
    .locals 0

    .line 247
    iput-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;->this$1:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;

    iput-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;->val$positiveButton:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 255
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    .line 256
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;->val$positiveButton:Landroid/widget/Button;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 257
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;->this$1:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;

    iget-object p1, p1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->val$tilTitle:Lcom/google/android/material/textfield/TextInputLayout;

    iget-object p2, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;->this$1:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;

    iget-object p2, p2, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->this$0:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f1000f1

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/material/textfield/TextInputLayout;->setError(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 259
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;->val$positiveButton:Landroid/widget/Button;

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 260
    iget-object p1, p0, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3$2;->this$1:Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;

    iget-object p1, p1, Ling/galgaev/quran/dialog/ReminderAddingTaskDialogFragment$3;->val$tilTitle:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {p1, p2}, Lcom/google/android/material/textfield/TextInputLayout;->setErrorEnabled(Z)V

    :goto_0
    return-void
.end method
