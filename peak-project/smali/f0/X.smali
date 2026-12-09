.class public final Lf0/X;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:La1/u;

.field public final synthetic O:Lf0/d0;


# direct methods
.method public constructor <init>(La1/u;Lf0/d0;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/X;->N:La1/u;

    iput-object p2, p0, Lf0/X;->O:Lf0/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lf0/X;

    iget-object v0, p0, Lf0/X;->N:La1/u;

    iget-object v1, p0, Lf0/X;->O:Lf0/d0;

    invoke-direct {p2, v0, v1, p1}, Lf0/X;-><init>(La1/u;Lf0/d0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    const/16 v1, 0x9

    const/4 v2, 0x0

    const/4 v3, 0x1

    sget-object v4, LC4/a;->I:LC4/a;

    iget v5, v0, Lf0/X;->M:I

    sget-object v6, Lx4/n;->a:Lx4/n;

    if-eqz v5, :cond_1

    if-ne v5, v3, :cond_0

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v3, v0, Lf0/X;->M:I

    new-instance v5, Lf0/U;

    iget-object v7, v0, Lf0/X;->O:Lf0/d0;

    invoke-direct {v5, v7, v2}, Lf0/U;-><init>(Lf0/d0;I)V

    new-instance v8, Lf0/V;

    invoke-direct {v8, v7, v2}, Lf0/V;-><init>(Lf0/d0;I)V

    new-instance v15, Lf0/V;

    invoke-direct {v15, v7, v3}, Lf0/V;-><init>(Lf0/d0;I)V

    new-instance v14, LE0/a;

    invoke-direct {v14, v1, v7}, LE0/a;-><init>(ILjava/lang/Object;)V

    new-instance v13, LL2/r;

    invoke-direct {v13, v3, v5}, LL2/r;-><init>(ILjava/lang/Object;)V

    new-instance v2, LE0/e;

    invoke-direct {v2, v1, v8}, LE0/e;-><init>(ILjava/lang/Object;)V

    new-instance v10, LU2/b;

    const/16 v1, 0xe

    invoke-direct {v10, v1}, LU2/b;-><init>(I)V

    sget v1, LV/K;->a:F

    new-instance v11, Lkotlin/jvm/internal/t;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    new-instance v1, LV/D;

    const/16 v17, 0x0

    const/4 v12, 0x0

    move-object v9, v1

    move-object/from16 v16, v2

    invoke-direct/range {v9 .. v17}, LV/D;-><init>(LK4/a;Lkotlin/jvm/internal/t;LV/v0;LK4/f;LK4/e;LK4/a;LK4/c;LB4/d;)V

    iget-object v2, v0, Lf0/X;->N:La1/u;

    invoke-static {v2, v1, v0}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_2

    goto :goto_0

    :cond_2
    move-object v1, v6

    :goto_0
    if-ne v1, v4, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, v6

    :goto_1
    if-ne v1, v4, :cond_4

    goto :goto_2

    :cond_4
    move-object v1, v6

    :goto_2
    if-ne v1, v4, :cond_5

    return-object v4

    :cond_5
    :goto_3
    return-object v6
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lf0/X;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lf0/X;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lf0/X;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
