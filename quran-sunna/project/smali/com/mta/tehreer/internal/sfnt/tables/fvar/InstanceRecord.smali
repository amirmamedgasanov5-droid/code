.class public final Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;
.super Ljava/lang/Object;
.source "InstanceRecord.java"


# static fields
.field private static final COORDINATES:I = 0x4

.field private static final FLAGS:I = 0x2

.field private static final SUBFAMILY_NAME_ID:I


# instance fields
.field private final axisCount:I

.field private final data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

.field private final postScriptNameIDOffset:I


# direct methods
.method constructor <init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;II)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    mul-int/lit8 v0, p2, 0x4

    add-int/lit8 v0, v0, 0x4

    .line 35
    iput-object p1, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    .line 36
    iput p2, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->axisCount:I

    sub-int/2addr p3, v0

    const/4 p1, 0x2

    if-ge p3, p1, :cond_0

    const/4 v0, -0x1

    .line 37
    :cond_0
    iput v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->postScriptNameIDOffset:I

    return-void
.end method


# virtual methods
.method public coordinates()[F
    .locals 4

    .line 49
    iget v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->axisCount:I

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 51
    :goto_0
    iget v2, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->axisCount:I

    if-ge v1, v2, :cond_0

    .line 52
    iget-object v2, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    mul-int/lit8 v3, v1, 0x4

    add-int/lit8 v3, v3, 0x4

    invoke-interface {v2, v3}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readFixed(I)F

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public flags()I
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public postScriptNameID()I
    .locals 2

    .line 59
    iget v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->postScriptNameIDOffset:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 60
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    iget v1, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->axisCount:I

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x4

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result v0

    return v0

    :cond_0
    return v1
.end method

.method public subfamilyNameID()I
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method
