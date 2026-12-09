.class public Ling/galgaev/quran/download/Frag_box_Download;
.super Landroidx/fragment/app/FragmentActivity;
.source "Frag_box_Download.java"

# interfaces
.implements Ling/galgaev/quran/intrface/СhoiceAyaNumbers;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field audioChteciFrag:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

.field audioOtherFrag:Ling/galgaev/quran/download/OtherDownloadFragment;

.field btAyaPNG:Landroid/widget/Button;

.field btKoranAudio:Landroid/widget/Button;

.field btOther:Landroid/widget/Button;

.field btPagePNG:Landroid/widget/Button;

.field colorGradient:I

.field defState:I

.field fTrans:Landroidx/fragment/app/FragmentTransaction;

.field indxChtec:I

.field isBezinterval:Z

.field numMushaf:I

.field private otherVersion:I

.field pngAyaFrag:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

.field pngPageFrag:Ling/galgaev/quran/download/QuranPageDownloadFragment;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const v0, 0x7f080134

    .line 164
    iput v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->colorGradient:I

    const v0, 0x7f080233

    .line 177
    iput v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->defState:I

    return-void
.end method

.method private selectedState(Landroid/widget/Button;)V
    .locals 1

    .line 170
    invoke-direct {p0}, Ling/galgaev/quran/download/Frag_box_Download;->styleRESET()V

    .line 174
    iget v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->colorGradient:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private showFirstFrag(I)V
    .locals 4

    .line 77
    invoke-virtual {p0}, Ling/galgaev/quran/download/Frag_box_Download;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    const-string v0, "myLogs"

    const/4 v1, -0x1

    const v2, 0x7f0900f5

    const/4 v3, 0x1

    if-ne p1, v3, :cond_1

    .line 80
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btKoranAudio:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->selectedState(Landroid/widget/Button;)V

    .line 83
    iget p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->indxChtec:I

    if-eq p1, v1, :cond_0

    const-string p1, "indxChtec \u041e\u0422\u041f\u0440\u0410\u0412\u0418\u041b"

    .line 84
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 86
    iget-boolean v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->isBezinterval:Z

    const-string v1, "Bez_intervalnoe_chtenie"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 87
    iget v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->indxChtec:I

    const-string v1, "indxChtec"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 88
    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->audioChteciFrag:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->setArguments(Landroid/os/Bundle;)V

    .line 91
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->audioChteciFrag:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-virtual {p1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto/16 :goto_0

    :cond_1
    const/4 v3, 0x2

    if-ne p1, v3, :cond_2

    .line 93
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btAyaPNG:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->selectedState(Landroid/widget/Button;)V

    .line 94
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->pngAyaFrag:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    invoke-virtual {p1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    :cond_2
    const/4 v3, 0x3

    if-ne p1, v3, :cond_4

    .line 96
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btPagePNG:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->selectedState(Landroid/widget/Button;)V

    .line 98
    iget p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->numMushaf:I

    if-eq p1, v1, :cond_3

    const-string p1, "mushaf \u041e\u0422\u041f\u0440\u0410\u0412\u0418\u041b"

    .line 99
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 101
    iget v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->numMushaf:I

    const-string v1, "mushaf"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 102
    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->pngPageFrag:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;->setArguments(Landroid/os/Bundle;)V

    .line 105
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->pngPageFrag:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-virtual {p1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    :cond_4
    const/4 v3, 0x4

    if-ne p1, v3, :cond_6

    .line 108
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btOther:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->selectedState(Landroid/widget/Button;)V

    .line 110
    iget p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->otherVersion:I

    if-eq p1, v1, :cond_5

    .line 111
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u043e\u0441\u0442\u0430\u043b\u044c\u043d\u043e\u0435 \u041e\u0422\u041f\u0440\u0410\u0412\u0418\u041b "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->otherVersion:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 113
    iget v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->otherVersion:I

    const-string v1, "version"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 114
    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->audioOtherFrag:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/download/OtherDownloadFragment;->setArguments(Landroid/os/Bundle;)V

    .line 116
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->audioOtherFrag:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-virtual {p1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 120
    :cond_6
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private styleRESET()V
    .locals 2

    .line 179
    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->btKoranAudio:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->defState:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 180
    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->btAyaPNG:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->defState:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 181
    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->btPagePNG:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->defState:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 182
    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->btOther:Landroid/widget/Button;

    iget v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->defState:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 125
    invoke-virtual {p0}, Ling/galgaev/quran/download/Frag_box_Download;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 127
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0900f5

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 145
    :sswitch_0
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btPagePNG:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->selectedState(Landroid/widget/Button;)V

    .line 147
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->pngPageFrag:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    .line 138
    :sswitch_1
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btAyaPNG:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->selectedState(Landroid/widget/Button;)V

    .line 140
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->pngAyaFrag:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    .line 152
    :sswitch_2
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btOther:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->selectedState(Landroid/widget/Button;)V

    .line 153
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->audioOtherFrag:Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    .line 131
    :sswitch_3
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btKoranAudio:Landroid/widget/Button;

    invoke-direct {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->selectedState(Landroid/widget/Button;)V

    .line 133
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->audioChteciFrag:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 160
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f090068 -> :sswitch_3
        0x7f090073 -> :sswitch_2
        0x7f090076 -> :sswitch_1
        0x7f090077 -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 37
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0062

    .line 38
    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->setContentView(I)V

    .line 41
    invoke-virtual {p0}, Ling/galgaev/quran/download/Frag_box_Download;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 47
    new-instance p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-direct {p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->audioChteciFrag:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    .line 48
    new-instance p1, Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    invoke-direct {p1}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->pngAyaFrag:Ling/galgaev/quran/download/QuranAyaDownloadFragment;

    .line 49
    new-instance p1, Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-direct {p1}, Ling/galgaev/quran/download/QuranPageDownloadFragment;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->pngPageFrag:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    .line 50
    new-instance p1, Ling/galgaev/quran/download/OtherDownloadFragment;

    invoke-direct {p1}, Ling/galgaev/quran/download/OtherDownloadFragment;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->audioOtherFrag:Ling/galgaev/quran/download/OtherDownloadFragment;

    const p1, 0x7f090068

    .line 52
    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btKoranAudio:Landroid/widget/Button;

    .line 53
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btKoranAudio:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090076

    .line 55
    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btAyaPNG:Landroid/widget/Button;

    .line 56
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btAyaPNG:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090077

    .line 58
    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btPagePNG:Landroid/widget/Button;

    .line 59
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btPagePNG:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090073

    .line 61
    invoke-virtual {p0, p1}, Ling/galgaev/quran/download/Frag_box_Download;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btOther:Landroid/widget/Button;

    .line 62
    iget-object p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->btOther:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    invoke-virtual {p0}, Ling/galgaev/quran/download/Frag_box_Download;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "openFrag"

    const/4 v1, 0x1

    .line 66
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "Bez_intervalnoe_chtenie"

    const/4 v2, 0x0

    .line 67
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/download/Frag_box_Download;->isBezinterval:Z

    const/4 v1, -0x1

    const-string v2, "indxChtec"

    .line 68
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/download/Frag_box_Download;->indxChtec:I

    const-string v2, "mushaf"

    .line 69
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/download/Frag_box_Download;->numMushaf:I

    const-string v2, "version"

    .line 70
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/download/Frag_box_Download;->otherVersion:I

    .line 72
    invoke-direct {p0, v0}, Ling/galgaev/quran/download/Frag_box_Download;->showFirstFrag(I)V

    return-void
.end method

.method public suraNumsInterface(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 188
    iget-object v0, p0, Ling/galgaev/quran/download/Frag_box_Download;->audioChteciFrag:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {v0, p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->selectedSurs(Ljava/util/ArrayList;)V

    :cond_0
    return-void
.end method
