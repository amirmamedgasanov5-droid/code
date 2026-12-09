.class synthetic Lcom/mta/tehreer/internal/layout/TokenResolver$1;
.super Ljava/lang/Object;
.source "TokenResolver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/internal/layout/TokenResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$mta$tehreer$layout$TruncationPlace:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 34
    invoke-static {}, Lcom/mta/tehreer/layout/TruncationPlace;->values()[Lcom/mta/tehreer/layout/TruncationPlace;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/mta/tehreer/internal/layout/TokenResolver$1;->$SwitchMap$com$mta$tehreer$layout$TruncationPlace:[I

    :try_start_0
    sget-object v0, Lcom/mta/tehreer/internal/layout/TokenResolver$1;->$SwitchMap$com$mta$tehreer$layout$TruncationPlace:[I

    sget-object v1, Lcom/mta/tehreer/layout/TruncationPlace;->START:Lcom/mta/tehreer/layout/TruncationPlace;

    invoke-virtual {v1}, Lcom/mta/tehreer/layout/TruncationPlace;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/mta/tehreer/internal/layout/TokenResolver$1;->$SwitchMap$com$mta$tehreer$layout$TruncationPlace:[I

    sget-object v1, Lcom/mta/tehreer/layout/TruncationPlace;->MIDDLE:Lcom/mta/tehreer/layout/TruncationPlace;

    invoke-virtual {v1}, Lcom/mta/tehreer/layout/TruncationPlace;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/mta/tehreer/internal/layout/TokenResolver$1;->$SwitchMap$com$mta$tehreer$layout$TruncationPlace:[I

    sget-object v1, Lcom/mta/tehreer/layout/TruncationPlace;->END:Lcom/mta/tehreer/layout/TruncationPlace;

    invoke-virtual {v1}, Lcom/mta/tehreer/layout/TruncationPlace;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
