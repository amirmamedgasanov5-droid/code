.class public Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;
.super Lcom/mta/tehreer/collections/FloatList;
.source "Int32BufferFloatList.java"


# instance fields
.field private final owner:Ljava/lang/Object;

.field private final pointer:J

.field private final scale:F

.field private final size:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;JIF)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/mta/tehreer/collections/FloatList;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->owner:Ljava/lang/Object;

    .line 38
    iput-wide p2, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->pointer:J

    .line 39
    iput p4, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->size:I

    .line 40
    iput p5, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->scale:F

    return-void
.end method


# virtual methods
.method public copyTo([FI)V
    .locals 7

    .line 57
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 58
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArrayBounds([FII)V

    .line 60
    iget-wide v1, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->pointer:J

    iget v5, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->size:I

    iget v6, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->scale:F

    move-object v3, p1

    move v4, p2

    invoke-static/range {v1 .. v6}, Lcom/mta/tehreer/internal/Raw;->copyInt32Buffer(J[FIIF)V

    return-void
.end method

.method public get(I)F
    .locals 4

    .line 50
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 52
    iget-wide v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->pointer:J

    mul-int/lit8 p1, p1, 0x4

    int-to-long v2, p1

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt32Value(J)I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->scale:F

    mul-float p1, p1, v0

    return p1
.end method

.method public size()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/FloatList;
    .locals 7

    .line 65
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 67
    new-instance v0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;

    iget-object v2, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->owner:Ljava/lang/Object;

    iget-wide v3, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->pointer:J

    mul-int/lit8 v1, p1, 0x4

    int-to-long v5, v1

    add-long/2addr v3, v5

    sub-int v5, p2, p1

    iget v6, p0, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;->scale:F

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;-><init>(Ljava/lang/Object;JIF)V

    return-object v0
.end method
