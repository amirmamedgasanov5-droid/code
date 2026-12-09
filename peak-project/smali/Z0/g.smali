.class public final LZ0/g;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/G0;
.implements LZ0/a;


# instance fields
.field public W:LZ0/a;

.field public X:LZ0/d;

.field public Y:LZ0/g;

.field public final Z:Ljava/lang/String;


# direct methods
.method public constructor <init>(LZ0/a;LZ0/d;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, LZ0/g;->W:LZ0/a;

    if-nez p2, :cond_0

    new-instance p2, LZ0/d;

    invoke-direct {p2}, LZ0/d;-><init>()V

    :cond_0
    iput-object p2, p0, LZ0/g;->X:LZ0/d;

    const-string p1, "androidx.compose.ui.input.nestedscroll.NestedScrollNode"

    iput-object p1, p0, LZ0/g;->Z:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final F0(IJ)J
    .locals 3

    iget-boolean v0, p0, LH0/p;->V:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v0

    move-object v1, v0

    check-cast v1, LZ0/g;

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v1, p1, p2, p3}, LZ0/g;->F0(IJ)J

    move-result-wide v0

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    :goto_0
    iget-object v2, p0, LZ0/g;->W:LZ0/a;

    invoke-static {p2, p3, v0, v1}, LN0/b;->g(JJ)J

    move-result-wide p2

    invoke-interface {v2, p1, p2, p3}, LZ0/a;->F0(IJ)J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, LN0/b;->h(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final H(JJLB4/d;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p5

    instance-of v2, v1, LZ0/e;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, LZ0/e;

    iget v3, v2, LZ0/e;->P:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, LZ0/e;->P:I

    goto :goto_0

    :cond_0
    new-instance v2, LZ0/e;

    check-cast v1, LD4/c;

    invoke-direct {v2, p0, v1}, LZ0/e;-><init>(LZ0/g;LD4/c;)V

    :goto_0
    iget-object v1, v2, LZ0/e;->N:Ljava/lang/Object;

    sget-object v9, LC4/a;->I:LC4/a;

    iget v3, v2, LZ0/e;->P:I

    const/4 v10, 0x2

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    if-eq v3, v4, :cond_2

    if-ne v3, v10, :cond_1

    iget-wide v2, v2, LZ0/e;->L:J

    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    iget-wide v3, v2, LZ0/e;->M:J

    iget-wide v5, v2, LZ0/e;->L:J

    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-wide v13, v3

    move-wide v11, v5

    goto :goto_1

    :cond_3
    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v3, v0, LZ0/g;->W:LZ0/a;

    move-wide/from16 v11, p1

    iput-wide v11, v2, LZ0/e;->L:J

    move-wide/from16 v13, p3

    iput-wide v13, v2, LZ0/e;->M:J

    iput v4, v2, LZ0/e;->P:I

    move-wide/from16 v4, p1

    move-wide/from16 v6, p3

    move-object v8, v2

    invoke-interface/range {v3 .. v8}, LZ0/a;->H(JJLB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_4

    return-object v9

    :cond_4
    :goto_1
    check-cast v1, LD1/q;

    iget-wide v6, v1, LD1/q;->a:J

    iget-boolean v1, v0, LH0/p;->V:Z

    if-eqz v1, :cond_5

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    if-eqz v1, :cond_6

    invoke-static {p0}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v1

    move-object v3, v1

    check-cast v3, LZ0/g;

    goto :goto_2

    :cond_5
    iget-object v1, v0, LZ0/g;->Y:LZ0/g;

    move-object v3, v1

    :cond_6
    :goto_2
    if-eqz v3, :cond_8

    invoke-static {v11, v12, v6, v7}, LD1/q;->e(JJ)J

    move-result-wide v4

    invoke-static {v13, v14, v6, v7}, LD1/q;->d(JJ)J

    move-result-wide v11

    iput-wide v6, v2, LZ0/e;->L:J

    iput v10, v2, LZ0/e;->P:I

    move-wide v13, v6

    move-wide v6, v11

    move-object v8, v2

    invoke-virtual/range {v3 .. v8}, LZ0/g;->H(JJLB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_7

    return-object v9

    :cond_7
    move-wide v2, v13

    :goto_3
    check-cast v1, LD1/q;

    iget-wide v4, v1, LD1/q;->a:J

    move-wide v6, v2

    goto :goto_4

    :cond_8
    move-wide v13, v6

    const-wide/16 v4, 0x0

    :goto_4
    invoke-static {v6, v7, v4, v5}, LD1/q;->e(JJ)J

    move-result-wide v1

    new-instance v3, LD1/q;

    invoke-direct {v3, v1, v2}, LD1/q;-><init>(J)V

    return-object v3
.end method

.method public final Q()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LZ0/g;->Z:Ljava/lang/String;

    return-object v0
.end method

.method public final T(JLB4/d;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p3, LZ0/f;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LZ0/f;

    iget v1, v0, LZ0/f;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LZ0/f;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LZ0/f;

    check-cast p3, LD4/c;

    invoke-direct {v0, p0, p3}, LZ0/f;-><init>(LZ0/g;LD4/c;)V

    :goto_0
    iget-object p3, v0, LZ0/f;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LZ0/f;->O:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-wide p1, v0, LZ0/f;->L:J

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_4

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-wide p1, v0, LZ0/f;->L:J

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-boolean p3, p0, LH0/p;->V:Z

    const/4 v2, 0x0

    if-eqz p3, :cond_4

    if-eqz p3, :cond_4

    invoke-static {p0}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object p3

    move-object v2, p3

    check-cast v2, LZ0/g;

    :cond_4
    if-eqz v2, :cond_6

    iput-wide p1, v0, LZ0/f;->L:J

    iput v4, v0, LZ0/f;->O:I

    invoke-virtual {v2, p1, p2, v0}, LZ0/g;->T(JLB4/d;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_5

    return-object v1

    :cond_5
    :goto_1
    check-cast p3, LD1/q;

    iget-wide v4, p3, LD1/q;->a:J

    :goto_2
    move-wide v6, p1

    move-wide p1, v4

    move-wide v4, v6

    goto :goto_3

    :cond_6
    const-wide/16 v4, 0x0

    goto :goto_2

    :goto_3
    iget-object p3, p0, LZ0/g;->W:LZ0/a;

    invoke-static {v4, v5, p1, p2}, LD1/q;->d(JJ)J

    move-result-wide v4

    iput-wide p1, v0, LZ0/f;->L:J

    iput v3, v0, LZ0/f;->O:I

    invoke-interface {p3, v4, v5, v0}, LZ0/a;->T(JLB4/d;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_7

    return-object v1

    :cond_7
    :goto_4
    check-cast p3, LD1/q;

    iget-wide v0, p3, LD1/q;->a:J

    invoke-static {p1, p2, v0, v1}, LD1/q;->e(JJ)J

    move-result-wide p1

    new-instance p3, LD1/q;

    invoke-direct {p3, p1, p2}, LD1/q;-><init>(J)V

    return-object p3
.end method

.method public final c1()V
    .locals 3

    iget-object v0, p0, LZ0/g;->X:LZ0/d;

    iput-object p0, v0, LZ0/d;->a:LZ0/g;

    const/4 v1, 0x0

    iput-object v1, v0, LZ0/d;->b:LZ0/g;

    iput-object v1, p0, LZ0/g;->Y:LZ0/g;

    new-instance v1, LH1/G;

    const/4 v2, 0x5

    invoke-direct {v1, v2, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    iput-object v1, v0, LZ0/d;->c:Lkotlin/jvm/internal/l;

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v1

    iput-object v1, v0, LZ0/d;->d:LU4/w;

    return-void
.end method

.method public final d1()V
    .locals 3

    new-instance v0, Lkotlin/jvm/internal/u;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, LZ0/h;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, LZ0/h;-><init>(Lkotlin/jvm/internal/u;I)V

    invoke-static {p0, v1}, Lg1/f;->C(Lg1/G0;LK4/c;)V

    iget-object v0, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v0, Lg1/G0;

    check-cast v0, LZ0/g;

    iput-object v0, p0, LZ0/g;->Y:LZ0/g;

    iget-object v1, p0, LZ0/g;->X:LZ0/d;

    iput-object v0, v1, LZ0/d;->b:LZ0/g;

    iget-object v0, v1, LZ0/d;->a:LZ0/g;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    iput-object v0, v1, LZ0/d;->a:LZ0/g;

    :cond_0
    return-void
.end method

.method public final j0(JJI)J
    .locals 10

    iget-object v0, p0, LZ0/g;->W:LZ0/a;

    move-wide v1, p1

    move-wide v3, p3

    move v5, p5

    invoke-interface/range {v0 .. v5}, LZ0/a;->j0(JJI)J

    move-result-wide v0

    iget-boolean v2, p0, LH0/p;->V:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    if-eqz v2, :cond_0

    invoke-static {p0}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v2

    move-object v3, v2

    check-cast v3, LZ0/g;

    :cond_0
    move-object v4, v3

    if-eqz v4, :cond_1

    invoke-static {p1, p2, v0, v1}, LN0/b;->h(JJ)J

    move-result-wide v5

    invoke-static {p3, p4, v0, v1}, LN0/b;->g(JJ)J

    move-result-wide v7

    move v9, p5

    invoke-virtual/range {v4 .. v9}, LZ0/g;->j0(JJI)J

    move-result-wide p1

    goto :goto_0

    :cond_1
    const-wide/16 p1, 0x0

    :goto_0
    invoke-static {v0, v1, p1, p2}, LN0/b;->h(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final k1()LU4/w;
    .locals 3

    iget-boolean v0, p0, LH0/p;->V:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v0

    check-cast v0, LZ0/g;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, LZ0/g;->k1()LU4/w;

    move-result-object v1

    :cond_1
    if-eqz v1, :cond_2

    invoke-static {v1}, LU4/y;->p(LU4/w;)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    goto :goto_1

    :cond_2
    iget-object v0, p0, LZ0/g;->X:LZ0/d;

    iget-object v1, v0, LZ0/d;->d:LU4/w;

    if-eqz v1, :cond_3

    :goto_1
    return-object v1

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "in order to access nested coroutine scope you need to attach dispatcher to the `Modifier.nestedScroll` first."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
