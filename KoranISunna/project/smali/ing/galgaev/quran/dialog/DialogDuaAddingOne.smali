.class public Ling/galgaev/quran/dialog/DialogDuaAddingOne;
.super Landroidx/fragment/app/DialogFragment;
.source "DialogDuaAddingOne.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;
    }
.end annotation


# static fields
.field private static ADDING_NEW_DUA:Ljava/lang/String; = "isNew"


# instance fields
.field private arabic:Ljava/lang/String;

.field private calendar:Ljava/util/Calendar;

.field private color:I

.field private comment:Ljava/lang/String;

.field private date:J

.field duaListener:Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;

.field etAr:Landroid/widget/EditText;

.field etCmt:Landroid/widget/EditText;

.field etRu:Landroid/widget/EditText;

.field etTri:Landroid/widget/EditText;

.field private isNewDua:Z

.field mStackLevel:I

.field private perevod:Ljava/lang/String;

.field private status:I

.field private timeStamp:J

.field private title:Ljava/lang/String;

.field private trans:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->mStackLevel:I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/dialog/DialogDuaAddingOne;ILjava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->showTextInputDialog(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)Ljava/util/Calendar;
    .locals 0

    .line 32
    iget-object p0, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->calendar:Ljava/util/Calendar;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->isNewDua:Z

    return p0
.end method

