.class public abstract LW4/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LW4/k;

.field public static final b:I

.field public static final c:I

.field public static final d:LZ4/u;

.field public static final e:LZ4/u;

.field public static final f:LZ4/u;

.field public static final g:LZ4/u;

.field public static final h:LZ4/u;

.field public static final i:LZ4/u;

.field public static final j:LZ4/u;

.field public static final k:LZ4/u;

.field public static final l:LZ4/u;

.field public static final m:LZ4/u;

.field public static final n:LZ4/u;

.field public static final o:LZ4/u;

.field public static final p:LZ4/u;

.field public static final q:LZ4/u;

.field public static final r:LZ4/u;

.field public static final s:LZ4/u;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v6, LW4/k;

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, LW4/k;-><init>(JLW4/k;LW4/c;I)V

    sput-object v6, LW4/e;->a:LW4/k;

    const-string v0, "kotlinx.coroutines.bufferedChannel.segmentSize"

    const/16 v1, 0x20

    const/4 v2, 0x0

    const/16 v3, 0xc

    invoke-static {v0, v1, v2, v2, v3}, LZ4/a;->k(Ljava/lang/String;IIII)I

    move-result v0

    sput v0, LW4/e;->b:I

    const-string v0, "kotlinx.coroutines.bufferedChannel.expandBufferCompletionWaitIterations"

    const/16 v1, 0x2710

    invoke-static {v0, v1, v2, v2, v3}, LZ4/a;->k(Ljava/lang/String;IIII)I

    move-result v0

    sput v0, LW4/e;->c:I

    new-instance v0, LZ4/u;

    const-string v1, "BUFFERED"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->d:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "SHOULD_BUFFER"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->e:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "S_RESUMING_BY_RCV"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->f:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "RESUMING_BY_EB"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->g:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "POISONED"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->h:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "DONE_RCV"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->i:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "INTERRUPTED_SEND"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->j:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "INTERRUPTED_RCV"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->k:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "CHANNEL_CLOSED"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->l:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "SUSPEND"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->m:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "SUSPEND_NO_WAITER"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->n:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "FAILED"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->o:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "NO_RECEIVE_RESULT"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->p:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "CLOSE_HANDLER_CLOSED"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->q:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "CLOSE_HANDLER_INVOKED"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->r:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "NO_CLOSE_CAUSE"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LW4/e;->s:LZ4/u;

    return-void
.end method

.method public static final a(LU4/f;Ljava/lang/Object;LK4/c;)Z
    .locals 0

    invoke-interface {p0, p2, p1}, LU4/f;->B(LK4/c;Ljava/lang/Object;)LZ4/u;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p0, p1}, LU4/f;->G(Ljava/lang/Object;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
