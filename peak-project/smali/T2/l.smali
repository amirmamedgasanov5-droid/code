.class public final LT2/l;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Z

.field public final synthetic O:LR/c;

.field public final synthetic P:LR/c;

.field public final synthetic Q:Lv0/Y;


# direct methods
.method public constructor <init>(ZLR/c;LR/c;Lv0/Y;LB4/d;)V
    .locals 0

    iput-boolean p1, p0, LT2/l;->N:Z

    iput-object p2, p0, LT2/l;->O:LR/c;

    iput-object p3, p0, LT2/l;->P:LR/c;

    iput-object p4, p0, LT2/l;->Q:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LT2/l;

    iget-object v4, p0, LT2/l;->Q:Lv0/Y;

    iget-boolean v1, p0, LT2/l;->N:Z

    iget-object v2, p0, LT2/l;->O:LR/c;

    iget-object v3, p0, LT2/l;->P:LR/c;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LT2/l;-><init>(ZLR/c;LR/c;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LT2/l;->M:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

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

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-boolean p1, p0, LT2/l;->N:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    new-instance v5, Ljava/lang/Float;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {v5, p1}, Ljava/lang/Float;-><init>(F)V

    const/4 p1, 0x4

    const v2, 0x3f6147ae    # 0.88f

    const/high16 v4, 0x43be0000    # 380.0f

    invoke-static {v2, v4, v1, p1}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v6

    iput v3, p0, LT2/l;->M:I

    const/4 v8, 0x0

    const/16 v10, 0xc

    iget-object v4, p0, LT2/l;->O:LR/c;

    const/4 v7, 0x0

    move-object v9, p0

    invoke-static/range {v4 .. v10}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_3
    new-instance p1, LT2/k;

    iget-object v3, p0, LT2/l;->O:LR/c;

    iget-object v4, p0, LT2/l;->P:LR/c;

    invoke-direct {p1, v3, v4, v1}, LT2/k;-><init>(LR/c;LR/c;LB4/d;)V

    iput v2, p0, LT2/l;->M:I

    invoke-static {p1, p0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_0
    sget p1, LT2/s;->c:I

    iget-object p1, p0, LT2/l;->Q:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_5
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LT2/l;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LT2/l;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LT2/l;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
