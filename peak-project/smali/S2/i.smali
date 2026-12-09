.class public final LS2/i;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:LS2/b;

.field public N:Lkotlin/jvm/internal/t;

.field public O:I

.field public final synthetic P:Landroid/content/Context;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/d0;

.field public final synthetic S:Lv0/e0;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lv0/Y;Lv0/d0;Lv0/e0;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LS2/i;->P:Landroid/content/Context;

    iput-object p2, p0, LS2/i;->Q:Lv0/Y;

    iput-object p3, p0, LS2/i;->R:Lv0/d0;

    iput-object p4, p0, LS2/i;->S:Lv0/e0;

    iput-object p5, p0, LS2/i;->T:Lv0/Y;

    iput-object p6, p0, LS2/i;->U:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 8

    new-instance p2, LS2/i;

    iget-object v5, p0, LS2/i;->T:Lv0/Y;

    iget-object v6, p0, LS2/i;->U:Lv0/Y;

    iget-object v1, p0, LS2/i;->P:Landroid/content/Context;

    iget-object v2, p0, LS2/i;->Q:Lv0/Y;

    iget-object v3, p0, LS2/i;->R:Lv0/d0;

    iget-object v4, p0, LS2/i;->S:Lv0/e0;

    move-object v0, p2

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, LS2/i;-><init>(Landroid/content/Context;Lv0/Y;Lv0/d0;Lv0/e0;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    const/4 v1, 0x2

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v0, LS2/i;->O:I

    sget-object v4, Lx4/n;->a:Lx4/n;

    iget-object v5, v0, LS2/i;->R:Lv0/d0;

    const/4 v6, 0x1

    if-eqz v3, :cond_1

    if-ne v3, v6, :cond_0

    iget-object v3, v0, LS2/i;->N:Lkotlin/jvm/internal/t;

    iget-object v7, v0, LS2/i;->M:LS2/b;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object v3, LS2/k;->c:Le0/c;

    iget-object v3, v0, LS2/i;->Q:Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LS2/b;

    if-nez v3, :cond_2

    return-object v4

    :cond_2
    invoke-virtual {v5}, Lv0/d0;->h()I

    move-result v7

    if-eq v7, v6, :cond_3

    return-object v4

    :cond_3
    new-instance v7, Lkotlin/jvm/internal/t;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    move-object/from16 v20, v7

    move-object v7, v3

    move-object/from16 v3, v20

    :cond_4
    :goto_0
    iget-boolean v8, v7, LS2/b;->o:Z

    if-nez v8, :cond_5

    new-instance v8, LE0/f;

    iget-object v9, v0, LS2/i;->S:Lv0/e0;

    invoke-direct {v8, v3, v7, v9, v1}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v7, v0, LS2/i;->M:LS2/b;

    iput-object v3, v0, LS2/i;->N:Lkotlin/jvm/internal/t;

    iput v6, v0, LS2/i;->O:I

    iget-object v9, v0, LD4/c;->J:LB4/i;

    invoke-static {v9}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v9}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v9

    invoke-interface {v9, v8, v0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_4

    return-object v2

    :cond_5
    iget v2, v7, LS2/b;->l:I

    iget v3, v7, LS2/b;->j:F

    float-to-int v10, v3

    div-int/lit16 v3, v10, 0xfa

    add-int v11, v3, v2

    sget-object v2, LS2/k;->c:Le0/c;

    iget-object v2, v0, LS2/i;->T:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LS2/p;

    iget v3, v3, LS2/p;->b:I

    if-le v10, v3, :cond_6

    :goto_1
    move v9, v6

    goto :goto_2

    :cond_6
    const/4 v6, 0x0

    goto :goto_1

    :goto_2
    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, LS2/p;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LS2/p;

    iget v3, v3, LS2/p;->a:I

    add-int v13, v3, v11

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LS2/p;

    iget v3, v3, LS2/p;->b:I

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v14

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x3c

    invoke-static/range {v12 .. v19}, LS2/p;->a(LS2/p;IIIIIII)LS2/p;

    move-result-object v3

    invoke-interface {v2, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/p;

    iget-object v3, v0, LS2/i;->P:Landroid/content/Context;

    invoke-virtual {v2, v3}, LS2/p;->b(Landroid/content/Context;)V

    new-instance v2, LS2/t;

    iget v12, v7, LS2/b;->l:I

    iget v13, v7, LS2/b;->m:I

    move-object v8, v2

    invoke-direct/range {v8 .. v13}, LS2/t;-><init>(ZIIII)V

    iget-object v3, v0, LS2/i;->U:Lv0/Y;

    invoke-interface {v3, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v5, v1}, Lv0/d0;->i(I)V

    return-object v4
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LS2/i;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LS2/i;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LS2/i;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
