.class public final LR2/m;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LL2/j;

.field public final synthetic O:Z

.field public final synthetic P:LU4/w;

.field public final synthetic Q:Z

.field public final synthetic R:LR/c;

.field public final synthetic S:F

.field public final synthetic T:Lv0/d0;

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:LR/c;

.field public final synthetic W:LR/c;


# direct methods
.method public constructor <init>(LL2/j;ZLU4/w;ZLR/c;FLv0/d0;Lv0/Y;LR/c;LR/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR2/m;->N:LL2/j;

    iput-boolean p2, p0, LR2/m;->O:Z

    iput-object p3, p0, LR2/m;->P:LU4/w;

    iput-boolean p4, p0, LR2/m;->Q:Z

    iput-object p5, p0, LR2/m;->R:LR/c;

    iput p6, p0, LR2/m;->S:F

    iput-object p7, p0, LR2/m;->T:Lv0/d0;

    iput-object p8, p0, LR2/m;->U:Lv0/Y;

    iput-object p9, p0, LR2/m;->V:LR/c;

    iput-object p10, p0, LR2/m;->W:LR/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p11}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 12

    new-instance p2, LR2/m;

    iget-object v9, p0, LR2/m;->V:LR/c;

    iget-object v10, p0, LR2/m;->W:LR/c;

    iget-object v1, p0, LR2/m;->N:LL2/j;

    iget-boolean v2, p0, LR2/m;->O:Z

    iget-object v3, p0, LR2/m;->P:LU4/w;

    iget-boolean v4, p0, LR2/m;->Q:Z

    iget-object v5, p0, LR2/m;->R:LR/c;

    iget v6, p0, LR2/m;->S:F

    iget-object v7, p0, LR2/m;->T:Lv0/d0;

    iget-object v8, p0, LR2/m;->U:Lv0/Y;

    move-object v0, p2

    move-object v11, p1

    invoke-direct/range {v0 .. v11}, LR2/m;-><init>(LL2/j;ZLU4/w;ZLR/c;FLv0/d0;Lv0/Y;LR/c;LR/c;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR2/m;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    iget-object v3, p0, LR2/m;->U:Lv0/Y;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v5, :cond_1

    if-ne v1, v4, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, LR2/q;->a:LS4/i;

    iget-object p1, p0, LR2/m;->T:Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result p1

    if-nez p1, :cond_3

    return-object v2

    :cond_3
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object p1, p0, LR2/m;->N:LL2/j;

    invoke-virtual {p1}, LL2/j;->e()V

    iget-object p1, p0, LR2/m;->P:LU4/w;

    const/4 v1, 0x3

    const/4 v6, 0x0

    iget-boolean v7, p0, LR2/m;->O:Z

    iget v8, p0, LR2/m;->S:F

    if-nez v7, :cond_4

    new-instance v7, LR2/k;

    iget-object v9, p0, LR2/m;->V:LR/c;

    invoke-direct {v7, v9, v8, v6}, LR2/k;-><init>(LR/c;FLB4/d;)V

    invoke-static {p1, v6, v6, v7, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_4
    iget-boolean v7, p0, LR2/m;->Q:Z

    if-nez v7, :cond_5

    new-instance v7, LR2/l;

    iget-object v9, p0, LR2/m;->W:LR/c;

    invoke-direct {v7, v9, v8, v6}, LR2/l;-><init>(LR/c;FLB4/d;)V

    invoke-static {p1, v6, v6, v7, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_5
    iput v5, p0, LR2/m;->M:I

    iget-object p1, p0, LR2/m;->R:LR/c;

    invoke-static {p1, v8, p0}, LR2/q;->d(LR/c;FLD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_0
    iput v4, p0, LR2/m;->M:I

    const-wide/16 v4, 0x898

    invoke-static {v4, v5, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_7
    :goto_1
    sget-object p1, LR2/q;->a:LS4/i;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v3, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR2/m;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR2/m;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR2/m;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
