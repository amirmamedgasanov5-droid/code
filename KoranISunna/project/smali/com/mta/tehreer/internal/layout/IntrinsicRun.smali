.class public Lcom/mta/tehreer/internal/layout/IntrinsicRun;
.super Ljava/lang/Object;
.source "IntrinsicRun.java"


# instance fields
.field public final ascent:F

.field public final bidiLevel:B

.field public final caretEdges:Lcom/mta/tehreer/collections/FloatList;

.field public final charEnd:I

.field public final charStart:I

.field public final clusterMap:[I

.field public final descent:F

.field public final glyphAdvances:[F

.field public final glyphIds:[I

.field public final glyphOffsets:[F

.field public final isBackward:Z

.field public final leading:F

.field public final typeSize:F

.field public final typeface:Lcom/mta/tehreer/graphics/Typeface;

.field public final writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;


# direct methods
.method public constructor <init>(IIZBLcom/mta/tehreer/sfnt/WritingDirection;Lcom/mta/tehreer/graphics/Typeface;FFFF[I[F[F[ILcom/mta/tehreer/collections/FloatList;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput p1, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    .line 53
    iput p2, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charEnd:I

    .line 54
    iput-boolean p3, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->isBackward:Z

    .line 55
    iput-byte p4, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->bidiLevel:B

    .line 56
    iput-object p5, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    .line 57
    iput-object p6, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 58
    iput p7, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->typeSize:F

    .line 59
    iput p8, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->ascent:F

    .line 60
    iput p9, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->descent:F

    .line 61
    iput p10, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->leading:F

    .line 62
    iput-object p11, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->glyphIds:[I

    .line 63
    iput-object p12, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->glyphOffsets:[F

    .line 64
    iput-object p13, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->glyphAdvances:[F

    .line 65
    iput-object p14, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->clusterMap:[I

    .line 66
    iput-object p15, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->caretEdges:Lcom/mta/tehreer/collections/FloatList;

    return-void
.end method


# virtual methods
.method public clusterEnd(I)I
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->clusterMap:[I

    iget v1, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Lcom/mta/tehreer/internal/util/Clusters;->actualClusterEnd([II)I

    move-result p1

    iget v0, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    add-int/2addr p1, v0

    return p1
.end method

.method public clusterStart(I)I
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->clusterMap:[I

    iget v1, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Lcom/mta/tehreer/internal/util/Clusters;->actualClusterStart([II)I

    move-result p1

    iget v0, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    add-int/2addr p1, v0

    return p1
.end method

.method public glyphCount()I
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->glyphIds:[I

    array-length v0, v0

    return v0
.end method

.method public isVisuallyRTL()Z
    .locals 2

    .line 70
    iget-byte v0, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->bidiLevel:B

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public loadGlyphRange(II[I)V
    .locals 6

    .line 78
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->clusterMap:[I

    iget v1, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    sub-int/2addr p1, v1

    sub-int v2, p2, v1

    iget-boolean v3, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->isBackward:Z

    iget-object p2, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->glyphIds:[I

    array-length v4, p2

    move v1, p1

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/mta/tehreer/internal/util/Clusters;->loadGlyphRange([IIIZI[I)V

    return-void
.end method

.method public measureChars(II)F
    .locals 2

    .line 91
    new-instance v0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;

    iget-object v1, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->caretEdges:Lcom/mta/tehreer/collections/FloatList;

    invoke-direct {v0, v1}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;-><init>(Lcom/mta/tehreer/collections/FloatList;)V

    .line 92
    iget v1, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    sub-int/2addr p1, v1

    sub-int/2addr p2, v1

    invoke-virtual {p0}, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->isVisuallyRTL()Z

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->distance(IIZ)F

    move-result p1

    return p1
.end method
