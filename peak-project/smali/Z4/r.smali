.class public LZ4/r;
.super LU4/a;
.source "SourceFile"

# interfaces
.implements LD4/d;


# instance fields
.field public final L:LB4/d;


# direct methods
.method public constructor <init>(LB4/d;LB4/i;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, LU4/a;-><init>(LB4/i;Z)V

    iput-object p1, p0, LZ4/r;->L:LB4/d;

    return-void
.end method


# virtual methods
.method public final V()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final a()LD4/d;
    .locals 2

    iget-object v0, p0, LZ4/r;->L:LB4/d;

    instance-of v1, v0, LD4/d;

    if-eqz v1, :cond_0

    check-cast v0, LD4/d;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public w(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LZ4/r;->L:LB4/d;

    invoke-static {v0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v0

    invoke-static {p1}, LU4/y;->s(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, LZ4/a;->i(LB4/d;Ljava/lang/Object;)V

    return-void
.end method

.method public z(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LZ4/r;->L:LB4/d;

    invoke-static {p1}, LU4/y;->s(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, LB4/d;->y(Ljava/lang/Object;)V

    return-void
.end method
