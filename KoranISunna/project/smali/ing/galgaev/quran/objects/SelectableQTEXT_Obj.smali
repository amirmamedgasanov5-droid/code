.class public Ling/galgaev/quran/objects/SelectableQTEXT_Obj;
.super Ljava/lang/Object;
.source "SelectableQTEXT_Obj.java"


# instance fields
.field isDB_Ready:Z

.field name:Ljava/lang/String;

.field pose:I

.field selected:Z


# direct methods
.method public constructor <init>(ILjava/lang/String;ZZ)V
    .locals 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 5
    iput v0, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->pose:I

    const/4 v1, 0x0

    .line 6
    iput-object v1, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->name:Ljava/lang/String;

    .line 7
    iput-boolean v0, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->selected:Z

    iput-boolean v0, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->isDB_Ready:Z

    .line 10
    iput p1, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->pose:I

    .line 11
    iput-object p2, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->name:Ljava/lang/String;

    .line 12
    iput-boolean p3, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->isDB_Ready:Z

    .line 13
    iput-boolean p4, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->selected:Z

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPos()I
    .locals 1

    .line 17
    iget v0, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->pose:I

    return v0
.end method

.method public isDBready()Z
    .locals 1

    .line 29
    iget-boolean v0, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->isDB_Ready:Z

    return v0
.end method

.method public isSelected()Z
    .locals 1

    .line 36
    iget-boolean v0, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->selected:Z

    return v0
.end method

.method public setDBready(Z)V
    .locals 0

    .line 32
    iput-boolean p1, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->isDB_Ready:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->name:Ljava/lang/String;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    .line 40
    iput-boolean p1, p0, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->selected:Z

    return-void
.end method
