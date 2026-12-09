.class public final Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;
.super Ljava/lang/Object;
.source "VariationAxisRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord$Flags;
    }
.end annotation


# static fields
.field private static final AXIS_NAME_ID:I = 0x12

.field private static final AXIS_TAG:I = 0x0

.field private static final DEFAULT_VALUE:I = 0x8

.field private static final FLAGS:I = 0x10

.field public static final FLAG_HIDDEN_AXIS:I = 0x1

.field private static final MAX_VALUE:I = 0xc

.field private static final MIN_VALUE:I = 0x4


# instance fields
.field private final data:Lcom/mta/tehreer/internal/sfnt/SfntTable;


# direct methods
.method constructor <init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void
.end method


# virtual methods
.method public axisNameId()I
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x12

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public axisTag()I
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result v0

    return v0
.end method

.method public defaultValue()F
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x8

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readFixed(I)F

    move-result v0

    return v0
.end method

.method public flags()I
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x10

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxValue()F
    .locals 2

    .line 64
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xc

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readFixed(I)F

    move-result v0

    return v0
.end method

.method public minValue()F
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readFixed(I)F

    move-result v0

    return v0
.end method
