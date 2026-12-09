.class public abstract Lcom/mta/tehreer/internal/sfnt/AbstractSfntTable;
.super Ljava/lang/Object;
.source "AbstractSfntTable.java"

# interfaces
.implements Lcom/mta/tehreer/internal/sfnt/SfntTable;


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public readFixed(I)F
    .locals 1

    .line 23
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/sfnt/AbstractSfntTable;->readInt32(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x47800000    # 65536.0f

    div-float/2addr p1, v0

    return p1
.end method

.method public subTable(I)Lcom/mta/tehreer/internal/sfnt/SfntTable;
    .locals 1

    .line 27
    new-instance v0, Lcom/mta/tehreer/internal/sfnt/SubTable;

    invoke-direct {v0, p0, p1}, Lcom/mta/tehreer/internal/sfnt/SubTable;-><init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;I)V

    return-object v0
.end method
