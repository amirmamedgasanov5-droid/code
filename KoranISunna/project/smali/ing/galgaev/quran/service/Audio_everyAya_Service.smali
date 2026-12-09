.class public Ling/galgaev/quran/service/Audio_everyAya_Service;
.super Landroid/app/Service;
.source "Audio_everyAya_Service.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;
    }
.end annotation


# static fields
.field public static final AYA_FILES:I = 0x0

.field public static final JUZE_SMISLI_FILES:I = 0x66

.field public static final SMISLI_NEW_FILES:I = 0x68

.field public static final SURA_FILES:I = 0x1

.field public static final TAFSIR_NEW_FILES:I = 0x69

.field public static final TAFSIR_OLD_FILES:I = 0x67


# instance fields
.field public final BROADCAST_ACTION:Ljava/lang/String;

.field final D0:Ljava/lang/String;

.field final D00:Ljava/lang/String;

.field final IN_DIR:Ljava/lang/String;

.field final LOG_TAG:Ljava/lang/String;

.field final MP3:Ljava/lang/String;

.field final POTOKI_KOLICHESTVO:I

.field final STATUS_CONNECTED:I

.field final STATUS_CONNECTING:I

.field final STATUS_DOWNLOAD_END:I

.field final STATUS_DOWNLOAD_FILE:I

.field final STATUS_DOWNLOAD_NONE:I

.field final STATUS_DOWNLOAD_START:I

.field final STATUS_NONE:I

.field private adrINET:Ljava/lang/String;

