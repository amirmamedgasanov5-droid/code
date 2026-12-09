.class public final LO/h;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:LO/i;

.field public L:[J

.field public M:I

.field public N:I

.field public O:I

.field public P:I

.field public Q:J

.field public R:I

.field public synthetic S:Ljava/lang/Object;

.field public final synthetic T:LO/i;


# direct methods
.method public constructor <init>(LO/i;LB4/d;)V
    .locals 0

    iput-object p1, p0, LO/h;->T:LO/i;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LO/h;

    iget-object v1, p0, LO/h;->T:LO/i;

    invoke-direct {v0, v1, p1}, LO/h;-><init>(LO/i;LB4/d;)V

    iput-object p2, v0, LO/h;->S:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LO/h;->R:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/16 v5, 0x8

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget v2, v0, LO/h;->P:I

    iget v6, v0, LO/h;->O:I

    iget-wide v7, v0, LO/h;->Q:J

    iget v9, v0, LO/h;->N:I

    iget v10, v0, LO/h;->M:I

    iget-object v11, v0, LO/h;->L:[J

    iget-object v12, v0, LO/h;->K:LO/i;

    iget-object v13, v0, LO/h;->S:Ljava/lang/Object;

    check-cast v13, LR4/h;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v0, LO/h;->S:Ljava/lang/Object;

    check-cast v2, LR4/h;

    iget-object v6, v0, LO/h;->T:LO/i;

    iget-object v7, v6, LO/i;->J:LO/L;

    iget-object v7, v7, LO/L;->a:[J

    array-length v8, v7

    add-int/lit8 v8, v8, -0x2

    if-ltz v8, :cond_5

    move v9, v4

    :goto_0
    aget-wide v10, v7, v9

    not-long v12, v10

    const/4 v14, 0x7

    shl-long/2addr v12, v14

    and-long/2addr v12, v10

    const-wide v14, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v12, v14

    cmp-long v12, v12, v14

    if-eqz v12, :cond_4

    sub-int v12, v9, v8

    not-int v12, v12

    ushr-int/lit8 v12, v12, 0x1f

    rsub-int/lit8 v12, v12, 0x8

    move-object v13, v2

    move v2, v4

    move/from16 v18, v12

    move-object v12, v6

    move/from16 v6, v18

    move-wide/from16 v19, v10

    move-object v11, v7

    move v10, v8

    move-wide/from16 v7, v19

    :goto_1
    if-ge v2, v6, :cond_3

    const-wide/16 v14, 0xff

    and-long/2addr v14, v7

    const-wide/16 v16, 0x80

    cmp-long v14, v14, v16

    if-gez v14, :cond_2

    shl-int/lit8 v4, v9, 0x3

    add-int/2addr v4, v2

    new-instance v5, LA0/a;

    iget-object v14, v12, LO/i;->J:LO/L;

    iget-object v15, v14, LO/L;->b:[Ljava/lang/Object;

    aget-object v15, v15, v4

    iget-object v14, v14, LO/L;->c:[Ljava/lang/Object;

    aget-object v4, v14, v4

    const/4 v14, 0x1

    invoke-direct {v5, v15, v14, v4}, LA0/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v13, v0, LO/h;->S:Ljava/lang/Object;

    iput-object v12, v0, LO/h;->K:LO/i;

    iput-object v11, v0, LO/h;->L:[J

    iput v10, v0, LO/h;->M:I

    iput v9, v0, LO/h;->N:I

    iput-wide v7, v0, LO/h;->Q:J

    iput v6, v0, LO/h;->O:I

    iput v2, v0, LO/h;->P:I

    iput v3, v0, LO/h;->R:I

    invoke-virtual {v13, v0, v5}, LR4/h;->b(LB4/d;Ljava/lang/Object;)V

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

    move-object v2, v13

    :cond_4
    if-eq v9, v8, :cond_5

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LR4/h;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LO/h;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LO/h;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LO/h;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
