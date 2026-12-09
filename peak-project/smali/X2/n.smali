.class public final LX2/n;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public N:I

.field public final synthetic O:LL2/j;

.field public final synthetic P:Ljava/util/ArrayList;

.field public final synthetic Q:Ljava/util/ArrayList;

.field public final synthetic R:LX2/c;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;Ljava/util/ArrayList;Ljava/util/ArrayList;LX2/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/n;->O:LL2/j;

    iput-object p2, p0, LX2/n;->P:Ljava/util/ArrayList;

    iput-object p3, p0, LX2/n;->Q:Ljava/util/ArrayList;

    iput-object p4, p0, LX2/n;->R:LX2/c;

    iput-object p5, p0, LX2/n;->S:Lv0/Y;

    iput-object p6, p0, LX2/n;->T:Lv0/Y;

    iput-object p7, p0, LX2/n;->U:Lv0/Y;

    iput-object p8, p0, LX2/n;->V:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 10

    new-instance p2, LX2/n;

    iget-object v7, p0, LX2/n;->U:Lv0/Y;

    iget-object v8, p0, LX2/n;->V:Lv0/Y;

    iget-object v1, p0, LX2/n;->O:LL2/j;

    iget-object v2, p0, LX2/n;->P:Ljava/util/ArrayList;

    iget-object v3, p0, LX2/n;->Q:Ljava/util/ArrayList;

    iget-object v4, p0, LX2/n;->R:LX2/c;

    iget-object v5, p0, LX2/n;->S:Lv0/Y;

    iget-object v6, p0, LX2/n;->T:Lv0/Y;

    move-object v0, p2

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, LX2/n;-><init>(LL2/j;Ljava/util/ArrayList;Ljava/util/ArrayList;LX2/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    const/4 v0, 0x1

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LX2/n;->N:I

    iget-object v3, p0, LX2/n;->S:Lv0/Y;

    iget-object v4, p0, LX2/n;->R:LX2/c;

    iget-object v5, p0, LX2/n;->Q:Ljava/util/ArrayList;

    iget-object v6, p0, LX2/n;->P:Ljava/util/ArrayList;

    const-wide/16 v7, 0x3e8

    const/4 v9, 0x3

    iget-object v10, p0, LX2/n;->O:LL2/j;

    const/4 v11, 0x2

    if-eqz v2, :cond_2

    if-eq v2, v0, :cond_1

    if-ne v2, v11, :cond_0

    iget v2, p0, LX2/n;->M:I

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget v2, p0, LX2/n;->M:I

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p1, LX2/q;->a:Ljava/util/List;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_5

    :goto_0
    if-lez v9, :cond_4

    sget-object p1, LX2/q;->a:Ljava/util/List;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v2, p0, LX2/n;->T:Lv0/Y;

    invoke-interface {v2, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v10}, LL2/j;->d()V

    iput v9, p0, LX2/n;->M:I

    iput v0, p0, LX2/n;->N:I

    invoke-static {v7, v8, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    move v2, v9

    :goto_1
    add-int/lit8 v9, v2, -0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v10}, LL2/j;->f()V

    invoke-virtual {v4}, LX2/c;->a()V

    sget-object p1, LX2/q;->a:Ljava/util/List;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v3, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_5
    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v11, :cond_d

    const/16 p1, 0x8

    move v2, p1

    :goto_2
    if-lez v2, :cond_7

    sget-object p1, LX2/q;->a:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v12, p0, LX2/n;->U:Lv0/Y;

    invoke-interface {v12, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iput v2, p0, LX2/n;->M:I

    iput v11, p0, LX2/n;->N:I

    invoke-static {v7, v8, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    :cond_7
    invoke-virtual {v4}, LX2/c;->b()V

    invoke-virtual {v10}, LL2/j;->f()V

    const-string p1, "ts"

    invoke-static {v6, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "pks"

    invoke-static {v5, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result p1

    const/16 v1, 0x32

    const/4 v2, 0x0

    if-ge p1, v1, :cond_8

    goto/16 :goto_5

    :cond_8
    sget-object p1, LA4/b;->K:LA4/b;

    invoke-static {v5, p1}, Ly4/l;->I(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x5

    const/16 v4, 0x50

    div-int/2addr v1, v4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v0

    if-le v1, v7, :cond_9

    move v1, v7

    :cond_9
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v7, p1, v1

    if-gez v7, :cond_a

    goto :goto_5

    :cond_a
    invoke-static {v6}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-static {v6}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    sub-float/2addr v7, v2

    invoke-static {v7, v1}, LO3/y3;->a(FF)F

    move-result v1

    new-array v4, v4, [F

    invoke-interface {v6}, Ljava/util/Collection;->size()I

    move-result v7

    const/4 v8, 0x0

    move v10, v8

    :goto_4
    if-ge v10, v7, :cond_c

    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    sub-float/2addr v11, v2

    div-float/2addr v11, v1

    const/16 v12, 0x4f

    int-to-float v13, v12

    mul-float/2addr v11, v13

    float-to-int v11, v11

    invoke-static {v11, v8, v12}, LO3/y3;->e(III)I

    move-result v11

    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    aget v13, v4, v11

    cmpl-float v12, v12, v13

    if-lez v12, :cond_b

    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    aput v12, v4, v11

    :cond_b
    add-int/2addr v10, v0

    goto :goto_4

    :cond_c
    new-instance v2, LX2/H;

    invoke-direct {v2, p1, v4}, LX2/H;-><init>(F[F)V

    :goto_5
    sget-object p1, LX2/q;->a:Ljava/util/List;

    iget-object p1, p0, LX2/n;->V:Lv0/Y;

    invoke-interface {p1, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v3, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_d
    :goto_6
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/n;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/n;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/n;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
