.class public final enum LO3/j3;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements LO3/c;


# static fields
.field public static final enum J:LO3/j3;

.field public static final synthetic K:[LO3/j3;


# instance fields
.field public final I:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, LO3/j3;

    const-string v1, "SOURCE_UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1}, LO3/j3;-><init>(IILjava/lang/String;)V

    new-instance v1, LO3/j3;

    const-string v2, "BITMAP"

    const/4 v3, 0x1

    invoke-direct {v1, v3, v3, v2}, LO3/j3;-><init>(IILjava/lang/String;)V

    sput-object v1, LO3/j3;->J:LO3/j3;

    new-instance v2, LO3/j3;

    const-string v3, "BYTEARRAY"

    const/4 v4, 0x2

    invoke-direct {v2, v4, v4, v3}, LO3/j3;-><init>(IILjava/lang/String;)V

    new-instance v3, LO3/j3;

    const-string v4, "BYTEBUFFER"

    const/4 v5, 0x3

    invoke-direct {v3, v5, v5, v4}, LO3/j3;-><init>(IILjava/lang/String;)V

    new-instance v4, LO3/j3;

    const-string v5, "FILEPATH"

    const/4 v6, 0x4

    invoke-direct {v4, v6, v6, v5}, LO3/j3;-><init>(IILjava/lang/String;)V

    new-instance v5, LO3/j3;

    const-string v6, "ANDROID_MEDIA_IMAGE"

    const/4 v7, 0x5

    invoke-direct {v5, v7, v7, v6}, LO3/j3;-><init>(IILjava/lang/String;)V

    filled-new-array/range {v0 .. v5}, [LO3/j3;

    move-result-object v0

    sput-object v0, LO3/j3;->K:[LO3/j3;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p2, p0, LO3/j3;->I:I

    return-void
.end method

.method public static values()[LO3/j3;
    .locals 1

    sget-object v0, LO3/j3;->K:[LO3/j3;

    invoke-virtual {v0}, [LO3/j3;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LO3/j3;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, LO3/j3;->I:I

    return v0
.end method
