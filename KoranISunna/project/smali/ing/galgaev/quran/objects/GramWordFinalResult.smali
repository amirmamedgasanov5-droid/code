.class public Ling/galgaev/quran/objects/GramWordFinalResult;
.super Ljava/lang/Object;
.source "GramWordFinalResult.java"


# instance fields
.field public lemma:Ljava/lang/String;

.field public moreInfa:Landroid/text/SpannableStringBuilder;

.field public partsRu:Landroid/text/SpannableStringBuilder;

.field public root:Ljava/lang/String;

.field public wAr:Landroid/text/SpannableStringBuilder;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLemma()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Ling/galgaev/quran/objects/GramWordFinalResult;->lemma:Ljava/lang/String;

    return-object v0
.end method

.method public getMoreInfa()Landroid/text/SpannableStringBuilder;
    .locals 1

    .line 15
    iget-object v0, p0, Ling/galgaev/quran/objects/GramWordFinalResult;->moreInfa:Landroid/text/SpannableStringBuilder;

    return-object v0
.end method

.method public getPartsRuInfa()Landroid/text/SpannableStringBuilder;
    .locals 1

    .line 23
    iget-object v0, p0, Ling/galgaev/quran/objects/GramWordFinalResult;->partsRu:Landroid/text/SpannableStringBuilder;

    return-object v0
.end method

.method public getRoot()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Ling/galgaev/quran/objects/GramWordFinalResult;->root:Ljava/lang/String;

    return-object v0
.end method

.method public setLemma(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Ling/galgaev/quran/objects/GramWordFinalResult;->lemma:Ljava/lang/String;

    return-void
.end method

.method public setMoreInfa(Landroid/text/SpannableStringBuilder;)V
    .locals 0

    .line 19
    iput-object p1, p0, Ling/galgaev/quran/objects/GramWordFinalResult;->moreInfa:Landroid/text/SpannableStringBuilder;

    return-void
.end method

.method public setPartsRuInfa(Landroid/text/SpannableStringBuilder;)V
    .locals 0

    .line 27
    iput-object p1, p0, Ling/galgaev/quran/objects/GramWordFinalResult;->partsRu:Landroid/text/SpannableStringBuilder;

    return-void
.end method

.method public setRoot(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Ling/galgaev/quran/objects/GramWordFinalResult;->root:Ljava/lang/String;

    return-void
.end method
