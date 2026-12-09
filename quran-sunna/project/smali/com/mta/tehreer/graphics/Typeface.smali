.class public Lcom/mta/tehreer/graphics/Typeface;
.super Ljava/lang/Object;
.source "Typeface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/graphics/Typeface$Finalizable;
    }
.end annotation


# instance fields
.field private familyName:Ljava/lang/String;

.field private final finalizable:Lcom/mta/tehreer/graphics/Typeface$Finalizable;

.field private fullName:Ljava/lang/String;

.field nativeTypeface:J

.field private styleName:Ljava/lang/String;

.field tag:Ljava/lang/Object;

.field private variationAxes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mta/tehreer/font/VariationAxis;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 51
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method constructor <init>(J)V
    .locals 2

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Lcom/mta/tehreer/graphics/Typeface$Finalizable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/graphics/Typeface$Finalizable;-><init>(Lcom/mta/tehreer/graphics/Typeface;Lcom/mta/tehreer/graphics/Typeface$1;)V

    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->finalizable:Lcom/mta/tehreer/graphics/Typeface$Finalizable;

    const-string v0, ""

    .line 71
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->familyName:Ljava/lang/String;

    .line 72
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->styleName:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    .line 140
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/graphics/Typeface;->init(J)V

    return-void
.end method

