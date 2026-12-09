.class public final Lb0/r;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lb0/y;

.field public final synthetic O:LR/z;

.field public final synthetic P:LR0/c;


# direct methods
.method public constructor <init>(Lb0/y;LR/z;LR0/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lb0/r;->N:Lb0/y;

    iput-object p2, p0, Lb0/r;->O:LR/z;

    iput-object p3, p0, Lb0/r;->P:LR0/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, Lb0/r;

    iget-object v0, p0, Lb0/r;->O:LR/z;

    iget-object v1, p0, Lb0/r;->P:LR0/c;

    iget-object v2, p0, Lb0/r;->N:Lb0/y;

    invoke-direct {p2, v2, v0, v1, p1}, Lb0/r;-><init>(Lb0/y;LR/z;LR0/c;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    const/4 v0, 0x1

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, Lb0/r;->M:I

    iget-object v3, p0, Lb0/r;->N:Lb0/y;

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v0, :cond_0

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    iget-object v5, v3, Lb0/y;->p:LR/c;

    new-instance v6, Ljava/lang/Float;

    const/4 p1, 0x0

    invoke-direct {v6, p1}, Ljava/lang/Float;-><init>(F)V

    iget-object v7, p0, Lb0/r;->O:LR/z;

    iget-object p1, p0, Lb0/r;->P:LR0/c;

    new-instance v9, Lb0/p;

    invoke-direct {v9, p1, v3, v0}, Lb0/p;-><init>(LR0/c;Lb0/y;I)V

    iput v0, p0, Lb0/r;->M:I

    const/4 v8, 0x0

    const/4 v11, 0x4

    move-object v10, p0

    invoke-static/range {v5 .. v11}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    iget-object p1, v3, Lb0/y;->k:Lv0/g0;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v3, v4}, Lb0/y;->e(Z)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_1
    sget v0, Lb0/y;->t:I

    invoke-virtual {v3, v4}, Lb0/y;->e(Z)V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lb0/r;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lb0/r;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lb0/r;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
