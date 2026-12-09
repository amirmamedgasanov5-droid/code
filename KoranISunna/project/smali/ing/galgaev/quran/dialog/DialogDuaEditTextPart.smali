.class public Ling/galgaev/quran/dialog/DialogDuaEditTextPart;
.super Landroidx/fragment/app/DialogFragment;
.source "DialogDuaEditTextPart.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final DIALOG_ARABIC:I = 0x1

.field public static final DIALOG_COMMENT:I = 0x4

.field public static final DIALOG_PEREVOD:I = 0x2

.field public static final DIALOG_TRANSLITER:I = 0x3

.field public static final TXT_CONT_KEY:Ljava/lang/String; = "txt_cont"

.field public static final TXT_VER_KEY:Ljava/lang/String; = "txtver"


# instance fields
.field etText:Landroid/widget/EditText;

.field private nAya:I

.field private nSura:I

.field private resInst:Ling/galgaev/quran/common/KoranResInst;

.field private textCont:Ljava/lang/String;

.field private textVer:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    const/4 v0, 0x1

    .line 39
    iput v0, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->nSura:I

    const/4 v0, -0x1

    iput v0, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->nAya:I

    return-void
.end method

.method static newInstance(ILjava/lang/String;)Ling/galgaev/quran/dialog/DialogDuaEditTextPart;
    .locals 2

    .line 42
    new-instance p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;

    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;-><init>()V

    .line 45
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "txt_cont"

    .line 47
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private setTextToEtView(III)V
    .locals 3

    .line 150
    iput p2, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->nSura:I

    .line 151
    iput p3, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->nAya:I

    const/4 p2, 0x1

    if-eq p1, p2, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    const/4 p1, 0x0

    goto :goto_0

    .line 158
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p1}, Ling/galgaev/quran/common/KoranResInst;->getStringPEREVOD()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 155
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p1, p2}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object p1

    .line 166
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->etText:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->etText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "("

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr p3, p2

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const/4 v0, 0x1

    const-string v1, "nomerSuri"

    .line 137
    invoke-virtual {p3, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "nomerAya"

    .line 138
    invoke-virtual {p3, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    .line 139
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " , "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 141
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p2, v1, p3}, Ling/galgaev/quran/common/KoranResInst;->setSura_AyaPos(II)V

    .line 142
    invoke-direct {p0, p1, v1, p3}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->setTextToEtView(III)V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 108
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 110
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v1, 0x7f090056

    if-eq p1, v1, :cond_2

    const v1, 0x7f090058

    if-eq p1, v1, :cond_1

    const v1, 0x7f090065

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->etText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "txt_cont"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 121
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    iget v1, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->textVer:I

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2, v0}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 122
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->dismiss()V

    goto :goto_0

    .line 126
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    iget v1, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->textVer:I

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 127
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->dismiss()V

    goto :goto_0

    .line 113
    :cond_2
    iget p1, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->nSura:I

    iget v0, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->nAya:I

    add-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;->newInstance(II)Ling/galgaev/quran/dialog/DialogDuaAddTextQuran;

    move-result-object p1

    .line 114
    iget v0, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->textVer:I

    invoke-virtual {p1, p0, v0}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 115
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const-string v1, "DialogDuaAddTextQuran"

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 55
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 57
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "txt_cont"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->textCont:Ljava/lang/String;

    .line 60
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->resInst:Ling/galgaev/quran/common/KoranResInst;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0049

    const/4 v0, 0x0

    .line 69
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f09031a

    .line 71
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/textfield/TextInputLayout;

    .line 72
    invoke-virtual {p2}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->etText:Landroid/widget/EditText;

    .line 73
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->etText:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->length()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setSelection(I)V

    .line 74
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->etText:Landroid/widget/EditText;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f1000af

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 75
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->etText:Landroid/widget/EditText;

    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->textCont:Ljava/lang/String;

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->etText:Landroid/widget/EditText;

    new-instance p3, Ling/galgaev/quran/dialog/DialogDuaEditTextPart$1;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart$1;-><init>(Ling/galgaev/quran/dialog/DialogDuaEditTextPart;)V

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 87
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->getTargetRequestCode()I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->textVer:I

    const p2, 0x7f090056

    .line 89
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    .line 90
    iget p3, p0, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->textVer:I

    const/4 v0, 0x1

    if-eq p3, v0, :cond_1

    const/4 v0, 0x2

    if-ne p3, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p3, 0x8

    .line 93
    invoke-virtual {p2, p3}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 91
    :cond_1
    :goto_0
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    const p2, 0x7f090065

    .line 96
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    const p3, 0x7f090058

    .line 97
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Button;

    .line 98
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    invoke-virtual {p3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
