.class public Ling/galgaev/quran/objects/pref_cb;
.super Ljava/lang/Object;
.source "pref_cb.java"


# instance fields
.field code:Ljava/lang/String;

.field name:Ljava/lang/String;

.field selected:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Ling/galgaev/quran/objects/pref_cb;->code:Ljava/lang/String;

    .line 6
    iput-object v0, p0, Ling/galgaev/quran/objects/pref_cb;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 7
    iput-boolean v0, p0, Ling/galgaev/quran/objects/pref_cb;->selected:Z

    .line 11
    iput-object p1, p0, Ling/galgaev/quran/objects/pref_cb;->code:Ljava/lang/String;

    .line 12
    iput-object p2, p0, Ling/galgaev/quran/objects/pref_cb;->name:Ljava/lang/String;

    .line 13
    iput-boolean p3, p0, Ling/galgaev/quran/objects/pref_cb;->selected:Z

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Ling/galgaev/quran/objects/pref_cb;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Ling/galgaev/quran/objects/pref_cb;->name:Ljava/lang/String;

    return-object v0
.end method

.method public isSelected()Z
    .locals 1

    .line 30
    iget-boolean v0, p0, Ling/galgaev/quran/objects/pref_cb;->selected:Z

    return v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 20
    iput-object p1, p0, Ling/galgaev/quran/objects/pref_cb;->code:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Ling/galgaev/quran/objects/pref_cb;->name:Ljava/lang/String;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    .line 33
    iput-boolean p1, p0, Ling/galgaev/quran/objects/pref_cb;->selected:Z

    return-void
.end method
