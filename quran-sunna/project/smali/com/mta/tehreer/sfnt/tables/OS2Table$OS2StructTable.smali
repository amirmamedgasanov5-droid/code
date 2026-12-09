.class Lcom/mta/tehreer/sfnt/tables/OS2Table$OS2StructTable;
.super Lcom/mta/tehreer/internal/sfnt/StructTable;
.source "OS2Table.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/sfnt/tables/OS2Table;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OS2StructTable"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Object;J)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2, p3}, Lcom/mta/tehreer/internal/sfnt/StructTable;-><init>(Ljava/lang/Object;J)V

    return-void
.end method


# virtual methods
.method protected pointerOf(I)J
    .locals 4

    .line 80
    invoke-super {p0, p1}, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointerOf(I)J

    move-result-wide v0

    const/16 v2, 0x2a

    if-lt p1, v2, :cond_0

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    :cond_0
    return-wide v0
.end method
