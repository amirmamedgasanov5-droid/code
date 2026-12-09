.class public final Lcom/mta/tehreer/sfnt/tables/NameTable;
.super Ljava/lang/Object;
.source "NameTable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/sfnt/tables/NameTable$Record;
    }
.end annotation


# instance fields
.field private final typeface:Lcom/mta/tehreer/graphics/Typeface;


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 67
    iput-object p1, p0, Lcom/mta/tehreer/sfnt/tables/NameTable;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    return-void

    .line 64
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Typeface is null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/sfnt/tables/NameTable;
    .locals 1

    .line 50
    new-instance v0, Lcom/mta/tehreer/sfnt/tables/NameTable;

    invoke-direct {v0, p0}, Lcom/mta/tehreer/sfnt/tables/NameTable;-><init>(Lcom/mta/tehreer/graphics/Typeface;)V

    return-object v0
.end method


# virtual methods
.method public recordAt(I)Lcom/mta/tehreer/sfnt/tables/NameTable$Record;
    .locals 3

    if-ltz p1, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/tables/NameTable;->recordCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 93
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/NameTable;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-static {v0, p1}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getNameRecord(Lcom/mta/tehreer/graphics/Typeface;I)Lcom/mta/tehreer/sfnt/tables/NameTable$Record;

    move-result-object p1

    return-object p1

    .line 90
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public recordCount()I
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/NameTable;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-static {v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getNameCount(Lcom/mta/tehreer/graphics/Typeface;)I

    move-result v0

    return v0
.end method
