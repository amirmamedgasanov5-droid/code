.class synthetic Ling/galgaev/quran/activity/Krepost_UserContentActivity$2;
.super Ljava/lang/Object;
.source "Krepost_UserContentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/Krepost_UserContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$ing$galgaev$quran$common$FingerDirection:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 460
    invoke-static {}, Ling/galgaev/quran/common/FingerDirection;->values()[Ling/galgaev/quran/common/FingerDirection;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ling/galgaev/quran/activity/Krepost_UserContentActivity$2;->$SwitchMap$ing$galgaev$quran$common$FingerDirection:[I

    :try_start_0
    sget-object v0, Ling/galgaev/quran/activity/Krepost_UserContentActivity$2;->$SwitchMap$ing$galgaev$quran$common$FingerDirection:[I

    sget-object v1, Ling/galgaev/quran/common/FingerDirection;->UP:Ling/galgaev/quran/common/FingerDirection;

    invoke-virtual {v1}, Ling/galgaev/quran/common/FingerDirection;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Ling/galgaev/quran/activity/Krepost_UserContentActivity$2;->$SwitchMap$ing$galgaev$quran$common$FingerDirection:[I

    sget-object v1, Ling/galgaev/quran/common/FingerDirection;->DOWN:Ling/galgaev/quran/common/FingerDirection;

    invoke-virtual {v1}, Ling/galgaev/quran/common/FingerDirection;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
