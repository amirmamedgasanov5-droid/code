.class public final Lcom/mta/tehreer/font/FontFile;
.super Ljava/lang/Object;
.source "FontFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/font/FontFile$Finalizer;
    }
.end annotation


# instance fields
.field private final finalizer:Lcom/mta/tehreer/font/FontFile$Finalizer;

.field private mTypefaces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mta/tehreer/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field nativeFontFile:J


# direct methods
.method public constructor <init>(Landroid/content/res/AssetManager;Ljava/lang/String;)V
    .locals 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Lcom/mta/tehreer/font/FontFile$Finalizer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/font/FontFile$Finalizer;-><init>(Lcom/mta/tehreer/font/FontFile;Lcom/mta/tehreer/font/FontFile$1;)V

    iput-object v0, p0, Lcom/mta/tehreer/font/FontFile;->finalizer:Lcom/mta/tehreer/font/FontFile$Finalizer;

    const-string v0, "assetManager"

    .line 65
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filePath"

    .line 66
    invoke-static {p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    invoke-static {p1, p2}, Lcom/mta/tehreer/font/FontFile;->nCreateFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    .line 69
    iget-wide p1, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    return-void

    .line 70
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Could not create typeface from specified asset"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 4

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Lcom/mta/tehreer/font/FontFile$Finalizer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/font/FontFile$Finalizer;-><init>(Lcom/mta/tehreer/font/FontFile;Lcom/mta/tehreer/font/FontFile$1;)V

    iput-object v0, p0, Lcom/mta/tehreer/font/FontFile;->finalizer:Lcom/mta/tehreer/font/FontFile$Finalizer;

    const-string v0, "file"

    .line 84
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mta/tehreer/font/FontFile;->nCreateFromPath(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    .line 87
    iget-wide v0, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    return-void

    .line 88
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Could not create typeface from specified file"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 4

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Lcom/mta/tehreer/font/FontFile$Finalizer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/font/FontFile$Finalizer;-><init>(Lcom/mta/tehreer/font/FontFile;Lcom/mta/tehreer/font/FontFile$1;)V

    iput-object v0, p0, Lcom/mta/tehreer/font/FontFile;->finalizer:Lcom/mta/tehreer/font/FontFile$Finalizer;

    const-string v0, "stream"

    .line 103
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-static {p1}, Lcom/mta/tehreer/font/FontFile;->nCreateFromStream(Ljava/io/InputStream;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    .line 106
    iget-wide v0, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    return-void

    .line 107
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Could not create typeface from specified stream"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private loadTypefaces()V
    .locals 12

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 113
    iget-wide v1, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    invoke-static {v1, v2}, Lcom/mta/tehreer/font/FontFile;->nGetFaceCount(J)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    .line 116
    iget-wide v4, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    invoke-static {v4, v5, v3, v2}, Lcom/mta/tehreer/font/FontFile;->nCreateTypeface(JII)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v4

    .line 117
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    .line 118
    invoke-static {v4}, Lcom/mta/tehreer/font/FontFile;->nGetInstanceCount(Lcom/mta/tehreer/graphics/Typeface;)I

    move-result v6

    .line 120
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x1

    const/4 v7, 0x1

    :goto_1
    if-ge v7, v6, :cond_2

    .line 123
    iget-wide v8, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    invoke-static {v8, v9, v3, v7}, Lcom/mta/tehreer/font/FontFile;->nCreateTypeface(JII)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v8

    .line 124
    invoke-virtual {v8}, Lcom/mta/tehreer/graphics/Typeface;->getVariationCoordinates()[F

    move-result-object v9

    if-eqz v9, :cond_1

    .line 128
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v4

    :goto_2
    if-lt v10, v5, :cond_1

    .line 129
    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/mta/tehreer/graphics/Typeface;

    .line 130
    invoke-virtual {v11}, Lcom/mta/tehreer/graphics/Typeface;->getVariationCoordinates()[F

    move-result-object v11

    .line 132
    invoke-static {v9, v11}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 133
    invoke-interface {v0, v10}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v10, v10, -0x1

    goto :goto_2

    .line 138
    :cond_1
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 142
    :cond_3
    iput-object v0, p0, Lcom/mta/tehreer/font/FontFile;->mTypefaces:Ljava/util/List;

    return-void
.end method

.method private static native nCreateFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)J
.end method

.method private static native nCreateFromPath(Ljava/lang/String;)J
.end method

.method private static native nCreateFromStream(Ljava/io/InputStream;)J
.end method

.method private static native nCreateTypeface(JII)Lcom/mta/tehreer/graphics/Typeface;
.end method

.method private static native nGetFaceCount(J)I
.end method

.method private static native nGetInstanceCount(Lcom/mta/tehreer/graphics/Typeface;)I
.end method

.method private static native nRelease(J)V
.end method


# virtual methods
.method public getTypefaces()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/graphics/Typeface;",
            ">;"
        }
    .end annotation

    .line 151
    iget-object v0, p0, Lcom/mta/tehreer/font/FontFile;->mTypefaces:Ljava/util/List;

    if-nez v0, :cond_1

    .line 152
    monitor-enter p0

    .line 153
    :try_start_0
    iget-object v0, p0, Lcom/mta/tehreer/font/FontFile;->mTypefaces:Ljava/util/List;

    if-nez v0, :cond_0

    .line 154
    invoke-direct {p0}, Lcom/mta/tehreer/font/FontFile;->loadTypefaces()V

    .line 156
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 159
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mta/tehreer/font/FontFile;->mTypefaces:Ljava/util/List;

    return-object v0
.end method

.method release()V
    .locals 2

    .line 163
    iget-wide v0, p0, Lcom/mta/tehreer/font/FontFile;->nativeFontFile:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/font/FontFile;->nRelease(J)V

    return-void
.end method
