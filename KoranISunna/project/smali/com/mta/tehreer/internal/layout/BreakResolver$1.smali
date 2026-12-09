.class synthetic Lcom/mta/tehreer/internal/layout/BreakResolver$1;
.super Ljava/lang/Object;
.source "BreakResolver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/internal/layout/BreakResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$mta$tehreer$layout$BreakMode:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 241
    invoke-static {}, Lcom/mta/tehreer/layout/BreakMode;->values()[Lcom/mta/tehreer/layout/BreakMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/mta/tehreer/internal/layout/BreakResolver$1;->$SwitchMap$com$mta$tehreer$layout$BreakMode:[I

    :try_start_0
    sget-object v0, Lcom/mta/tehreer/internal/layout/BreakResolver$1;->$SwitchMap$com$mta$tehreer$layout$BreakMode:[I

    sget-object v1, Lcom/mta/tehreer/layout/BreakMode;->CHARACTER:Lcom/mta/tehreer/layout/BreakMode;

    invoke-virtual {v1}, Lcom/mta/tehreer/layout/BreakMode;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/mta/tehreer/internal/layout/BreakResolver$1;->$SwitchMap$com$mta$tehreer$layout$BreakMode:[I

    sget-object v1, Lcom/mta/tehreer/layout/BreakMode;->LINE:Lcom/mta/tehreer/layout/BreakMode;

    invoke-virtual {v1}, Lcom/mta/tehreer/layout/BreakMode;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
