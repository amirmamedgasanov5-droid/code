.class public final LU4/k0;
.super LB4/a;
.source "SourceFile"

# interfaces
.implements LU4/Y;


# static fields
.field public static final J:LU4/k0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LU4/k0;

    sget-object v1, LU4/t;->J:LU4/t;

    invoke-direct {v0, v1}, LB4/a;-><init>(LB4/h;)V

    sput-object v0, LU4/k0;->J:LU4/k0;

    return-void
.end method


# virtual methods
.method public final c(Ljava/util/concurrent/CancellationException;)V
    .locals 0

    return-void
.end method

.method public final d()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final g()Ljava/util/concurrent/CancellationException;
    .locals 2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This job is always active"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getParent()LU4/Y;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final h(ZZLT/d;)LU4/G;
    .locals 0

    sget-object p1, LU4/l0;->I:LU4/l0;

    return-object p1
.end method

.method public final i()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final k(LD4/c;)Ljava/lang/Object;
    .locals 1

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "This job is always active"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final m(LU4/h0;)LU4/j;
    .locals 0

    sget-object p1, LU4/l0;->I:LU4/l0;

    return-object p1
.end method

.method public final p(LK4/c;)LU4/G;
    .locals 0

    sget-object p1, LU4/l0;->I:LU4/l0;

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    const-string v0, "NonCancellable"

    return-object v0
.end method
