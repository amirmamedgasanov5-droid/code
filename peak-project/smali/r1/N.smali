.class public final Lr1/N;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Lr1/N;


# instance fields
.field public final a:Lr1/E;

.field public final b:Lr1/t;

.field public final c:Lr1/w;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    new-instance v16, Lr1/N;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const v15, 0xffffff

    move-object/from16 v0, v16

    invoke-direct/range {v0 .. v15}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    sput-object v16, Lr1/N;->d:Lr1/N;

    return-void
.end method

.method public constructor <init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V
    .locals 25

    move/from16 v0, p15

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 9
    sget-wide v1, LO0/u;->g:J

    move-wide v4, v1

    goto :goto_0

    :cond_0
    move-wide/from16 v4, p1

    :goto_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    .line 10
    sget-wide v1, LD1/o;->c:J

    move-wide v6, v1

    goto :goto_1

    :cond_1
    move-wide/from16 v6, p3

    :goto_1
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_2

    const/4 v8, 0x0

    goto :goto_2

    :cond_2
    move-object/from16 v8, p5

    :goto_2
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_3

    const/4 v11, 0x0

    goto :goto_3

    :cond_3
    move-object/from16 v11, p6

    :goto_3
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_4

    .line 11
    sget-wide v9, LD1/o;->c:J

    move-wide v13, v9

    goto :goto_4

    :cond_4
    move-wide/from16 v13, p7

    .line 12
    :goto_4
    sget-wide v18, LO0/u;->g:J

    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_5

    const/16 v20, 0x0

    goto :goto_5

    :cond_5
    move-object/from16 v20, p9

    :goto_5
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_6

    const/high16 v1, -0x80000000

    goto :goto_6

    :cond_6
    move/from16 v1, p10

    :goto_6
    const/high16 v3, 0x20000

    and-int/2addr v3, v0

    if-eqz v3, :cond_7

    .line 13
    sget-wide v9, LD1/o;->c:J

    move-wide/from16 v23, v9

    goto :goto_7

    :cond_7
    move-wide/from16 v23, p11

    :goto_7
    const/high16 v3, 0x80000

    and-int/2addr v3, v0

    if-eqz v3, :cond_8

    const/4 v3, 0x0

    goto :goto_8

    :cond_8
    move-object/from16 v3, p13

    :goto_8
    const/high16 v9, 0x100000

    and-int/2addr v0, v9

    if-eqz v0, :cond_9

    const/4 v0, 0x0

    goto :goto_9

    :cond_9
    move-object/from16 v0, p14

    .line 14
    :goto_9
    new-instance v15, Lr1/E;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    move-object/from16 p12, v15

    move-object/from16 v15, v16

    const/16 v17, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object v2, v3

    move-object/from16 v3, p12

    invoke-direct/range {v3 .. v22}, Lr1/E;-><init>(JJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)V

    .line 15
    new-instance v3, Lr1/t;

    if-eqz v2, :cond_a

    .line 16
    iget-object v4, v2, Lr1/w;->a:Lr1/v;

    goto :goto_a

    :cond_a
    const/4 v4, 0x0

    :goto_a
    const/high16 v5, -0x80000000

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, -0x80000000

    const/4 v9, 0x0

    move-object/from16 p1, v3

    move/from16 p2, v1

    move/from16 p3, v5

    move-wide/from16 p4, v23

    move-object/from16 p6, v6

    move-object/from16 p7, v4

    move-object/from16 p8, v0

    move/from16 p9, v7

    move/from16 p10, v8

    move-object/from16 p11, v9

    .line 17
    invoke-direct/range {p1 .. p11}, Lr1/t;-><init>(IIJLC1/q;Lr1/v;LC1/i;IILC1/s;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p12

    .line 18
    invoke-direct {v0, v1, v3, v2}, Lr1/N;-><init>(Lr1/E;Lr1/t;Lr1/w;)V

    return-void
.end method

.method public constructor <init>(Lr1/E;Lr1/t;)V
    .locals 2

    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    iget-object v0, p2, Lr1/t;->e:Lr1/v;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 7
    :cond_0
    new-instance v1, Lr1/w;

    invoke-direct {v1, v0}, Lr1/w;-><init>(Lr1/v;)V

    move-object v0, v1

    .line 8
    :goto_0
    invoke-direct {p0, p1, p2, v0}, Lr1/N;-><init>(Lr1/E;Lr1/t;Lr1/w;)V

    return-void
.end method

.method public constructor <init>(Lr1/E;Lr1/t;Lr1/w;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lr1/N;->a:Lr1/E;

    .line 3
    iput-object p2, p0, Lr1/N;->b:Lr1/t;

    .line 4
    iput-object p3, p0, Lr1/N;->c:Lr1/w;

    return-void
.end method

.method public static a(Lr1/N;JJLv1/y;Lv1/n;JLQ0/g;JLr1/w;LC1/i;I)Lr1/N;
    .locals 29

    move-object/from16 v0, p0

    move/from16 v1, p14

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lr1/N;->a:Lr1/E;

    iget-object v2, v2, Lr1/E;->a:LC1/o;

    invoke-interface {v2}, LC1/o;->a()J

    move-result-wide v2

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p1

    :goto_0
    and-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_1

    iget-object v4, v0, Lr1/N;->a:Lr1/E;

    iget-wide v4, v4, Lr1/E;->b:J

    move-wide v8, v4

    goto :goto_1

    :cond_1
    move-wide/from16 v8, p3

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lr1/N;->a:Lr1/E;

    iget-object v4, v4, Lr1/E;->c:Lv1/y;

    move-object v10, v4

    goto :goto_2

    :cond_2
    move-object/from16 v10, p5

    :goto_2
    iget-object v4, v0, Lr1/N;->a:Lr1/E;

    iget-object v11, v4, Lr1/E;->d:Lv1/u;

    iget-object v12, v4, Lr1/E;->e:Lv1/v;

    and-int/lit8 v5, v1, 0x20

    if-eqz v5, :cond_3

    iget-object v5, v4, Lr1/E;->f:Lv1/n;

    move-object v13, v5

    goto :goto_3

    :cond_3
    move-object/from16 v13, p6

    :goto_3
    iget-object v14, v4, Lr1/E;->g:Ljava/lang/String;

    and-int/lit16 v5, v1, 0x80

    if-eqz v5, :cond_4

    iget-wide v5, v4, Lr1/E;->h:J

    move-wide v15, v5

    goto :goto_4

    :cond_4
    move-wide/from16 v15, p7

    :goto_4
    iget-object v5, v4, Lr1/E;->i:LC1/a;

    iget-object v7, v4, Lr1/E;->j:LC1/p;

    iget-object v6, v4, Lr1/E;->k:Ly1/b;

    move-object/from16 v17, v14

    move-wide/from16 p1, v15

    iget-wide v14, v4, Lr1/E;->l:J

    move-object/from16 v18, v5

    iget-object v5, v4, Lr1/E;->m:LC1/l;

    move-object/from16 v22, v5

    iget-object v5, v4, Lr1/E;->n:LO0/O;

    move-object/from16 v16, v6

    and-int/lit16 v6, v1, 0x4000

    if-eqz v6, :cond_5

    iget-object v6, v4, Lr1/E;->o:LQ0/c;

    move-object/from16 v24, v6

    goto :goto_5

    :cond_5
    move-object/from16 v24, p9

    :goto_5
    iget-object v6, v0, Lr1/N;->b:Lr1/t;

    move-object/from16 v23, v5

    iget v5, v6, Lr1/t;->a:I

    move/from16 p4, v5

    iget v5, v6, Lr1/t;->b:I

    const/high16 v19, 0x20000

    and-int v19, v1, v19

    if-eqz v19, :cond_6

    move-wide/from16 v19, v14

    iget-wide v14, v6, Lr1/t;->c:J

    move-wide/from16 v25, v14

    goto :goto_6

    :cond_6
    move-wide/from16 v19, v14

    move-wide/from16 v25, p10

    :goto_6
    iget-object v15, v6, Lr1/t;->d:LC1/q;

    const/high16 v14, 0x80000

    and-int/2addr v14, v1

    if-eqz v14, :cond_7

    iget-object v0, v0, Lr1/N;->c:Lr1/w;

    goto :goto_7

    :cond_7
    move-object/from16 v0, p12

    :goto_7
    const/high16 v14, 0x100000

    and-int/2addr v1, v14

    if-eqz v1, :cond_8

    iget-object v1, v6, Lr1/t;->f:LC1/i;

    goto :goto_8

    :cond_8
    move-object/from16 v1, p13

    :goto_8
    iget v14, v6, Lr1/t;->g:I

    move-object/from16 p0, v1

    iget v1, v6, Lr1/t;->h:I

    iget-object v6, v6, Lr1/t;->i:LC1/s;

    move/from16 p12, v1

    new-instance v1, Lr1/N;

    move-object/from16 p14, v1

    new-instance v1, Lr1/E;

    move-object/from16 v21, v6

    iget-object v6, v4, Lr1/E;->a:LC1/o;

    move-object/from16 p3, v7

    invoke-interface {v6}, LC1/o;->a()J

    move-result-wide v6

    invoke-static {v2, v3, v6, v7}, LO0/u;->c(JJ)Z

    move-result v6

    if-eqz v6, :cond_9

    iget-object v2, v4, Lr1/E;->a:LC1/o;

    move-object v7, v2

    :goto_9
    move-object/from16 v2, v16

    move-object/from16 v3, v21

    goto :goto_b

    :cond_9
    const-wide/16 v6, 0x10

    cmp-long v4, v2, v6

    if-eqz v4, :cond_a

    new-instance v4, LC1/c;

    invoke-direct {v4, v2, v3}, LC1/c;-><init>(J)V

    goto :goto_a

    :cond_a
    sget-object v4, LC1/n;->a:LC1/n;

    :goto_a
    move-object v7, v4

    goto :goto_9

    :goto_b
    move-object v6, v1

    move-object/from16 v4, p3

    move/from16 v27, v14

    move-wide/from16 v20, v19

    move-object/from16 v14, v17

    move-object/from16 v28, v15

    move-wide/from16 v15, p1

    move-object/from16 v17, v18

    move-object/from16 v18, v4

    move-object/from16 v19, v2

    invoke-direct/range {v6 .. v24}, Lr1/E;-><init>(LC1/o;JLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)V

    new-instance v2, Lr1/t;

    if-eqz v0, :cond_b

    iget-object v4, v0, Lr1/w;->a:Lr1/v;

    goto :goto_c

    :cond_b
    const/4 v4, 0x0

    :goto_c
    move-object/from16 p3, v2

    move/from16 p5, v5

    move-wide/from16 p6, v25

    move-object/from16 p8, v28

    move-object/from16 p9, v4

    move-object/from16 p10, p0

    move/from16 p11, v27

    move-object/from16 p13, v3

    invoke-direct/range {p3 .. p13}, Lr1/t;-><init>(IIJLC1/q;Lr1/v;LC1/i;IILC1/s;)V

    move-object/from16 v3, p14

    invoke-direct {v3, v1, v2, v0}, Lr1/N;-><init>(Lr1/E;Lr1/t;Lr1/w;)V

    return-object v3
.end method

.method public static e(Lr1/N;JJLv1/y;Lv1/u;Lv1/n;JLC1/l;IJI)Lr1/N;
    .locals 28

    move-object/from16 v0, p0

    move/from16 v1, p14

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_0

    sget-wide v2, LD1/o;->c:J

    move-wide v9, v2

    goto :goto_0

    :cond_0
    move-wide/from16 v9, p3

    :goto_0
    and-int/lit8 v2, v1, 0x4

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    move-object v11, v3

    goto :goto_1

    :cond_1
    move-object/from16 v11, p5

    :goto_1
    and-int/lit8 v2, v1, 0x8

    if-eqz v2, :cond_2

    move-object v12, v3

    goto :goto_2

    :cond_2
    move-object/from16 v12, p6

    :goto_2
    and-int/lit8 v2, v1, 0x20

    if-eqz v2, :cond_3

    move-object v14, v3

    goto :goto_3

    :cond_3
    move-object/from16 v14, p7

    :goto_3
    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_4

    sget-wide v4, LD1/o;->c:J

    move-wide/from16 v16, v4

    goto :goto_4

    :cond_4
    move-wide/from16 v16, p8

    :goto_4
    sget-wide v21, LO0/u;->g:J

    and-int/lit16 v2, v1, 0x1000

    if-eqz v2, :cond_5

    move-object/from16 v23, v3

    goto :goto_5

    :cond_5
    move-object/from16 v23, p10

    :goto_5
    const v2, 0x8000

    and-int/2addr v2, v1

    if-eqz v2, :cond_6

    const/high16 v2, -0x80000000

    goto :goto_6

    :cond_6
    move/from16 v2, p11

    :goto_6
    const/high16 v4, 0x20000

    and-int/2addr v1, v4

    if-eqz v1, :cond_7

    sget-wide v4, LD1/o;->c:J

    move-wide/from16 v26, v4

    goto :goto_7

    :cond_7
    move-wide/from16 v26, p12

    :goto_7
    iget-object v4, v0, Lr1/N;->a:Lr1/E;

    const/high16 v8, 0x7fc00000    # Float.NaN

    const/4 v7, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-wide/from16 v5, p1

    invoke-static/range {v4 .. v25}, Lr1/F;->a(Lr1/E;JLO0/q;FJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;LQ0/c;)Lr1/E;

    move-result-object v1

    iget-object v4, v0, Lr1/N;->b:Lr1/t;

    const/high16 v5, -0x80000000

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, -0x80000000

    const/4 v10, 0x0

    move-object/from16 p1, v4

    move/from16 p2, v2

    move/from16 p3, v5

    move-wide/from16 p4, v26

    move-object/from16 p6, v6

    move-object/from16 p7, v3

    move-object/from16 p8, v7

    move/from16 p9, v8

    move/from16 p10, v9

    move-object/from16 p11, v10

    invoke-static/range {p1 .. p11}, Lr1/u;->a(Lr1/t;IIJLC1/q;Lr1/v;LC1/i;IILC1/s;)Lr1/t;

    move-result-object v2

    iget-object v3, v0, Lr1/N;->a:Lr1/E;

    if-ne v3, v1, :cond_8

    iget-object v3, v0, Lr1/N;->b:Lr1/t;

    if-ne v3, v2, :cond_8

    goto :goto_8

    :cond_8
    new-instance v0, Lr1/N;

    invoke-direct {v0, v1, v2}, Lr1/N;-><init>(Lr1/E;Lr1/t;)V

    :goto_8
    return-object v0
.end method


# virtual methods
.method public final b()J
    .locals 2

    iget-object v0, p0, Lr1/N;->a:Lr1/E;

    iget-object v0, v0, Lr1/E;->a:LC1/o;

    invoke-interface {v0}, LC1/o;->a()J

    move-result-wide v0

    return-wide v0
.end method

.method public final c(Lr1/N;)Z
    .locals 2

    if-eq p0, p1, :cond_1

    iget-object v0, p1, Lr1/N;->b:Lr1/t;

    iget-object v1, p0, Lr1/N;->b:Lr1/t;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lr1/N;->a:Lr1/E;

    iget-object p1, p1, Lr1/N;->a:Lr1/E;

    invoke-virtual {v0, p1}, Lr1/E;->a(Lr1/E;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public final d(Lr1/N;)Lr1/N;
    .locals 3

    if-eqz p1, :cond_1

    sget-object v0, Lr1/N;->d:Lr1/N;

    invoke-virtual {p1, v0}, Lr1/N;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lr1/N;

    iget-object v1, p0, Lr1/N;->a:Lr1/E;

    iget-object v2, p1, Lr1/N;->a:Lr1/E;

    invoke-virtual {v1, v2}, Lr1/E;->c(Lr1/E;)Lr1/E;

    move-result-object v1

    iget-object v2, p0, Lr1/N;->b:Lr1/t;

    iget-object p1, p1, Lr1/N;->b:Lr1/t;

    invoke-virtual {v2, p1}, Lr1/t;->a(Lr1/t;)Lr1/t;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lr1/N;-><init>(Lr1/E;Lr1/t;)V

    return-object v0

    :cond_1
    :goto_0
    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lr1/N;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lr1/N;

    iget-object v1, p1, Lr1/N;->a:Lr1/E;

    iget-object v3, p0, Lr1/N;->a:Lr1/E;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lr1/N;->b:Lr1/t;

    iget-object v3, p1, Lr1/N;->b:Lr1/t;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lr1/N;->c:Lr1/w;

    iget-object p1, p1, Lr1/N;->c:Lr1/w;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final hashCode()I
    .locals 2

    iget-object v0, p0, Lr1/N;->a:Lr1/E;

    invoke-virtual {v0}, Lr1/E;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lr1/N;->b:Lr1/t;

    invoke-virtual {v1}, Lr1/t;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lr1/N;->c:Lr1/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lr1/w;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TextStyle(color="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lr1/N;->b()J

    move-result-wide v1

    invoke-static {v1, v2}, LO0/u;->i(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", brush="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/N;->a:Lr1/E;

    iget-object v2, v1, Lr1/E;->a:LC1/o;

    invoke-interface {v2}, LC1/o;->d()LO0/q;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", alpha="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->a:LC1/o;

    invoke-interface {v2}, LC1/o;->c()F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ", fontSize="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v1, Lr1/E;->b:J

    invoke-static {v2, v3}, LD1/o;->d(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fontWeight="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->c:Lv1/y;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fontStyle="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->d:Lv1/u;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fontSynthesis="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->e:Lv1/v;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fontFamily="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->f:Lv1/n;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fontFeatureSettings="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->g:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", letterSpacing="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v1, Lr1/E;->h:J

    invoke-static {v2, v3}, LD1/o;->d(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", baselineShift="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->i:LC1/a;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", textGeometricTransform="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->j:LC1/p;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", localeList="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->k:Ly1/b;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", background="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v1, Lr1/E;->l:J

    const-string v4, ", textDecoration="

    invoke-static {v2, v3, v0, v4}, LA/f;->u(JLjava/lang/StringBuilder;Ljava/lang/String;)V

    iget-object v2, v1, Lr1/E;->m:LC1/l;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", shadow="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/E;->n:LO0/O;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", drawStyle="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lr1/E;->o:LQ0/c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", textAlign="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr1/N;->b:Lr1/t;

    iget v2, v1, Lr1/t;->a:I

    invoke-static {v2}, LC1/k;->c(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", textDirection="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lr1/t;->b:I

    invoke-static {v2}, LC1/m;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", lineHeight="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v1, Lr1/t;->c:J

    invoke-static {v2, v3}, LD1/o;->d(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", textIndent="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/t;->d:LC1/q;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", platformStyle="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lr1/N;->c:Lr1/w;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", lineHeightStyle="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lr1/t;->f:LC1/i;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", lineBreak="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lr1/t;->g:I

    invoke-static {v2}, LC1/e;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", hyphens="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lr1/t;->h:I

    invoke-static {v2}, LC1/d;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", textMotion="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lr1/t;->i:LC1/s;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
