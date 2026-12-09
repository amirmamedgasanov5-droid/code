.class public Ling/galgaev/quran/objects/Juze_Group;
.super Ljava/lang/Object;
.source "Juze_Group.java"


# instance fields
.field private Name:Ljava/lang/String;

.field private SpisokChildov:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Juze_Child;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Ling/galgaev/quran/objects/Juze_Group;->Name:Ljava/lang/String;

    return-object v0
.end method

.method public getSpisokChildov()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Juze_Child;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Ling/galgaev/quran/objects/Juze_Group;->SpisokChildov:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 16
    iput-object p1, p0, Ling/galgaev/quran/objects/Juze_Group;->Name:Ljava/lang/String;

    return-void
.end method

.method public setSpisokChildov(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Juze_Child;",
            ">;)V"
        }
    .end annotation

    .line 24
    iput-object p1, p0, Ling/galgaev/quran/objects/Juze_Group;->SpisokChildov:Ljava/util/ArrayList;

    return-void
.end method
