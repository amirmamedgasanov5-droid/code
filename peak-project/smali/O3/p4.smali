.class public abstract LO3/p4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(LK4/e;LU4/a;LU4/a;)V
    .locals 1

    :try_start_0
    invoke-static {p1, p2, p0}, LO3/v;->a(LB4/d;LB4/d;LK4/e;)LB4/d;

    move-result-object p0

    invoke-static {p0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p0

    sget-object p1, Lx4/n;->a:Lx4/n;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, LZ4/a;->h(LB4/d;Ljava/lang/Object;LK4/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    invoke-static {p0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p1

    invoke-virtual {p2, p1}, LU4/a;->y(Ljava/lang/Object;)V

    throw p0
.end method
