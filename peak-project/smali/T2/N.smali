.class public abstract LT2/N;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff8d8d8eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LT2/N;->a:J

    const-wide v0, 0xff8e8e93L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    return-void
.end method

.method public static final a(Ljava/lang/String;LT2/L;LT2/u;Ljava/util/List;LT/H0;LK4/a;LK4/a;LK4/c;LO0/g;Lv0/r;I)V
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p9

    move/from16 v11, p10

    const-string v0, "username"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "data"

    move-object/from16 v12, p1

    invoke-static {v12, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bento"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "goals"

    move-object/from16 v13, p3

    invoke-static {v13, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scroll"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onOpenLast"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onAddGoal"

    move-object/from16 v14, p6

    invoke-static {v14, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onEditGoal"

    move-object/from16 v15, p7

    invoke-static {v15, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x12319266

    invoke-virtual {v10, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v10, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v11

    goto :goto_1

    :cond_1
    move v0, v11

    :goto_1
    and-int/lit16 v1, v11, 0x180

    if-nez v1, :cond_3

    invoke-virtual {v10, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x100

    goto :goto_2

    :cond_2
    const/16 v1, 0x80

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v11, 0x6000

    if-nez v1, :cond_5

    invoke-virtual {v10, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x4000

    goto :goto_3

    :cond_4
    const/16 v1, 0x2000

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    const/high16 v1, 0x30000

    and-int/2addr v1, v11

    if-nez v1, :cond_7

    invoke-virtual {v10, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/high16 v1, 0x20000

    goto :goto_4

    :cond_6
    const/high16 v1, 0x10000

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    const/high16 v1, 0x6000000

    and-int/2addr v1, v11

    move-object/from16 v5, p8

    if-nez v1, :cond_9

    invoke-virtual {v10, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/high16 v1, 0x4000000

    goto :goto_5

    :cond_8
    const/high16 v1, 0x2000000

    :goto_5
    or-int/2addr v0, v1

    :cond_9
    const v1, 0x2012083

    and-int/2addr v1, v0

    const v2, 0x2012082

    const/4 v4, 0x1

    if-eq v1, v2, :cond_a

    move v1, v4

    goto :goto_6

    :cond_a
    const/4 v1, 0x0

    :goto_6
    and-int/2addr v0, v4

    invoke-virtual {v10, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_b

    new-instance v3, LR2/h;

    move-object v0, v3

    move-object/from16 v1, p4

    move-object/from16 v2, p2

    move-object v6, v3

    move-object/from16 v3, p0

    move v7, v4

    move-object/from16 v4, p8

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LR2/h;-><init>(LT/H0;LT2/u;Ljava/lang/String;LO0/g;LK4/a;)V

    const v0, 0x5f3f123a

    invoke-static {v0, v6, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v1, 0x30

    const/4 v2, 0x0

    invoke-static {v2, v0, v10, v1, v7}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_7

    :cond_b
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    :goto_7
    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_c

    new-instance v7, LT2/M;

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object v12, v7

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object v13, v10

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, LT2/M;-><init>(Ljava/lang/String;LT2/L;LT2/u;Ljava/util/List;LT/H0;LK4/a;LK4/a;LK4/c;LO0/g;I)V

    iput-object v12, v13, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method
