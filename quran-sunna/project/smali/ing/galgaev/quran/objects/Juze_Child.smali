.class public Ling/galgaev/quran/objects/Juze_Child;
.super Ljava/lang/Object;
.source "Juze_Child.java"


# instance fields
.field private Image:I

.field private juzeName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getImage()I
    .locals 1

    .line 17
    iget v0, p0, Ling/galgaev/quran/objects/Juze_Child;->Image:I

    return v0
.end method

.method public getJuzeName()Ljava/lang/String;
    .locals 1

    .line 9
    iget-object v0, p0, Ling/galgaev/quran/objects/Juze_Child;->juzeName:Ljava/lang/String;

    return-object v0
.end method

.method public setImage(I)V
    .locals 0

    .line 21
    iput p1, p0, Ling/galgaev/quran/objects/Juze_Child;->Image:I

    return-void
.end method

.method public setJuzeName(Ljava/lang/String;)V
    .locals 0

    .line 13
    iput-object p1, p0, Ling/galgaev/quran/objects/Juze_Child;->juzeName:Ljava/lang/String;

    return-void
.end method
