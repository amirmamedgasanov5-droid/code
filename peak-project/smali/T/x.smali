.class public final synthetic LT/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:LO0/S;

.field public final synthetic K:J

.field public final synthetic L:F

.field public final synthetic M:F

.field public final synthetic N:J

.field public final synthetic O:J

.field public final synthetic P:LQ0/g;


# direct methods
.method public synthetic constructor <init>(ZLO0/S;JFFJJLQ0/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LT/x;->I:Z

    iput-object p2, p0, LT/x;->J:LO0/S;

    iput-wide p3, p0, LT/x;->K:J

    iput p5, p0, LT/x;->L:F

    iput p6, p0, LT/x;->M:F

    iput-wide p7, p0, LT/x;->N:J

    iput-wide p9, p0, LT/x;->O:J

    iput-object p11, p0, LT/x;->P:LQ0/g;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    check-cast v2, Lg1/K;

    invoke-virtual {v2}, Lg1/K;->c()V

    iget-boolean v0, v1, LT/x;->I:Z

    iget-object v3, v1, LT/x;->J:LO0/S;

    iget-wide v8, v1, LT/x;->K:J

    if-eqz v0, :cond_0

    const-wide/16 v6, 0x0

    const/4 v10, 0x0

    const-wide/16 v4, 0x0

    const/16 v11, 0xf6

    invoke-static/range {v2 .. v11}, LQ0/d;->E(LQ0/d;LO0/q;JJJLQ0/c;I)V

    goto/16 :goto_1

    :cond_0
    const/16 v0, 0x20

    shr-long v4, v8, v0

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    iget v5, v1, LT/x;->L:F

    cmpg-float v4, v4, v5

    if-gez v4, :cond_1

    iget-object v4, v2, Lg1/K;->I:LQ0/b;

    invoke-interface {v4}, LQ0/d;->a()J

    move-result-wide v5

    shr-long/2addr v5, v0

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    iget v12, v1, LT/x;->M:F

    sub-float v13, v0, v12

    invoke-interface {v4}, LQ0/d;->a()J

    move-result-wide v5

    const-wide v10, 0xffffffffL

    and-long/2addr v5, v10

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    sub-float v14, v0, v12

    iget-object v6, v4, LQ0/b;->J:LB/d;

    invoke-virtual {v6}, LB/d;->s()J

    move-result-wide v4

    invoke-virtual {v6}, LB/d;->j()LO0/s;

    move-result-object v0

    invoke-interface {v0}, LO0/s;->g()V

    :try_start_0
    iget-object v0, v6, LB/d;->J:Ljava/lang/Object;

    move-object v10, v0

    check-cast v10, LC/f;

    const/4 v15, 0x0

    move v11, v12

    invoke-virtual/range {v10 .. v15}, LC/f;->l(FFFFI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const/4 v0, 0x0

    const/16 v14, 0xf6

    move-wide/from16 v16, v4

    move-wide v4, v10

    move-object v15, v6

    move-wide v6, v12

    move-object v10, v0

    move v11, v14

    :try_start_1
    invoke-static/range {v2 .. v11}, LQ0/d;->E(LQ0/d;LO0/q;JJJLQ0/c;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-wide/from16 v2, v16

    invoke-static {v15, v2, v3}, LA/f;->v(LB/d;J)V

    goto :goto_1

    :catchall_0
    move-exception v0

    move-wide/from16 v2, v16

    goto :goto_0

    :catchall_1
    move-exception v0

    move-wide v2, v4

    move-object v15, v6

    :goto_0
    invoke-static {v15, v2, v3}, LA/f;->v(LB/d;J)V

    throw v0

    :cond_1
    invoke-static {v8, v9, v5}, LO3/H3;->b(JF)J

    move-result-wide v8

    iget-object v10, v1, LT/x;->P:LQ0/g;

    iget-wide v4, v1, LT/x;->N:J

    iget-wide v6, v1, LT/x;->O:J

    const/16 v11, 0xd0

    invoke-static/range {v2 .. v11}, LQ0/d;->E(LQ0/d;LO0/q;JJJLQ0/c;I)V

    :goto_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
