.class public Ling/galgaev/quran/common/PrefStarsCommon;
.super Ljava/lang/Object;
.source "PrefStarsCommon.java"


# static fields
.field static P_KEY:Ljava/lang/String; = "stars"


# instance fields
.field ctx:Landroid/content/Context;

.field key:Ljava/lang/String;

.field sPref:Landroid/content/SharedPreferences;

.field stars:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field starsINT:[I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    sget-object v0, Ling/galgaev/quran/common/PrefStarsCommon;->P_KEY:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->key:Ljava/lang/String;

    .line 28
    iput-object p1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->ctx:Landroid/content/Context;

    .line 29
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PrefStarsCommon;->openPref(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/common/PrefStarsCommon;->P_KEY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/common/PrefStarsCommon;->key:Ljava/lang/String;

    .line 36
    iput-object p1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->ctx:Landroid/content/Context;

    .line 37
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PrefStarsCommon;->openPref(Ljava/lang/String;)V

    return-void
.end method

.method private getSortedSetFromPref()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->sPref:Landroid/content/SharedPreferences;

    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->key:Ljava/lang/String;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    .line 58
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 59
    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method private openPref(Ljava/lang/String;)V
    .locals 2

    .line 42
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->ctx:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->sPref:Landroid/content/SharedPreferences;

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PrefStarsCommon;->getSortedSetFromPref()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public addOrRemoveStar(I)V
    .locals 2

    .line 66
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 67
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 69
    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 70
    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string p1, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0430 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0430"

    .line 71
    invoke-virtual {p0, p1}, Ling/galgaev/quran/common/PrefStarsCommon;->showToast(Ljava/lang/String;)V

    goto :goto_0

    .line 73
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    const-string p1, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0430 \u0423\u0434\u0430\u043b\u0435\u043d\u0430"

    .line 74
    invoke-virtual {p0, p1}, Ling/galgaev/quran/common/PrefStarsCommon;->showToast(Ljava/lang/String;)V

    .line 78
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->key:Ljava/lang/String;

    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 81
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    const/16 v1, 0x3e8

    .line 82
    invoke-virtual {p1, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    const-string v1, "trick"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 83
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public contains(I)Z
    .locals 5

    .line 136
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->starsINT:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public getStarCorrectedNum(I)I
    .locals 2

    .line 127
    invoke-virtual {p0}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesNums()[I

    .line 129
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->starsINT:[I

    if-eqz v0, :cond_0

    array-length v1, v0

    if-lez v1, :cond_0

    .line 130
    aget p1, v0, p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public getStarsPagesNums()[I
    .locals 4

    .line 104
    invoke-direct {p0}, Ling/galgaev/quran/common/PrefStarsCommon;->getSortedSetFromPref()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    .line 107
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 110
    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->starsINT:[I

    const/4 v1, 0x0

    .line 114
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 115
    iget-object v2, p0, Ling/galgaev/quran/common/PrefStarsCommon;->starsINT:[I

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 119
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->starsINT:[I

    invoke-static {v0}, Ljava/util/Arrays;->sort([I)V

    .line 122
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->starsINT:[I

    return-object v0
.end method

.method public getStarsPagesSet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Ling/galgaev/quran/common/PrefStarsCommon;->getSortedSetFromPref()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    .line 99
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    return-object v0
.end method

.method public removeStarInList(I)V
    .locals 2

    .line 90
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->starsINT:[I

    aget p1, v1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 91
    iget-object p1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 92
    iget-object v0, p0, Ling/galgaev/quran/common/PrefStarsCommon;->key:Ljava/lang/String;

    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->stars:Ljava/util/Set;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 93
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public showToast(Ljava/lang/String;)V
    .locals 4

    .line 143
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/common/PrefStarsCommon;->ctx:Landroid/content/Context;

    const/16 v2, 0x50

    const/16 v3, 0x46

    invoke-direct {v0, v1, p1, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method
