.class public final enum LP3/e7;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements LP3/J;


# static fields
.field public static final enum J:LP3/e7;

.field public static final synthetic K:[LP3/e7;


# instance fields
.field public final I:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, LP3/e7;

    const-string v1, "TYPE_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1}, LP3/e7;-><init>(IILjava/lang/String;)V

    new-instance v1, LP3/e7;

    const-string v2, "LATIN"

    const/4 v3, 0x1

    invoke-direct {v1, v3, v3, v2}, LP3/e7;-><init>(IILjava/lang/String;)V

    sput-object v1, LP3/e7;->J:LP3/e7;

    new-instance v2, LP3/e7;

    const-string v3, "LATIN_AND_CHINESE"

    const/4 v4, 0x2

    invoke-direct {v2, v4, v4, v3}, LP3/e7;-><init>(IILjava/lang/String;)V

    new-instance v3, LP3/e7;

    const-string v4, "LATIN_AND_DEVANAGARI"

    const/4 v5, 0x3

    invoke-direct {v3, v5, v5, v4}, LP3/e7;-><init>(IILjava/lang/String;)V

    new-instance v4, LP3/e7;

    const-string v5, "LATIN_AND_JAPANESE"

    const/4 v6, 0x4

    invoke-direct {v4, v6, v6, v5}, LP3/e7;-><init>(IILjava/lang/String;)V

    new-instance v5, LP3/e7;

    const-string v6, "LATIN_AND_KOREAN"

    const/4 v7, 0x5

    invoke-direct {v5, v7, v7, v6}, LP3/e7;-><init>(IILjava/lang/String;)V

    new-instance v6, LP3/e7;

    const-string v7, "CREDIT_CARD"

    const/4 v8, 0x6

    invoke-direct {v6, v8, v8, v7}, LP3/e7;-><init>(IILjava/lang/String;)V

    new-instance v7, LP3/e7;

    const-string v8, "DOCUMENT"

    const/4 v9, 0x7

    invoke-direct {v7, v9, v9, v8}, LP3/e7;-><init>(IILjava/lang/String;)V

    new-instance v8, LP3/e7;

    const-string v9, "PIXEL_AI"

    const/16 v10, 0x8

    invoke-direct {v8, v10, v10, v9}, LP3/e7;-><init>(IILjava/lang/String;)V

    filled-new-array/range {v0 .. v8}, [LP3/e7;

    move-result-object v0

    sput-object v0, LP3/e7;->K:[LP3/e7;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p2, p0, LP3/e7;->I:I

    return-void
.end method

.method public static values()[LP3/e7;
    .locals 1

    sget-object v0, LP3/e7;->K:[LP3/e7;

    invoke-virtual {v0}, [LP3/e7;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LP3/e7;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, LP3/e7;->I:I

    return v0
.end method
