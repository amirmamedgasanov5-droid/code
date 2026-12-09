.class public Ling/galgaev/quran/objects/GroupStarObj;
.super Ljava/lang/Object;
.source "GroupStarObj.java"


# instance fields
.field private selected:Z

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Ling/galgaev/quran/objects/GroupStarObj;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isSelected()Z
    .locals 1

    .line 20
    iget-boolean v0, p0, Ling/galgaev/quran/objects/GroupStarObj;->selected:Z

    return v0
.end method

.method public setSelected(Z)V
    .locals 0

    .line 23
    iput-boolean p1, p0, Ling/galgaev/quran/objects/GroupStarObj;->selected:Z

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 15
    iput-object p1, p0, Ling/galgaev/quran/objects/GroupStarObj;->title:Ljava/lang/String;

    return-void
.end method
