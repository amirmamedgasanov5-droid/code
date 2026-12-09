.class public Ling/galgaev/quran/download/QuranAudioDownloadFragment;
.super Landroidx/fragment/app/Fragment;
.source "QuranAudioDownloadFragment.java"


# static fields
.field public static final PARAM_RESULT:Ljava/lang/String; = "result"


# instance fields
.field AYA:I

.field public final BROADCAST_ACTION:Ljava/lang/String;

.field final LOG_TAG:Ljava/lang/String;

.field SURA:I

.field final TASK1_CODE:I

.field final TASK2_CODE:I

.field TRANSLATES:I

.field bound:Z

.field br:Landroid/content/BroadcastReceiver;

.field btQuranLoad:Landroid/widget/Button;

.field btSelectSurs:Landroid/widget/Button;

.field cbCheckOnLine:Landroid/widget/CheckBox;

.field chooseSurs_ClickListener:Landroid/view/View$OnClickListener;

.field chtec:Ljava/lang/String;

.field private chteci_ChoossingModeValueArray_ID:I

.field dlgChooseSura:Landroid/app/DialogFragment;

.field dowload_ClickListener:Landroid/view/View$OnClickListener;

.field fileType:I

.field indxFirstChtec:I

.field intent:Landroid/content/Intent;

.field isBezInterval:Z

.field keyStaticData:Z

.field logBuilder:Ljava/lang/StringBuilder;

.field progressALL:Landroid/widget/ProgressBar;

.field progressFile:Landroid/widget/ProgressBar;

.field radioGroupListner:Landroid/widget/RadioGroup$OnCheckedChangeListener;

.field rb:Landroid/widget/RadioGroup;

.field sConn:Landroid/content/ServiceConnection;

.field sPref:Landroid/content/SharedPreferences;

.field spinner:Landroid/widget/Spinner;

.field suriNaZakachku:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field tvKachaem:Landroid/widget/TextView;

.field tv_all:Landroid/widget/TextView;

.field tv_log:Landroid/widget/TextView;

