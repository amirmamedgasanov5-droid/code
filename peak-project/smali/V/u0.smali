.class public final LV/u0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Z

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/io/Serializable;

.field public e:Ljava/lang/Object;

.field public final f:Ljava/lang/Object;

.field public g:Ljava/lang/Object;

.field public h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LV/X0;Lq3/i;LD0/f;LD1/c;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, LV/u0;->b:Ljava/lang/Object;

    .line 3
    iput-object p2, p0, LV/u0;->c:Ljava/lang/Object;

    .line 4
    iput-object p3, p0, LV/u0;->d:Ljava/io/Serializable;

    .line 5
    iput-object p4, p0, LV/u0;->e:Ljava/lang/Object;

    const/4 p1, 0x6

    const p2, 0x7fffffff

    const/4 p3, 0x0

    .line 6
    invoke-static {p2, p1, p3}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object p1

    iput-object p1, p0, LV/u0;->f:Ljava/lang/Object;

    .line 7
    new-instance p1, Lo0/p;

    const/16 p2, 0xd

    invoke-direct {p1, p2}, Lo0/p;-><init>(I)V

    iput-object p1, p0, LV/u0;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/res/AssetManager;Ljava/util/concurrent/Executor;Lz2/b;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 9
    iput-boolean p1, p0, LV/u0;->a:Z

    .line 10
    iput-object p2, p0, LV/u0;->b:Ljava/lang/Object;

    .line 11
    iput-object p3, p0, LV/u0;->c:Ljava/lang/Object;

    .line 12
    iput-object p4, p0, LV/u0;->f:Ljava/lang/Object;

    .line 13
    iput-object p5, p0, LV/u0;->e:Ljava/lang/Object;

    .line 14
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1f

    if-lt p1, p2, :cond_0

    .line 15
    sget-object p1, Lz2/c;->d:[B

    goto :goto_0

    :cond_0
    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    goto :goto_0

    .line 16
    :pswitch_0
    sget-object p1, Lz2/c;->e:[B

    goto :goto_0

    .line 17
    :pswitch_1
    sget-object p1, Lz2/c;->f:[B

    goto :goto_0

    .line 18
    :pswitch_2
    sget-object p1, Lz2/c;->g:[B

    .line 19
    :goto_0
    iput-object p1, p0, LV/u0;->d:Ljava/io/Serializable;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1a
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static final a(LV/u0;LV/X0;LV/i0;FFLD4/c;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v0, p2

    move-object/from16 v1, p5

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, LV/l0;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, LV/l0;

    iget v3, v2, LV/l0;->Q:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, LV/l0;->Q:I

    :goto_0
    move-object v11, v2

    goto :goto_1

    :cond_0
    new-instance v2, LV/l0;

    invoke-direct {v2, v9, v1}, LV/l0;-><init>(LV/u0;LD4/c;)V

    goto :goto_0

    :goto_1
    iget-object v1, v11, LV/l0;->O:Ljava/lang/Object;

    sget-object v12, LC4/a;->I:LC4/a;

    iget v2, v11, LV/l0;->Q:I

    sget-object v13, Lx4/n;->a:Lx4/n;

    const/4 v14, 0x0

    const/4 v15, 0x2

    const/4 v8, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v8, :cond_2

    if-ne v2, v15, :cond_1

    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v0, v13

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v11, LV/l0;->N:F

    iget-object v2, v11, LV/l0;->M:Lkotlin/jvm/internal/r;

    iget-object v3, v11, LV/l0;->L:LV/X0;

    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v10, v3

    move-object/from16 v17, v13

    goto/16 :goto_2

    :cond_3
    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance v3, Lkotlin/jvm/internal/u;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v0, v3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    invoke-virtual {v9, v0}, LV/u0;->g(LV/i0;)V

    iget-object v0, v9, LV/u0;->f:Ljava/lang/Object;

    check-cast v0, LW4/c;

    invoke-static {v0}, LV/u0;->f(LW4/c;)LV/i0;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v9, v0}, LV/u0;->g(LV/i0;)V

    iget-object v1, v3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v1, LV/i0;

    invoke-virtual {v1, v0}, LV/i0;->a(LV/i0;)LV/i0;

    move-result-object v0

    iput-object v0, v3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    :cond_4
    new-instance v7, Lkotlin/jvm/internal/r;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iget-object v0, v3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v0, LV/i0;

    iget-wide v0, v0, LV/i0;->a:J

    invoke-virtual {v10, v0, v1}, LV/X0;->e(J)J

    move-result-wide v0

    invoke-virtual {v10, v0, v1}, LV/X0;->g(J)F

    move-result v0

    iput v0, v7, Lkotlin/jvm/internal/r;->I:F

    invoke-static {v0}, LV/h0;->a(F)Z

    move-result v0

    if-eqz v0, :cond_5

    move-object v12, v13

    goto/16 :goto_6

    :cond_5
    new-instance v2, Lkotlin/jvm/internal/u;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1e

    invoke-static {v0, v14}, LR/d;->b(IF)LR/m;

    move-result-object v0

    iput-object v0, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    new-instance v6, LV/n0;

    const/16 v16, 0x0

    move-object v0, v6

    move-object v1, v7

    move/from16 v4, p3

    move-object/from16 v5, p0

    move-object v15, v6

    move/from16 v6, p4

    move-object v14, v7

    move-object/from16 v7, p1

    move-object/from16 v17, v13

    move v13, v8

    move-object/from16 v8, v16

    invoke-direct/range {v0 .. v8}, LV/n0;-><init>(Lkotlin/jvm/internal/r;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/u;FLV/u0;FLV/X0;LB4/d;)V

    iput-object v10, v11, LV/l0;->L:LV/X0;

    iput-object v14, v11, LV/l0;->M:Lkotlin/jvm/internal/r;

    move/from16 v0, p4

    iput v0, v11, LV/l0;->N:F

    iput v13, v11, LV/l0;->Q:I

    invoke-virtual {v9, v10, v15, v11}, LV/u0;->h(LV/X0;LV/n0;LD4/c;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_6

    goto/16 :goto_6

    :cond_6
    move-object v2, v14

    :goto_2
    iget-object v1, v9, LV/u0;->h:Ljava/lang/Object;

    check-cast v1, Lo0/p;

    iget-object v3, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v3, Lb1/c;

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    invoke-virtual {v3, v4}, Lb1/c;->b(F)F

    move-result v3

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, Lb1/c;

    invoke-virtual {v1, v4}, Lb1/c;->b(F)F

    move-result v1

    invoke-static {v3, v1}, LO3/E;->a(FF)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_9

    iget v1, v2, Lkotlin/jvm/internal/r;->I:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/16 v3, 0x64

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, v2, Lkotlin/jvm/internal/r;->I:F

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    invoke-virtual {v10, v1}, LV/X0;->d(F)F

    move-result v1

    mul-float/2addr v1, v0

    const/16 v0, 0x3e8

    int-to-float v0, v0

    mul-float/2addr v1, v0

    const/4 v0, 0x0

    cmpg-float v2, v1, v0

    if-nez v2, :cond_7

    move-wide v3, v5

    goto :goto_4

    :cond_7
    iget-object v2, v10, LV/X0;->d:LV/v0;

    sget-object v3, LV/v0;->J:LV/v0;

    if-ne v2, v3, :cond_8

    invoke-static {v1, v0}, LO3/E;->a(FF)J

    move-result-wide v0

    :goto_3
    move-wide v3, v0

    goto :goto_4

    :cond_8
    invoke-static {v0, v1}, LO3/E;->a(FF)J

    move-result-wide v0

    goto :goto_3

    :cond_9
    :goto_4
    const/4 v0, 0x0

    iput-object v0, v11, LV/l0;->L:LV/X0;

    iput-object v0, v11, LV/l0;->M:Lkotlin/jvm/internal/r;

    const/4 v1, 0x2

    iput v1, v11, LV/l0;->Q:I

    iget-object v1, v9, LV/u0;->d:Ljava/io/Serializable;

    check-cast v1, LD0/f;

    iget-object v1, v1, Lkotlin/jvm/internal/a;->I:Ljava/lang/Object;

    check-cast v1, LV/P0;

    iget-object v2, v1, LV/P0;->j0:LZ0/d;

    invoke-virtual {v2}, LZ0/d;->c()LU4/w;

    move-result-object v2

    new-instance v5, LV/M0;

    invoke-direct {v5, v1, v3, v4, v0}, LV/M0;-><init>(LV/P0;JLB4/d;)V

    const/4 v1, 0x3

    invoke-static {v2, v0, v0, v5, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-object/from16 v0, v17

    if-ne v0, v12, :cond_a

    goto :goto_6

    :cond_a
    :goto_5
    move-object v12, v0

    :goto_6
    return-object v12
.end method

.method public static final b(LV/u0;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/r;LV/X0;Lkotlin/jvm/internal/u;JLD4/c;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    move-wide/from16 v1, p5

    move-object/from16 v3, p7

    instance-of v4, v3, LV/o0;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, LV/o0;

    iget v5, v4, LV/o0;->R:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, LV/o0;->R:I

    goto :goto_0

    :cond_0
    new-instance v4, LV/o0;

    invoke-direct {v4, v3}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object v3, v4, LV/o0;->Q:Ljava/lang/Object;

    sget-object v5, LC4/a;->I:LC4/a;

    iget v6, v4, LV/o0;->R:I

    const/4 v7, 0x1

    if-eqz v6, :cond_2

    if-ne v6, v7, :cond_1

    iget-object v0, v4, LV/o0;->P:Lkotlin/jvm/internal/u;

    iget-object v1, v4, LV/o0;->O:LV/X0;

    iget-object v2, v4, LV/o0;->N:Lkotlin/jvm/internal/r;

    iget-object v5, v4, LV/o0;->M:Lkotlin/jvm/internal/u;

    iget-object v4, v4, LV/o0;->L:LV/u0;

    invoke-static {v3}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v10, v0

    move-object v9, v1

    move-object v8, v2

    move-object v0, v4

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v3}, LP3/g5;->b(Ljava/lang/Object;)V

    const-wide/16 v8, 0x0

    cmp-long v3, v1, v8

    if-gez v3, :cond_3

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_3

    :cond_3
    new-instance v3, LV/p0;

    const/4 v6, 0x0

    invoke-direct {v3, p0, v6}, LV/p0;-><init>(LV/u0;LB4/d;)V

    iput-object v0, v4, LV/o0;->L:LV/u0;

    move-object/from16 v6, p1

    iput-object v6, v4, LV/o0;->M:Lkotlin/jvm/internal/u;

    move-object/from16 v8, p2

    iput-object v8, v4, LV/o0;->N:Lkotlin/jvm/internal/r;

    move-object/from16 v9, p3

    iput-object v9, v4, LV/o0;->O:LV/X0;

    move-object/from16 v10, p4

    iput-object v10, v4, LV/o0;->P:Lkotlin/jvm/internal/u;

    iput v7, v4, LV/o0;->R:I

    invoke-static {v1, v2, v3, v4}, LU4/y;->z(JLK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_4

    goto :goto_3

    :cond_4
    move-object v5, v6

    :goto_1
    check-cast v3, LV/i0;

    if-eqz v3, :cond_5

    iget-object v1, v5, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v1, LV/i0;

    iget-boolean v1, v1, LV/i0;->c:Z

    new-instance v2, LV/i0;

    iget-wide v11, v3, LV/i0;->a:J

    iget-wide v13, v3, LV/i0;->b:J

    move-object p0, v2

    move-wide/from16 p1, v11

    move-wide/from16 p3, v13

    move/from16 p5, v1

    invoke-direct/range {p0 .. p5}, LV/i0;-><init>(JJZ)V

    iput-object v2, v5, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    invoke-virtual {v9, v11, v12}, LV/X0;->e(J)J

    move-result-wide v1

    invoke-virtual {v9, v1, v2}, LV/X0;->g(J)F

    move-result v1

    iput v1, v8, Lkotlin/jvm/internal/r;->I:F

    const/4 v1, 0x0

    const/16 v2, 0x1e

    invoke-static {v2, v1}, LR/d;->b(IF)LR/m;

    move-result-object v1

    iput-object v1, v10, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    invoke-virtual {v0, v3}, LV/u0;->g(LV/i0;)V

    iget v0, v8, Lkotlin/jvm/internal/r;->I:F

    invoke-static {v0}, LV/h0;->a(F)Z

    move-result v0

    xor-int/2addr v0, v7

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    :goto_3
    return-object v5
.end method

.method public static f(LW4/c;)LV/i0;
    .locals 2

    new-instance v0, LA2/e;

    const/16 v1, 0xb

    invoke-direct {v0, v1, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    new-instance p0, LV/r0;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, LV/r0;-><init>(LA2/e;LB4/d;)V

    invoke-static {p0}, LO3/E3;->a(LK4/e;)LR4/h;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, LR4/h;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, LR4/h;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LV/i0;

    if-nez v1, :cond_0

    :goto_1
    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v0}, LV/i0;->a(LV/i0;)LV/i0;

    move-result-object v0

    goto :goto_1

    :cond_1
    return-object v1
.end method


# virtual methods
.method public c(LV/U0;F)F
    .locals 4

    iget-object v0, p0, LV/u0;->b:Ljava/lang/Object;

    check-cast v0, LV/X0;

    invoke-virtual {v0, p2}, LV/X0;->d(F)F

    move-result p2

    invoke-virtual {v0, p2}, LV/X0;->h(F)J

    move-result-wide v1

    iget-object p1, p1, LV/U0;->a:LV/X0;

    iget-object p2, p1, LV/X0;->k:LV/z0;

    const/4 v3, 0x1

    invoke-virtual {p1, p2, v1, v2, v3}, LV/X0;->c(LV/z0;JI)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, LV/X0;->e(J)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, LV/X0;->g(J)F

    move-result p1

    return p1
.end method

.method public d(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/FileInputStream;
    .locals 0

    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->createInputStream()Ljava/io/FileInputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string p2, "compressed"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, LV/u0;->c:Ljava/lang/Object;

    check-cast p1, Lz2/b;

    invoke-interface {p1}, Lz2/b;->o()V

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public e(ILjava/io/Serializable;)V
    .locals 2

    new-instance v0, Lb/k;

    const/4 v1, 0x5

    invoke-direct {v0, p0, p1, p2, v1}, Lb/k;-><init>(Ljava/lang/Object;ILjava/lang/Object;I)V

    iget-object p1, p0, LV/u0;->b:Ljava/lang/Object;

    check-cast p1, Ljava/util/concurrent/Executor;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public g(LV/i0;)V
    .locals 8

    iget-wide v0, p1, LV/i0;->b:J

    iget-object v2, p0, LV/u0;->h:Ljava/lang/Object;

    check-cast v2, Lo0/p;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v3, 0x20

    iget-wide v4, p1, LV/i0;->a:J

    shr-long v6, v4, v3

    long-to-int p1, v6

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    iget-object v3, v2, Lo0/p;->J:Ljava/lang/Object;

    check-cast v3, Lb1/c;

    invoke-virtual {v3, v0, v1, p1}, Lb1/c;->a(JF)V

    const-wide v6, 0xffffffffL

    and-long v3, v4, v6

    long-to-int p1, v3

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    iget-object v2, v2, Lo0/p;->K:Ljava/lang/Object;

    check-cast v2, Lb1/c;

    invoke-virtual {v2, v0, v1, p1}, Lb1/c;->a(JF)V

    return-void
.end method

.method public h(LV/X0;LV/n0;LD4/c;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p3, LV/s0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LV/s0;

    iget v1, v0, LV/s0;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/s0;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/s0;

    invoke-direct {v0, p0, p3}, LV/s0;-><init>(LV/u0;LD4/c;)V

    :goto_0
    iget-object p3, v0, LV/s0;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/s0;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-boolean v3, p0, LV/u0;->a:Z

    new-instance p3, LV/t0;

    const/4 v2, 0x0

    invoke-direct {p3, p1, p2, v2}, LV/t0;-><init>(LV/X0;LV/n0;LB4/d;)V

    iput v3, v0, LV/s0;->N:I

    new-instance p1, LU4/p0;

    iget-object p2, v0, LD4/c;->J:LB4/i;

    invoke-static {p2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-direct {p1, v0, p2}, LZ4/r;-><init>(LB4/d;LB4/i;)V

    invoke-static {p1, p1, p3}, LO3/s4;->a(LZ4/r;LZ4/r;LK4/e;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    const/4 p1, 0x0

    iput-boolean p1, p0, LV/u0;->a:Z

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