.method public static fromHtml(Ljava/lang/String;)Landroid/text/Spanned;
    .locals 2

    .line 356
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 357
    invoke-static {p0, v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object p0

    return-object p0

    .line 359
    :cond_0
    invoke-static {p0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance(Ling/galgaev/quran/objects/ModelDua;)Ling/galgaev/quran/dialog/DialogDuaAddingOne;
    .locals 4

    .line 54
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 55
    sget-object v1, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->ADDING_NEW_DUA:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    if-eqz p0, :cond_0

    .line 57
    sget-object v1, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->ADDING_NEW_DUA:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 58
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getArabic()Ljava/lang/String;

    move-result-object v1

    const-string v2, "arabic"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getPerevod()Ljava/lang/String;

    move-result-object v1

    const-string v2, "translit"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getTransliteration()Ljava/lang/String;

    move-result-object v1

    const-string v2, "transliteration"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getComment()Ljava/lang/String;

    move-result-object v1

    const-string v2, "comment"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getPriority()I

    move-result v1

    const-string v2, "color"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 64
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v1

    const-string v3, "date"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 65
    invoke-virtual {p0}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v1

    const-string p0, "dua_time_stamp"

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 67
    :cond_0
    new-instance p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;

    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;-><init>()V

    .line 68
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private setTextToEtView(ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 349
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etCmt:Landroid/widget/EditText;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 346
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etTri:Landroid/widget/EditText;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 343
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etRu:Landroid/widget/EditText;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 340
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etAr:Landroid/widget/EditText;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private showTextInputDialog(ILjava/lang/String;)V
    .locals 1

    .line 317
    invoke-static {p1, p2}, Ling/galgaev/quran/dialog/DialogDuaEditTextPart;->newInstance(ILjava/lang/String;)Ling/galgaev/quran/dialog/DialogDuaEditTextPart;

    move-result-object p2

    .line 318
    invoke-virtual {p2, p0, p1}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 319
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    const-string v0, "DialogDuaEditTextPart"

    invoke-virtual {p2, p1, v0}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const-string v0, "txt_cont"

    .line 326
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 330
    invoke-direct {p0, p1, p3}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->setTextToEtView(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 81
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 83
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    sget-object v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->ADDING_NEW_DUA:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->isNewDua:Z

    .line 84
    iget-boolean p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->isNewDua:Z

    if-nez p1, :cond_0

    .line 85
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "title"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->title:Ljava/lang/String;

    .line 86
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "arabic"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->arabic:Ljava/lang/String;

    .line 87
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "translit"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->perevod:Ljava/lang/String;

    .line 88
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "transliteration"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->trans:Ljava/lang/String;

    .line 89
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "comment"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->comment:Ljava/lang/String;

    .line 90
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "color"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->color:I

    .line 91
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "date"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->date:J

    .line 92
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "dua_status"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->status:I

    .line 93
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "dua_time_stamp"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->timeStamp:J

    :cond_0
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_0

    const-string v2, "level"

    .line 113
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->mStackLevel:I

    .line 116
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;

    iput-object v1, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->duaListener:Ling/galgaev/quran/dialog/DialogDuaAddingOne$AddingDuaListener;

    .line 118
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 120
    iget-boolean v2, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->isNewDua:Z

    if-eqz v2, :cond_1

    const v2, 0x7f10011c

    .line 121
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    :cond_1
    const v2, 0x7f100158

    .line 123
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 125
    :goto_0
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0c0048

    const/4 v4, 0x0

    .line 127
    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090321

    .line 129
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/textfield/TextInputLayout;

    .line 130
    invoke-virtual {v3}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v4

    const v5, 0x7f09031b

    .line 132
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/textfield/TextInputLayout;

    .line 133
    invoke-virtual {v5}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v6

    iput-object v6, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etAr:Landroid/widget/EditText;

    const v6, 0x7f09031d

    .line 135
    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/textfield/TextInputLayout;

    .line 136
    invoke-virtual {v6}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v7

    iput-object v7, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etRu:Landroid/widget/EditText;

    const v7, 0x7f09031e

    .line 138
    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/google/android/material/textfield/TextInputLayout;

    .line 139
    invoke-virtual {v7}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v8

    iput-object v8, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etTri:Landroid/widget/EditText;

    const v8, 0x7f09031c

    .line 141
    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Lcom/google/android/material/textfield/TextInputLayout;

    .line 142
    invoke-virtual {v8}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v9

    iput-object v9, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etCmt:Landroid/widget/EditText;

    const v9, 0x7f0902cc

    .line 145
    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Spinner;

    .line 148
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f1000af

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 149
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f1000ad

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 150
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v10, 0x7f1000b0

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 151
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1000b1

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 152
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1000ae

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V

    .line 154
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 158
    iget-boolean v2, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->isNewDua:Z

    if-nez v2, :cond_2

    .line 160
    new-instance v2, Ling/galgaev/quran/objects/ModelDua;

    iget-object v11, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->title:Ljava/lang/String;

    iget-object v12, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->arabic:Ljava/lang/String;

    iget-object v13, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->perevod:Ljava/lang/String;

    iget-object v14, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->trans:Ljava/lang/String;

    iget-object v15, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->comment:Ljava/lang/String;

    iget-wide v5, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->date:J

    iget v7, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->color:I

    iget v8, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->status:I

    move-object/from16 p1, v3

    move-object/from16 v22, v4

    iget-wide v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->timeStamp:J

    move-object v10, v2

    move-wide/from16 v16, v5

    move/from16 v18, v7

    move/from16 v19, v8

    move-wide/from16 v20, v3

    invoke-direct/range {v10 .. v21}, Ling/galgaev/quran/objects/ModelDua;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIIJ)V

    .line 161
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->title:Ljava/lang/String;

    move-object/from16 v4, v22

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 162
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etAr:Landroid/widget/EditText;

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->arabic:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 163
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etRu:Landroid/widget/EditText;

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->perevod:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 164
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etTri:Landroid/widget/EditText;

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->trans:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 165
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etCmt:Landroid/widget/EditText;

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->comment:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_2
    move-object/from16 p1, v3

    .line 168
    new-instance v2, Ling/galgaev/quran/objects/ModelDua;

    invoke-direct {v2}, Ling/galgaev/quran/objects/ModelDua;-><init>()V

    .line 171
    :goto_1
    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    const v6, 0x1090009

    sget-object v7, Ling/galgaev/quran/objects/ModelDua;->PRIORITY_LEVELS:[Ljava/lang/String;

    invoke-direct {v3, v5, v6, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 174
    invoke-virtual {v9, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 176
    new-instance v3, Ling/galgaev/quran/dialog/DialogDuaAddingOne$1;

    invoke-direct {v3, v0, v2}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$1;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;Ling/galgaev/quran/objects/ModelDua;)V

    invoke-virtual {v9, v3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 189
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    iput-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->calendar:Ljava/util/Calendar;

    .line 190
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->calendar:Ljava/util/Calendar;

    const/16 v5, 0xb

    const/16 v6, 0xc

    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-virtual {v3, v5, v6}, Ljava/util/Calendar;->set(II)V

    .line 193
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etAr:Landroid/widget/EditText;

    new-instance v5, Ling/galgaev/quran/dialog/DialogDuaAddingOne$2;

    invoke-direct {v5, v0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$2;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)V

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etRu:Landroid/widget/EditText;

    new-instance v5, Ling/galgaev/quran/dialog/DialogDuaAddingOne$3;

    invoke-direct {v5, v0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$3;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)V

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 216
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etTri:Landroid/widget/EditText;

    new-instance v5, Ling/galgaev/quran/dialog/DialogDuaAddingOne$4;

    invoke-direct {v5, v0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$4;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)V

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->etCmt:Landroid/widget/EditText;

    new-instance v5, Ling/galgaev/quran/dialog/DialogDuaAddingOne$5;

    invoke-direct {v5, v0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$5;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)V

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f1000f2

    .line 240
    new-instance v5, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;

    invoke-direct {v5, v0, v2, v4}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$6;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;Ling/galgaev/quran/objects/ModelDua;Landroid/widget/EditText;)V

    invoke-virtual {v1, v3, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v2, 0x7f1000ed

    .line 267
    new-instance v3, Ling/galgaev/quran/dialog/DialogDuaAddingOne$7;

    invoke-direct {v3, v0}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$7;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 275
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 278
    new-instance v2, Ling/galgaev/quran/dialog/DialogDuaAddingOne$8;

    move-object/from16 v3, p1

    invoke-direct {v2, v0, v4, v3}, Ling/galgaev/quran/dialog/DialogDuaAddingOne$8;-><init>(Ling/galgaev/quran/dialog/DialogDuaAddingOne;Landroid/widget/EditText;Lcom/google/android/material/textfield/TextInputLayout;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object v1
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 102
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 103
    iget v0, p0, Ling/galgaev/quran/dialog/DialogDuaAddingOne;->mStackLevel:I

    const-string v1, "level"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method
