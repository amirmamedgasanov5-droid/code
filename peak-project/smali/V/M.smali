.class public final LV/M;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:La1/u;

.field public final synthetic P:LV/T;

.field public final synthetic Q:LA1/a;

.field public final synthetic R:LE0/f;

.field public final synthetic S:LV/L;

.field public final synthetic T:LV/L;

.field public final synthetic U:LP2/v;


# direct methods
.method public constructor <init>(La1/u;LV/T;LA1/a;LE0/f;LV/L;LV/L;LP2/v;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/M;->O:La1/u;

    iput-object p2, p0, LV/M;->P:LV/T;

    iput-object p3, p0, LV/M;->Q:LA1/a;

    iput-object p4, p0, LV/M;->R:LE0/f;

    iput-object p5, p0, LV/M;->S:LV/L;

    iput-object p6, p0, LV/M;->T:LV/L;

    iput-object p7, p0, LV/M;->U:LP2/v;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 10

    new-instance v9, LV/M;

    iget-object v6, p0, LV/M;->T:LV/L;

    iget-object v7, p0, LV/M;->U:LP2/v;

    iget-object v3, p0, LV/M;->Q:LA1/a;

    iget-object v4, p0, LV/M;->R:LE0/f;

    iget-object v5, p0, LV/M;->S:LV/L;

    iget-object v1, p0, LV/M;->O:La1/u;

    iget-object v2, p0, LV/M;->P:LV/T;

    move-object v0, v9

    move-object v8, p1

    invoke-direct/range {v0 .. v8}, LV/M;-><init>(La1/u;LV/T;LA1/a;LE0/f;LV/L;LV/L;LP2/v;LB4/d;)V

    iput-object p2, v9, LV/M;->N:Ljava/lang/Object;

    return-object v9
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v1, p0

    sget-object v0, LC4/a;->I:LC4/a;

    iget v2, v1, LV/M;->M:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    iget-object v4, v1, LV/M;->P:LV/T;

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v5, :cond_0

    iget-object v0, v1, LV/M;->N:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, LU4/w;

    :try_start_0
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v1, LV/M;->N:Ljava/lang/Object;

    check-cast v2, LU4/w;

    :try_start_1
    iget-object v6, v1, LV/M;->O:La1/u;

    iget-object v10, v4, LV/T;->Y:LV/v0;

    iget-object v11, v1, LV/M;->Q:LA1/a;

    iget-object v14, v1, LV/M;->R:LE0/f;

    iget-object v13, v1, LV/M;->S:LV/L;

    iget-object v8, v1, LV/M;->T:LV/L;

    iget-object v12, v1, LV/M;->U:LP2/v;

    iput-object v2, v1, LV/M;->N:Ljava/lang/Object;

    iput v5, v1, LV/M;->M:I

    sget v5, LV/K;->a:F

    new-instance v9, Lkotlin/jvm/internal/t;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    new-instance v5, LV/D;

    const/4 v15, 0x0

    move-object v7, v5

    invoke-direct/range {v7 .. v15}, LV/D;-><init>(LK4/a;Lkotlin/jvm/internal/t;LV/v0;LK4/f;LK4/e;LK4/a;LK4/c;LB4/d;)V

    invoke-static {v6, v5, v1}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    if-ne v2, v0, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, v3

    :goto_0
    if-ne v2, v0, :cond_4

    return-object v0

    :goto_1
    iget-object v4, v4, LV/T;->c0:LW4/c;

    if-eqz v4, :cond_3

    sget-object v5, LV/s;->a:LV/s;

    invoke-interface {v4, v5}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-static {v2}, LU4/y;->p(LU4/w;)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    :goto_2
    return-object v3

    :cond_5
    throw v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/M;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/M;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/M;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
