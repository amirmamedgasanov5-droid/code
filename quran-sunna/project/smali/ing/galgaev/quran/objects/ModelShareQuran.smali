.class public Ling/galgaev/quran/objects/ModelShareQuran;
.super Ljava/lang/Object;
.source "ModelShareQuran.java"


# instance fields
.field keyAyah:Ljava/lang/String;

.field keyPerevod:Ljava/lang/String;

.field keyTfs:Ljava/lang/String;

.field nAya:I

.field nSura:I

.field oneAyaTxt:Ljava/lang/String;

.field onePerevodTxt:Ljava/lang/String;

.field oneTafsirTxt:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput p1, p0, Ling/galgaev/quran/objects/ModelShareQuran;->nSura:I

    .line 10
    iput p2, p0, Ling/galgaev/quran/objects/ModelShareQuran;->nAya:I

    .line 11
    iput-object p3, p0, Ling/galgaev/quran/objects/ModelShareQuran;->keyAyah:Ljava/lang/String;

    .line 12
    iput-object p5, p0, Ling/galgaev/quran/objects/ModelShareQuran;->keyPerevod:Ljava/lang/String;

    .line 13
    iput-object p7, p0, Ling/galgaev/quran/objects/ModelShareQuran;->keyTfs:Ljava/lang/String;

    .line 14
    iput-object p4, p0, Ling/galgaev/quran/objects/ModelShareQuran;->oneAyaTxt:Ljava/lang/String;

    .line 15
    iput-object p6, p0, Ling/galgaev/quran/objects/ModelShareQuran;->onePerevodTxt:Ljava/lang/String;

    .line 16
    iput-object p8, p0, Ling/galgaev/quran/objects/ModelShareQuran;->oneTafsirTxt:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getKeyAyah()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelShareQuran;->keyAyah:Ljava/lang/String;

    return-object v0
.end method

.method public getKeyPerevod()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelShareQuran;->keyPerevod:Ljava/lang/String;

    return-object v0
.end method

.method public getKeyTfs()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelShareQuran;->keyTfs:Ljava/lang/String;

    return-object v0
.end method

.method public getOneTxtAya()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelShareQuran;->oneAyaTxt:Ljava/lang/String;

    return-object v0
.end method

.method public getOneTxtPerevod()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelShareQuran;->onePerevodTxt:Ljava/lang/String;

    return-object v0
.end method

.method public getOneTxtTafsir()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Ling/galgaev/quran/objects/ModelShareQuran;->oneTafsirTxt:Ljava/lang/String;

    return-object v0
.end method

.method public get_nAya()I
    .locals 1

    .line 24
    iget v0, p0, Ling/galgaev/quran/objects/ModelShareQuran;->nAya:I

    return v0
.end method

.method public get_nSura()I
    .locals 1

    .line 20
    iget v0, p0, Ling/galgaev/quran/objects/ModelShareQuran;->nSura:I

    return v0
.end method

.method public setTxtPerevod(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Ling/galgaev/quran/objects/ModelShareQuran;->onePerevodTxt:Ljava/lang/String;

    return-void
.end method
