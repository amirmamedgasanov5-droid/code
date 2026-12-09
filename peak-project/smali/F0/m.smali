.class public final LF0/m;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:[J

.field public L:I

.field public M:I

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:LF0/n;


# direct methods
.method public constructor <init>(LF0/n;LB4/d;)V
    .locals 0

    iput-object p1, p0, LF0/m;->P:LF0/n;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LF0/m;

    iget-object v1, p0, LF0/m;->P:LF0/n;

    invoke-direct {v0, v1, p1}, LF0/m;-><init>(LF0/n;LB4/d;)V

    iput-object p2, v0, LF0/m;->O:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LF0/m;->N:I

    const/4 v3, 0x0

    const-wide/16 v4, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/16 v8, 0x40

    const-wide/16 v10, 0x0

    iget-object v12, v0, LF0/m;->P:LF0/n;

    const/4 v13, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v13, :cond_2

    if-eq v2, v7, :cond_1

    if-ne v2, v6, :cond_0

    iget v2, v0, LF0/m;->L:I

    iget-object v7, v0, LF0/m;->O:Ljava/lang/Object;

    check-cast v7, LR4/h;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v9, v2

    move v2, v8

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget v2, v0, LF0/m;->L:I

    iget-object v14, v0, LF0/m;->O:Ljava/lang/Object;

    check-cast v14, LR4/h;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    iget v2, v0, LF0/m;->M:I

    iget v14, v0, LF0/m;->L:I

    iget-object v15, v0, LF0/m;->K:[J

    iget-object v9, v0, LF0/m;->O:Ljava/lang/Object;

    check-cast v9, LR4/h;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    add-int/2addr v14, v13

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v0, LF0/m;->O:Ljava/lang/Object;

    move-object v9, v2

    check-cast v9, LR4/h;

    iget-object v15, v12, LF0/n;->L:[J

    if-eqz v15, :cond_4

    array-length v2, v15

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v2, :cond_4

    aget-wide v3, v15, v14

    new-instance v5, Ljava/lang/Long;

    invoke-direct {v5, v3, v4}, Ljava/lang/Long;-><init>(J)V

    iput-object v9, v0, LF0/m;->O:Ljava/lang/Object;

    iput-object v15, v0, LF0/m;->K:[J

    iput v14, v0, LF0/m;->L:I

    iput v2, v0, LF0/m;->M:I

    iput v13, v0, LF0/m;->N:I

    invoke-virtual {v9, v0, v5}, LR4/h;->b(LB4/d;Ljava/lang/Object;)V

    return-object v1

    :cond_4
    iget-wide v14, v12, LF0/n;->J:J

    cmp-long v2, v14, v10

    if-eqz v2, :cond_7

    move-object v14, v9

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v8, :cond_6

    iget-wide v8, v12, LF0/n;->J:J

    shl-long v17, v4, v2

    and-long v8, v8, v17

    cmp-long v8, v8, v10

    if-eqz v8, :cond_5

    int-to-long v4, v2

    iget-wide v8, v12, LF0/n;->K:J

    add-long/2addr v8, v4

    new-instance v4, Ljava/lang/Long;

    invoke-direct {v4, v8, v9}, Ljava/lang/Long;-><init>(J)V

    iput-object v14, v0, LF0/m;->O:Ljava/lang/Object;

    iput-object v3, v0, LF0/m;->K:[J

    iput v2, v0, LF0/m;->L:I

    iput v7, v0, LF0/m;->N:I

    invoke-virtual {v14, v0, v4}, LR4/h;->b(LB4/d;Ljava/lang/Object;)V

    return-object v1

    :cond_5
    :goto_2
    add-int/2addr v2, v13

    const/16 v8, 0x40

    goto :goto_1

    :cond_6
    move-object v9, v14

    :cond_7
    iget-wide v7, v12, LF0/n;->I:J

    cmp-long v2, v7, v10

    if-eqz v2, :cond_9

    move-object v7, v9

    const/16 v2, 0x40

    const/4 v9, 0x0

    :goto_3
    if-ge v9, v2, :cond_9

    iget-wide v14, v12, LF0/n;->I:J

    shl-long v16, v4, v9

    and-long v14, v14, v16

    cmp-long v8, v14, v10

    if-eqz v8, :cond_8

    int-to-long v4, v9

    iget-wide v10, v12, LF0/n;->K:J

    add-long/2addr v10, v4

    int-to-long v4, v2

    add-long/2addr v10, v4

    new-instance v2, Ljava/lang/Long;

    invoke-direct {v2, v10, v11}, Ljava/lang/Long;-><init>(J)V

    iput-object v7, v0, LF0/m;->O:Ljava/lang/Object;

    iput-object v3, v0, LF0/m;->K:[J

    iput v9, v0, LF0/m;->L:I

    iput v6, v0, LF0/m;->N:I

    invoke-virtual {v7, v0, v2}, LR4/h;->b(LB4/d;Ljava/lang/Object;)V

    return-object v1

    :cond_8
    :goto_4
    add-int/2addr v9, v13

    goto :goto_3

    :cond_9
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LR4/h;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LF0/m;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LF0/m;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LF0/m;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
