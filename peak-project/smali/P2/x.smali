.class public final LP2/x;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Ljava/util/List;

.field public final synthetic O:LR/c;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;


# direct methods
.method public constructor <init>(Ljava/util/List;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LP2/x;->N:Ljava/util/List;

    iput-object p2, p0, LP2/x;->O:LR/c;

    iput-object p3, p0, LP2/x;->P:Lv0/Y;

    iput-object p4, p0, LP2/x;->Q:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LP2/x;

    iget-object v3, p0, LP2/x;->P:Lv0/Y;

    iget-object v4, p0, LP2/x;->Q:Lv0/Y;

    iget-object v1, p0, LP2/x;->N:Ljava/util/List;

    iget-object v2, p0, LP2/x;->O:LR/c;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LP2/x;-><init>(Ljava/util/List;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    const/4 v0, 0x1

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LP2/x;->M:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz v2, :cond_2

    if-eq v2, v0, :cond_1

    if-ne v2, v4, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget p1, LP2/E;->c:I

    iget-object p1, p0, LP2/x;->P:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iget-object v5, p0, LP2/x;->N:Ljava/util/List;

    invoke-static {v5, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    iget-object v2, p0, LP2/x;->Q:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v6, v8}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v8, 0x0

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    iget-object v10, p0, LP2/x;->O:LR/c;

    if-eqz v9, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v11, v8, 0x1

    if-ltz v8, :cond_4

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    if-ltz v8, :cond_3

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    if-ge v8, v13, :cond_3

    invoke-interface {v12, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    goto :goto_1

    :cond_3
    new-instance v8, Ljava/lang/Float;

    invoke-direct {v8, v9}, Ljava/lang/Float;-><init>(F)V

    :goto_1
    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    sub-float/2addr v8, v9

    invoke-virtual {v10}, LR/c;->d()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v10

    mul-float/2addr v10, v8

    add-float/2addr v10, v9

    new-instance v8, Ljava/lang/Float;

    invoke-direct {v8, v10}, Ljava/lang/Float;-><init>(F)V

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v8, v11

    goto :goto_0

    :cond_4
    invoke-static {}, LP3/v5;->j()V

    throw v3

    :cond_5
    invoke-interface {v2, v7}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-interface {p1, v5}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/Float;

    const/4 v2, 0x0

    invoke-direct {p1, v2}, Ljava/lang/Float;-><init>(F)V

    iput v0, p0, LP2/x;->M:I

    invoke-virtual {v10, p0, p1}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    return-object v1

    :cond_6
    :goto_2
    new-instance v6, Ljava/lang/Float;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {v6, p1}, Ljava/lang/Float;-><init>(F)V

    const/4 p1, 0x4

    const v0, 0x3f59999a    # 0.85f

    const/high16 v2, 0x43820000    # 260.0f

    invoke-static {v0, v2, v3, p1}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v7

    iput v4, p0, LP2/x;->M:I

    const/4 v9, 0x0

    const/16 v11, 0xc

    iget-object v5, p0, LP2/x;->O:LR/c;

    const/4 v8, 0x0

    move-object v10, p0

    invoke-static/range {v5 .. v11}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_7

    return-object v1

    :cond_7
    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LP2/x;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LP2/x;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LP2/x;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
