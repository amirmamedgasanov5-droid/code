.class public Ling/galgaev/quran/objects/Panel_Obj;
.super Ljava/lang/Object;
.source "Panel_Obj.java"


# instance fields
.field private group:Z

.field private iconId:I

.field private name:Ljava/lang/String;

.field private prefName:Ljava/lang/String;

.field private selectable:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0801d1

    .line 8
    iput v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->iconId:I

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->name:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->prefName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->group:Z

    .line 12
    iput-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->selectable:Z

    .line 17
    iput-object p1, p0, Ling/galgaev/quran/objects/Panel_Obj;->name:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0801d1

    .line 8
    iput v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->iconId:I

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->name:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->prefName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->group:Z

    .line 12
    iput-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->selectable:Z

    .line 23
    iput-object p1, p0, Ling/galgaev/quran/objects/Panel_Obj;->name:Ljava/lang/String;

    .line 24
    iput p2, p0, Ling/galgaev/quran/objects/Panel_Obj;->iconId:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0801d1

    .line 8
    iput v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->iconId:I

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->name:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->prefName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->group:Z

    .line 12
    iput-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->selectable:Z

    const/4 v0, 0x1

    .line 38
    iput-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->selectable:Z

    .line 39
    iput p3, p0, Ling/galgaev/quran/objects/Panel_Obj;->iconId:I

    .line 40
    iput-object p1, p0, Ling/galgaev/quran/objects/Panel_Obj;->name:Ljava/lang/String;

    .line 41
    iput-object p2, p0, Ling/galgaev/quran/objects/Panel_Obj;->prefName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0801d1

    .line 8
    iput v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->iconId:I

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->name:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->prefName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->group:Z

    .line 12
    iput-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->selectable:Z

    .line 31
    iput-object p1, p0, Ling/galgaev/quran/objects/Panel_Obj;->name:Ljava/lang/String;

    .line 32
    iput-boolean p2, p0, Ling/galgaev/quran/objects/Panel_Obj;->group:Z

    return-void
.end method


# virtual methods
.method public getIconId()I
    .locals 1

    .line 45
    iget v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->iconId:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPrefName()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->prefName:Ljava/lang/String;

    return-object v0
.end method

.method public isGroup()Z
    .locals 1

    .line 53
    iget-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->group:Z

    return v0
.end method

.method public isSelectable()Z
    .locals 1

    .line 56
    iget-boolean v0, p0, Ling/galgaev/quran/objects/Panel_Obj;->selectable:Z

    return v0
.end method
