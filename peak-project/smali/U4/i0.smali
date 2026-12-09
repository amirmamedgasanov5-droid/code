.class public final LU4/i0;
.super LU4/o0;
.source "SourceFile"


# instance fields
.field public final L:LB4/d;


# direct methods
.method public constructor <init>(LB4/i;LK4/e;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, LU4/a;-><init>(LB4/i;Z)V

    invoke-static {p0, p0, p2}, LO3/v;->a(LB4/d;LB4/d;LK4/e;)LB4/d;

    move-result-object p1

    iput-object p1, p0, LU4/i0;->L:LB4/d;

    return-void
.end method


# virtual methods
.method public final b0()V
    .locals 3

    iget-object v0, p0, LU4/i0;->L:LB4/d;

    :try_start_0
    invoke-static {v0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v0

    sget-object v1, Lx4/n;->a:Lx4/n;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, LZ4/a;->h(LB4/d;Ljava/lang/Object;LK4/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v1

    invoke-virtual {p0, v1}, LU4/a;->y(Ljava/lang/Object;)V

    throw v0
.end method
