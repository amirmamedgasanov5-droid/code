.class public Ling/galgaev/quran/common/PlayHadis_Zubri;
.super Ljava/lang/Object;
.source "PlayHadis_Zubri.java"

# interfaces
.implements Ling/galgaev/quran/intrface/DownloadSteps;


# static fields
.field public static final INFINITY:I = 0x1869f

.field static final MP3:Ljava/lang/String; = ".mp3"

.field static final MP_MODE_NEXT:I = 0x0

.field static final MP_MODE_REPEAT:I = 0x1

.field static final MP_MODE_TOCH_LV:I = 0x2

.field static final MP_STATE_FIRST:I = 0x0

.field static final MP_STATE_PAUSING:I = 0x2

.field static final MP_STATE_PLAYING:I = 0x1

.field static final PATH_LOCAL:Ljava/lang/String; = "Hadisi_Navavi/hadis"

.field static final PATH_URL:Ljava/lang/String; = "http://www.ar-ru.ru/my/40h/hadis"


# instance fields
.field adapter:Landroid/widget/BaseAdapter;

.field adrsHadisNaizustContent:[I

.field btPlayPause:Landroid/widget/ImageView;

.field btStop:Landroid/widget/ImageView;

.field private counterQuantity:I

.field counterValues:[I

.field private ctx:Landroid/content/Context;

.field currentAudioPositionMP:Ljava/lang/Runnable;

.field private currentHadis:I

.field private endWordTime:I

.field f1:Ljava/io/File;

.field private fileName:Ljava/lang/String;

.field h:Landroid/os/Handler;

.field hadisArray:[Ljava/lang/String;

.field hadisAudio:Landroid/net/Uri;

.field hadisNum:I

.field private knopkaRabotaet:Z

.field kolKuskovHadisa:I

.field private lastPosElement:I

.field lvFrag:Landroid/widget/ListView;

.field mPlayerMODE:I

.field private mPlayerSTATE:I

.field mainView:Landroid/view/View;

.field mediaPlayer:Landroid/media/MediaPlayer;

.field numElementInList:I

.field private numElementInListPOTOK:I

.field private numInListLAST:I

.field private onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field onPlayPauseClickListener:Landroid/view/View$OnClickListener;

.field onStopClickListener:Landroid/view/View$OnClickListener;

.field private pathFile_Mp3:Ljava/lang/String;

.field repeatCounterArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field spinMode:Landroid/widget/Spinner;

.field spinModeListner:Landroid/widget/AdapterView$OnItemSelectedListener;

.field spinQuantity:Landroid/widget/Spinner;

.field spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

.field private startWordTime:I

.field vaiQuran:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;Landroid/view/View;Landroid/widget/BaseAdapter;ILjava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/fragment/app/FragmentActivity;",
            "Landroid/view/View;",
            "Landroid/widget/BaseAdapter;",
            "I",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;)V"
        }
    .end annotation

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p4, -0x1

    .line 43
    iput p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->currentHadis:I

    const/4 v0, 0x1

    iput v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->counterQuantity:I

    .line 44
    iput p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    const/4 p4, 0x0

    .line 58
    iput-boolean p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->knopkaRabotaet:Z

    const/4 v0, 0x2

    .line 59
    iput v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerSTATE:I

    .line 64
    iput p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerMODE:I

    .line 290
    new-instance p4, Ling/galgaev/quran/common/PlayHadis_Zubri$2;

    invoke-direct {p4, p0}, Ling/galgaev/quran/common/PlayHadis_Zubri$2;-><init>(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    iput-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 312
    new-instance p4, Ling/galgaev/quran/common/PlayHadis_Zubri$3;

    invoke-direct {p4, p0}, Ling/galgaev/quran/common/PlayHadis_Zubri$3;-><init>(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    iput-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->currentAudioPositionMP:Ljava/lang/Runnable;

    const/16 p4, 0x2a

    new-array p4, p4, [I

    .line 669
    fill-array-data p4, :array_0

    iput-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->adrsHadisNaizustContent:[I

    .line 709
    new-instance p4, Ling/galgaev/quran/common/PlayHadis_Zubri$4;

    invoke-direct {p4, p0}, Ling/galgaev/quran/common/PlayHadis_Zubri$4;-><init>(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    iput-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    .line 752
    new-instance p4, Ling/galgaev/quran/common/PlayHadis_Zubri$5;

    invoke-direct {p4, p0}, Ling/galgaev/quran/common/PlayHadis_Zubri$5;-><init>(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    iput-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->onStopClickListener:Landroid/view/View$OnClickListener;

    .line 782
    new-instance p4, Ling/galgaev/quran/common/PlayHadis_Zubri$6;

    invoke-direct {p4, p0}, Ling/galgaev/quran/common/PlayHadis_Zubri$6;-><init>(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    iput-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->spinModeListner:Landroid/widget/AdapterView$OnItemSelectedListener;

    const/4 p4, 0x6

    new-array p4, p4, [I

    .line 808
    fill-array-data p4, :array_1

    iput-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->counterValues:[I

    .line 809
    new-instance p4, Ling/galgaev/quran/common/PlayHadis_Zubri$7;

    invoke-direct {p4, p0}, Ling/galgaev/quran/common/PlayHadis_Zubri$7;-><init>(Ling/galgaev/quran/common/PlayHadis_Zubri;)V

    iput-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

    .line 76
    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->ctx:Landroid/content/Context;

    .line 77
    iput-object p5, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    .line 78
    iput-object p2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mainView:Landroid/view/View;

    const p1, 0x7f0901b2

    .line 80
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    .line 81
    iput-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->adapter:Landroid/widget/BaseAdapter;

    .line 82
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->h:Landroid/os/Handler;

    .line 86
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->vaiQuran:Ljava/lang/String;

    .line 88
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->vaiQuran:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 90
    new-instance p2, Ljava/io/File;

    const-string p3, "Hadisi_Navavi"

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 93
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 96
    :cond_0
    invoke-virtual {p5}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->kolKuskovHadisa:I

    .line 97
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->Bottoms()V

    :cond_1
    return-void

    :array_0
    .array-data 4
        0x7f0334d8
        0x7f0334e3
        0x7f0334ee
        0x7f0334f9
        0x7f0334fd
        0x7f0334fe
        0x7f0334ff
        0x7f033500
        0x7f033501
        0x7f0334d9
        0x7f0334da
        0x7f0334db
        0x7f0334dc
        0x7f0334dd
        0x7f0334de
        0x7f0334df
        0x7f0334e0
        0x7f0334e1
        0x7f0334e2
        0x7f0334e4
        0x7f0334e5
        0x7f0334e6
        0x7f0334e7
        0x7f0334e8
        0x7f0334e9
        0x7f0334ea
        0x7f0334eb
        0x7f0334ec
        0x7f0334ed
        0x7f0334ef
        0x7f0334f0
        0x7f0334f1
        0x7f0334f2
        0x7f0334f3
        0x7f0334f4
        0x7f0334f5
        0x7f0334f6
        0x7f0334f7
        0x7f0334f8
        0x7f0334fa
        0x7f0334fb
        0x7f0334fc
    .end array-data

    :array_1
    .array-data 4
        0x1
        0x3
        0x5
        0xa
        0x19
        0x1869f
    .end array-data
.end method

.method private Bottoms()V
    .locals 2

    .line 695
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mainView:Landroid/view/View;

    const v1, 0x7f0901e0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->btPlayPause:Landroid/widget/ImageView;

    .line 696
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->btPlayPause:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 698
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mainView:Landroid/view/View;

    const v1, 0x7f0901eb

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->btStop:Landroid/widget/ImageView;

    .line 699
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->btStop:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->onStopClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 701
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mainView:Landroid/view/View;

    const v1, 0x7f0902d5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->spinMode:Landroid/widget/Spinner;

    .line 702
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mainView:Landroid/view/View;

    const v1, 0x7f0902d6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->spinQuantity:Landroid/widget/Spinner;

    .line 704
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->spinMode:Landroid/widget/Spinner;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->spinModeListner:Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 705
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->spinQuantity:Landroid/widget/Spinner;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/PlayHadis_Zubri;)Landroid/content/Context;
    .locals 0

    .line 33
    iget-object p0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/common/PlayHadis_Zubri;)I
    .locals 0

    .line 33
    iget p0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->endWordTime:I

    return p0
.end method

.method static synthetic access$1002(Ling/galgaev/quran/common/PlayHadis_Zubri;I)I
    .locals 0

    .line 33
    iput p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->counterQuantity:I

    return p1
.end method

.method static synthetic access$200(Ling/galgaev/quran/common/PlayHadis_Zubri;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->odinaRazProzvushal()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/common/PlayHadis_Zubri;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->logicNext()V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/common/PlayHadis_Zubri;)I
    .locals 0

    .line 33
    iget p0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerSTATE:I

    return p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/common/PlayHadis_Zubri;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->statePause()V

    return-void
.end method

.method static synthetic access$600(Ling/galgaev/quran/common/PlayHadis_Zubri;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->knopkaRabotaet:Z

    return p0
.end method

.method static synthetic access$602(Ling/galgaev/quran/common/PlayHadis_Zubri;Z)Z
    .locals 0

    .line 33
    iput-boolean p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->knopkaRabotaet:Z

    return p1
.end method

.method static synthetic access$700(Ling/galgaev/quran/common/PlayHadis_Zubri;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->somePlayNow()V

    return-void
.end method

.method static synthetic access$800(Ling/galgaev/quran/common/PlayHadis_Zubri;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->statePlay()V

    return-void
.end method

.method static synthetic access$900(Ling/galgaev/quran/common/PlayHadis_Zubri;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->obnulitVseCounter()V

    return-void
.end method

.method private download_File(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 167
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->ctx:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 168
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 171
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "myLogs"

    const-string v2, "\u0417\u0430\u043f\u0443\u0441\u043a\u0430\u044e AsyncTask \u0434\u043b\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f "

    .line 172
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    new-instance v0, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->ctx:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-direct {v0, v2, p1, v4}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 174
    invoke-virtual {v0, p0}, Ling/galgaev/quran/download/DownloadInetFile;->setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V

    new-array p1, v1, [Ljava/lang/String;

    aput-object p2, p1, v3

    .line 175
    invoke-virtual {v0, p1}, Ling/galgaev/quran/download/DownloadInetFile;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 178
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->ctx:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0424\u0430\u0439\u043b\u0430 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u043d\u0435\u0442 \u043d\u0430 SD \u0438 \u043d\u0435\u0442 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 (\u0441\u043a\u0430\u0447\u0430\u0442\u044c)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private hadisAudioFileExist(I)Z
    .locals 2

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hadis"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".mp3"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->fileName:Ljava/lang/String;

    .line 109
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->vaiQuran:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Hadisi_Navavi/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->fileName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->pathFile_Mp3:Ljava/lang/String;

    .line 111
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->pathFile_Mp3:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 112
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisAudio:Landroid/net/Uri;

    .line 115
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private logicNext()V
    .locals 1

    .line 362
    iget v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerMODE:I

    if-nez v0, :cond_0

    .line 363
    iget v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    .line 365
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->somePlayNow()V

    return-void
.end method

.method private obnulitVseCounter()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 658
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 660
    iget-object v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v2

    if-lez v2, :cond_0

    .line 663
    iget-object v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v2, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private obnulitVseCounterArray()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 496
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 498
    iget-object v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v2

    if-lez v2, :cond_0

    .line 501
    iget-object v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v2, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private odinaRazProzvushal()V
    .locals 5

    .line 461
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 462
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->stopAction()V

    return-void

    .line 467
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    iget v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInListPOTOK:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    const v4, 0x1869f

    if-ge v0, v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    and-int/2addr v1, v3

    if-eqz v1, :cond_3

    .line 471
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    iget v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInListPOTOK:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    :cond_3
    if-ge v0, v4, :cond_4

    .line 476
    iget v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInListPOTOK:I

    invoke-virtual {p0, v0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->changeVisualCounter(I)V

    .line 480
    :cond_4
    iget v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInListPOTOK:I

    invoke-virtual {p0, v0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->removeColorListItem(I)V

    return-void
.end method

.method private somePlayNow()V
    .locals 10

    .line 377
    iget v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    iget v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->kolKuskovHadisa:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 378
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    goto :goto_0

    .line 381
    :cond_0
    iput v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    const/4 v0, 0x0

    .line 384
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Hadisi_Navavi/hadis"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisNum:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ".mp3"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 385
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http://www.ar-ru.ru/my/40h/hadis"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisNum:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    if-lez v0, :cond_1

    .line 391
    iget v5, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisNum:I

    iget v6, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    move-object v4, p0

    move-object v7, v8

    invoke-virtual/range {v4 .. v9}, Ling/galgaev/quran/common/PlayHadis_Zubri;->playAudioFile(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 394
    :cond_1
    iget v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerMODE:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 395
    iput-boolean v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->knopkaRabotaet:Z

    .line 396
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->statePause()V

    goto :goto_2

    :cond_2
    if-eq v0, v1, :cond_6

    .line 406
    iget v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    move v6, v0

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->kolKuskovHadisa:I

    if-ge v6, v1, :cond_6

    add-int/lit8 v0, v0, 0x1

    .line 409
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v1

    if-lez v1, :cond_3

    .line 413
    iget v5, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisNum:I

    move-object v4, p0

    move-object v7, v8

    invoke-virtual/range {v4 .. v9}, Ling/galgaev/quran/common/PlayHadis_Zubri;->playAudioFile(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 418
    :cond_3
    iget v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->kolKuskovHadisa:I

    if-ne v0, v1, :cond_4

    .line 420
    iput-boolean v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->knopkaRabotaet:Z

    .line 421
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->statePause()V

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v1, -0x1

    if-ne v6, v1, :cond_5

    .line 428
    iput v2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    .line 429
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->somePlayNow()V

    goto :goto_2

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    :goto_2
    return-void
.end method

.method private statePause()V
    .locals 2

    .line 771
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x2

    .line 772
    iput v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerSTATE:I

    return-void
.end method

.method private statePlay()V
    .locals 2

    .line 777
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080023

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x1

    .line 778
    iput v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerSTATE:I

    return-void
.end method

.method private stopAction()V
    .locals 0

    .line 486
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->obnulitVseCounterArray()V

    .line 489
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->releaseMP()V

    return-void
.end method

.method private uvelichitCounter(I)V
    .locals 2

    .line 509
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    .line 511
    iget v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->counterQuantity:I

    add-int/2addr v0, v1

    .line 512
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 514
    invoke-virtual {p0, p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->changeVisualCounter(I)V

    return-void
.end method


# virtual methods
.method changeVisualCounter(I)V
    .locals 2

    .line 585
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    sub-int v0, p1, v0

    .line 592
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getChildCount()I

    move-result v1

    if-ltz v0, :cond_3

    if-lt v0, v1, :cond_0

    goto :goto_1

    .line 601
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090348

    .line 604
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 606
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->repeatCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result p1

    if-lez p1, :cond_2

    const/4 v1, 0x0

    .line 608
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const v1, 0x1869f

    if-lt p1, v1, :cond_1

    const-string p1, "\u221e"

    .line 610
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 612
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_2
    const/16 p1, 0x8

    .line 614
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void

    :cond_3
    :goto_1
    const-string p1, "myLogs"

    const-string v0, "\u041d\u0443\u0436\u043d\u0430\u044f \u043f\u043e\u0437\u0438\u0446\u0438\u044f (Visual), \u0432\u043d\u0435 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u044d\u043a\u0440\u0430\u043d\u0430."

    .line 597
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method coloringListItem(I)V
    .locals 2

    .line 521
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    sub-int v0, p1, v0

    .line 528
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getChildCount()I

    move-result v1

    if-ltz v0, :cond_1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 536
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x1a3f6300

    .line 537
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 552
    iput p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lastPosElement:I

    return-void

    :cond_1
    :goto_0
    const-string p1, "myLogs"

    const-string v0, "\u041d\u0443\u0436\u043d\u0430\u044f \u043f\u043e\u0437\u0438\u0446\u0438\u044f, \u0432\u043d\u0435 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u044d\u043a\u0440\u0430\u043d\u0430."

    .line 532
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public listItemClicked(II)V
    .locals 1

    .line 123
    iput p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisNum:I

    .line 124
    iput p2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    const/4 p1, 0x1

    .line 125
    iput-boolean p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->knopkaRabotaet:Z

    .line 127
    iget p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerMODE:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 128
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayHadis_Zubri;->uvelichitCounter(I)V

    const/4 p1, 0x0

    .line 131
    iput p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    .line 136
    :cond_0
    iget p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mPlayerMODE:I

    if-ne p1, v0, :cond_3

    .line 139
    iget p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numInListLAST:I

    if-eq p1, p2, :cond_1

    .line 141
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->obnulitVseCounter()V

    .line 143
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 147
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 149
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayHadis_Zubri;->uvelichitCounter(I)V

    .line 151
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->statePlay()V

    goto :goto_0

    .line 154
    :cond_2
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayHadis_Zubri;->uvelichitCounter(I)V

    .line 155
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->somePlayNow()V

    .line 159
    :goto_0
    iput p2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numInListLAST:I

    :cond_3
    return-void
.end method

.method public onCancelled()V
    .locals 0

    return-void
.end method

.method public onDowloadComplite(Ljava/lang/Integer;)V
    .locals 5

    .line 185
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0xc8

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v4, 0xce

    if-ne v3, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    or-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 186
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->somePlayNow()V

    goto :goto_2

    .line 188
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->h:Landroid/os/Handler;

    new-instance v1, Ling/galgaev/quran/common/PlayHadis_Zubri$1;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/common/PlayHadis_Zubri$1;-><init>(Ling/galgaev/quran/common/PlayHadis_Zubri;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_2
    return-void
.end method

.method public varargs onProgress([Ljava/lang/Long;)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public playAudioFile(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 216
    iput p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisNum:I

    .line 217
    iput p2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    .line 219
    iget p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    invoke-virtual {p0, p4}, Ling/galgaev/quran/common/PlayHadis_Zubri;->coloringListItem(I)V

    .line 222
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisAudioFileExist(I)Z

    move-result p4

    const-string v0, "myLogs"

    if-nez p4, :cond_0

    .line 224
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Local "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->pathFile_Mp3:Ljava/lang/String;

    invoke-direct {p0, p1, p5}, Ling/galgaev/quran/common/PlayHadis_Zubri;->download_File(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayHadis_Zubri;->statePlay()V

    return-void

    :cond_0
    const-string p3, "\u041a\u0430\u0447\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0435\u043c, \u0435\u0441\u0442\u044c \u043d\u0430 SD"

    .line 229
    invoke-static {v0, p3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    iget-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    iget-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->adrsHadisNaizustContent:[I

    add-int/lit8 p5, p1, -0x1

    aget p4, p4, p5

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisArray:[Ljava/lang/String;

    .line 240
    iget p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->currentHadis:I

    const/4 p4, 0x3

    if-eq p3, p1, :cond_1

    const-string p3, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u043c \u0444\u0430\u0439\u043b \u0432 \u041c\u0420"

    .line 241
    invoke-static {v0, p3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    new-instance p3, Landroid/media/MediaPlayer;

    invoke-direct {p3}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 243
    iget-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p3, p4}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 245
    :try_start_0
    iget-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object p5, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisAudio:Landroid/net/Uri;

    invoke-virtual {p3, p5, v1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 246
    iget-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p3}, Landroid/media/MediaPlayer;->prepare()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p3

    .line 254
    invoke-virtual {p3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p3

    .line 252
    invoke-virtual {p3}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p3

    .line 250
    invoke-virtual {p3}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception p3

    .line 248
    invoke-virtual {p3}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_1
    :goto_0
    mul-int/lit8 p2, p2, 0x3

    .line 261
    iget-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->hadisArray:[Ljava/lang/String;

    aget-object p2, p3, p2

    const-string p3, "$"

    .line 264
    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    const/4 p4, 0x0

    .line 267
    invoke-virtual {p2, p4, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p4

    add-int/lit8 p3, p3, 0x1

    .line 268
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p5

    invoke-virtual {p2, p3, p5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p3

    const/high16 p5, 0x447a0000    # 1000.0f

    mul-float p3, p3, p5

    float-to-int p3, p3

    .line 270
    iput p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->endWordTime:I

    mul-float p4, p4, p5

    float-to-int p3, p4

    .line 271
    iput p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->startWordTime:I

    .line 273
    iget-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    iget p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->startWordTime:I

    invoke-virtual {p3, p4}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 274
    iget-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p3}, Landroid/media/MediaPlayer;->start()V

    .line 278
    iget p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInList:I

    iput p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->numElementInListPOTOK:I

    .line 279
    iget-object p3, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->h:Landroid/os/Handler;

    iget-object p4, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 281
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u0422\u0430\u0439\u043c\u0438\u043d\u0433\u0438 "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " endWordTime "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->endWordTime:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    iput p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->currentHadis:I

    .line 285
    iget-object p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object p2, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return-void
.end method

.method public releaseMP()V
    .locals 1

    .line 299
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 302
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 303
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 304
    iput-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->mediaPlayer:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 306
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method removeColorListItem(I)V
    .locals 4

    .line 557
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    sub-int/2addr p1, v0

    .line 564
    iget-object v1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getChildCount()I

    move-result v1

    if-ltz p1, :cond_4

    if-lt p1, v1, :cond_0

    goto :goto_2

    .line 572
    :cond_0
    iget p1, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lastPosElement:I

    sub-int/2addr p1, v0

    const/4 v0, 0x1

    const/4 v2, 0x0

    if-ltz p1, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-ge p1, v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    and-int/2addr v0, v3

    if-eqz v0, :cond_3

    .line 576
    iget-object v0, p0, Ling/galgaev/quran/common/PlayHadis_Zubri;->lvFrag:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 577
    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_3
    return-void

    :cond_4
    :goto_2
    const-string p1, "myLogs"

    const-string v0, "\u041d\u0443\u0436\u043d\u0430\u044f \u043f\u043e\u0437\u0438\u0446\u0438\u044f, \u0432\u043d\u0435 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u044d\u043a\u0440\u0430\u043d\u0430."

    .line 568
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
