.class public final Lz1/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr1/s;


# instance fields
.field public final I:Ljava/lang/String;

.field public final J:Lr1/N;

.field public final K:Ljava/util/List;

.field public final L:Ljava/util/List;

.field public final M:Lv1/m;

.field public final N:LD1/c;

.field public final O:Lz1/e;

.field public final P:Ljava/lang/CharSequence;

.field public final Q:Ls1/e;

.field public R:Lz1/l;

.field public final S:Z

.field public final T:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Lr1/N;Ljava/util/List;Ljava/util/List;Lv1/m;LD1/c;)V
    .locals 37

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p6

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v8, p1

    iput-object v8, v0, Lz1/c;->I:Ljava/lang/String;

    iput-object v1, v0, Lz1/c;->J:Lr1/N;

    iput-object v2, v0, Lz1/c;->K:Ljava/util/List;

    move-object/from16 v8, p4

    iput-object v8, v0, Lz1/c;->L:Ljava/util/List;

    move-object/from16 v8, p5

    iput-object v8, v0, Lz1/c;->M:Lv1/m;

    iput-object v3, v0, Lz1/c;->N:LD1/c;

    new-instance v8, Lz1/e;

    invoke-interface/range {p6 .. p6}, LD1/c;->j()F

    move-result v9

    invoke-direct {v8, v7}, Landroid/text/TextPaint;-><init>(I)V

    iput v9, v8, Landroid/text/TextPaint;->density:F

    sget-object v9, LC1/l;->b:LC1/l;

    iput-object v9, v8, Lz1/e;->b:LC1/l;

    const/4 v9, 0x3

    iput v9, v8, Lz1/e;->c:I

    sget-object v10, LO0/O;->d:LO0/O;

    iput-object v10, v8, Lz1/e;->d:LO0/O;

    iput-object v8, v0, Lz1/c;->O:Lz1/e;

    iget-object v10, v1, Lr1/N;->c:Lr1/w;

    sget-object v10, Lz1/i;->a:Lx/w;

    sget-object v10, Lz1/i;->a:Lx/w;

    iget-object v11, v10, Lx/w;->I:Ljava/lang/Object;

    check-cast v11, Lv0/T0;

    if-eqz v11, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Li2/i;->d()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {v10}, Lx/w;->e()Lv0/T0;

    move-result-object v11

    iput-object v11, v10, Lx/w;->I:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    sget-object v11, Lz1/j;->a:Lz1/k;

    :goto_0
    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    iput-boolean v10, v0, Lz1/c;->S:Z

    iget-object v10, v1, Lr1/N;->b:Lr1/t;

    iget v11, v10, Lr1/t;->b:I

    iget-object v1, v1, Lr1/N;->a:Lr1/E;

    iget-object v12, v1, Lr1/E;->k:Ly1/b;

    const/4 v13, 0x4

    invoke-static {v11, v13}, LC1/m;->a(II)Z

    move-result v13

    if-eqz v13, :cond_3

    :cond_2
    :goto_1
    move v11, v5

    goto :goto_3

    :cond_3
    const/4 v13, 0x5

    invoke-static {v11, v13}, LC1/m;->a(II)Z

    move-result v13

    if-eqz v13, :cond_5

    :cond_4
    move v11, v9

    goto :goto_3

    :cond_5
    invoke-static {v11, v7}, LC1/m;->a(II)Z

    move-result v13

    if-eqz v13, :cond_6

    move v11, v6

    goto :goto_3

    :cond_6
    invoke-static {v11, v5}, LC1/m;->a(II)Z

    move-result v13

    if-eqz v13, :cond_7

    move v11, v7

    goto :goto_3

    :cond_7
    invoke-static {v11, v9}, LC1/m;->a(II)Z

    move-result v13

    if-nez v13, :cond_9

    const/high16 v13, -0x80000000

    invoke-static {v11, v13}, LC1/m;->a(II)Z

    move-result v11

    if-eqz v11, :cond_8

    goto :goto_2

    :cond_8
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid TextDirection."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9
    :goto_2
    if-eqz v12, :cond_a

    iget-object v11, v12, Ly1/b;->I:Ljava/util/List;

    invoke-interface {v11, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ly1/a;

    iget-object v11, v11, Ly1/a;->a:Ljava/util/Locale;

    if-nez v11, :cond_b

    :cond_a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    :cond_b
    invoke-static {v11}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v11

    if-eqz v11, :cond_2

    if-eq v11, v7, :cond_4

    goto :goto_1

    :goto_3
    iput v11, v0, Lz1/c;->T:I

    new-instance v11, LZ2/e;

    invoke-direct {v11, v7, v0}, LZ2/e;-><init>(ILjava/lang/Object;)V

    iget-object v10, v10, Lr1/t;->i:LC1/s;

    if-nez v10, :cond_c

    sget-object v10, LC1/s;->c:LC1/s;

    :cond_c
    iget-boolean v12, v10, LC1/s;->b:Z

    if-eqz v12, :cond_d

    invoke-virtual {v8}, Landroid/graphics/Paint;->getFlags()I

    move-result v12

    or-int/lit16 v12, v12, 0x80

    goto :goto_4

    :cond_d
    invoke-virtual {v8}, Landroid/graphics/Paint;->getFlags()I

    move-result v12

    and-int/lit16 v12, v12, -0x81

    :goto_4
    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setFlags(I)V

    iget v10, v10, LC1/s;->a:I

    invoke-static {v10, v7}, LC1/r;->a(II)Z

    move-result v12

    if-eqz v12, :cond_e

    invoke-virtual {v8}, Landroid/graphics/Paint;->getFlags()I

    move-result v9

    or-int/lit8 v9, v9, 0x40

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setFlags(I)V

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setHinting(I)V

    goto :goto_5

    :cond_e
    invoke-static {v10, v5}, LC1/r;->a(II)Z

    move-result v12

    if-eqz v12, :cond_f

    invoke-virtual {v8}, Landroid/graphics/Paint;->getFlags()I

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setHinting(I)V

    goto :goto_5

    :cond_f
    invoke-static {v10, v9}, LC1/r;->a(II)Z

    move-result v9

    if-eqz v9, :cond_10

    invoke-virtual {v8}, Landroid/graphics/Paint;->getFlags()I

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setHinting(I)V

    goto :goto_5

    :cond_10
    invoke-virtual {v8}, Landroid/graphics/Paint;->getFlags()I

    :goto_5
    invoke-interface/range {p3 .. p3}, Ljava/util/Collection;->size()I

    move-result v9

    move v10, v6

    :goto_6
    if-ge v10, v9, :cond_12

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lr1/e;

    iget-object v14, v14, Lr1/e;->a:Ljava/lang/Object;

    instance-of v14, v14, Lr1/E;

    if-eqz v14, :cond_11

    goto :goto_7

    :cond_11
    add-int/2addr v10, v7

    goto :goto_6

    :cond_12
    const/4 v13, 0x0

    :goto_7
    if-eqz v13, :cond_13

    move v2, v7

    goto :goto_8

    :cond_13
    move v2, v6

    :goto_8
    iget-wide v9, v1, Lr1/E;->b:J

    invoke-static {v9, v10}, LD1/o;->b(J)J

    move-result-wide v9

    const-wide v13, 0x100000000L

    invoke-static {v9, v10, v13, v14}, LD1/p;->a(JJ)Z

    move-result v15

    const-wide v4, 0x200000000L

    iget-wide v12, v1, Lr1/E;->b:J

    if-eqz v15, :cond_14

    invoke-interface {v3, v12, v13}, LD1/c;->q0(J)F

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    goto :goto_9

    :cond_14
    invoke-static {v9, v10, v4, v5}, LD1/p;->a(JJ)Z

    move-result v9

    if-eqz v9, :cond_15

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextSize()F

    move-result v9

    invoke-static {v12, v13}, LD1/o;->c(J)F

    move-result v10

    mul-float/2addr v10, v9

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_15
    :goto_9
    iget-object v9, v1, Lr1/E;->c:Lv1/y;

    iget-object v10, v1, Lr1/E;->d:Lv1/u;

    iget-object v12, v1, Lr1/E;->f:Lv1/n;

    if-nez v12, :cond_16

    if-nez v10, :cond_16

    if-eqz v9, :cond_1b

    :cond_16
    if-nez v9, :cond_17

    sget-object v9, Lv1/y;->M:Lv1/y;

    :cond_17
    if-eqz v10, :cond_18

    iget v10, v10, Lv1/u;->a:I

    goto :goto_a

    :cond_18
    move v10, v6

    :goto_a
    iget-object v13, v1, Lr1/E;->e:Lv1/v;

    if-eqz v13, :cond_19

    iget v13, v13, Lv1/v;->a:I

    goto :goto_b

    :cond_19
    const v13, 0xffff

    :goto_b
    iget-object v14, v11, LZ2/e;->J:Ljava/lang/Object;

    check-cast v14, Lz1/c;

    iget-object v15, v14, Lz1/c;->M:Lv1/m;

    check-cast v15, Lv1/o;

    invoke-virtual {v15, v12, v9, v10, v13}, Lv1/o;->b(Lv1/n;Lv1/y;II)Lv1/L;

    move-result-object v9

    instance-of v10, v9, Lv1/K;

    const-string v12, "null cannot be cast to non-null type android.graphics.Typeface"

    if-nez v10, :cond_1a

    new-instance v10, Lz1/l;

    iget-object v13, v14, Lz1/c;->R:Lz1/l;

    invoke-direct {v10, v9, v13}, Lz1/l;-><init>(Lv1/L;Lz1/l;)V

    iput-object v10, v14, Lz1/c;->R:Lz1/l;

    iget-object v9, v10, Lz1/l;->c:Ljava/lang/Object;

    invoke-static {v9, v12}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Landroid/graphics/Typeface;

    goto :goto_c

    :cond_1a
    check-cast v9, Lv1/K;

    iget-object v9, v9, Lv1/K;->I:Ljava/lang/Object;

    invoke-static {v9, v12}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Landroid/graphics/Typeface;

    :goto_c
    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_1b
    const/16 v9, 0xa

    iget-object v10, v1, Lr1/E;->k:Ly1/b;

    if-eqz v10, :cond_1d

    sget-object v12, Ly1/b;->K:Ly1/b;

    sget-object v12, Ly1/c;->a:LB/d;

    invoke-virtual {v12}, LB/d;->l()Ly1/b;

    move-result-object v12

    invoke-virtual {v10, v12}, Ly1/b;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1d

    new-instance v12, Ljava/util/ArrayList;

    invoke-static {v10, v9}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v10, v10, Ly1/b;->I:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_d
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ly1/a;

    iget-object v13, v13, Ly1/a;->a:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1c
    new-array v10, v6, [Ljava/util/Locale;

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Ljava/util/Locale;

    array-length v12, v10

    invoke-static {v10, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Ljava/util/Locale;

    new-instance v12, Landroid/os/LocaleList;

    invoke-direct {v12, v10}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setTextLocales(Landroid/os/LocaleList;)V

    :cond_1d
    iget-object v10, v1, Lr1/E;->g:Ljava/lang/String;

    if-eqz v10, :cond_1e

    const-string v12, ""

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1e

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setFontFeatureSettings(Ljava/lang/String;)V

    :cond_1e
    iget-object v10, v1, Lr1/E;->j:LC1/p;

    if-eqz v10, :cond_1f

    sget-object v12, LC1/p;->c:LC1/p;

    invoke-virtual {v10, v12}, LC1/p;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1f

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextScaleX()F

    move-result v12

    iget v13, v10, LC1/p;->a:F

    mul-float/2addr v12, v13

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setTextScaleX(F)V

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextSkewX()F

    move-result v12

    iget v10, v10, LC1/p;->b:F

    add-float/2addr v12, v10

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setTextSkewX(F)V

    :cond_1f
    iget-object v10, v1, Lr1/E;->a:LC1/o;

    invoke-interface {v10}, LC1/o;->a()J

    move-result-wide v12

    invoke-virtual {v8, v12, v13}, Lz1/e;->d(J)V

    invoke-interface {v10}, LC1/o;->d()LO0/q;

    move-result-object v12

    invoke-interface {v10}, LC1/o;->c()F

    move-result v10

    const-wide v13, 0x7fc000007fc00000L    # 2.247117487993712E307

    invoke-virtual {v8, v12, v13, v14, v10}, Lz1/e;->c(LO0/q;JF)V

    iget-object v10, v1, Lr1/E;->n:LO0/O;

    invoke-virtual {v8, v10}, Lz1/e;->f(LO0/O;)V

    iget-object v10, v1, Lr1/E;->m:LC1/l;

    invoke-virtual {v8, v10}, Lz1/e;->g(LC1/l;)V

    iget-object v10, v1, Lr1/E;->o:LQ0/c;

    invoke-virtual {v8, v10}, Lz1/e;->e(LQ0/c;)V

    iget-wide v12, v1, Lr1/E;->h:J

    invoke-static {v12, v13}, LD1/o;->b(J)J

    move-result-wide v14

    const-wide v9, 0x100000000L

    invoke-static {v14, v15, v9, v10}, LD1/p;->a(JJ)Z

    move-result v14

    const/4 v9, 0x0

    if-eqz v14, :cond_22

    invoke-static {v12, v13}, LD1/o;->c(J)F

    move-result v10

    cmpg-float v10, v10, v9

    if-nez v10, :cond_20

    goto :goto_e

    :cond_20
    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextSize()F

    move-result v10

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextScaleX()F

    move-result v14

    mul-float/2addr v14, v10

    invoke-interface {v3, v12, v13}, LD1/c;->q0(J)F

    move-result v3

    cmpg-float v10, v14, v9

    if-nez v10, :cond_21

    goto :goto_f

    :cond_21
    div-float/2addr v3, v14

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    goto :goto_f

    :cond_22
    :goto_e
    invoke-static {v12, v13}, LD1/o;->b(J)J

    move-result-wide v14

    invoke-static {v14, v15, v4, v5}, LD1/p;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-static {v12, v13}, LD1/o;->c(J)F

    move-result v3

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    :cond_23
    :goto_f
    if-eqz v2, :cond_25

    invoke-static {v12, v13}, LD1/o;->b(J)J

    move-result-wide v2

    const-wide v14, 0x100000000L

    invoke-static {v2, v3, v14, v15}, LD1/p;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-static {v12, v13}, LD1/o;->c(J)F

    move-result v2

    cmpg-float v2, v2, v9

    if-nez v2, :cond_24

    goto :goto_10

    :cond_24
    move v2, v7

    goto :goto_11

    :cond_25
    :goto_10
    move v2, v6

    :goto_11
    sget-wide v14, LO0/u;->g:J

    iget-wide v4, v1, Lr1/E;->l:J

    invoke-static {v4, v5, v14, v15}, LO0/u;->c(JJ)Z

    move-result v3

    if-nez v3, :cond_26

    sget-wide v6, LO0/u;->f:J

    invoke-static {v4, v5, v6, v7}, LO0/u;->c(JJ)Z

    move-result v6

    if-nez v6, :cond_26

    const/4 v6, 0x1

    goto :goto_12

    :cond_26
    const/4 v6, 0x0

    :goto_12
    iget-object v1, v1, Lr1/E;->i:LC1/a;

    if-eqz v1, :cond_28

    iget v7, v1, LC1/a;->a:F

    invoke-static {v7, v9}, Ljava/lang/Float;->compare(FF)I

    move-result v7

    if-nez v7, :cond_27

    goto :goto_13

    :cond_27
    const/4 v7, 0x1

    goto :goto_14

    :cond_28
    :goto_13
    const/4 v7, 0x0

    :goto_14
    if-nez v2, :cond_29

    if-nez v6, :cond_29

    if-nez v7, :cond_29

    const/4 v1, 0x0

    goto :goto_19

    :cond_29
    if-eqz v2, :cond_2a

    :goto_15
    move-wide/from16 v27, v12

    goto :goto_16

    :cond_2a
    sget-wide v12, LD1/o;->c:J

    goto :goto_15

    :goto_16
    if-eqz v6, :cond_2b

    move-wide/from16 v32, v4

    goto :goto_17

    :cond_2b
    move-wide/from16 v32, v14

    :goto_17
    if-eqz v7, :cond_2c

    move-object/from16 v29, v1

    goto :goto_18

    :cond_2c
    const/16 v29, 0x0

    :goto_18
    new-instance v1, Lr1/E;

    move-object/from16 v17, v1

    const/16 v34, 0x0

    const/16 v35, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const v36, 0xf67f

    invoke-direct/range {v17 .. v36}, Lr1/E;-><init>(JJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;I)V

    :goto_19
    if-eqz v1, :cond_2e

    iget-object v2, v0, Lz1/c;->K:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    :goto_1a
    if-ge v5, v2, :cond_2f

    if-nez v5, :cond_2d

    new-instance v6, Lr1/e;

    iget-object v7, v0, Lz1/c;->I:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v3, 0x0

    invoke-direct {v6, v3, v7, v1}, Lr1/e;-><init>(IILjava/lang/Object;)V

    const/4 v7, 0x1

    goto :goto_1b

    :cond_2d
    iget-object v6, v0, Lz1/c;->K:Ljava/util/List;

    const/4 v7, 0x1

    add-int/lit8 v8, v5, -0x1

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lr1/e;

    :goto_1b
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v5, v7

    goto :goto_1a

    :cond_2e
    iget-object v4, v0, Lz1/c;->K:Ljava/util/List;

    :cond_2f
    iget-object v1, v0, Lz1/c;->I:Ljava/lang/String;

    iget-object v2, v0, Lz1/c;->O:Lz1/e;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    iget-object v5, v0, Lz1/c;->J:Lr1/N;

    iget-object v6, v0, Lz1/c;->L:Ljava/util/List;

    iget-object v7, v0, Lz1/c;->N:LD1/c;

    iget-boolean v10, v0, Lz1/c;->S:Z

    sget-object v12, Lz1/b;->a:Lz1/a;

    if-eqz v10, :cond_31

    invoke-static {}, Li2/i;->d()Z

    move-result v10

    if-eqz v10, :cond_31

    iget-object v10, v5, Lr1/N;->c:Lr1/w;

    if-eqz v10, :cond_30

    iget-object v10, v10, Lr1/w;->a:Lr1/v;

    :cond_30
    invoke-static {}, Li2/i;->a()Li2/i;

    move-result-object v10

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v3, 0x0

    invoke-virtual {v10, v3, v12, v3, v1}, Li2/i;->g(IIILjava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-static {v10}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_1c

    :cond_31
    move-object v10, v1

    :goto_1c
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v12

    const-wide/16 v13, 0x0

    const-wide v17, 0xff00000000L

    if-eqz v12, :cond_32

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_32

    iget-object v12, v5, Lr1/N;->b:Lr1/t;

    iget-object v12, v12, Lr1/t;->d:LC1/q;

    sget-object v15, LC1/q;->c:LC1/q;

    invoke-static {v12, v15}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_32

    iget-object v12, v5, Lr1/N;->b:Lr1/t;

    iget-wide v8, v12, Lr1/t;->c:J

    and-long v8, v8, v17

    cmp-long v8, v8, v13

    if-nez v8, :cond_32

    goto/16 :goto_45

    :cond_32
    instance-of v8, v10, Landroid/text/Spannable;

    if-eqz v8, :cond_33

    check-cast v10, Landroid/text/Spannable;

    goto :goto_1d

    :cond_33
    new-instance v8, Landroid/text/SpannableString;

    invoke-direct {v8, v10}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    move-object v10, v8

    :goto_1d
    iget-object v8, v5, Lr1/N;->a:Lr1/E;

    iget-object v8, v8, Lr1/E;->m:LC1/l;

    sget-object v9, LC1/l;->c:LC1/l;

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_34

    sget-object v8, Lz1/b;->a:Lz1/a;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x0

    const/16 v9, 0x21

    invoke-interface {v10, v8, v3, v1, v9}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_34
    iget-object v1, v5, Lr1/N;->c:Lr1/w;

    if-eqz v1, :cond_35

    iget-object v1, v1, Lr1/w;->a:Lr1/v;

    if-eqz v1, :cond_35

    iget-boolean v1, v1, Lr1/v;->a:Z

    goto :goto_1e

    :cond_35
    const/4 v1, 0x0

    :goto_1e
    iget-object v9, v5, Lr1/N;->b:Lr1/t;

    if-eqz v1, :cond_36

    iget-object v1, v9, Lr1/t;->f:LC1/i;

    if-nez v1, :cond_36

    move-object v1, v4

    iget-wide v3, v9, Lr1/t;->c:J

    invoke-static {v3, v4, v2, v7}, LN3/t;->a(JFLD1/c;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_3d

    new-instance v4, Lu1/g;

    invoke-direct {v4, v3}, Lu1/g;-><init>(F)V

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v8, 0x0

    const/16 v12, 0x21

    invoke-interface {v10, v4, v8, v3, v12}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_24

    :cond_36
    move-object v1, v4

    iget-object v4, v9, Lr1/t;->f:LC1/i;

    if-nez v4, :cond_37

    sget-object v4, LC1/i;->c:LC1/i;

    :cond_37
    iget-wide v13, v9, Lr1/t;->c:J

    invoke-static {v13, v14, v2, v7}, LN3/t;->a(JFLD1/c;)F

    move-result v22

    invoke-static/range {v22 .. v22}, Ljava/lang/Float;->isNaN(F)Z

    move-result v8

    if-nez v8, :cond_3d

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-nez v8, :cond_38

    goto :goto_1f

    :cond_38
    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-eqz v8, :cond_3c

    invoke-static {v10}, LS4/j;->m(Ljava/lang/CharSequence;)I

    move-result v8

    invoke-interface {v10, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    const/16 v12, 0xa

    if-ne v8, v12, :cond_39

    :goto_1f
    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v8

    const/4 v12, 0x1

    add-int/2addr v8, v12

    :goto_20
    move/from16 v23, v8

    goto :goto_21

    :cond_39
    const/4 v12, 0x1

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v8

    goto :goto_20

    :goto_21
    new-instance v13, Lu1/h;

    iget v14, v4, LC1/i;->b:I

    and-int/lit8 v15, v14, 0x1

    if-lez v15, :cond_3a

    const/16 v24, 0x1

    goto :goto_22

    :cond_3a
    const/16 v24, 0x0

    :goto_22
    and-int/lit8 v12, v14, 0x10

    if-lez v12, :cond_3b

    const/16 v25, 0x1

    goto :goto_23

    :cond_3b
    const/16 v25, 0x0

    :goto_23
    const/16 v27, 0x0

    iget v4, v4, LC1/i;->a:F

    move-object/from16 v21, v13

    move/from16 v26, v4

    invoke-direct/range {v21 .. v27}, Lu1/h;-><init>(FIZZFZ)V

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v3, 0x0

    const/16 v12, 0x21

    invoke-interface {v10, v13, v3, v4, v12}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_24

    :cond_3c
    new-instance v1, Ljava/util/NoSuchElementException;

    const-string v2, "Char sequence is empty."

    invoke-direct {v1, v2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3d
    :goto_24
    iget-object v4, v9, Lr1/t;->d:LC1/q;

    if-eqz v4, :cond_45

    const/4 v3, 0x0

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v12

    iget-wide v14, v4, LC1/q;->a:J

    invoke-static {v14, v15, v12, v13}, LD1/o;->a(JJ)Z

    move-result v12

    move-object v13, v9

    iget-wide v8, v4, LC1/q;->b:J

    move-object/from16 p4, v13

    if-eqz v12, :cond_3e

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v12

    invoke-static {v8, v9, v12, v13}, LD1/o;->a(JJ)Z

    move-result v4

    if-nez v4, :cond_46

    :cond_3e
    and-long v12, v14, v17

    const-wide/16 v19, 0x0

    cmp-long v4, v12, v19

    if-nez v4, :cond_3f

    goto/16 :goto_27

    :cond_3f
    and-long v12, v8, v17

    cmp-long v4, v12, v19

    if-nez v4, :cond_40

    goto/16 :goto_27

    :cond_40
    invoke-static {v14, v15}, LD1/o;->b(J)J

    move-result-wide v12

    const-wide v3, 0x100000000L

    invoke-static {v12, v13, v3, v4}, LD1/p;->a(JJ)Z

    move-result v18

    if-eqz v18, :cond_41

    invoke-interface {v7, v14, v15}, LD1/c;->q0(J)F

    move-result v12

    const-wide v3, 0x200000000L

    goto :goto_25

    :cond_41
    const-wide v3, 0x200000000L

    invoke-static {v12, v13, v3, v4}, LD1/p;->a(JJ)Z

    move-result v12

    if-eqz v12, :cond_42

    invoke-static {v14, v15}, LD1/o;->c(J)F

    move-result v12

    mul-float/2addr v12, v2

    goto :goto_25

    :cond_42
    const/4 v12, 0x0

    :goto_25
    invoke-static {v8, v9}, LD1/o;->b(J)J

    move-result-wide v13

    const-wide v3, 0x100000000L

    invoke-static {v13, v14, v3, v4}, LD1/p;->a(JJ)Z

    move-result v15

    if-eqz v15, :cond_43

    invoke-interface {v7, v8, v9}, LD1/c;->q0(J)F

    move-result v2

    goto :goto_26

    :cond_43
    const-wide v3, 0x200000000L

    invoke-static {v13, v14, v3, v4}, LD1/p;->a(JJ)Z

    move-result v13

    if-eqz v13, :cond_44

    invoke-static {v8, v9}, LD1/o;->c(J)F

    move-result v3

    mul-float/2addr v2, v3

    goto :goto_26

    :cond_44
    const/4 v2, 0x0

    :goto_26
    new-instance v3, Landroid/text/style/LeadingMarginSpan$Standard;

    float-to-double v8, v12

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-float v4, v8

    float-to-int v4, v4

    float-to-double v8, v2

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-float v2, v8

    float-to-int v2, v2

    invoke-direct {v3, v4, v2}, Landroid/text/style/LeadingMarginSpan$Standard;-><init>(II)V

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v4, 0x0

    const/16 v8, 0x21

    invoke-interface {v10, v3, v4, v2, v8}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_27

    :cond_45
    move-object/from16 p4, v9

    :cond_46
    :goto_27
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v8, 0x0

    :goto_28
    if-ge v8, v4, :cond_4a

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lr1/e;

    iget-object v12, v9, Lr1/e;->a:Ljava/lang/Object;

    instance-of v13, v12, Lr1/E;

    if-eqz v13, :cond_49

    move-object v13, v12

    check-cast v13, Lr1/E;

    iget-object v14, v13, Lr1/E;->f:Lv1/n;

    if-nez v14, :cond_48

    iget-object v14, v13, Lr1/E;->d:Lv1/u;

    if-nez v14, :cond_48

    iget-object v13, v13, Lr1/E;->c:Lv1/y;

    if-eqz v13, :cond_47

    goto :goto_29

    :cond_47
    check-cast v12, Lr1/E;

    iget-object v12, v12, Lr1/E;->e:Lv1/v;

    if-eqz v12, :cond_49

    :cond_48
    :goto_29
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_49
    const/4 v9, 0x1

    add-int/lit8 v12, v8, 0x1

    move v8, v12

    goto :goto_28

    :cond_4a
    iget-object v4, v5, Lr1/N;->a:Lr1/E;

    iget-object v5, v4, Lr1/E;->f:Lv1/n;

    if-nez v5, :cond_4d

    iget-object v9, v4, Lr1/E;->d:Lv1/u;

    if-nez v9, :cond_4d

    iget-object v9, v4, Lr1/E;->c:Lv1/y;

    if-eqz v9, :cond_4b

    goto :goto_2a

    :cond_4b
    iget-object v9, v4, Lr1/E;->e:Lv1/v;

    if-eqz v9, :cond_4c

    goto :goto_2a

    :cond_4c
    const/4 v9, 0x0

    goto :goto_2b

    :cond_4d
    :goto_2a
    new-instance v9, Lr1/E;

    move-object/from16 v17, v9

    const/16 v35, 0x0

    const v36, 0xffc3

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    iget-object v12, v4, Lr1/E;->c:Lv1/y;

    move-object/from16 v22, v12

    iget-object v12, v4, Lr1/E;->d:Lv1/u;

    move-object/from16 v23, v12

    iget-object v4, v4, Lr1/E;->e:Lv1/v;

    move-object/from16 v24, v4

    const/16 v26, 0x0

    const-wide/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const-wide/16 v32, 0x0

    const/16 v34, 0x0

    move-object/from16 v25, v5

    invoke-direct/range {v17 .. v36}, Lr1/E;-><init>(JJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;I)V

    :goto_2b
    new-instance v4, LA1/a;

    const/4 v3, 0x0

    invoke-direct {v4, v10, v3, v11}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v8, 0x1

    if-gt v5, v8, :cond_4f

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_57

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr1/e;

    iget-object v5, v5, Lr1/e;->a:Ljava/lang/Object;

    check-cast v5, Lr1/E;

    if-nez v9, :cond_4e

    goto :goto_2c

    :cond_4e
    invoke-virtual {v9, v5}, Lr1/E;->c(Lr1/E;)Lr1/E;

    move-result-object v5

    :goto_2c
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lr1/e;

    iget v9, v9, Lr1/e;->b:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr1/e;

    iget v2, v2, Lr1/e;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v5, v9, v2}, LA1/a;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_33

    :cond_4f
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v11, 0x2

    mul-int/lit8 v12, v5, 0x2

    new-array v11, v12, [I

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v14, 0x0

    :goto_2d
    if-ge v14, v13, :cond_50

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lr1/e;

    iget v3, v15, Lr1/e;->b:I

    aput v3, v11, v14

    add-int v3, v14, v5

    iget v15, v15, Lr1/e;->c:I

    aput v15, v11, v3

    const/4 v3, 0x1

    add-int/2addr v14, v3

    goto :goto_2d

    :cond_50
    const/4 v3, 0x1

    if-le v12, v3, :cond_51

    invoke-static {v11}, Ljava/util/Arrays;->sort([I)V

    :cond_51
    if-eqz v12, :cond_75

    const/4 v3, 0x0

    aget v5, v11, v3

    move v13, v5

    const/4 v5, 0x0

    :goto_2e
    if-ge v5, v12, :cond_57

    aget v14, v11, v5

    if-ne v14, v13, :cond_52

    move-object/from16 v19, v2

    move-object/from16 v18, v9

    move-object/from16 v20, v11

    const/4 v2, 0x1

    goto :goto_32

    :cond_52
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v15

    move-object v8, v9

    const/4 v3, 0x0

    :goto_2f
    if-ge v3, v15, :cond_55

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v19, v2

    move-object/from16 v2, v18

    check-cast v2, Lr1/e;

    move-object/from16 v18, v9

    iget v9, v2, Lr1/e;->b:I

    move-object/from16 v20, v11

    iget v11, v2, Lr1/e;->c:I

    if-eq v9, v11, :cond_54

    invoke-static {v13, v14, v9, v11}, Lr1/h;->b(IIII)Z

    move-result v9

    if-eqz v9, :cond_54

    iget-object v2, v2, Lr1/e;->a:Ljava/lang/Object;

    check-cast v2, Lr1/E;

    if-nez v8, :cond_53

    :goto_30
    move-object v8, v2

    goto :goto_31

    :cond_53
    invoke-virtual {v8, v2}, Lr1/E;->c(Lr1/E;)Lr1/E;

    move-result-object v2

    goto :goto_30

    :cond_54
    :goto_31
    const/4 v2, 0x1

    add-int/2addr v3, v2

    move-object/from16 v9, v18

    move-object/from16 v2, v19

    move-object/from16 v11, v20

    goto :goto_2f

    :cond_55
    move-object/from16 v19, v2

    move-object/from16 v18, v9

    move-object/from16 v20, v11

    const/4 v2, 0x1

    if-eqz v8, :cond_56

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v4, v8, v3, v9}, LA1/a;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_56
    move v13, v14

    :goto_32
    add-int/2addr v5, v2

    move-object/from16 v9, v18

    move-object/from16 v2, v19

    move-object/from16 v11, v20

    goto :goto_2e

    :cond_57
    :goto_33
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_34
    if-ge v4, v2, :cond_68

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/e;

    iget-object v9, v3, Lr1/e;->a:Ljava/lang/Object;

    instance-of v9, v9, Lr1/E;

    if-eqz v9, :cond_58

    iget v9, v3, Lr1/e;->b:I

    if-ltz v9, :cond_58

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-ge v9, v11, :cond_58

    iget v11, v3, Lr1/e;->c:I

    if-le v11, v9, :cond_58

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v12

    if-le v11, v12, :cond_59

    :cond_58
    move-object/from16 v19, v6

    move-object/from16 v20, v7

    const/4 v14, 0x0

    const/16 v16, 0x2

    goto/16 :goto_3c

    :cond_59
    iget-object v3, v3, Lr1/e;->a:Ljava/lang/Object;

    move-object v12, v3

    check-cast v12, Lr1/E;

    iget-object v3, v12, Lr1/E;->i:LC1/a;

    if-eqz v3, :cond_5a

    new-instance v13, Lu1/a;

    iget v3, v3, LC1/a;->a:F

    const/4 v14, 0x0

    invoke-direct {v13, v14, v3}, Lu1/a;-><init>(IF)V

    const/16 v14, 0x21

    invoke-interface {v10, v13, v9, v11, v14}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_5a
    iget-object v13, v12, Lr1/E;->a:LC1/o;

    invoke-interface {v13}, LC1/o;->a()J

    move-result-wide v14

    invoke-static {v10, v14, v15, v9, v11}, LN3/t;->b(Landroid/text/Spannable;JII)V

    invoke-interface {v13}, LC1/o;->d()LO0/q;

    move-result-object v14

    invoke-interface {v13}, LC1/o;->c()F

    move-result v13

    if-eqz v14, :cond_5c

    instance-of v15, v14, LO0/S;

    if-eqz v15, :cond_5b

    check-cast v14, LO0/S;

    iget-wide v13, v14, LO0/S;->e:J

    invoke-static {v10, v13, v14, v9, v11}, LN3/t;->b(Landroid/text/Spannable;JII)V

    goto :goto_35

    :cond_5b
    new-instance v15, LB1/b;

    check-cast v14, LO0/N;

    invoke-direct {v15, v14, v13}, LB1/b;-><init>(LO0/N;F)V

    const/16 v13, 0x21

    invoke-interface {v10, v15, v9, v11, v13}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_5c
    :goto_35
    iget-object v13, v12, Lr1/E;->m:LC1/l;

    if-eqz v13, :cond_5f

    new-instance v14, Lu1/k;

    iget v13, v13, LC1/l;->a:I

    const/4 v8, 0x1

    or-int/lit8 v15, v13, 0x1

    if-ne v15, v13, :cond_5d

    const/4 v15, 0x1

    :goto_36
    const/16 v16, 0x2

    goto :goto_37

    :cond_5d
    const/4 v15, 0x0

    goto :goto_36

    :goto_37
    or-int/lit8 v3, v13, 0x2

    if-ne v3, v13, :cond_5e

    const/4 v3, 0x1

    goto :goto_38

    :cond_5e
    const/4 v3, 0x0

    :goto_38
    invoke-direct {v14, v15, v3}, Lu1/k;-><init>(ZZ)V

    const/16 v3, 0x21

    invoke-interface {v10, v14, v9, v11, v3}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_39

    :cond_5f
    const/16 v16, 0x2

    :goto_39
    iget-wide v13, v12, Lr1/E;->b:J

    move-object/from16 v17, v10

    move-wide/from16 v18, v13

    move-object/from16 v20, v7

    move/from16 v21, v9

    move/from16 v22, v11

    invoke-static/range {v17 .. v22}, LN3/t;->c(Landroid/text/Spannable;JLD1/c;II)V

    iget-object v3, v12, Lr1/E;->g:Ljava/lang/String;

    if-eqz v3, :cond_60

    new-instance v13, Lu1/b;

    const/4 v14, 0x0

    invoke-direct {v13, v14, v3}, Lu1/b;-><init>(ILjava/lang/Object;)V

    const/16 v14, 0x21

    invoke-interface {v10, v13, v9, v11, v14}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_3a

    :cond_60
    const/16 v14, 0x21

    :goto_3a
    iget-object v13, v12, Lr1/E;->j:LC1/p;

    if-eqz v13, :cond_61

    new-instance v15, Landroid/text/style/ScaleXSpan;

    iget v3, v13, LC1/p;->a:F

    invoke-direct {v15, v3}, Landroid/text/style/ScaleXSpan;-><init>(F)V

    invoke-interface {v10, v15, v9, v11, v14}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    new-instance v3, Lu1/a;

    iget v13, v13, LC1/p;->b:F

    const/4 v8, 0x1

    invoke-direct {v3, v8, v13}, Lu1/a;-><init>(IF)V

    invoke-interface {v10, v3, v9, v11, v14}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_61
    iget-object v3, v12, Lr1/E;->k:Ly1/b;

    invoke-static {v10, v3, v9, v11}, LN3/t;->d(Landroid/text/Spannable;Ly1/b;II)V

    const-wide/16 v13, 0x10

    move v3, v9

    iget-wide v8, v12, Lr1/E;->l:J

    cmp-long v13, v8, v13

    if-eqz v13, :cond_62

    new-instance v13, Landroid/text/style/BackgroundColorSpan;

    invoke-static {v8, v9}, LO0/q;->J(J)I

    move-result v8

    invoke-direct {v13, v8}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    const/16 v8, 0x21

    invoke-interface {v10, v13, v3, v11, v8}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_62
    iget-object v8, v12, Lr1/E;->n:LO0/O;

    if-eqz v8, :cond_64

    new-instance v9, Lu1/j;

    iget-wide v13, v8, LO0/O;->a:J

    invoke-static {v13, v14}, LO0/q;->J(J)I

    move-result v13

    iget-wide v14, v8, LO0/O;->b:J

    const/16 v18, 0x20

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    shr-long v6, v14, v18

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    const-wide v21, 0xffffffffL

    and-long v14, v14, v21

    long-to-int v7, v14

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    iget v8, v8, LO0/O;->c:F

    const/4 v14, 0x0

    cmpg-float v15, v8, v14

    if-nez v15, :cond_63

    const/4 v8, 0x1

    :cond_63
    invoke-direct {v9, v6, v7, v8, v13}, Lu1/j;-><init>(FFFI)V

    const/16 v6, 0x21

    invoke-interface {v10, v9, v3, v11, v6}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_3b

    :cond_64
    move-object/from16 v19, v6

    move-object/from16 v20, v7

    const/16 v6, 0x21

    const/4 v14, 0x0

    :goto_3b
    iget-object v7, v12, Lr1/E;->o:LQ0/c;

    if-eqz v7, :cond_65

    new-instance v8, LB1/a;

    invoke-direct {v8, v7}, LB1/a;-><init>(LQ0/c;)V

    invoke-interface {v10, v8, v3, v11, v6}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_65
    iget-wide v6, v12, Lr1/E;->h:J

    invoke-static {v6, v7}, LD1/o;->b(J)J

    move-result-wide v8

    const-wide v11, 0x100000000L

    invoke-static {v8, v9, v11, v12}, LD1/p;->a(JJ)Z

    move-result v3

    if-nez v3, :cond_66

    invoke-static {v6, v7}, LD1/o;->b(J)J

    move-result-wide v6

    const-wide v8, 0x200000000L

    invoke-static {v6, v7, v8, v9}, LD1/p;->a(JJ)Z

    move-result v3

    if-eqz v3, :cond_67

    :cond_66
    const/4 v3, 0x1

    const/4 v5, 0x1

    goto :goto_3d

    :cond_67
    :goto_3c
    const/4 v3, 0x1

    :goto_3d
    add-int/2addr v4, v3

    move-object/from16 v6, v19

    move-object/from16 v7, v20

    goto/16 :goto_34

    :cond_68
    move-object/from16 v19, v6

    move-object/from16 v20, v7

    if-eqz v5, :cond_6e

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_3e
    if-ge v3, v2, :cond_6e

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr1/e;

    iget-object v5, v4, Lr1/e;->a:Ljava/lang/Object;

    check-cast v5, Lr1/b;

    instance-of v6, v5, Lr1/E;

    if-eqz v6, :cond_6d

    iget v6, v4, Lr1/e;->b:I

    if-ltz v6, :cond_6d

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-ge v6, v7, :cond_6d

    iget v4, v4, Lr1/e;->c:I

    if-le v4, v6, :cond_6d

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-le v4, v7, :cond_69

    move-object/from16 v9, v20

    const/4 v4, 0x1

    const/16 v7, 0x21

    goto :goto_41

    :cond_69
    check-cast v5, Lr1/E;

    iget-wide v11, v5, Lr1/E;->h:J

    invoke-static {v11, v12}, LD1/o;->b(J)J

    move-result-wide v13

    const-wide v8, 0x100000000L

    invoke-static {v13, v14, v8, v9}, LD1/p;->a(JJ)Z

    move-result v5

    if-eqz v5, :cond_6a

    new-instance v5, Lu1/f;

    move-object/from16 v9, v20

    invoke-interface {v9, v11, v12}, LD1/c;->q0(J)F

    move-result v8

    invoke-direct {v5, v8}, Lu1/f;-><init>(F)V

    goto :goto_3f

    :cond_6a
    move-object/from16 v9, v20

    const-wide v7, 0x200000000L

    invoke-static {v13, v14, v7, v8}, LD1/p;->a(JJ)Z

    move-result v5

    if-eqz v5, :cond_6b

    new-instance v5, Lu1/e;

    invoke-static {v11, v12}, LD1/o;->c(J)F

    move-result v7

    invoke-direct {v5, v7}, Lu1/e;-><init>(F)V

    goto :goto_3f

    :cond_6b
    const/4 v5, 0x0

    :goto_3f
    const/16 v7, 0x21

    if-eqz v5, :cond_6c

    invoke-interface {v10, v5, v6, v4, v7}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_6c
    :goto_40
    const/4 v4, 0x1

    goto :goto_41

    :cond_6d
    move-object/from16 v9, v20

    const/16 v7, 0x21

    goto :goto_40

    :goto_41
    add-int/2addr v3, v4

    move-object/from16 v20, v9

    goto :goto_3e

    :cond_6e
    move-object/from16 v9, v20

    move-object/from16 v2, p4

    iget-object v2, v2, Lr1/t;->d:LC1/q;

    if-eqz v2, :cond_70

    iget-wide v2, v2, LC1/q;->a:J

    invoke-static {v2, v3}, LD1/o;->b(J)J

    move-result-wide v4

    const-wide v6, 0x100000000L

    invoke-static {v4, v5, v6, v7}, LD1/p;->a(JJ)Z

    move-result v6

    if-eqz v6, :cond_6f

    invoke-interface {v9, v2, v3}, LD1/c;->q0(J)F

    goto :goto_42

    :cond_6f
    const-wide v6, 0x200000000L

    invoke-static {v4, v5, v6, v7}, LD1/p;->a(JJ)Z

    move-result v4

    if-eqz v4, :cond_70

    invoke-static {v2, v3}, LD1/o;->c(J)F

    :cond_70
    :goto_42
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_43
    if-ge v3, v2, :cond_71

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr1/e;

    iget-object v4, v4, Lr1/e;->a:Ljava/lang/Object;

    const/4 v4, 0x1

    add-int/2addr v3, v4

    goto :goto_43

    :cond_71
    invoke-interface/range {v19 .. v19}, Ljava/util/Collection;->size()I

    move-result v1

    if-lez v1, :cond_74

    move-object/from16 v1, v19

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr1/e;

    iget-object v3, v1, Lr1/e;->a:Ljava/lang/Object;

    if-nez v3, :cond_73

    const-class v3, Li2/w;

    iget v4, v1, Lr1/e;->b:I

    iget v1, v1, Lr1/e;->c:I

    invoke-interface {v10, v4, v1, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    array-length v3, v1

    move v6, v2

    :goto_44
    if-ge v6, v3, :cond_72

    aget-object v2, v1, v6

    check-cast v2, Li2/w;

    invoke-interface {v10, v2}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    const/4 v2, 0x1

    add-int/2addr v6, v2

    goto :goto_44

    :cond_72
    new-instance v1, Lu1/i;

    const/4 v1, 0x0

    throw v1

    :cond_73
    new-instance v1, Ljava/lang/ClassCastException;

    invoke-direct {v1}, Ljava/lang/ClassCastException;-><init>()V

    throw v1

    :cond_74
    :goto_45
    iput-object v10, v0, Lz1/c;->P:Ljava/lang/CharSequence;

    new-instance v1, Ls1/e;

    iget-object v2, v0, Lz1/c;->O:Lz1/e;

    iget v3, v0, Lz1/c;->T:I

    invoke-direct {v1, v10, v2, v3}, Ls1/e;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;I)V

    iput-object v1, v0, Lz1/c;->Q:Ls1/e;

    return-void

    :cond_75
    new-instance v1, Ljava/util/NoSuchElementException;

    const-string v2, "Array is empty."

    invoke-direct {v1, v2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final a()F
    .locals 10

    iget-object v0, p0, Lz1/c;->Q:Ls1/e;

    iget v1, v0, Ls1/e;->e:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_0

    iget v0, v0, Ls1/e;->e:F

    goto/16 :goto_4

    :cond_0
    iget-object v1, v0, Ls1/e;->b:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getTextLocale()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v2}, Ljava/text/BreakIterator;->getLineInstance(Ljava/util/Locale;)Ljava/text/BreakIterator;

    move-result-object v2

    new-instance v3, Ls1/b;

    iget-object v4, v0, Ls1/e;->a:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v5

    invoke-direct {v3, v4, v5}, Ls1/b;-><init>(Ljava/lang/CharSequence;I)V

    invoke-virtual {v2, v3}, Ljava/text/BreakIterator;->setText(Ljava/text/CharacterIterator;)V

    new-instance v3, Ljava/util/PriorityQueue;

    new-instance v4, LR1/b;

    const/4 v5, 0x5

    invoke-direct {v4, v5}, LR1/b;-><init>(I)V

    const/16 v5, 0xa

    invoke-direct {v3, v5, v4}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    invoke-virtual {v2}, Ljava/text/BreakIterator;->next()I

    move-result v4

    const/4 v6, 0x0

    :goto_0
    const/4 v7, -0x1

    if-eq v4, v7, :cond_3

    invoke-virtual {v3}, Ljava/util/PriorityQueue;->size()I

    move-result v7

    if-ge v7, v5, :cond_1

    new-instance v7, Lx4/f;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v7, v6, v8}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v7}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lx4/f;

    if-eqz v7, :cond_2

    iget-object v8, v7, Lx4/f;->J:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    iget-object v7, v7, Lx4/f;->I:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    sub-int/2addr v8, v7

    sub-int v7, v4, v6

    if-ge v8, v7, :cond_2

    invoke-virtual {v3}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    new-instance v7, Lx4/f;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v7, v6, v8}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v7}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    invoke-virtual {v2}, Ljava/text/BreakIterator;->next()I

    move-result v6

    move v9, v6

    move v6, v4

    move v4, v9

    goto :goto_0

    :cond_3
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v1, 0x0

    goto :goto_3

    :cond_4
    invoke-virtual {v3}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx4/f;

    iget-object v4, v3, Lx4/f;->I:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    iget-object v3, v3, Lx4/f;->J:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v0}, Ls1/e;->b()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-static {v5, v4, v3, v1}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F

    move-result v3

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx4/f;

    iget-object v5, v4, Lx4/f;->I:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    iget-object v4, v4, Lx4/f;->J:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v0}, Ls1/e;->b()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6, v5, v4, v1}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    goto :goto_2

    :cond_5
    move v1, v3

    :goto_3
    iput v1, v0, Ls1/e;->e:F

    move v0, v1

    :goto_4
    return v0

    :cond_6
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final b()Z
    .locals 3

    iget-object v0, p0, Lz1/c;->R:Lz1/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lz1/l;->a()Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_3

    iget-boolean v0, p0, Lz1/c;->S:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lz1/c;->J:Lr1/N;

    iget-object v0, v0, Lr1/N;->c:Lr1/w;

    sget-object v0, Lz1/i;->a:Lx/w;

    sget-object v0, Lz1/i;->a:Lx/w;

    iget-object v2, v0, Lx/w;->I:Ljava/lang/Object;

    check-cast v2, Lv0/T0;

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Li2/i;->d()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lx/w;->e()Lv0/T0;

    move-result-object v2

    iput-object v2, v0, Lx/w;->I:Ljava/lang/Object;

    goto :goto_1

    :cond_2
    sget-object v2, Lz1/j;->a:Lz1/k;

    :goto_1
    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public final c()F
    .locals 1

    iget-object v0, p0, Lz1/c;->Q:Ls1/e;

    invoke-virtual {v0}, Ls1/e;->c()F

    move-result v0

    return v0
.end method
