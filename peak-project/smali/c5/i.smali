.class public abstract Lc5/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:I

.field public static final b:LZ4/u;

.field public static final c:LZ4/u;

.field public static final d:LZ4/u;

.field public static final e:LZ4/u;

.field public static final f:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-string v0, "kotlinx.coroutines.semaphore.maxSpinCycles"

    const/16 v1, 0x64

    const/4 v2, 0x0

    const/16 v3, 0xc

    invoke-static {v0, v1, v2, v2, v3}, LZ4/a;->k(Ljava/lang/String;IIII)I

    move-result v0

    sput v0, Lc5/i;->a:I

    new-instance v0, LZ4/u;

    const-string v1, "PERMIT"

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, Lc5/i;->b:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "TAKEN"

    invoke-direct {v0, v4, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, Lc5/i;->c:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "BROKEN"

    invoke-direct {v0, v4, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, Lc5/i;->d:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "CANCELLED"

    invoke-direct {v0, v4, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, Lc5/i;->e:LZ4/u;

    const-string v0, "kotlinx.coroutines.semaphore.segmentSize"

    const/16 v1, 0x10

    invoke-static {v0, v1, v2, v2, v3}, LZ4/a;->k(Ljava/lang/String;IIII)I

    move-result v0

    sput v0, Lc5/i;->f:I

    return-void
.end method
