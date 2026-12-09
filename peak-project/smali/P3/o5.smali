.class public final enum LP3/o5;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements LP3/J;


# static fields
.field public static final enum J:LP3/o5;

.field public static final enum K:LP3/o5;

.field public static final enum L:LP3/o5;

.field public static final enum M:LP3/o5;

.field public static final enum N:LP3/o5;

.field public static final enum O:LP3/o5;

.field public static final synthetic P:[LP3/o5;


# instance fields
.field public final I:I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, LP3/o5;

    const-string v1, "UNKNOWN_FORMAT"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1}, LP3/o5;-><init>(IILjava/lang/String;)V

    sput-object v0, LP3/o5;->J:LP3/o5;

    new-instance v1, LP3/o5;

    const-string v2, "NV16"

    const/4 v3, 0x1

    invoke-direct {v1, v3, v3, v2}, LP3/o5;-><init>(IILjava/lang/String;)V

    sput-object v1, LP3/o5;->K:LP3/o5;

    new-instance v2, LP3/o5;

    const-string v3, "NV21"

    const/4 v4, 0x2

    invoke-direct {v2, v4, v4, v3}, LP3/o5;-><init>(IILjava/lang/String;)V

    sput-object v2, LP3/o5;->L:LP3/o5;

    new-instance v3, LP3/o5;

    const-string v4, "YV12"

    const/4 v5, 0x3

    invoke-direct {v3, v5, v5, v4}, LP3/o5;-><init>(IILjava/lang/String;)V

    sput-object v3, LP3/o5;->M:LP3/o5;

    new-instance v4, LP3/o5;

    const-string v5, "YUV_420_888"

    const/4 v6, 0x4

    const/4 v7, 0x7

    invoke-direct {v4, v6, v7, v5}, LP3/o5;-><init>(IILjava/lang/String;)V

    sput-object v4, LP3/o5;->N:LP3/o5;

    new-instance v5, LP3/o5;

    const-string v8, "JPEG"

    const/4 v9, 0x5

    const/16 v10, 0x8

    invoke-direct {v5, v9, v10, v8}, LP3/o5;-><init>(IILjava/lang/String;)V

    new-instance v8, LP3/o5;

    const-string v11, "BITMAP"

    const/4 v12, 0x6

    invoke-direct {v8, v12, v6, v11}, LP3/o5;-><init>(IILjava/lang/String;)V

    sput-object v8, LP3/o5;->O:LP3/o5;

    new-instance v11, LP3/o5;

    const-string v6, "CM_SAMPLE_BUFFER_REF"

    invoke-direct {v11, v7, v9, v6}, LP3/o5;-><init>(IILjava/lang/String;)V

    new-instance v9, LP3/o5;

    const-string v6, "UI_IMAGE"

    invoke-direct {v9, v10, v12, v6}, LP3/o5;-><init>(IILjava/lang/String;)V

    new-instance v10, LP3/o5;

    const-string v6, "CV_PIXEL_BUFFER_REF"

    const/16 v7, 0x9

    invoke-direct {v10, v7, v7, v6}, LP3/o5;-><init>(IILjava/lang/String;)V

    move-object v6, v8

    move-object v7, v11

    move-object v8, v9

    move-object v9, v10

    filled-new-array/range {v0 .. v9}, [LP3/o5;

    move-result-object v0

    sput-object v0, LP3/o5;->P:[LP3/o5;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p2, p0, LP3/o5;->I:I

    return-void
.end method

.method public static values()[LP3/o5;
    .locals 1

    sget-object v0, LP3/o5;->P:[LP3/o5;

    invoke-virtual {v0}, [LP3/o5;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LP3/o5;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, LP3/o5;->I:I

    return v0
.end method