.field tv_now:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 40
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->logBuilder:Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    .line 50
    iput v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->TASK1_CODE:I

    const/4 v1, 0x2

    .line 51
    iput v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->TASK2_CODE:I

    const-string v1, "myLogs"

    .line 55
    iput-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->LOG_TAG:Ljava/lang/String;

    const/4 v1, 0x0

    .line 57
    iput-boolean v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->bound:Z

    iput-boolean v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->keyStaticData:Z

    const-string v2, "ing.galgaev.quran.service.declamationDownload_Service"

    .line 63
    iput-object v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->BROADCAST_ACTION:Ljava/lang/String;

    const v2, 0x7f0334b1

    .line 72
    iput v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chteci_ChoossingModeValueArray_ID:I

    const/4 v2, -0x1

    .line 73
    iput v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->indxFirstChtec:I

    .line 74
    iput v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->AYA:I

    iput v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->SURA:I

    const/16 v0, 0x64

    iput v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->TRANSLATES:I

    .line 157
    new-instance v0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment$1;-><init>(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->radioGroupListner:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    .line 327
    new-instance v0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment$4;-><init>(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->dowload_ClickListener:Landroid/view/View$OnClickListener;

    .line 404
    new-instance v0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$5;

    invoke-direct {v0, p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment$5;-><init>(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chooseSurs_ClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->setModeInterval()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->setModeBezinterval()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->setModeTranslates()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/download/QuranAudioDownloadFragment;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->logAdd(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)I
    .locals 0

    .line 40
    iget p0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chteci_ChoossingModeValueArray_ID:I

    return p0
.end method

.method private logAdd(Ljava/lang/String;)V
    .locals 3

    .line 322
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->logBuilder:Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "* "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private mainConnection()V
    .locals 4

    .line 227
    new-instance v0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment$2;-><init>(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->br:Landroid/content/BroadcastReceiver;

    .line 298
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "ing.galgaev.quran.service.declamationDownload_Service"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 300
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 302
    new-instance v0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment$3;-><init>(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->sConn:Landroid/content/ServiceConnection;

    .line 315
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/service/Audio_everyAya_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 316
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->sConn:Landroid/content/ServiceConnection;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroidx/fragment/app/FragmentActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private setModeBezinterval()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "rBt_Bezinterval"

    .line 183
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    iget v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->SURA:I

    iput v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    const v0, 0x7f0334b2

    .line 186
    iput v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chteci_ChoossingModeValueArray_ID:I

    const v0, 0x7f0334ae

    .line 188
    invoke-virtual {p0, v0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->setSpinnerNewList(I)V

    return-void
.end method

.method private setModeInterval()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "rBt_Interval"

    .line 192
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    iget v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->AYA:I

    iput v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    const v0, 0x7f0334b1

    .line 194
    iput v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chteci_ChoossingModeValueArray_ID:I

    const v0, 0x7f0334af

    .line 195
    invoke-virtual {p0, v0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->setSpinnerNewList(I)V

    return-void
.end method

.method private setModeTranslates()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "rBt_Translate"

    .line 200
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iget v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->TRANSLATES:I

    iput v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->fileType:I

    const v0, 0x7f0334b3

    .line 202
    iput v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chteci_ChoossingModeValueArray_ID:I

    const v0, 0x7f0334b0

    .line 203
    invoke-virtual {p0, v0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->setSpinnerNewList(I)V

    return-void
.end method

.method private startSetRadioGroup()V
    .locals 4

    .line 133
    iget-boolean v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->isBezInterval:Z

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->rb:Landroid/widget/RadioGroup;

    const v1, 0x7f090236

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->check(I)V

    .line 135
    invoke-direct {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->setModeBezinterval()V

    goto :goto_0

    .line 137
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->rb:Landroid/widget/RadioGroup;

    const v1, 0x7f090237

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->check(I)V

    .line 141
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->rb:Landroid/widget/RadioGroup;

    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->radioGroupListner:Landroid/widget/RadioGroup$OnCheckedChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 144
    iget v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->indxFirstChtec:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 145
    iget-object v2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v2, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 146
    iput v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->indxFirstChtec:I

    .line 148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 149
    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "lastSura"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    invoke-virtual {p0, v0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->selectedSurs(Ljava/util/ArrayList;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 81
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const/4 p3, 0x0

    const v0, 0x7f0c00be

    .line 87
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 89
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->sPref:Landroid/content/SharedPreferences;

    .line 91
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_0

    const-string v0, "Bez_intervalnoe_chtenie"

    .line 93
    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    iput-boolean p3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->isBezInterval:Z

    const/4 p3, -0x1

    const-string v0, "indxChtec"

    .line 94
    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->indxFirstChtec:I

    :cond_0
    const p2, 0x7f0902cf

    .line 97
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->spinner:Landroid/widget/Spinner;

    const p2, 0x7f090239

    .line 99
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioGroup;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->rb:Landroid/widget/RadioGroup;

    const p2, 0x7f090345

    .line 101
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tvKachaem:Landroid/widget/TextView;

    const p2, 0x7f090214

    .line 103
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->progressFile:Landroid/widget/ProgressBar;

    const p2, 0x7f090216

    .line 104
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->progressALL:Landroid/widget/ProgressBar;

    const p2, 0x7f090062

    .line 106
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    .line 107
    iget-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    iget-object p3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->dowload_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090052

    .line 109
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btSelectSurs:Landroid/widget/Button;

    .line 110
    iget-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btSelectSurs:Landroid/widget/Button;

    iget-object p3, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->chooseSurs_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090359

    .line 112
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tv_now:Landroid/widget/TextView;

    const p2, 0x7f090335

    .line 114
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tv_all:Landroid/widget/TextView;

    const p2, 0x7f0900d6

    .line 116
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tv_log:Landroid/widget/TextView;

    .line 117
    iget-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tv_log:Landroid/widget/TextView;

    new-instance p3, Landroid/text/method/ScrollingMovementMethod;

    invoke-direct {p3}, Landroid/text/method/ScrollingMovementMethod;-><init>()V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    const p2, 0x7f090091

    .line 120
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->cbCheckOnLine:Landroid/widget/CheckBox;

    .line 122
    invoke-direct {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->startSetRadioGroup()V

    .line 124
    new-instance p2, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;

    invoke-direct {p2}, Ling/galgaev/quran/dialog/DialogChooseDownloadSura;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->dlgChooseSura:Landroid/app/DialogFragment;

    .line 126
    invoke-direct {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->mainConnection()V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 413
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 417
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 420
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 427
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 433
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    const/4 v0, 0x1

    .line 434
    iput-boolean v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->keyStaticData:Z

    return-void
.end method

.method public onStart()V
    .locals 0

    .line 441
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 447
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    return-void
.end method

.method public selectedSurs(Ljava/util/ArrayList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 454
    iput-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->suriNaZakachku:Ljava/util/ArrayList;

    .line 455
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 457
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 459
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    add-int/lit8 v4, v0, -0x1

    if-eq v3, v4, :cond_0

    const-string v4, ", "

    .line 462
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/16 p1, 0x72

    const/4 v3, 0x1

    if-ne v0, p1, :cond_2

    const-string p1, "\u0412\u044b\u0431\u0440\u0430\u043d\u044b \u0432\u0441\u0435 - 114 \u0441\u0443\u0440"

    goto :goto_1

    :cond_2
    if-le v0, v3, :cond_3

    .line 468
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0412\u044b\u0431\u0440\u0430\u043d\u044b \u0441\u0443\u0440\u044b: "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    if-ne v0, v3, :cond_4

    .line 470
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0412\u044b\u0431\u0440\u0430\u043d\u0430 \u0441\u0443\u0440\u0430 - "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    :goto_1
    if-lez v0, :cond_5

    .line 473
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_2

    .line 475
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    const-string p1, "\u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u043e!"

    .line 479
    :goto_2
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->tvKachaem:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method setSpinnerNewList(I)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "spinner spinner.setAdapter(adapter)"

    .line 214
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->spinner:Landroid/widget/Spinner;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 216
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x1090008

    invoke-static {v0, p1, v1}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object p1

    const v0, 0x1090009

    .line 219
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 220
    iget-object v0, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method
