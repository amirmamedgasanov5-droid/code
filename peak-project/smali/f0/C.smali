.class public final Lf0/C;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:La1/u;

.field public final synthetic O:Lf0/d0;

.field public final synthetic P:Lq0/Z;


# direct methods
.method public constructor <init>(La1/u;Lf0/d0;Lq0/Z;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/C;->N:La1/u;

    iput-object p2, p0, Lf0/C;->O:Lf0/d0;

    iput-object p3, p0, Lf0/C;->P:Lq0/Z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, Lf0/C;

    iget-object v1, p0, Lf0/C;->O:Lf0/d0;

    iget-object v2, p0, Lf0/C;->P:Lq0/Z;

    iget-object v3, p0, Lf0/C;->N:La1/u;

    invoke-direct {v0, v3, v1, v2, p1}, Lf0/C;-><init>(La1/u;Lf0/d0;Lq0/Z;LB4/d;)V

    iput-object p2, v0, Lf0/C;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lf0/C;->M:Ljava/lang/Object;

    check-cast p1, LU4/w;

    sget-object v0, LU4/x;->L:LU4/x;

    new-instance v1, Lf0/A;

    iget-object v2, p0, Lf0/C;->N:La1/u;

    iget-object v3, p0, Lf0/C;->O:Lf0/d0;

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lf0/A;-><init>(La1/u;Lf0/d0;LB4/d;)V

    const/4 v3, 0x1

    invoke-static {p1, v4, v0, v1, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v1, Lf0/B;

    iget-object v5, p0, Lf0/C;->P:Lq0/Z;

    invoke-direct {v1, v2, v5, v4}, Lf0/B;-><init>(La1/u;Lq0/Z;LB4/d;)V

    invoke-static {p1, v4, v0, v1, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lf0/C;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lf0/C;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lf0/C;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method
