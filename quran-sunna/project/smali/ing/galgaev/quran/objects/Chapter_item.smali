.class public Ling/galgaev/quran/objects/Chapter_item;
.super Ljava/lang/Object;
.source "Chapter_item.java"


# instance fields
.field name_AR:Ljava/lang/String;

.field name_RU:Ljava/lang/String;

.field name_Trans:Ljava/lang/String;

.field pos_num:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName_AR()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Ling/galgaev/quran/objects/Chapter_item;->name_AR:Ljava/lang/String;

    return-object v0
.end method

.method public getName_RU()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Ling/galgaev/quran/objects/Chapter_item;->name_RU:Ljava/lang/String;

    return-object v0
.end method

.method public getName_Trans()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Ling/galgaev/quran/objects/Chapter_item;->name_Trans:Ljava/lang/String;

    return-object v0
.end method

.method public getPos_num()I
    .locals 1

    .line 43
    iget v0, p0, Ling/galgaev/quran/objects/Chapter_item;->pos_num:I

    return v0
.end method

.method public setName_AR(Ljava/lang/String;)V
    .locals 0

    .line 15
    iput-object p1, p0, Ling/galgaev/quran/objects/Chapter_item;->name_AR:Ljava/lang/String;

    return-void
.end method

.method public setName_RU(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Ling/galgaev/quran/objects/Chapter_item;->name_RU:Ljava/lang/String;

    return-void
.end method

.method public setName_Trans(Ljava/lang/String;)V
    .locals 0

    .line 23
    iput-object p1, p0, Ling/galgaev/quran/objects/Chapter_item;->name_Trans:Ljava/lang/String;

    return-void
.end method

.method public setPos_num(I)V
    .locals 0

    .line 27
    iput p1, p0, Ling/galgaev/quran/objects/Chapter_item;->pos_num:I

    return-void
.end method