.method public constructor <init>(Landroid/content/res/AssetManager;Ljava/lang/String;)V
    .locals 3

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Lcom/mta/tehreer/graphics/Typeface$Finalizable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/graphics/Typeface$Finalizable;-><init>(Lcom/mta/tehreer/graphics/Typeface;Lcom/mta/tehreer/graphics/Typeface$1;)V

    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->finalizable:Lcom/mta/tehreer/graphics/Typeface$Finalizable;

    const-string v0, ""

    .line 71
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->familyName:Ljava/lang/String;

    .line 72
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->styleName:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    const-string v0, "assetManager"

    .line 87
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filePath"

    .line 88
    invoke-static {p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    invoke-static {p1, p2}, Lcom/mta/tehreer/graphics/Typeface;->nCreateWithAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    .line 95
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/graphics/Typeface;->init(J)V

    return-void

    .line 92
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Could not create typeface from specified asset"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 4

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Lcom/mta/tehreer/graphics/Typeface$Finalizable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/graphics/Typeface$Finalizable;-><init>(Lcom/mta/tehreer/graphics/Typeface;Lcom/mta/tehreer/graphics/Typeface$1;)V

    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->finalizable:Lcom/mta/tehreer/graphics/Typeface$Finalizable;

    const-string v0, ""

    .line 71
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->familyName:Ljava/lang/String;

    .line 72
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->styleName:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    const-string v0, "file"

    .line 108
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mta/tehreer/graphics/Typeface;->nCreateWithFile(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    .line 115
    invoke-direct {p0, v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->init(J)V

    return-void

    .line 112
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Could not create typeface from specified file"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 4

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Lcom/mta/tehreer/graphics/Typeface$Finalizable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/graphics/Typeface$Finalizable;-><init>(Lcom/mta/tehreer/graphics/Typeface;Lcom/mta/tehreer/graphics/Typeface$1;)V

    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->finalizable:Lcom/mta/tehreer/graphics/Typeface$Finalizable;

    const-string v0, ""

    .line 71
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->familyName:Ljava/lang/String;

    .line 72
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->styleName:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    const-string v0, "stream"

    .line 128
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    invoke-static {p1}, Lcom/mta/tehreer/graphics/Typeface;->nCreateFromStream(Ljava/io/InputStream;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    .line 135
    invoke-direct {p0, v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->init(J)V

    return-void

    .line 132
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Could not create typeface from specified stream"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private init(J)V
    .locals 0

    .line 144
    iput-wide p1, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    .line 146
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/Typeface;->setupVariations()V

    .line 147
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/Typeface;->setupNames()V

    return-void
.end method

.method private static native nCreateFromStream(Ljava/io/InputStream;)J
.end method

.method private static native nCreateWithAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)J
.end method

.method private static native nCreateWithFile(Ljava/lang/String;)J
.end method

.method private static native nDispose(J)V
.end method

.method private static native nGetAscent(J)I
.end method

.method private static native nGetBoundingBox(JLandroid/graphics/Rect;)V
.end method

.method private static native nGetDescent(J)I
.end method

.method private static native nGetGlyphAdvance(JIFZ)F
.end method

.method private static native nGetGlyphCount(J)I
.end method

.method private static native nGetGlyphId(JI)I
.end method

.method private static native nGetGlyphPath(JIF[F)Landroid/graphics/Path;
.end method

.method private static native nGetLeading(J)I
.end method

.method private static native nGetNameRecordIndexes(J[I)V
.end method

.method private static native nGetSlope(J)I
.end method

.method private static native nGetStrikeoutPosition(J)I
.end method

.method private static native nGetStrikeoutThickness(J)I
.end method

.method private static native nGetTableData(JI)[B
.end method

.method private static native nGetUnderlinePosition(J)I
.end method

.method private static native nGetUnderlineThickness(J)I
.end method

.method private static native nGetUnitsPerEm(J)I
.end method

.method private static native nGetVariationCoordinates(J[F)V
.end method

.method private static native nGetVariationInstance(J[F)J
.end method

.method private static native nGetWeight(J)I
.end method

.method private static native nGetWidth(J)I
.end method

.method private static native nSearchNameRecordIndex(JI)I
.end method

.method private setupNames()V
    .locals 5

    .line 186
    invoke-static {p0}, Lcom/mta/tehreer/sfnt/tables/NameTable;->from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/sfnt/tables/NameTable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x3

    new-array v1, v1, [I

    .line 192
    iget-wide v2, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v2, v3, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetNameRecordIndexes(J[I)V

    const/4 v2, 0x0

    .line 194
    aget v2, v1, v2

    const/4 v3, 0x1

    .line 195
    aget v3, v1, v3

    const/4 v4, 0x2

    .line 196
    aget v1, v1, v4

    const/4 v4, -0x1

    if-eq v2, v4, :cond_1

    .line 199
    invoke-virtual {v0, v2}, Lcom/mta/tehreer/sfnt/tables/NameTable;->recordAt(I)Lcom/mta/tehreer/sfnt/tables/NameTable$Record;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->string()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 201
    iput-object v2, p0, Lcom/mta/tehreer/graphics/Typeface;->familyName:Ljava/lang/String;

    :cond_1
    if-eq v3, v4, :cond_2

    .line 205
    invoke-virtual {v0, v3}, Lcom/mta/tehreer/sfnt/tables/NameTable;->recordAt(I)Lcom/mta/tehreer/sfnt/tables/NameTable$Record;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->string()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 207
    iput-object v2, p0, Lcom/mta/tehreer/graphics/Typeface;->styleName:Ljava/lang/String;

    :cond_2
    if-eq v1, v4, :cond_3

    .line 211
    invoke-virtual {v0, v1}, Lcom/mta/tehreer/sfnt/tables/NameTable;->recordAt(I)Lcom/mta/tehreer/sfnt/tables/NameTable$Record;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->string()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 213
    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    goto :goto_0

    .line 216
    :cond_3
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->familyName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 217
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->familyName:Ljava/lang/String;

    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    .line 218
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->styleName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/graphics/Typeface;->styleName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    goto :goto_0

    .line 222
    :cond_4
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->styleName:Ljava/lang/String;

    iput-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    :cond_5
    :goto_0
    return-void
.end method

.method private setupVariations()V
    .locals 12

    .line 151
    invoke-static {p0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 156
    :cond_0
    invoke-static {p0}, Lcom/mta/tehreer/sfnt/tables/NameTable;->from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/sfnt/tables/NameTable;

    move-result-object v1

    .line 157
    invoke-virtual {v0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->axisRecords()[Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;

    move-result-object v0

    .line 159
    new-instance v2, Ljava/util/ArrayList;

    array-length v3, v0

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, p0, Lcom/mta/tehreer/graphics/Typeface;->variationAxes:Ljava/util/List;

    .line 161
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    .line 162
    invoke-virtual {v4}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->axisTag()I

    move-result v5

    .line 163
    invoke-virtual {v4}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->minValue()F

    move-result v9

    .line 164
    invoke-virtual {v4}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->defaultValue()F

    move-result v8

    .line 165
    invoke-virtual {v4}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->maxValue()F

    move-result v10

    .line 166
    invoke-virtual {v4}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->flags()I

    move-result v7

    .line 167
    invoke-virtual {v4}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->axisNameId()I

    move-result v4

    .line 169
    invoke-virtual {p0, v4}, Lcom/mta/tehreer/graphics/Typeface;->searchNameRecordIndex(I)I

    move-result v4

    const/4 v6, 0x0

    const/4 v11, -0x1

    if-le v4, v11, :cond_1

    .line 173
    invoke-virtual {v1, v4}, Lcom/mta/tehreer/sfnt/tables/NameTable;->recordAt(I)Lcom/mta/tehreer/sfnt/tables/NameTable$Record;

    move-result-object v4

    .line 174
    invoke-virtual {v4}, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->string()Ljava/lang/String;

    move-result-object v6

    :cond_1
    if-nez v6, :cond_2

    const-string v4, ""

    move-object v6, v4

    .line 180
    :cond_2
    iget-object v4, p0, Lcom/mta/tehreer/graphics/Typeface;->variationAxes:Ljava/util/List;

    invoke-static/range {v5 .. v10}, Lcom/mta/tehreer/font/VariationAxis;->of(ILjava/lang/String;IFFF)Lcom/mta/tehreer/font/VariationAxis;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method dispose()V
    .locals 2

    .line 503
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nDispose(J)V

    return-void
.end method

.method public getAscent()I
    .locals 2

    .line 382
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetAscent(J)I

    move-result v0

    return v0
.end method

.method public getBoundingBox()Landroid/graphics/Rect;
    .locals 3

    .line 460
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 461
    iget-wide v1, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v1, v2, v0}, Lcom/mta/tehreer/graphics/Typeface;->nGetBoundingBox(JLandroid/graphics/Rect;)V

    return-object v0
.end method

.method public getDescent()I
    .locals 2

    .line 391
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetDescent(J)I

    move-result v0

    return v0
.end method

.method public getFamilyName()Ljava/lang/String;
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->familyName:Ljava/lang/String;

    return-object v0
.end method

.method public getFullName()Ljava/lang/String;
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->fullName:Ljava/lang/String;

    return-object v0
.end method

.method public getGlyphAdvance(IFZ)F
    .locals 2

    .line 431
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1, p1, p2, p3}, Lcom/mta/tehreer/graphics/Typeface;->nGetGlyphAdvance(JIFZ)F

    move-result p1

    return p1
.end method

.method public getGlyphCount()I
    .locals 2

    .line 409
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetGlyphCount(J)I

    move-result v0

    return v0
.end method

.method public getGlyphId(I)I
    .locals 2

    .line 419
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/graphics/Typeface;->nGetGlyphId(JI)I

    move-result p1

    return p1
.end method

.method public getGlyphPath(IFLandroid/graphics/Matrix;)Landroid/graphics/Path;
    .locals 3

    if-eqz p3, :cond_0

    const/16 v0, 0x9

    new-array v0, v0, [F

    .line 447
    invoke-virtual {p3, v0}, Landroid/graphics/Matrix;->getValues([F)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 450
    :goto_0
    iget-wide v1, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v1, v2, p1, p2, v0}, Lcom/mta/tehreer/graphics/Typeface;->nGetGlyphPath(JIF[F)Landroid/graphics/Path;

    move-result-object p1

    return-object p1
.end method

.method public getLeading()I
    .locals 2

    .line 400
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetLeading(J)I

    move-result v0

    return v0
.end method

.method public getSlope()Lcom/mta/tehreer/graphics/TypeSlope;
    .locals 2

    .line 346
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetSlope(J)I

    move-result v0

    .line 348
    invoke-static {v0}, Lcom/mta/tehreer/graphics/TypeSlope;->valueOf(I)Lcom/mta/tehreer/graphics/TypeSlope;

    move-result-object v0

    return-object v0
.end method

.method public getStrikeoutPosition()I
    .locals 2

    .line 490
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetStrikeoutPosition(J)I

    move-result v0

    return v0
.end method

.method public getStrikeoutThickness()I
    .locals 2

    .line 499
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetStrikeoutThickness(J)I

    move-result v0

    return v0
.end method

.method public getStyleName()Ljava/lang/String;
    .locals 1

    .line 303
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->styleName:Ljava/lang/String;

    return-object v0
.end method

.method public getTableData(I)[B
    .locals 2

    .line 360
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/graphics/Typeface;->nGetTableData(JI)[B

    move-result-object p1

    return-object p1
.end method

.method public getUnderlinePosition()I
    .locals 2

    .line 472
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetUnderlinePosition(J)I

    move-result v0

    return v0
.end method

.method public getUnderlineThickness()I
    .locals 2

    .line 481
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetUnderlineThickness(J)I

    move-result v0

    return v0
.end method

.method public getUnitsPerEm()I
    .locals 2

    .line 373
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetUnitsPerEm(J)I

    move-result v0

    return v0
.end method

.method public getVariationAxes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/font/VariationAxis;",
            ">;"
        }
    .end annotation

    .line 263
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->variationAxes:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 264
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVariationCoordinates()[F
    .locals 3

    .line 278
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->variationAxes:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 279
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [F

    .line 280
    iget-wide v1, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v1, v2, v0}, Lcom/mta/tehreer/graphics/Typeface;->nGetVariationCoordinates(J[F)V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVariationInstance([F)Lcom/mta/tehreer/graphics/Typeface;
    .locals 3

    .line 248
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->variationAxes:Ljava/util/List;

    if-eqz v0, :cond_1

    const-string v0, "coordinates"

    .line 251
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 252
    array-length v0, p1

    iget-object v1, p0, Lcom/mta/tehreer/graphics/Typeface;->variationAxes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "The number of coordinates does not match with variation axes."

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 254
    new-instance v0, Lcom/mta/tehreer/graphics/Typeface;

    iget-wide v1, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v1, v2, p1}, Lcom/mta/tehreer/graphics/Typeface;->nGetVariationInstance(J[F)J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/mta/tehreer/graphics/Typeface;-><init>(J)V

    return-object v0

    .line 249
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This typeface does not support variations."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getWeight()Lcom/mta/tehreer/graphics/TypeWeight;
    .locals 2

    .line 322
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetWeight(J)I

    move-result v0

    .line 324
    invoke-static {v0}, Lcom/mta/tehreer/graphics/TypeWeight;->valueOf(I)Lcom/mta/tehreer/graphics/TypeWeight;

    move-result-object v0

    return-object v0
.end method

.method public getWidth()Lcom/mta/tehreer/graphics/TypeWidth;
    .locals 2

    .line 334
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Typeface;->nGetWidth(J)I

    move-result v0

    .line 336
    invoke-static {v0}, Lcom/mta/tehreer/graphics/TypeWidth;->valueOf(I)Lcom/mta/tehreer/graphics/TypeWidth;

    move-result-object v0

    return-object v0
.end method

.method public isVariable()Z
    .locals 1

    .line 233
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Typeface;->variationAxes:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method searchNameRecordIndex(I)I
    .locals 2

    .line 364
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/graphics/Typeface;->nSearchNameRecordIndex(JI)I

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 508
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Typeface{familyName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getFamilyName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", styleName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 509
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getStyleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", fullName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 510
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getFullName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", weight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 511
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getWeight()Lcom/mta/tehreer/graphics/TypeWeight;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 512
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getWidth()Lcom/mta/tehreer/graphics/TypeWidth;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", slope="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 513
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getSlope()Lcom/mta/tehreer/graphics/TypeSlope;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", unitsPerEm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getUnitsPerEm()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ascent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 515
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getAscent()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", descent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 516
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getDescent()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", leading="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 517
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getLeading()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", glyphCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getGlyphCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", boundingBox="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 519
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", underlinePosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 520
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getUnderlinePosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", underlineThickness="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getUnderlineThickness()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", strikeoutPosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 522
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getStrikeoutPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", strikeoutThickness="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 523
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/Typeface;->getStrikeoutThickness()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
