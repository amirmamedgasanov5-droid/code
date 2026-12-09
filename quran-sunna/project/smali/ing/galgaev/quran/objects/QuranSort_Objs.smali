.class public Ling/galgaev/quran/objects/QuranSort_Objs;
.super Ljava/lang/Object;
.source "QuranSort_Objs.java"


# static fields
.field static final PLACE_ALL:I = 0x0

.field static final PLACE_MEDINA:I = 0x2

.field static final PLACE_MEKKA:I = 0x1

.field static final SORT_CHRONOLOGY:I = 0x1

.field static final SORT_COLOR:I = 0x2

.field static final SORT_NONE:I

.field private static final snisposlanChronology:[I

.field private static final sursMekka:[Z


# instance fields
.field private isChronology:Z

.field private isMekkanSurs:Z

.field private list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/QuranSort_oneObjc;",
            ">;"
        }
    .end annotation
.end field

.field private posMedina:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private posMekka:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private statePlace:I

.field private stateSort:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x72

    new-array v1, v0, [Z

    .line 169
    fill-array-data v1, :array_0

    sput-object v1, Ling/galgaev/quran/objects/QuranSort_Objs;->sursMekka:[Z

    new-array v0, v0, [I

    .line 285
    fill-array-data v0, :array_1

    sput-object v0, Ling/galgaev/quran/objects/QuranSort_Objs;->snisposlanChronology:[I

    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x1t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data

    nop

    :array_1
    .array-data 4
        0x5
        0x57
        0x59
        0x5c
        0x70
        0x37
        0x27
        0x58
        0x71
        0x33
        0x34
        0x35
        0x60
        0x48
        0x36
        0x46
        0x32
        0x45
        0x2c
        0x2d
        0x49
        0x67
        0x4a
        0x66
        0x2a
        0x2f
        0x30
        0x31
        0x55
        0x54
        0x39
        0x4b
        0x5a
        0x3a
        0x2b
        0x29
        0x38
        0x26
        0x3b
        0x3c
        0x3d
        0x3e
        0x3f
        0x40
        0x41
        0x42
        0x5f
        0x6f
        0x6a
        0x22
        0x43
        0x4c
        0x17
        0x25
        0x61
        0x2e
        0x5e
        0x69
        0x65
        0x5b
        0x6d
        0x6e
        0x68
        0x6c
        0x63
        0x6b
        0x4d
        0x2
        0x4e
        0x4f
        0x47
        0x28
        0x3
        0x4
        0x1f
        0x62
        0x21
        0x50
        0x51
        0x18
        0x7
        0x52
        0x56
        0x53
        0x1b
        0x24
        0x8
        0x44
        0xa
        0x23
        0x1a
        0x9
        0xb
        0xc
        0x1c
        0x1
        0x19
        0x64
        0x5d
        0xe
        0x1e
        0x10
        0xd
        0x20
        0x13
        0x1d
        0x11
        0xf
        0x12
        0x72
        0x6
        0x16
        0x14
        0x15
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->list:Ljava/util/List;

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->stateSort:I

    .line 23
    iput v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->statePlace:I

    .line 12
    invoke-direct {p0}, Ling/galgaev/quran/objects/QuranSort_Objs;->generateMekkaMedin()V

    return-void
.end method

.method private generateMekkaMedin()V
    .locals 4

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->posMedina:Ljava/util/ArrayList;

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->posMekka:Ljava/util/ArrayList;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 94
    :goto_0
    sget-object v2, Ling/galgaev/quran/objects/QuranSort_Objs;->sursMekka:[Z

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 96
    aget-boolean v2, v2, v1

    if-eqz v2, :cond_0

    .line 97
    iget-object v2, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->posMekka:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 99
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->posMedina:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 102
    :cond_1
    :goto_2
    sget-object v1, Ling/galgaev/quran/objects/QuranSort_Objs;->sursMekka:[Z

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 103
    new-instance v1, Ling/galgaev/quran/objects/QuranSort_oneObjc;

    invoke-direct {v1}, Ling/galgaev/quran/objects/QuranSort_oneObjc;-><init>()V

    .line 105
    invoke-virtual {v1, v0}, Ling/galgaev/quran/objects/QuranSort_oneObjc;->setIndx(I)V

    .line 106
    sget-object v2, Ling/galgaev/quran/objects/QuranSort_Objs;->snisposlanChronology:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ling/galgaev/quran/objects/QuranSort_oneObjc;->setChronoNum(I)V

    .line 108
    iget-object v2, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->list:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method private sortChrono()V
    .locals 2

    .line 133
    iget-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->list:Ljava/util/List;

    new-instance v1, Ling/galgaev/quran/objects/QuranSort_Objs$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/objects/QuranSort_Objs$1;-><init>(Ling/galgaev/quran/objects/QuranSort_Objs;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private sortINDX()V
    .locals 2

    .line 141
    iget-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->list:Ljava/util/List;

    new-instance v1, Ling/galgaev/quran/objects/QuranSort_Objs$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/objects/QuranSort_Objs$2;-><init>(Ling/galgaev/quran/objects/QuranSort_Objs;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 2

    .line 155
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->statePlace:I

    if-nez v0, :cond_0

    const/16 v0, 0x72

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 159
    iget-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->posMekka:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 162
    iget-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->posMedina:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getPlacePos(I)I
    .locals 2

    .line 70
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->statePlace:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 71
    iget-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->posMedina:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 74
    iget-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->posMekka:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :cond_1
    return p1
.end method

.method public getPoryadokPos(I)I
    .locals 2

    .line 81
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->stateSort:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 83
    iget-object v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/QuranSort_oneObjc;

    iget p1, p1, Ling/galgaev/quran/objects/QuranSort_oneObjc;->indx:I

    :cond_0
    return p1
.end method

.method public isPlaceALL()Z
    .locals 1

    .line 64
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->statePlace:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPlaceMedina()Z
    .locals 2

    .line 56
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->statePlace:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPlaceMekka()Z
    .locals 2

    .line 60
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->statePlace:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isSortChrono()Z
    .locals 2

    .line 52
    iget v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->stateSort:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public setPlaceALL()V
    .locals 1

    const/4 v0, 0x0

    .line 47
    iput v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->statePlace:I

    return-void
.end method

.method public setPlaceMedina()V
    .locals 1

    const/4 v0, 0x2

    .line 39
    iput v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->statePlace:I

    return-void
.end method

.method public setPlaceMekka()V
    .locals 1

    const/4 v0, 0x1

    .line 43
    iput v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->statePlace:I

    return-void
.end method

.method public setSortChrono()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ling/galgaev/quran/objects/QuranSort_Objs;->sortChrono()V

    const/4 v0, 0x1

    .line 30
    iput v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->stateSort:I

    return-void
.end method

.method public setSortNone()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ling/galgaev/quran/objects/QuranSort_Objs;->sortINDX()V

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Ling/galgaev/quran/objects/QuranSort_Objs;->stateSort:I

    return-void
.end method
