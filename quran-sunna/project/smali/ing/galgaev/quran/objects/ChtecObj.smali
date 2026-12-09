.class public Ling/galgaev/quran/objects/ChtecObj;
.super Ljava/lang/Object;
.source "ChtecObj.java"


# instance fields
.field private indxInArray:I

.field private selected:Z

.field private title:Ljava/lang/String;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getIndxPos()I
    .locals 1

    .line 11
    iget v0, p0, Ling/galgaev/quran/objects/ChtecObj;->indxInArray:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Ling/galgaev/quran/objects/ChtecObj;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Ling/galgaev/quran/objects/ChtecObj;->value:Ljava/lang/String;

    return-object v0
.end method

.method public isSelected()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Ling/galgaev/quran/objects/ChtecObj;->selected:Z

    return v0
.end method

.method public setIndxPos(I)V
    .locals 0

    .line 17
    iput p1, p0, Ling/galgaev/quran/objects/ChtecObj;->indxInArray:I

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    .line 39
    iput-boolean p1, p0, Ling/galgaev/quran/objects/ChtecObj;->selected:Z

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Ling/galgaev/quran/objects/ChtecObj;->title:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Ling/galgaev/quran/objects/ChtecObj;->value:Ljava/lang/String;

    return-void
.end method