.field adrJuzAr:[I

.field private chetAya:I

.field es:Ljava/util/concurrent/ExecutorService;

.field fileChecker:Ling/galgaev/quran/download/MyFileChecker;

.field fileDownloadedCout:I

.field fileType:I

.field intent:Landroid/content/Intent;

.field internetEst:Z

.field isNeedCancelExecutor:Z

.field isOnLineCheck:Z

.field private kolFailov:I

.field kolАya_vSure:[I

.field listAdresEnd:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field localFolderName:Ljava/lang/String;

.field nomeraSurNaZakachku:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field startId:I

.field suraVjuze:[Ljava/lang/String;

.field vaiFolder:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 38
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-string v0, "myLogs"

    .line 42
    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->LOG_TAG:Ljava/lang/String;

    const-string v0, "00"

    .line 44
    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->D00:Ljava/lang/String;

    const-string v0, "0"

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->D0:Ljava/lang/String;

    const-string v0, "/"

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->IN_DIR:Ljava/lang/String;

    const-string v0, ".mp3"

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->MP3:Ljava/lang/String;

    const-string v0, "ing.galgaev.quran.service.declamationDownload_Service"

    .line 45
    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->BROADCAST_ACTION:Ljava/lang/String;

    const/4 v0, 0x3

    .line 48
    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->POTOKI_KOLICHESTVO:I

    const/4 v1, 0x0

    .line 49
    iput v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->STATUS_NONE:I

    const/4 v2, 0x1

    .line 50
    iput v2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->STATUS_CONNECTING:I

    const/4 v2, 0x2

    .line 51
    iput v2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->STATUS_CONNECTED:I

    .line 52
    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->STATUS_DOWNLOAD_START:I

    const/4 v0, 0x4

    .line 53
    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->STATUS_DOWNLOAD_FILE:I

    const/4 v0, 0x5

    .line 54
    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->STATUS_DOWNLOAD_END:I

    const/4 v0, 0x6

    .line 55
    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->STATUS_DOWNLOAD_NONE:I

    .line 66
    iput-boolean v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->isNeedCancelExecutor:Z

    .line 217
    iput v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    const/16 v0, 0x1e

    new-array v0, v0, [I

    .line 860
    fill-array-data v0, :array_0

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->adrJuzAr:[I

    return-void

    :array_0
    .array-data 4
        0x7f0335bd
        0x7f0335c8
        0x7f0335d3
        0x7f0335d5
        0x7f0335d6
        0x7f0335d7
        0x7f0335d8
        0x7f0335d9
        0x7f0335da
        0x7f0335be
        0x7f0335bf
        0x7f0335c0
        0x7f0335c1
        0x7f0335c2
        0x7f0335c3
        0x7f0335c4
        0x7f0335c5
        0x7f0335c6
        0x7f0335c7
        0x7f0335c9
        0x7f0335ca
        0x7f0335cb
        0x7f0335cc
        0x7f0335cd
        0x7f0335ce
        0x7f0335cf
        0x7f0335d0
        0x7f0335d1
        0x7f0335d2
        0x7f0335d4
    .end array-data
.end method

.method static synthetic access$000(Ling/galgaev/quran/service/Audio_everyAya_Service;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->adrINET:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/service/Audio_everyAya_Service;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Audio_everyAya_Service;->sendTvLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/service/Audio_everyAya_Service;)I
    .locals 0

    .line 38
    iget p0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->chetAya:I

    return p0
.end method

.method static synthetic access$208(Ling/galgaev/quran/service/Audio_everyAya_Service;)I
    .locals 2

    .line 38
    iget v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->chetAya:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->chetAya:I

    return v0
.end method

.method static synthetic access$300(Ling/galgaev/quran/service/Audio_everyAya_Service;)Z
    .locals 0

    .line 38
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->proveryaemInternet()Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/service/Audio_everyAya_Service;)I
    .locals 0

    .line 38
    iget p0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolFailov:I

    return p0
.end method

.method private adresaAYAtov_MakeList()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 664
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 667
    iget-object v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 670
    iget-object v3, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolАya_vSure:[I

    iget-object v4, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    aget v3, v3, v4

    :goto_1
    if-gt v5, v3, :cond_0

    .line 673
    iget-object v4, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-direct {p0, v4, v5}, Ling/galgaev/quran/service/Audio_everyAya_Service;->make_adress(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private adresaJUZE_MakeList()Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 581
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 596
    iget-object v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    .line 598
    iget-object v4, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->suraVjuze:[Ljava/lang/String;

    iget-object v5, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    aget-object v4, v4, v5

    const-string v5, ","

    .line 602
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_0

    .line 606
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {p0, v4}, Ling/galgaev/quran/service/Audio_everyAya_Service;->juze_mp3_adress(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 611
    :cond_0
    invoke-virtual {v4, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 612
    invoke-direct {p0, v8}, Ling/galgaev/quran/service/Audio_everyAya_Service;->juze_mp3_adress(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    .line 614
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    if-eq v5, v7, :cond_1

    .line 618
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 619
    invoke-direct {p0, v6}, Ling/galgaev/quran/service/Audio_everyAya_Service;->juze_mp3_adress(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    .line 621
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 622
    invoke-direct {p0, v4}, Ling/galgaev/quran/service/Audio_everyAya_Service;->juze_mp3_adress(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 627
    :cond_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 628
    invoke-direct {p0, v4}, Ling/galgaev/quran/service/Audio_everyAya_Service;->juze_mp3_adress(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 638
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method

.method private adresaSUR_MakeList()Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 646
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 648
    iget-object v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 652
    iget-object v3, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {p0, v3, v4}, Ling/galgaev/quran/service/Audio_everyAya_Service;->make_adress(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private adresaTAFSIR_OLD_MakeList()Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 541
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Constant;-><init>(Landroid/content/Context;)V

    .line 543
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 545
    iget-object v2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 551
    iget-object v4, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 553
    iget-object v5, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolАya_vSure:[I

    add-int/lit8 v6, v4, -0x1

    aget v5, v5, v6

    const/4 v6, 0x1

    :goto_1
    if-gt v6, v5, :cond_1

    .line 559
    invoke-virtual {v0, v4, v6}, Ling/galgaev/quran/common/PlayQuran_Constant;->tafsirFile_number(II)Ljava/lang/String;

    move-result-object v7

    const-string v8, "SIMPLE"

    .line 561
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const/4 v7, -0x1

    .line 562
    invoke-direct {p0, v4, v7}, Ling/galgaev/quran/service/Audio_everyAya_Service;->make_adress(II)Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    .line 564
    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".mp3"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 569
    :goto_2
    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x3

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 574
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private chtecKorana_DIR()V
    .locals 3

    .line 531
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->vaiFolder:Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->localFolderName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 534
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-void
.end method

.method private juze_mp3_adress(I)Ljava/lang/String;
    .locals 2

    const/16 v0, 0xa

    if-ge p1, v0, :cond_0

    .line 732
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 734
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 736
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "juz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".mp3"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private juze_number(II)I
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x1d

    if-ge v1, v2, :cond_11

    const/16 v2, 0x4d

    if-le p1, v2, :cond_0

    const/16 v0, 0x1e

    goto/16 :goto_c

    :cond_0
    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne p1, v2, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    const/16 v5, 0xfc

    if-le p2, v5, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    and-int/2addr v4, v5

    if-eqz v4, :cond_3

    const/4 v0, 0x3

    goto/16 :goto_c

    :cond_3
    const/4 v4, 0x4

    if-ne p1, v4, :cond_4

    const/4 v4, 0x1

    goto :goto_3

    :cond_4
    const/4 v4, 0x0

    :goto_3
    const/16 v5, 0x93

    if-le p2, v5, :cond_5

    const/4 v5, 0x1

    goto :goto_4

    :cond_5
    const/4 v5, 0x0

    :goto_4
    and-int/2addr v4, v5

    if-eqz v4, :cond_6

    const/4 v0, 0x6

    goto :goto_c

    .line 824
    :cond_6
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v5, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->adrJuzAr:[I

    aget v5, v5, v1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v4

    .line 825
    aget v4, v4, v0

    .line 827
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget-object v6, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->adrJuzAr:[I

    add-int/lit8 v7, v1, 0x1

    aget v6, v6, v7

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v5

    .line 828
    aget v6, v5, v0

    if-le p1, v4, :cond_7

    const/4 v8, 0x1

    goto :goto_5

    :cond_7
    const/4 v8, 0x0

    :goto_5
    if-le p1, v6, :cond_8

    const/4 v9, 0x1

    goto :goto_6

    :cond_8
    const/4 v9, 0x0

    :goto_6
    and-int/2addr v8, v9

    if-eqz v8, :cond_9

    goto :goto_b

    :cond_9
    if-lt p1, v4, :cond_a

    const/4 v8, 0x1

    goto :goto_7

    :cond_a
    const/4 v8, 0x0

    :goto_7
    if-ge p1, v6, :cond_b

    const/4 v9, 0x1

    goto :goto_8

    :cond_b
    const/4 v9, 0x0

    :goto_8
    and-int/2addr v8, v9

    if-eqz v8, :cond_d

    :cond_c
    move v0, v7

    goto :goto_c

    .line 839
    :cond_d
    aget v5, v5, v3

    if-lt p1, v4, :cond_e

    const/4 v4, 0x1

    goto :goto_9

    :cond_e
    const/4 v4, 0x0

    :goto_9
    if-ne p1, v6, :cond_f

    goto :goto_a

    :cond_f
    const/4 v3, 0x0

    :goto_a
    and-int/2addr v3, v4

    if-eqz v3, :cond_10

    if-lt p2, v5, :cond_c

    add-int/lit8 v0, v1, 0x2

    goto :goto_c

    :cond_10
    :goto_b
    move v1, v7

    goto/16 :goto_0

    :cond_11
    :goto_c
    return v0
.end method

.method private make_adress(II)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x9

    if-le p1, v2, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x63

    if-gt p1, v4, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    and-int/2addr v3, v5

    const-string v5, "00"

    const-string v6, "0"

    const/4 v7, 0x0

    if-eqz v3, :cond_2

    .line 697
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    if-gt p1, v2, :cond_3

    .line 699
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    if-le p1, v4, :cond_4

    .line 701
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    move-object p1, v7

    :goto_2
    const/4 v3, -0x1

    if-ne p2, v3, :cond_5

    const-string v7, ""

    goto :goto_5

    :cond_5
    if-le p2, v2, :cond_6

    const/4 v3, 0x1

    goto :goto_3

    :cond_6
    const/4 v3, 0x0

    :goto_3
    if-gt p2, v4, :cond_7

    goto :goto_4

    :cond_7
    const/4 v0, 0x0

    :goto_4
    and-int/2addr v0, v3

    if-eqz v0, :cond_8

    .line 712
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_8
    if-le p2, v4, :cond_9

    .line 714
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_9
    if-gt p2, v2, :cond_a

    .line 717
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 723
    :cond_a
    :goto_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".mp3"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private poschitatJuze()V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x72

    if-gt v2, v4, :cond_3

    .line 769
    iget-object v4, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolАya_vSure:[I

    add-int/lit8 v5, v2, -0x1

    aget v4, v4, v5

    const-string v5, ""

    move v7, v3

    const/4 v3, 0x1

    const/4 v6, 0x1

    :goto_1
    if-gt v3, v4, :cond_2

    .line 774
    invoke-direct {p0, v2, v3}, Ling/galgaev/quran/service/Audio_everyAya_Service;->juze_number(II)I

    move-result v8

    if-eq v7, v8, :cond_0

    const/4 v7, 0x1

    goto :goto_2

    :cond_0
    const/4 v7, 0x0

    :goto_2
    or-int/2addr v6, v7

    if-eqz v6, :cond_1

    .line 778
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_1
    add-int/lit8 v3, v3, 0x1

    move v7, v8

    const/4 v6, 0x0

    goto :goto_1

    .line 789
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "myLogs"

    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    move v3, v7

    goto :goto_0

    :cond_3
    return-void
.end method

.method private proveryaemInternet()Z
    .locals 2

    .line 504
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    .line 505
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 506
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 509
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private sendTvLog(Ljava/lang/String;)V
    .locals 4

    const-string v0, "message"

    const-string v1, "status"

    .line 515
    :try_start_0
    iget-object v2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const/16 v3, 0x3e8

    invoke-virtual {v2, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 516
    iget-object v2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    invoke-virtual {v2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 517
    iget-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Audio_everyAya_Service;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/util/ConcurrentModificationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 521
    :catch_0
    iget-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const/16 v2, 0x3e7

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 522
    iget-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u041c\u043e\u0434\u0438\u0444\u0438\u043a\u0430\u0446\u0438\u0438"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 523
    iget-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Audio_everyAya_Service;->sendBroadcast(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method private start()V
    .locals 6

    const-string v0, "myLogs"

    const-string v1, "--- \u043f\u0443\u0441\u043a declamationDownload_Service"

    .line 124
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->proveryaemInternet()Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    .line 128
    iget-boolean v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->internetEst:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    const-string v0, "\u041d\u0435\u0442 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0421\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f (\u0441\u043a\u0430\u0447\u0430\u0442\u044c)"

    .line 130
    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 131
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->stop()V

    return-void

    .line 136
    :cond_0
    iget v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileType:I

    const-string v3, "/"

    if-nez v1, :cond_1

    .line 138
    :try_start_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->adresaAYAtov_MakeList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.quran.ink/oaz/aya/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->localFolderName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->adrINET:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 141
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 142
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->stop()V

    .line 144
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->summaAyatov()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolFailov:I

    goto/16 :goto_1

    :cond_1
    if-ne v1, v2, :cond_2

    .line 147
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->adresaSUR_MakeList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    .line 148
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolFailov:I

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://download.quranicaudio.com/quran/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->localFolderName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->adrINET:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const/16 v3, 0x66

    if-ne v1, v3, :cond_3

    const-string v0, "russian_quran_mp3"

    .line 152
    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->localFolderName:Ljava/lang/String;

    .line 153
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->adresaJUZE_MakeList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    .line 154
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolFailov:I

    const-string v0, "http://u10657ikd.ha002.t.justns.ru/mp3/quran/russian_quran_mp3/"

    .line 155
    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->adrINET:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const/16 v3, 0x68

    if-ne v1, v3, :cond_4

    const-string v0, "russianew_quran_mp3"

    .line 158
    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->localFolderName:Ljava/lang/String;

    .line 159
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->adresaSUR_MakeList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    .line 160
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolFailov:I

    const-string v0, "http://s2.musulmanin.com/quran-rus/quran-rus/"

    .line 161
    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->adrINET:Ljava/lang/String;

    goto :goto_1

    :cond_4
    const/16 v3, 0x67

    if-ne v1, v3, :cond_6

    const-string v0, "tafsir_saadi"

    .line 164
    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->localFolderName:Ljava/lang/String;

    .line 165
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->adresaTAFSIR_OLD_MakeList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    .line 166
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->listAdresEnd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolFailov:I

    const-string v0, "http://s757007813.onlinehome.us/audio/tfsru/tafsir_saadi/"

    .line 167
    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->adrINET:Ljava/lang/String;

    .line 176
    :goto_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.declamationDownload_Service"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    .line 177
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const/4 v1, 0x2

    new-array v3, v1, [I

    iget v4, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolFailov:I

    const/4 v5, 0x0

    aput v4, v3, v5

    aput v1, v3, v2

    const-string v1, "staticData"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 178
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->sendBroadcast(Landroid/content/Intent;)V

    .line 181
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->chtecKorana_DIR()V

    .line 185
    iput v5, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileDownloadedCout:I

    .line 186
    :goto_2
    iget v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolFailov:I

    if-ge v5, v0, :cond_5

    .line 188
    new-instance v0, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;

    invoke-direct {v0, p0, v5}, Ling/galgaev/quran/service/Audio_everyAya_Service$Potok;-><init>(Ling/galgaev/quran/service/Audio_everyAya_Service;I)V

    .line 189
    iget-object v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->es:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    return-void

    :cond_6
    const-string v1, "\u043e\u0448\u0431\u0438\u043a\u0430 \u043d\u0435\u043f\u0440\u0430\u0432\u0438\u043b\u044c\u043d\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435"

    .line 170
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->stop()V

    return-void
.end method

.method private summaAyatov()I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 114
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 115
    iget-object v2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolАya_vSure:[I

    iget-object v3, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    aget v2, v2, v3

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method


# virtual methods
.method cancelPotoki()V
    .locals 3

    const/4 v0, 0x1

    .line 205
    iput-boolean v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->isNeedCancelExecutor:Z

    .line 206
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->es:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 208
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const-string v1, "status"

    const/16 v2, 0x22b

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 209
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    iget v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->chetAya:I

    const-string v2, "result"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 210
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    const-string v1, "message"

    const-string v2, "\u041f\u0440\u043e\u0446\u0435\u0441\u0441 \u043f\u0440\u0435\u0440\u0432\u0430\u043d"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 211
    iget-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->intent:Landroid/content/Intent;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->sendBroadcast(Landroid/content/Intent;)V

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041a\u0440\u0438\u0442\u0438\u0447\u0435\u0441\u043a\u0430\u044f \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolFailov:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->stop()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "MyService onBind"

    .line 740
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 741
    new-instance p1, Landroid/os/Binder;

    invoke-direct {p1}, Landroid/os/Binder;-><init>()V

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 76
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const-string v0, "myLogs"

    const-string v1, "MyService onCreate"

    .line 77
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 78
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->es:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 755
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const-string v0, "myLogs"

    const-string v1, "MyService onDestroy"

    .line 756
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRebind(Landroid/content/Intent;)V
    .locals 1

    .line 745
    invoke-super {p0, p1}, Landroid/app/Service;->onRebind(Landroid/content/Intent;)V

    const-string p1, "myLogs"

    const-string v0, "MyService onRebind"

    .line 746
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    const-string p2, "myLogs"

    const-string v0, "onStartCommand"

    .line 82
    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iput p3, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->startId:I

    const-string p2, "sursNums"

    .line 86
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getIntegerArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->nomeraSurNaZakachku:Ljava/util/ArrayList;

    const-string p2, "chtec"

    .line 87
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->localFolderName:Ljava/lang/String;

    const/4 p2, 0x0

    const-string p3, "fileType"

    .line 89
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    iput p3, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileType:I

    const-string p3, "onLineCheck"

    .line 90
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->isOnLineCheck:Z

    .line 92
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0335e6

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->kolАya_vSure:[I

    .line 94
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f033a20

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->suraVjuze:[Ljava/lang/String;

    .line 97
    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->vaiFolder:Ljava/lang/String;

    .line 98
    new-instance p1, Ling/galgaev/quran/download/MyFileChecker;

    invoke-direct {p1, p0}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->vaiFolder:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 101
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->start()V

    goto :goto_0

    .line 103
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->stop()V

    .line 105
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Audio_everyAya_Service;->adresaAYAtov_MakeList()Ljava/util/ArrayList;

    const/4 p1, 0x3

    return p1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "MyService onUnbind"

    .line 750
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 751
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method stop()V
    .locals 2

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MyRun# "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " end, stopSelfResult("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Audio_everyAya_Service;->startId:I

    .line 200
    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Audio_everyAya_Service;->stopSelfResult(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    .line 199
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
