.class public final Ls0/e;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;

.field public final synthetic O:F

.field public final synthetic P:Z

.field public final synthetic Q:LW/h;


# direct methods
.method public constructor <init>(LR/c;FZLs0/w;LW/h;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ls0/e;->N:LR/c;

    iput p2, p0, Ls0/e;->O:F

    iput-boolean p3, p0, Ls0/e;->P:Z

    iput-object p5, p0, Ls0/e;->Q:LW/h;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance p2, Ls0/e;

    const/4 v4, 0x0

    iget-object v5, p0, Ls0/e;->Q:LW/h;

    iget-object v1, p0, Ls0/e;->N:LR/c;

    iget v2, p0, Ls0/e;->O:F

    iget-boolean v3, p0, Ls0/e;->P:Z

    move-object v0, p2

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Ls0/e;-><init>(LR/c;FZLs0/w;LW/h;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    const/4 v0, 0x0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, Ls0/e;->M:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Ls0/e;->N:LR/c;

    iget-object v2, p1, LR/c;->e:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/f;

    iget v2, v2, LD1/f;->I:F

    iget v6, p0, Ls0/e;->O:F

    invoke-static {v2, v6}, LD1/f;->a(FF)Z

    move-result v2

    if-nez v2, :cond_11

    iget-boolean v2, p0, Ls0/e;->P:Z

    if-nez v2, :cond_3

    new-instance v0, LD1/f;

    invoke-direct {v0, v6}, LD1/f;-><init>(F)V

    iput v5, p0, Ls0/e;->M:I

    invoke-virtual {p1, p0, v0}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_11

    return-object v1

    :cond_3
    iget-object p1, p1, LR/c;->e:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD1/f;

    iget p1, p1, LD1/f;->I:F

    invoke-static {p1, v0}, LD1/f;->a(FF)Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_4

    new-instance p1, LW/k;

    const-wide/16 v7, 0x0

    invoke-direct {p1, v7, v8}, LW/k;-><init>(J)V

    goto :goto_1

    :cond_4
    invoke-static {p1, v0}, LD1/f;->a(FF)Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance p1, LW/f;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    goto :goto_1

    :cond_5
    invoke-static {p1, v0}, LD1/f;->a(FF)Z

    move-result p1

    if-eqz p1, :cond_6

    new-instance p1, LW/d;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    goto :goto_1

    :cond_6
    move-object p1, v5

    :goto_1
    iput v4, p0, Ls0/e;->M:I

    sget-object v0, Lt0/e;->a:LR/D0;

    iget-object v0, p0, Ls0/e;->Q:LW/h;

    if-eqz v0, :cond_b

    instance-of p1, v0, LW/k;

    sget-object v2, Lt0/e;->a:LR/D0;

    if-eqz p1, :cond_7

    :goto_2
    move-object v5, v2

    goto :goto_3

    :cond_7
    instance-of p1, v0, LW/b;

    if-eqz p1, :cond_8

    goto :goto_2

    :cond_8
    instance-of p1, v0, LW/f;

    if-eqz p1, :cond_9

    goto :goto_2

    :cond_9
    instance-of p1, v0, LW/d;

    if-eqz p1, :cond_a

    goto :goto_2

    :cond_a
    :goto_3
    move-object v9, v5

    goto :goto_5

    :cond_b
    if-eqz p1, :cond_a

    instance-of v0, p1, LW/k;

    sget-object v2, Lt0/e;->b:LR/D0;

    if-eqz v0, :cond_c

    :goto_4
    goto :goto_2

    :cond_c
    instance-of v0, p1, LW/b;

    if-eqz v0, :cond_d

    goto :goto_4

    :cond_d
    instance-of v0, p1, LW/f;

    if-eqz v0, :cond_e

    sget-object v5, Lt0/e;->c:LR/D0;

    goto :goto_3

    :cond_e
    instance-of p1, p1, LW/d;

    if-eqz p1, :cond_a

    goto :goto_4

    :goto_5
    iget-object v7, p0, Ls0/e;->N:LR/c;

    if-eqz v9, :cond_10

    new-instance v8, LD1/f;

    invoke-direct {v8, v6}, LD1/f;-><init>(F)V

    const/4 v11, 0x0

    const/16 v13, 0xc

    const/4 v10, 0x0

    move-object v12, p0

    invoke-static/range {v7 .. v13}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_f

    goto :goto_6

    :cond_f
    move-object p1, v3

    goto :goto_6

    :cond_10
    new-instance p1, LD1/f;

    invoke-direct {p1, v6}, LD1/f;-><init>(F)V

    invoke-virtual {v7, p0, p1}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_f

    :goto_6
    if-ne p1, v1, :cond_11

    return-object v1

    :cond_11
    :goto_7
    return-object v3
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ls0/e;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ls0/e;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ls0/e;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
