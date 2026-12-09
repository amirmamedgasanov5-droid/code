.class public final LT2/k;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LR/c;

.field public final synthetic O:LR/c;


# direct methods
.method public constructor <init>(LR/c;LR/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LT2/k;->N:LR/c;

    iput-object p2, p0, LT2/k;->O:LR/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LT2/k;

    iget-object v1, p0, LT2/k;->N:LR/c;

    iget-object v2, p0, LT2/k;->O:LR/c;

    invoke-direct {v0, v1, v2, p1}, LT2/k;-><init>(LR/c;LR/c;LB4/d;)V

    iput-object p2, v0, LT2/k;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LT2/k;->M:Ljava/lang/Object;

    check-cast v0, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, LT2/i;

    iget-object v1, p0, LT2/k;->N:LR/c;

    const/4 v2, 0x0

    invoke-direct {p1, v1, v2}, LT2/i;-><init>(LR/c;LB4/d;)V

    const/4 v1, 0x3

    invoke-static {v0, v2, v2, p1, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance p1, LT2/j;

    iget-object v3, p0, LT2/k;->O:LR/c;

    invoke-direct {p1, v3, v2}, LT2/j;-><init>(LR/c;LB4/d;)V

    invoke-static {v0, v2, v2, p1, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LT2/k;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LT2/k;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LT2/k;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
