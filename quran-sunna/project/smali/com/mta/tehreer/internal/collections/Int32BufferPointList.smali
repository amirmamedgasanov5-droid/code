.class public Lcom/mta/tehreer/internal/collections/Int32BufferPointList;
.super Lcom/mta/tehreer/collections/PointList;
.source "Int32BufferPointList.java"


# static fields
.field private static final STRUCT_SIZE:I = 0x8

.field private static final X_OFFSET:I = 0x0

.field private static final Y_OFFSET:I = 0x4


# instance fields
.field private final owner:Ljava/lang/Object;

.field private final pointer:J

.field private final scale:F

.field private final size:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;JIF)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/mta/tehreer/collections/PointList;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->owner:Ljava/lang/Object;

    .line 42
    iput-wide p2, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->pointer:J

    .line 43
    iput p4, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->size:I

    .line 44
    iput p5, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->scale:F

    return-void
.end method


# virtual methods
.method public copyTo([FI)V
    .locals 7

    .line 68
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 69
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->size:I

    mul-int/lit8 v0, v0, 0x2

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArrayBounds([FII)V

    .line 71
    iget-wide v1, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->pointer:J

    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->size:I

    mul-int/lit8 v5, v0, 0x2

    iget v6, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->scale:F

    move-object v3, p1

    move v4, p2

    invoke-static/range {v1 .. v6}, Lcom/mta/tehreer/internal/Raw;->copyInt32Buffer(J[FIIF)V

    return-void
.end method

.method public getX(I)F
    .locals 4

    .line 54
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 56
    iget-wide v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->pointer:J

    mul-int/lit8 p1, p1, 0x8

    int-to-long v2, p1

    add-long/2addr v0, v2

    const-wide/16 v2, 0x0

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt32Value(J)I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->scale:F

    mul-float p1, p1, v0

    return p1
.end method

.method public getY(I)F
    .locals 4

    .line 61
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 63
    iget-wide v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->pointer:J

    mul-int/lit8 p1, p1, 0x8

    int-to-long v2, p1

    add-long/2addr v0, v2

    const-wide/16 v2, 0x4

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt32Value(J)I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->scale:F

    mul-float p1, p1, v0

    return p1
.end method

.method public size()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/PointList;
    .locals 7

    .line 76
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 78
    new-instance v0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;

    iget-object v2, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->owner:Ljava/lang/Object;

    iget-wide v3, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->pointer:J

    mul-int/lit8 v1, p1, 0x8

    int-to-long v5, v1

    add-long/2addr v3, v5

    sub-int v5, p2, p1

    iget v6, p0, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;->scale:F

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;-><init>(Ljava/lang/Object;JIF)V

    return-object v0
.end method
