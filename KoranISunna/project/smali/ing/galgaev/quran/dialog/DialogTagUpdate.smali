.class public Ling/galgaev/quran/dialog/DialogTagUpdate;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "DialogTagUpdate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final KEY_ID_NAME:Ljava/lang/String; = "id_tag"

.field public static final KEY_NEW_NAME:Ljava/lang/String; = "new_tag"

.field public static final KEY_OLD_NAME:Ljava/lang/String; = "old_tag"


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field edTextComment:Landroid/widget/EditText;

.field id:I

.field oldName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V

    const-string v0, "myLogs"

    .line 27
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogTagUpdate;->LOG_TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 85
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "DialogTagUpdate: onCancel"

    .line 86
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 59
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09007f

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 65
    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 66
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogTagUpdate;->edTextComment:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "new_tag"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 67
    iget v0, p0, Ling/galgaev/quran/dialog/DialogTagUpdate;->id:I

    const-string v1, "id_tag"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 68
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogTagUpdate;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogTagUpdate;->getTargetRequestCode()I

    move-result v1

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2, p1}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 70
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogTagUpdate;->dismiss()V

    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 36
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogTagUpdate;->getArguments()Landroid/os/Bundle;

    move-result-object p3

    const-string v0, "id_tag"

    const/4 v1, -0x1

    .line 37
    invoke-virtual {p3, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogTagUpdate;->id:I

    const-string v0, "old_tag"

    .line 38
    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/dialog/DialogTagUpdate;->oldName:Ljava/lang/String;

    .line 42
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogTagUpdate;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u041d\u043e\u0432\u043e\u0435 \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u0435"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const p3, 0x7f0c005a

    const/4 v0, 0x0

    .line 44
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0900e2

    .line 46
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogTagUpdate;->edTextComment:Landroid/widget/EditText;

    .line 47
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogTagUpdate;->edTextComment:Landroid/widget/EditText;

    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogTagUpdate;->oldName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f09007f

    .line 49
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    .line 51
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 80
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method
