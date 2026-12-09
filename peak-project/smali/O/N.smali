.class public final LO/N;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:LB0/c;

.field public L:LO/O;

.field public M:[J

.field public N:I

.field public O:I

.field public P:I

.field public Q:I

.field public R:J

.field public S:I

.field public synthetic T:Ljava/lang/Object;

.field public final synthetic U:LO/O;

.field public final synthetic V:LB0/c;


# direct methods
.method public constructor <init>(LO/O;LB0/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LO/N;->U:LO/O;

    iput-object p2, p0, LO/N;->V:LB0/c;

    invoke-direct {p0, p3}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LO/N;

    iget-object v1, p0, LO/N;->U:LO/O;

    iget-object v2, p0, LO/N;->V:LB0/c;

    invoke-direct {v0, v1, v2, p1}, LO/N;-><init>(LO/O;LB0/c;LB4/d;)V

    iput-object p2, v0, LO/N;->T:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LO/N;->S:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/16 v5, 0x8

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget v2, v0, LO/N;->Q:I

    iget v6, v0, LO/N;->P:I

    iget-wide v7, v0, LO/N;->R:J

    iget v9, v0, LO/N;->O:I

    iget v10, v0, LO/N;->N:I

    iget-object v11, v0, LO/N;->M:[J

    iget-object v12, v0, LO/N;->L:LO/O;

    iget-object v13, v0, LO/N;->K:LB0/c;

    iget-object v14, v0, LO/N;->T:Ljava/lang/Object;

    check-cast v14, LR4/h;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v0, LO/N;->T:Ljava/lang/Object;

    check-cast v2, LR4/h;

    iget-object v6, v0, LO/N;->U:LO/O;

    iget-object v7, v6, LO/O;->J:LO/M;

    iget-object v7, v7, LO/M;->a:[J

    array-length v8, v7

    add-int/lit8 v8, v8, -0x2

    if-ltz v8, :cond_5

    iget-object v9, v0, LO/N;->V:LB0/c;

    move v10, v4

    :goto_0
    aget-wide v11, v7, v10

    not-long v13, v11

    const/4 v15, 0x7

    shl-long/2addr v13, v15

    and-long/2addr v13, v11

    const-wide v15, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v13, v15

    cmp-long v13, v13, v15

    if-eqz v13, :cond_4

    sub-int v13, v10, v8

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    rsub-int/lit8 v13, v13, 0x8

    move-object v14, v2

    move v2, v4

    move-wide/from16 v19, v11

    move-object v12, v6

    move-object v11, v7

    move v6, v13

    move-object v13, v9

    move v9, v10

    move v10, v8

    move-wide/from16 v7, v19

    :goto_1
    if-ge v2, v6, :cond_3

    const-wide/16 v15, 0xff

    and-long/2addr v15, v7

    const-wide/16 v17, 0x80

    cmp-long v15, v15, v17

    if-gez v15, :cond_2

    shl-int/lit8 v4, v9, 0x3

    add-int/2addr v4, v2

    iput v4, v13, LB0/c;->J:I

    iget-object v5, v12, LO/O;->J:LO/M;

    iget-object v5, v5, LO/M;->b:[Ljava/lang/Object;

    aget-object v4, v5, v4

    iput-object v14, v0, LO/N;->T:Ljava/lang/Object;

    iput-object v13, v0, LO/N;->K:LB0/c;

    iput-object v12, v0, LO/N;->L:LO/O;

    iput-object v11, v0, LO/N;->M:[J

    iput v10, v0, LO/N;->N:I

    iput v9, v0, LO/N;->O:I

    iput-wide v7, v0, LO/N;->R:J

    iput v6, v0, LO/N;->P:I

    iput v2, v0, LO/N;->Q:I

    iput v3, v0, LO/N;->S:I

    invoke-virtual {v14, v0, v4}, LR4/h;->b(LB4/d;Ljava/lang/Object;)V

    return-object v1

    :cond_2
    :goto_2
    shr-long/2addr v7, v5

    add-int/2addr v2, v3

    goto :goto_1

    :cond_3
    if-ne v6, v5, :cond_5

    move v8, v10

    move-object v7, v11

    move-object v6, v12

    move-object v2, v14

    move v10, v9

    move-object v9, v13

    :cond_4
    if-eq v10, v8, :cond_5

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LR4/h;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LO/N;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LO/N;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LO/N;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
