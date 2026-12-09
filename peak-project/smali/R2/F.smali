.class public final LR2/F;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR2/b;

.field public final synthetic O:LR/c;


# direct methods
.method public constructor <init>(LR2/b;LR/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR2/F;->N:LR2/b;

    iput-object p2, p0, LR2/F;->O:LR/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LR2/F;

    iget-object v0, p0, LR2/F;->N:LR2/b;

    iget-object v1, p0, LR2/F;->O:LR/c;

    invoke-direct {p2, v0, v1, p1}, LR2/F;-><init>(LR2/b;LR/c;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR2/F;->M:I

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

    sget-object p1, LR2/b;->J:LR2/b;

    iget-object v1, p0, LR2/F;->N:LR2/b;

    if-eq v1, p1, :cond_2

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :cond_2
    :goto_0
    iget-object v3, p0, LR2/F;->O:LR/c;

    invoke-virtual {v3}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v1, 0x43b40000    # 360.0f

    add-float/2addr p1, v1

    new-instance v4, Ljava/lang/Float;

    invoke-direct {v4, p1}, Ljava/lang/Float;-><init>(F)V

    sget-object p1, LR/y;->b:LD/c;

    const/16 v1, 0x384

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v1, v5, p1, v6}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v5

    iput v2, p0, LR2/F;->M:I

    const/4 v7, 0x0

    const/16 v9, 0xc

    const/4 v6, 0x0

    move-object v8, p0

    invoke-static/range {v3 .. v9}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR2/F;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR2/F;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR2/F;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
