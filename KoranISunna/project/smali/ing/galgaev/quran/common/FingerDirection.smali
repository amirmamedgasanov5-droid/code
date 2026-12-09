.class public final enum Ling/galgaev/quran/common/FingerDirection;
.super Ljava/lang/Enum;
.source "FingerDirection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ling/galgaev/quran/common/FingerDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ling/galgaev/quran/common/FingerDirection;

.field public static final enum DOWN:Ling/galgaev/quran/common/FingerDirection;

.field public static final enum LEFT:Ling/galgaev/quran/common/FingerDirection;

.field public static final enum RIGHT:Ling/galgaev/quran/common/FingerDirection;

.field public static final enum UP:Ling/galgaev/quran/common/FingerDirection;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 5
    new-instance v0, Ling/galgaev/quran/common/FingerDirection;

    const/4 v1, 0x0

    const-string v2, "UP"

    invoke-direct {v0, v2, v1}, Ling/galgaev/quran/common/FingerDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ling/galgaev/quran/common/FingerDirection;->UP:Ling/galgaev/quran/common/FingerDirection;

    .line 6
    new-instance v0, Ling/galgaev/quran/common/FingerDirection;

    const/4 v2, 0x1

    const-string v3, "DOWN"

    invoke-direct {v0, v3, v2}, Ling/galgaev/quran/common/FingerDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ling/galgaev/quran/common/FingerDirection;->DOWN:Ling/galgaev/quran/common/FingerDirection;

    .line 7
    new-instance v0, Ling/galgaev/quran/common/FingerDirection;

    const/4 v3, 0x2

    const-string v4, "LEFT"

    invoke-direct {v0, v4, v3}, Ling/galgaev/quran/common/FingerDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ling/galgaev/quran/common/FingerDirection;->LEFT:Ling/galgaev/quran/common/FingerDirection;

    .line 8
    new-instance v0, Ling/galgaev/quran/common/FingerDirection;

    const/4 v4, 0x3

    const-string v5, "RIGHT"

    invoke-direct {v0, v5, v4}, Ling/galgaev/quran/common/FingerDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ling/galgaev/quran/common/FingerDirection;->RIGHT:Ling/galgaev/quran/common/FingerDirection;

    const/4 v0, 0x4

    new-array v0, v0, [Ling/galgaev/quran/common/FingerDirection;

    .line 3
    sget-object v5, Ling/galgaev/quran/common/FingerDirection;->UP:Ling/galgaev/quran/common/FingerDirection;

    aput-object v5, v0, v1

    sget-object v1, Ling/galgaev/quran/common/FingerDirection;->DOWN:Ling/galgaev/quran/common/FingerDirection;

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/common/FingerDirection;->LEFT:Ling/galgaev/quran/common/FingerDirection;

    aput-object v1, v0, v3

    sget-object v1, Ling/galgaev/quran/common/FingerDirection;->RIGHT:Ling/galgaev/quran/common/FingerDirection;

    aput-object v1, v0, v4

    sput-object v0, Ling/galgaev/quran/common/FingerDirection;->$VALUES:[Ling/galgaev/quran/common/FingerDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static get(FFFF)Ling/galgaev/quran/common/FingerDirection;
    .locals 0

    .line 28
    invoke-static {p0, p1, p2, p3}, Ling/galgaev/quran/common/FingerDirection;->getAngle(FFFF)F

    move-result p0

    float-to-double p0, p0

    .line 29
    invoke-static {p0, p1}, Ling/galgaev/quran/common/FingerDirection;->getDirection(D)Ling/galgaev/quran/common/FingerDirection;

    move-result-object p0

    return-object p0
.end method

.method public static getAngle(FFFF)F
    .locals 0

    sub-float/2addr p0, p1

    float-to-double p0, p0

    sub-float/2addr p2, p3

    float-to-double p2, p2

    .line 34
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p0

    double-to-float p0, p0

    const/4 p1, 0x0

    cmpg-float p1, p0, p1

    if-gez p1, :cond_0

    const/high16 p1, 0x43b40000    # 360.0f

    add-float/2addr p0, p1

    :cond_0
    return p0
.end method

.method private static getDirection(D)Ling/galgaev/quran/common/FingerDirection;
    .locals 2

    const/high16 v0, 0x42340000    # 45.0f

    const/high16 v1, 0x43070000    # 135.0f

    .line 11
    invoke-static {p0, p1, v0, v1}, Ling/galgaev/quran/common/FingerDirection;->inRange(DFF)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 12
    sget-object p0, Ling/galgaev/quran/common/FingerDirection;->UP:Ling/galgaev/quran/common/FingerDirection;

    return-object p0

    :cond_0
    const/4 v1, 0x0

    .line 13
    invoke-static {p0, p1, v1, v0}, Ling/galgaev/quran/common/FingerDirection;->inRange(DFF)Z

    move-result v0

    if-nez v0, :cond_3

    const/high16 v0, 0x43b40000    # 360.0f

    const v1, 0x439d8000    # 315.0f

    invoke-static {p0, p1, v1, v0}, Ling/galgaev/quran/common/FingerDirection;->inRange(DFF)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/high16 v0, 0x43610000    # 225.0f

    .line 15
    invoke-static {p0, p1, v0, v1}, Ling/galgaev/quran/common/FingerDirection;->inRange(DFF)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 16
    sget-object p0, Ling/galgaev/quran/common/FingerDirection;->DOWN:Ling/galgaev/quran/common/FingerDirection;

    return-object p0

    .line 18
    :cond_2
    sget-object p0, Ling/galgaev/quran/common/FingerDirection;->LEFT:Ling/galgaev/quran/common/FingerDirection;

    return-object p0

    .line 14
    :cond_3
    :goto_0
    sget-object p0, Ling/galgaev/quran/common/FingerDirection;->RIGHT:Ling/galgaev/quran/common/FingerDirection;

    return-object p0
.end method

.method private static inRange(DFF)Z
    .locals 2

    float-to-double v0, p2

    cmpl-double p2, p0, v0

    if-ltz p2, :cond_0

    float-to-double p2, p3

    cmpg-double v0, p0, p2

    if-gez v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Ling/galgaev/quran/common/FingerDirection;
    .locals 1

    .line 3
    const-class v0, Ling/galgaev/quran/common/FingerDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ling/galgaev/quran/common/FingerDirection;

    return-object p0
.end method

.method public static values()[Ling/galgaev/quran/common/FingerDirection;
    .locals 1

    .line 3
    sget-object v0, Ling/galgaev/quran/common/FingerDirection;->$VALUES:[Ling/galgaev/quran/common/FingerDirection;

    invoke-virtual {v0}, [Ling/galgaev/quran/common/FingerDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ling/galgaev/quran/common/FingerDirection;

    return-object v0
.end method
