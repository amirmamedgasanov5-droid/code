.class public final LY4/m;
.super LY4/h;
.source "SourceFile"


# instance fields
.field public final M:LD4/j;


# direct methods
.method public constructor <init>(LK4/f;LX4/e;LB4/i;ILW4/a;)V
    .locals 0

    invoke-direct {p0, p2, p3, p4, p5}, LY4/h;-><init>(LX4/e;LB4/i;ILW4/a;)V

    check-cast p1, LD4/j;

    iput-object p1, p0, LY4/m;->M:LD4/j;

    return-void
.end method


# virtual methods
.method public final e(LB4/i;ILW4/a;)LY4/f;
    .locals 7

    new-instance v6, LY4/m;

    iget-object v1, p0, LY4/m;->M:LD4/j;

    iget-object v2, p0, LY4/h;->L:LX4/e;

    move-object v0, v6

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, LY4/m;-><init>(LK4/f;LX4/e;LB4/i;ILW4/a;)V

    return-object v6
.end method

.method public final h(LX4/f;LB4/d;)Ljava/lang/Object;
    .locals 2

    new-instance v0, LY4/l;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, LY4/l;-><init>(LY4/m;LX4/f;LB4/d;)V

    invoke-static {v0, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
