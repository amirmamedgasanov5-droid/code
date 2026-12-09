.class public final LR/Q;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicReference;

.field public final b:Lc5/d;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, LR/Q;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Lc5/e;->a()Lc5/d;

    move-result-object v0

    iput-object v0, p0, LR/Q;->b:Lc5/d;

    return-void
.end method

.method public static a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;
    .locals 3

    sget-object v0, LR/M;->I:LR/M;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LR/P;

    const/4 v2, 0x0

    invoke-direct {v1, v0, p0, p1, v2}, LR/P;-><init>(LR/M;LR/Q;LK4/c;LB4/d;)V

    invoke-static {v1, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
