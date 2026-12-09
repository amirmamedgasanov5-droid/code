.class public Ling/galgaev/quran/objects/QuranSort_oneObjc;
.super Ljava/lang/Object;
.source "QuranSort_oneObjc.java"


# instance fields
.field chrono:I

.field indx:I

.field standart:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getChronoNum()I
    .locals 1

    .line 11
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_oneObjc;->chrono:I

    return v0
.end method

.method public getIndx()I
    .locals 1

    .line 27
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_oneObjc;->indx:I

    return v0
.end method

.method public getStandartNum()I
    .locals 1

    .line 19
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_oneObjc;->standart:I

    return v0
.end method

.method public setChronoNum(I)V
    .locals 0

    .line 15
    iput p1, p0, Ling/galgaev/quran/objects/QuranSort_oneObjc;->chrono:I

    return-void
.end method

.method public setIndx(I)V
    .locals 0

    .line 31
    iput p1, p0, Ling/galgaev/quran/objects/QuranSort_oneObjc;->indx:I

    return-void
.end method

.method public setStandartNum(I)V
    .locals 0

    .line 23
    iput p1, p0, Ling/galgaev/quran/objects/QuranSort_oneObjc;->standart:I

    return-void
.end method
