.class public final Lb0/P;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lo0/p;


# direct methods
.method public constructor <init>(Lo0/p;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lb0/P;->N:Lo0/p;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, Lb0/P;

    iget-object v0, p0, Lb0/P;->N:Lo0/p;

    invoke-direct {p2, v0, p1}, Lb0/P;-><init>(Lo0/p;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lb0/P;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lb0/P;->N:Lo0/p;

    iget-object p1, p1, Lo0/p;->K:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, LR/m;

    new-instance v4, Ljava/lang/Float;

    const/4 p1, 0x0

    invoke-direct {v4, p1}, Ljava/lang/Float;-><init>(F)V

    new-instance v1, Ljava/lang/Float;

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-direct {v1, v5}, Ljava/lang/Float;-><init>(F)V

    const/high16 v5, 0x43c80000    # 400.0f

    invoke-static {p1, v5, v1, v2}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    iput v2, p0, Lb0/P;->M:I

    new-instance v7, LN2/p;

    const/16 p1, 0xe

    invoke-direct {v7, p1}, LN2/p;-><init>(I)V

    const/4 v6, 0x1

    move-object v8, p0

    invoke-static/range {v3 .. v8}, LR/d;->f(LR/m;Ljava/lang/Float;LR/l;ZLK4/c;LD4/j;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lb0/P;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lb0/P;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lb0/P;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
