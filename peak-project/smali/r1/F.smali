.class public abstract Lr1/F;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final c:J

.field public static final d:LC1/o;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0xe

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v0

    sput-wide v0, Lr1/F;->a:J

    const/4 v0, 0x0

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v0

    sput-wide v0, Lr1/F;->b:J

    sget-wide v0, LO0/u;->f:J

    sput-wide v0, Lr1/F;->c:J

    sget-wide v0, LO0/u;->b:J

    const-wide/16 v2, 0x10

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    new-instance v2, LC1/c;

    invoke-direct {v2, v0, v1}, LC1/c;-><init>(J)V

    goto :goto_0

    :cond_0
    sget-object v2, LC1/n;->a:LC1/n;

    :goto_0
    sput-object v2, Lr1/F;->d:LC1/o;

    return-void
.end method

.method public static final a(Lr1/E;JLO0/q;FJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)Lr1/E;
    .locals 24

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-wide/from16 v5, p5

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-wide/from16 v12, p12

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v15, p19

    sget-object v16, LD1/o;->b:[LD1/p;

    const-wide v16, 0xff00000000L

    and-long v18, v5, v16

    const-wide/16 v20, 0x0

    cmp-long v18, v18, v20

    if-nez v18, :cond_0

    const/16 v19, 0x1

    goto :goto_0

    :cond_0
    const/16 v19, 0x0

    :goto_0
    const-wide/16 v22, 0x10

    if-nez v19, :cond_3

    iget-wide v14, v0, Lr1/E;->b:J

    invoke-static {v5, v6, v14, v15}, LD1/o;->a(JJ)Z

    move-result v14

    if-eqz v14, :cond_1

    goto :goto_1

    :cond_1
    move-object/from16 v14, p20

    :cond_2
    move-object/from16 v15, p21

    goto/16 :goto_4

    :cond_3
    :goto_1
    if-nez v3, :cond_4

    cmp-long v14, v1, v22

    if-eqz v14, :cond_4

    iget-object v14, v0, Lr1/E;->a:LC1/o;

    invoke-interface {v14}, LC1/o;->a()J

    move-result-wide v14

    invoke-static {v1, v2, v14, v15}, LO0/u;->c(JJ)Z

    move-result v14

    if-eqz v14, :cond_1

    :cond_4
    if-eqz v8, :cond_5

    iget-object v14, v0, Lr1/E;->d:Lv1/u;

    invoke-virtual {v8, v14}, Lv1/u;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    :cond_5
    if-eqz v7, :cond_6

    iget-object v14, v0, Lr1/E;->c:Lv1/y;

    invoke-virtual {v7, v14}, Lv1/y;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    :cond_6
    if-eqz v10, :cond_7

    iget-object v14, v0, Lr1/E;->f:Lv1/n;

    if-ne v10, v14, :cond_1

    :cond_7
    and-long v14, v12, v16

    cmp-long v14, v14, v20

    if-nez v14, :cond_8

    :goto_2
    move-object/from16 v14, p19

    goto :goto_3

    :cond_8
    iget-wide v14, v0, Lr1/E;->h:J

    invoke-static {v12, v13, v14, v15}, LD1/o;->a(JJ)Z

    move-result v14

    if-eqz v14, :cond_1

    goto :goto_2

    :goto_3
    if-eqz v14, :cond_9

    iget-object v15, v0, Lr1/E;->m:LC1/l;

    invoke-virtual {v14, v15}, LC1/l;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1

    :cond_9
    iget-object v15, v0, Lr1/E;->a:LC1/o;

    invoke-interface {v15}, LC1/o;->d()LO0/q;

    move-result-object v15

    invoke-static {v3, v15}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1

    if-eqz v3, :cond_a

    iget-object v15, v0, Lr1/E;->a:LC1/o;

    invoke-interface {v15}, LC1/o;->c()F

    move-result v15

    cmpg-float v15, v4, v15

    if-nez v15, :cond_1

    :cond_a
    if-eqz v9, :cond_b

    iget-object v15, v0, Lr1/E;->e:Lv1/v;

    invoke-virtual {v9, v15}, Lv1/v;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1

    :cond_b
    if-eqz v11, :cond_c

    iget-object v15, v0, Lr1/E;->g:Ljava/lang/String;

    invoke-virtual {v11, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1

    :cond_c
    move-object/from16 v15, p14

    if-eqz v15, :cond_d

    iget-object v5, v0, Lr1/E;->i:LC1/a;

    invoke-virtual {v15, v5}, LC1/a;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    :cond_d
    move-object/from16 v5, p15

    if-eqz v5, :cond_e

    iget-object v6, v0, Lr1/E;->j:LC1/p;

    invoke-virtual {v5, v6}, LC1/p;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    :cond_e
    move-object/from16 v6, p16

    if-eqz v6, :cond_f

    iget-object v14, v0, Lr1/E;->k:Ly1/b;

    invoke-virtual {v6, v14}, Ly1/b;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    :cond_f
    move-wide/from16 v5, p17

    cmp-long v14, v5, v22

    if-eqz v14, :cond_10

    iget-wide v14, v0, Lr1/E;->l:J

    invoke-static {v5, v6, v14, v15}, LO0/u;->c(JJ)Z

    move-result v14

    if-eqz v14, :cond_1

    :cond_10
    move-object/from16 v14, p20

    if-eqz v14, :cond_11

    iget-object v15, v0, Lr1/E;->n:LO0/O;

    invoke-virtual {v14, v15}, LO0/O;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_2

    :cond_11
    move-object/from16 v15, p21

    if-eqz v15, :cond_12

    iget-object v5, v0, Lr1/E;->o:LQ0/c;

    invoke-virtual {v15, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    goto :goto_4

    :cond_12
    return-object v0

    :goto_4
    sget-object v5, LC1/n;->a:LC1/n;

    if-eqz v3, :cond_16

    instance-of v1, v3, LO0/S;

    if-eqz v1, :cond_14

    move-object v1, v3

    check-cast v1, LO0/S;

    iget-wide v1, v1, LO0/S;->e:J

    invoke-static {v1, v2, v4}, LO3/t;->a(JF)J

    move-result-wide v1

    cmp-long v3, v1, v22

    if-eqz v3, :cond_13

    new-instance v3, LC1/c;

    invoke-direct {v3, v1, v2}, LC1/c;-><init>(J)V

    goto :goto_5

    :cond_13
    move-object v3, v5

    goto :goto_5

    :cond_14
    instance-of v1, v3, LO0/N;

    if-eqz v1, :cond_15

    new-instance v1, LC1/b;

    move-object v2, v3

    check-cast v2, LO0/N;

    invoke-direct {v1, v2, v4}, LC1/b;-><init>(LO0/N;F)V

    move-object v3, v1

    goto :goto_5

    :cond_15
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_16
    cmp-long v3, v1, v22

    if-eqz v3, :cond_13

    new-instance v3, LC1/c;

    invoke-direct {v3, v1, v2}, LC1/c;-><init>(J)V

    :goto_5
    iget-object v1, v0, Lr1/E;->a:LC1/o;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v3, LC1/b;

    if-eqz v2, :cond_18

    instance-of v4, v1, LC1/b;

    if-eqz v4, :cond_18

    new-instance v2, LC1/b;

    check-cast v3, LC1/b;

    iget v4, v3, LC1/b;->b:F

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-eqz v5, :cond_17

    check-cast v1, LC1/b;

    iget v4, v1, LC1/b;->b:F

    :cond_17
    iget-object v1, v3, LC1/b;->a:LO0/N;

    invoke-direct {v2, v1, v4}, LC1/b;-><init>(LO0/N;F)V

    move-object v3, v2

    goto :goto_6

    :cond_18
    if-eqz v2, :cond_19

    instance-of v4, v1, LC1/b;

    if-nez v4, :cond_19

    goto :goto_6

    :cond_19
    if-nez v2, :cond_1b

    instance-of v2, v1, LC1/b;

    if-eqz v2, :cond_1b

    :cond_1a
    move-object v3, v1

    goto :goto_6

    :cond_1b
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a

    :goto_6
    if-nez v10, :cond_1c

    iget-object v1, v0, Lr1/E;->f:Lv1/n;

    move-object v10, v1

    :cond_1c
    if-nez v18, :cond_1d

    iget-wide v1, v0, Lr1/E;->b:J

    goto :goto_7

    :cond_1d
    move-wide/from16 v1, p5

    :goto_7
    if-nez v7, :cond_1e

    iget-object v4, v0, Lr1/E;->c:Lv1/y;

    goto :goto_8

    :cond_1e
    move-object v4, v7

    :goto_8
    if-nez v8, :cond_1f

    iget-object v5, v0, Lr1/E;->d:Lv1/u;

    goto :goto_9

    :cond_1f
    move-object v5, v8

    :goto_9
    if-nez v9, :cond_20

    iget-object v6, v0, Lr1/E;->e:Lv1/v;

    goto :goto_a

    :cond_20
    move-object v6, v9

    :goto_a
    if-nez v11, :cond_21

    iget-object v7, v0, Lr1/E;->g:Ljava/lang/String;

    move-object v11, v7

    :cond_21
    and-long v7, v12, v16

    cmp-long v7, v7, v20

    if-nez v7, :cond_22

    iget-wide v7, v0, Lr1/E;->h:J

    move-wide v12, v7

    :cond_22
    if-nez p14, :cond_23

    iget-object v7, v0, Lr1/E;->i:LC1/a;

    goto :goto_b

    :cond_23
    move-object/from16 v7, p14

    :goto_b
    if-nez p15, :cond_24

    iget-object v8, v0, Lr1/E;->j:LC1/p;

    goto :goto_c

    :cond_24
    move-object/from16 v8, p15

    :goto_c
    if-nez p16, :cond_25

    iget-object v9, v0, Lr1/E;->k:Ly1/b;

    goto :goto_d

    :cond_25
    move-object/from16 v9, p16

    :goto_d
    cmp-long v16, p17, v22

    if-eqz v16, :cond_26

    move-object/from16 p12, v8

    move-object/from16 p13, v9

    move-wide/from16 v8, p17

    goto :goto_e

    :cond_26
    move-object/from16 p12, v8

    move-object/from16 p13, v9

    iget-wide v8, v0, Lr1/E;->l:J

    :goto_e
    move-wide/from16 p14, v8

    if-nez p19, :cond_27

    iget-object v8, v0, Lr1/E;->m:LC1/l;

    goto :goto_f

    :cond_27
    move-object/from16 v8, p19

    :goto_f
    if-nez v14, :cond_28

    iget-object v9, v0, Lr1/E;->n:LO0/O;

    move-object v14, v9

    :cond_28
    if-nez v15, :cond_29

    iget-object v0, v0, Lr1/E;->o:LQ0/c;

    move-object v15, v0

    :cond_29
    new-instance v0, Lr1/E;

    move-object/from16 p0, v0

    move-object/from16 p1, v3

    move-wide/from16 p2, v1

    move-object/from16 p4, v4

    move-object/from16 p5, v5

    move-object/from16 p6, v6

    move-object/from16 p7, v10

    move-object/from16 p8, v11

    move-wide/from16 p9, v12

    move-object/from16 p11, v7

    move-object/from16 p16, v8

    move-object/from16 p17, v14

    move-object/from16 p18, v15

    invoke-direct/range {p0 .. p18}, Lr1/E;-><init>(LC1/o;JLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)V

    return-object v0
.end method
