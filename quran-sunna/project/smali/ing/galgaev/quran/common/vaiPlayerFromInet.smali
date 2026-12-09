.class public Ling/galgaev/quran/common/vaiPlayerFromInet;
.super Ljava/lang/Object;
.source "vaiPlayerFromInet.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field private posAya:I

.field private posSura:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posSura:I

    .line 16
    iput p2, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    .line 17
    invoke-direct {p0}, Ling/galgaev/quran/common/vaiPlayerFromInet;->playHttp()V

    return-void
.end method

.method private playHttp()V
    .locals 2

    :try_start_0
    const-string v0, "myTags"

    .line 24
    invoke-direct {p0}, Ling/galgaev/quran/common/vaiPlayerFromInet;->sobratHttpAdr()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0}, Ling/galgaev/quran/common/vaiPlayerFromInet;->sobratHttpAdr()Ljava/lang/String;

    move-result-object v0

    .line 27
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    .line 28
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 29
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 30
    invoke-virtual {v1, p0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 31
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 34
    invoke-virtual {v1, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 36
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private sobratHttpAdr()Ljava/lang/String;
    .locals 10

    .line 44
    iget v0, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posSura:I

    const-string v1, "00"

    const/4 v2, 0x0

    const/16 v3, 0x9

    if-gt v0, v3, :cond_0

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posSura:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    .line 46
    :goto_0
    iget v4, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posSura:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-le v4, v3, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    iget v7, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posSura:I

    const/16 v8, 0x63

    if-ge v7, v8, :cond_2

    const/4 v7, 0x1

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_2
    and-int/2addr v4, v7

    const-string v7, "0"

    if-eqz v4, :cond_3

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posSura:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    :cond_3
    iget v4, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posSura:I

    const-string v9, ""

    if-le v4, v8, :cond_4

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posSura:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 52
    :cond_4
    iget v4, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    if-gt v4, v3, :cond_5

    .line 53
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 54
    :cond_5
    iget v1, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    if-le v1, v3, :cond_6

    const/4 v1, 0x1

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    :goto_3
    iget v3, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    if-ge v3, v8, :cond_7

    goto :goto_4

    :cond_7
    const/4 v5, 0x0

    :goto_4
    and-int/2addr v1, v5

    if-eqz v1, :cond_8

    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 56
    :cond_8
    iget v1, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    if-le v1, v8, :cond_9

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 61
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "http://www.everyayah.com/data/Husary_128kbps/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".mp3"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 74
    iget p1, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ling/galgaev/quran/common/vaiPlayerFromInet;->posAya:I

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/vaiPlayerFromInet;->playHttp()V

    return-void
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 69
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method
