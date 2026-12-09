.class public final LV2/f1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;

.field public final synthetic O:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/f1;->N:LR/c;

    iput-object p2, p0, LV2/f1;->O:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LV2/f1;

    iget-object v0, p0, LV2/f1;->N:LR/c;

    iget-object v1, p0, LV2/f1;->O:Lv0/Y;

    invoke-direct {p2, v0, v1, p1}, LV2/f1;-><init>(LR/c;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/f1;->M:I

    iget-object v2, p0, LV2/f1;->O:Lv0/Y;

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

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

    sget p1, LV2/s1;->d:I

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LN0/b;

    if-eqz p1, :cond_5

    new-instance p1, Ljava/lang/Float;

    const/4 v1, 0x0

    invoke-direct {p1, v1}, Ljava/lang/Float;-><init>(F)V

    iput v3, p0, LV2/f1;->M:I

    iget-object v1, p0, LV2/f1;->N:LR/c;

    invoke-virtual {v1, p0, p1}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    new-instance v6, Ljava/lang/Float;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {v6, p1}, Ljava/lang/Float;-><init>(F)V

    sget-object p1, LR/y;->a:LR/u;

    const/16 v1, 0x226

    const/4 v3, 0x0

    invoke-static {v1, v3, p1, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v7

    iput v4, p0, LV2/f1;->M:I

    const/4 v9, 0x0

    const/16 v11, 0xc

    iget-object v5, p0, LV2/f1;->N:LR/c;

    const/4 v8, 0x0

    move-object v10, p0

    invoke-static/range {v5 .. v11}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget p1, LV2/s1;->d:I

    const/4 p1, 0x0

    invoke-interface {v2, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/f1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/f1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/f1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
