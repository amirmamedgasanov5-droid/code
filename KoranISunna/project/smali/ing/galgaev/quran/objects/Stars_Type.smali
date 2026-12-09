.class public Ling/galgaev/quran/objects/Stars_Type;
.super Ljava/lang/Object;
.source "Stars_Type.java"


# static fields
.field public static final KREPOST_ADD_MORE:I = 0x2

.field public static final KREPOST_MAIN:I = 0x1


# instance fields
.field private name:Ljava/lang/String;

.field private openPage:I

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Type;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getOpenPage()I
    .locals 1

    .line 13
    iget v0, p0, Ling/galgaev/quran/objects/Stars_Type;->openPage:I

    return v0
.end method

.method public getType()I
    .locals 1

    .line 30
    iget v0, p0, Ling/galgaev/quran/objects/Stars_Type;->type:I

    return v0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Ling/galgaev/quran/objects/Stars_Type;->name:Ljava/lang/String;

    return-void
.end method

.method public setOpenPage(I)V
    .locals 0

    .line 17
    iput p1, p0, Ling/galgaev/quran/objects/Stars_Type;->openPage:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 34
    iput p1, p0, Ling/galgaev/quran/objects/Stars_Type;->type:I

    return-void
.end method
