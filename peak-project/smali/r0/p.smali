.class public final Lr0/p;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:LN0/b;

.field public final b:F

.field public final c:Z

.field public d:Ljava/lang/Float;

.field public e:LN0/b;

.field public final f:LR/c;

.field public final g:LR/c;

.field public final h:LR/c;

.field public final i:LU4/l;

.field public final j:Lv0/g0;

.field public final k:Lv0/g0;


# direct methods
.method public constructor <init>(LN0/b;FZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr0/p;->a:LN0/b;

    iput p2, p0, Lr0/p;->b:F

    iput-boolean p3, p0, Lr0/p;->c:Z

    const/4 p1, 0x0

    invoke-static {p1}, LR/d;->a(F)LR/c;

    move-result-object p2

    iput-object p2, p0, Lr0/p;->f:LR/c;

    invoke-static {p1}, LR/d;->a(F)LR/c;

    move-result-object p2

    iput-object p2, p0, Lr0/p;->g:LR/c;

    invoke-static {p1}, LR/d;->a(F)LR/c;

    move-result-object p1

    iput-object p1, p0, Lr0/p;->h:LR/c;

    new-instance p1, LU4/l;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, LU4/h0;-><init>(Z)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, LU4/h0;->T(LU4/Y;)V

    iput-object p1, p0, Lr0/p;->i:LU4/l;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lr0/p;->j:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lr0/p;->k:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a(LD4/c;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p1, Lr0/i;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lr0/i;

    iget v1, v0, Lr0/i;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lr0/i;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, Lr0/i;

    invoke-direct {v0, p0, p1}, Lr0/i;-><init>(Lr0/p;LD4/c;)V

    :goto_0
    iget-object p1, v0, Lr0/i;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lr0/i;->O:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object v2, v0, Lr0/i;->L:Lr0/p;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_3
    iget-object v2, v0, Lr0/i;->L:Lr0/p;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object p0, v0, Lr0/i;->L:Lr0/p;

    iput v6, v0, Lr0/i;->O:I

    new-instance p1, Lr0/m;

    invoke-direct {p1, p0, v7}, Lr0/m;-><init>(Lr0/p;LB4/d;)V

    invoke-static {p1, v0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    goto :goto_1

    :cond_5
    move-object p1, v3

    :goto_1
    if-ne p1, v1, :cond_6

    return-object v1

    :cond_6
    move-object v2, p0

    :goto_2
    iget-object p1, v2, Lr0/p;->j:Lv0/g0;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v6}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iput-object v2, v0, Lr0/i;->L:Lr0/p;

    iput v5, v0, Lr0/i;->O:I

    :cond_7
    iget-object p1, v2, Lr0/p;->i:LU4/l;

    invoke-virtual {p1}, LU4/h0;->Q()Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, LU4/T;

    if-nez v6, :cond_9

    instance-of p1, v5, LU4/n;

    if-nez p1, :cond_8

    invoke-static {v5}, LU4/y;->w(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_3

    :cond_8
    check-cast v5, LU4/n;

    iget-object p1, v5, LU4/n;->a:Ljava/lang/Throwable;

    throw p1

    :cond_9
    invoke-virtual {p1, v5}, LU4/h0;->d0(Ljava/lang/Object;)I

    move-result v5

    if-ltz v5, :cond_7

    new-instance v5, LU4/d0;

    invoke-static {v0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v6

    invoke-direct {v5, v6, p1}, LU4/d0;-><init>(LB4/d;LU4/l;)V

    invoke-virtual {v5}, LU4/g;->p()V

    new-instance v6, LU4/H;

    const/4 v8, 0x2

    invoke-direct {v6, v8, v5}, LU4/H;-><init>(ILjava/lang/Object;)V

    const/4 v8, 0x0

    invoke-static {p1, v8, v6, v4}, LU4/y;->n(LU4/Y;ZLU4/c0;I)LU4/G;

    move-result-object p1

    new-instance v6, LU4/e;

    const/4 v8, 0x1

    invoke-direct {v6, v8, p1}, LU4/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v5, v6}, LU4/g;->t(LU4/m0;)V

    invoke-virtual {v5}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p1

    :goto_3
    if-ne p1, v1, :cond_a

    return-object v1

    :cond_a
    :goto_4
    iput-object v7, v0, Lr0/i;->L:Lr0/p;

    iput v4, v0, Lr0/i;->O:I

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lr0/o;

    invoke-direct {p1, v2, v7}, Lr0/o;-><init>(Lr0/p;LB4/d;)V

    invoke-static {p1, v0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_b

    goto :goto_5

    :cond_b
    move-object p1, v3

    :goto_5
    if-ne p1, v1, :cond_c

    return-object v1

    :cond_c
    :goto_6
    return-object v3
.end method
