.class public Ling/galgaev/quran/activity/quran_zubri_pref;
.super Landroidx/fragment/app/FragmentActivity;
.source "quran_zubri_pref.java"


# static fields
.field public static final HIDE_SOME_BT:Ljava/lang/String; = "hide_bottoms"


# instance fields
.field PNG_file_path:Ljava/lang/String;

.field private Podkrashivat_chitaemoe:Z

.field private arabInCentre:I

.field checkCentre:Landroid/widget/CheckBox;

.field checkClickListener:Landroid/view/View$OnClickListener;

.field checkClickWord:Landroid/widget/CheckBox;

.field checkDisplay:Landroid/widget/CheckBox;

.field checkFollow:Landroid/widget/CheckBox;

.field private checkKaretka:Landroid/widget/CheckBox;

.field checkMark:Landroid/widget/CheckBox;

.field checkPwrOffline:Landroid/widget/CheckBox;

.field checkSuperpower:Landroid/widget/CheckBox;

.field checkTxtFormating:Landroid/widget/CheckBox;

.field checkWordsTadjweed:Landroid/widget/CheckBox;

.field private displayKeepOn:Z

.field private iSledovat_chtec:Z

.field private isClickWord:Z

.field private isQFormat:Z

.field private isSuperPwrOffline:Z

.field private isSuperpowered:Z

.field private isTadjwid:Z

.field private karetkaVisible:Z

.field otherClickListener:Landroid/view/View$OnClickListener;

.field private prishol_Ot:Ljava/lang/String;

.field sPref:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const-string v0, "pref_Quran_Zubri"

    .line 30
    iput-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->prishol_Ot:Ljava/lang/String;

    .line 277
    new-instance v0, Ling/galgaev/quran/activity/quran_zubri_pref$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/quran_zubri_pref$1;-><init>(Ling/galgaev/quran/activity/quran_zubri_pref;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    .line 355
    new-instance v0, Ling/galgaev/quran/activity/quran_zubri_pref$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/quran_zubri_pref$2;-><init>(Ling/galgaev/quran/activity/quran_zubri_pref;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->otherClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/quran_zubri_pref;)Landroid/widget/CheckBox;
    .locals 0

    .line 24
    iget-object p0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkKaretka:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/quran_zubri_pref;)Ljava/lang/String;
    .locals 0

    .line 24
    iget-object p0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->prishol_Ot:Ljava/lang/String;

    return-object p0
.end method

.method private exists_PNG_path()Z
    .locals 2

    .line 347
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->PNG_file_path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 349
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 67
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 69
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->requestWindowFeature(I)Z

    const v0, 0x7f0c00db

    .line 71
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/quran_zubri_pref;->setContentView(I)V

    .line 73
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->prishol_Ot:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/activity/quran_zubri_pref;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    .line 75
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "perviipusk"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 76
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "png/70_22.png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->PNG_file_path:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 79
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "PerevodVisibilityChb"

    .line 81
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 82
    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 83
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 87
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/quran_zubri_pref;->sPrefLoad()V

    const v0, 0x7f09009f

    .line 93
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkTxtFormating:Landroid/widget/CheckBox;

    .line 94
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkTxtFormating:Landroid/widget/CheckBox;

    iget-object v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkTxtFormating:Landroid/widget/CheckBox;

    iget-boolean v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isQFormat:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    const v0, 0x7f0900a1

    .line 98
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkWordsTadjweed:Landroid/widget/CheckBox;

    .line 99
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkWordsTadjweed:Landroid/widget/CheckBox;

    iget-object v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkWordsTadjweed:Landroid/widget/CheckBox;

    iget-boolean v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isTadjwid:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    const v0, 0x7f090092

    .line 103
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkCentre:Landroid/widget/CheckBox;

    .line 104
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkCentre:Landroid/widget/CheckBox;

    iget-object v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkCentre:Landroid/widget/CheckBox;

    iget v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->arabInCentre:I

    if-ne v2, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    const p1, 0x7f090098

    .line 109
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkMark:Landroid/widget/CheckBox;

    .line 110
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkMark:Landroid/widget/CheckBox;

    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkMark:Landroid/widget/CheckBox;

    iget-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->Podkrashivat_chitaemoe:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    const p1, 0x7f090096

    .line 113
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkFollow:Landroid/widget/CheckBox;

    .line 114
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkFollow:Landroid/widget/CheckBox;

    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkFollow:Landroid/widget/CheckBox;

    iget-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->iSledovat_chtec:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    const p1, 0x7f09009d

    .line 117
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkSuperpower:Landroid/widget/CheckBox;

    .line 118
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkSuperpower:Landroid/widget/CheckBox;

    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkSuperpower:Landroid/widget/CheckBox;

    iget-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isSuperpowered:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    const p1, 0x7f09009e

    .line 121
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkPwrOffline:Landroid/widget/CheckBox;

    .line 122
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkPwrOffline:Landroid/widget/CheckBox;

    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkPwrOffline:Landroid/widget/CheckBox;

    iget-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isSuperPwrOffline:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 124
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkPwrOffline:Landroid/widget/CheckBox;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setVisibility(I)V

    const p1, 0x7f090094

    .line 126
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkDisplay:Landroid/widget/CheckBox;

    .line 127
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkDisplay:Landroid/widget/CheckBox;

    iget-object v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkDisplay:Landroid/widget/CheckBox;

    iget-boolean v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->displayKeepOn:Z

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    const p1, 0x7f090097

    .line 130
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkKaretka:Landroid/widget/CheckBox;

    .line 131
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkKaretka:Landroid/widget/CheckBox;

    iget-object v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkKaretka:Landroid/widget/CheckBox;

    iget-boolean v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->karetkaVisible:Z

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    const p1, 0x7f090093

    .line 134
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickWord:Landroid/widget/CheckBox;

    .line 135
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickWord:Landroid/widget/CheckBox;

    iget-object v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->checkClickWord:Landroid/widget/CheckBox;

    iget-boolean v2, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isClickWord:Z

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    const p1, 0x7f09005b

    .line 139
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    const v2, 0x7f09005a

    .line 140
    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/quran_zubri_pref;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 143
    invoke-virtual {p0}, Ling/galgaev/quran/activity/quran_zubri_pref;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "hide_bottoms"

    .line 144
    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 147
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 148
    invoke-virtual {v2, v0}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 151
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->otherClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->otherClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    :goto_1
    iget-object p1, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->otherClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 45
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    return-void
.end method

.method public sPrefLoad()V
    .locals 4

    .line 161
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "PWR_Player_ON"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isSuperpowered:Z

    .line 162
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "offlineDecode"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isSuperPwrOffline:Z

    .line 163
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "WordsTajweedChb"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isTadjwid:Z

    .line 164
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ArabReshapeChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isQFormat:Z

    .line 167
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Sledovat_chtec"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->iSledovat_chtec:Z

    .line 168
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Podkrashivat_za_chtecom"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->Podkrashivat_chitaemoe:Z

    .line 170
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ScreenOnAlways"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->displayKeepOn:Z

    .line 171
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "karetkaAyaTime"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->karetkaVisible:Z

    .line 172
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ArabCentre"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->arabInCentre:I

    .line 173
    iget-object v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Clickable_Word"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/quran_zubri_pref;->isClickWord:Z

    return-void
.end method
