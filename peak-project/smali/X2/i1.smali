.class public final LX2/i1;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:LU4/o0;

.field public L:I

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LL2/j;

.field public final synthetic O:LU4/w;

.field public final synthetic P:LR/c;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/i1;->N:LL2/j;

    iput-object p2, p0, LX2/i1;->O:LU4/w;

    iput-object p3, p0, LX2/i1;->P:LR/c;

    iput-object p4, p0, LX2/i1;->Q:Lv0/Y;

    iput-object p5, p0, LX2/i1;->R:Lv0/Y;

    iput-object p6, p0, LX2/i1;->S:Lv0/Y;

    invoke-direct {p0, p7}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 9

    new-instance v8, LX2/i1;

    iget-object v6, p0, LX2/i1;->S:Lv0/Y;

    iget-object v4, p0, LX2/i1;->Q:Lv0/Y;

    iget-object v1, p0, LX2/i1;->N:LL2/j;

    iget-object v2, p0, LX2/i1;->O:LU4/w;

    iget-object v3, p0, LX2/i1;->P:LR/c;

    iget-object v5, p0, LX2/i1;->R:Lv0/Y;

    move-object v0, v8

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, LX2/i1;-><init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    iput-object p2, v8, LX2/i1;->M:Ljava/lang/Object;

    return-object v8
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, LX2/i1;->M:Ljava/lang/Object;

    check-cast v1, La1/F;

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v0, LX2/i1;->L:I

    iget-object v4, v0, LX2/i1;->Q:Lv0/Y;

    sget-object v5, Lx4/n;->a:Lx4/n;

    iget-object v6, v0, LX2/i1;->O:LU4/w;

    sget-object v7, La1/k;->J:La1/k;

    const/4 v8, 0x2

    const/4 v9, 0x3

    const/4 v10, 0x0

    iget-object v11, v0, LX2/i1;->R:Lv0/Y;

    const/4 v12, 0x4

    iget-object v13, v0, LX2/i1;->P:LR/c;

    const/4 v14, 0x1

    if-eqz v3, :cond_4

    if-eq v3, v14, :cond_3

    if-eq v3, v8, :cond_2

    if-eq v3, v9, :cond_1

    if-ne v3, v12, :cond_0

    iget-object v1, v0, LX2/i1;->K:LU4/o0;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    goto :goto_2

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v1, v0, LX2/i1;->M:Ljava/lang/Object;

    iput v14, v0, LX2/i1;->L:I

    invoke-static {v1, v0, v8}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_5

    return-object v2

    :cond_5
    :goto_0
    sget v3, LX2/r1;->b:I

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_7

    iput-object v10, v0, LX2/i1;->M:Ljava/lang/Object;

    iput v8, v0, LX2/i1;->L:I

    invoke-static {v1, v7, v0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_6

    return-object v2

    :cond_6
    :goto_1
    return-object v5

    :cond_7
    new-instance v3, LX2/g1;

    invoke-direct {v3, v10}, LD4/i;-><init>(LB4/d;)V

    iput-object v1, v0, LX2/i1;->M:Ljava/lang/Object;

    iput v9, v0, LX2/i1;->L:I

    const-wide/16 v14, 0x96

    invoke-virtual {v1, v14, v15, v3, v0}, La1/F;->O(JLK4/e;LD4/a;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_8

    return-object v2

    :cond_8
    :goto_2
    check-cast v3, La1/r;

    if-nez v3, :cond_c

    sget v3, LX2/r1;->b:I

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_9

    goto :goto_4

    :cond_9
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v11, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v3, v0, LX2/i1;->N:LL2/j;

    invoke-virtual {v3}, LL2/j;->b()V

    new-instance v4, LX2/h1;

    iget-object v8, v0, LX2/i1;->S:Lv0/Y;

    invoke-direct {v4, v13, v3, v8, v10}, LX2/h1;-><init>(LR/c;LL2/j;Lv0/Y;LB4/d;)V

    invoke-static {v6, v10, v10, v4, v9}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v3

    iput-object v10, v0, LX2/i1;->M:Ljava/lang/Object;

    iput-object v3, v0, LX2/i1;->K:LU4/o0;

    iput v12, v0, LX2/i1;->L:I

    invoke-static {v1, v7, v0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_a

    return-object v2

    :cond_a
    move-object v1, v3

    :goto_3
    invoke-virtual {v13}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_b

    invoke-interface {v1, v10}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    new-instance v1, LX2/f1;

    invoke-direct {v1, v13, v10}, LX2/f1;-><init>(LR/c;LB4/d;)V

    invoke-static {v6, v10, v10, v1, v9}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_b
    sget v1, LX2/r1;->b:I

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v11, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_c
    :goto_4
    return-object v5
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/i1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/i1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/i1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
