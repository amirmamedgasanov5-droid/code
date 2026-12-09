.class public final Lo0/s;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lo0/b;

.field public final b:Lo0/p;

.field public final c:Ljava/lang/Object;

.field public d:Z

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Z

.field public j:Lw1/u;

.field public k:Lr1/J;

.field public l:LV1/g;

.field public m:LN0/c;

.field public n:LN0/c;

.field public final o:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

.field public final p:[F

.field public final q:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Lo0/b;Lo0/p;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo0/s;->a:Lo0/b;

    iput-object p2, p0, Lo0/s;->b:Lo0/p;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo0/s;->c:Ljava/lang/Object;

    new-instance p1, Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-direct {p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;-><init>()V

    iput-object p1, p0, Lo0/s;->o:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-static {}, LO0/G;->a()[F

    move-result-object p1

    iput-object p1, p0, Lo0/s;->p:[F

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lo0/s;->q:Landroid/graphics/Matrix;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 29

    move-object/from16 v0, p0

    iget-object v1, v0, Lo0/s;->b:Lo0/p;

    invoke-virtual {v1}, Lo0/p;->o()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v2

    iget-object v3, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v3, Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_1a

    iget-object v2, v0, Lo0/s;->j:Lw1/u;

    if-eqz v2, :cond_1a

    iget-object v2, v0, Lo0/s;->l:LV1/g;

    if-eqz v2, :cond_1a

    iget-object v2, v0, Lo0/s;->k:Lr1/J;

    if-eqz v2, :cond_1a

    iget-object v2, v0, Lo0/s;->m:LN0/c;

    if-eqz v2, :cond_1a

    iget-object v2, v0, Lo0/s;->n:LN0/c;

    if-nez v2, :cond_0

    goto/16 :goto_12

    :cond_0
    iget-object v2, v0, Lo0/s;->p:[F

    invoke-static {v2}, LO0/G;->d([F)V

    iget-object v4, v0, Lo0/s;->a:Lo0/b;

    iget-object v4, v4, Lo0/b;->I:Lo0/r;

    iget-object v4, v4, Lo0/r;->Z:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le1/v;

    if-eqz v4, :cond_3

    invoke-interface {v4}, Le1/v;->T()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v4, v2}, Le1/v;->X([F)V

    :cond_3
    :goto_1
    iget-object v4, v0, Lo0/s;->n:LN0/c;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v4, v4, LN0/c;->a:F

    neg-float v4, v4

    iget-object v5, v0, Lo0/s;->n:LN0/c;

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v5, v5, LN0/c;->b:F

    neg-float v5, v5

    const/4 v6, 0x0

    invoke-static {v4, v5, v6, v2}, LO0/G;->f(FFF[F)V

    iget-object v4, v0, Lo0/s;->q:Landroid/graphics/Matrix;

    invoke-static {v4, v2}, LO0/q;->B(Landroid/graphics/Matrix;[F)V

    iget-object v2, v0, Lo0/s;->j:Lw1/u;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v5, v0, Lo0/s;->l:LV1/g;

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v7, v0, Lo0/s;->k:Lr1/J;

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v8, v0, Lo0/s;->m:LN0/c;

    invoke-static {v8}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v9, v0, Lo0/s;->n:LN0/c;

    invoke-static {v9}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-boolean v10, v0, Lo0/s;->f:Z

    iget-boolean v11, v0, Lo0/s;->g:Z

    iget-boolean v12, v0, Lo0/s;->h:Z

    iget-boolean v13, v0, Lo0/s;->i:Z

    iget-object v15, v0, Lo0/s;->o:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-virtual {v15}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->reset()V

    invoke-virtual {v15, v4}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setMatrix(Landroid/graphics/Matrix;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    move-object/from16 v21, v7

    iget-wide v6, v2, Lw1/u;->b:J

    invoke-static {v6, v7}, Lr1/M;->f(J)I

    move-result v14

    invoke-static {v6, v7}, Lr1/M;->e(J)I

    move-result v6

    invoke-virtual {v15, v14, v6}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setSelectionRange(II)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    sget-object v6, LC1/j;->J:LC1/j;

    if-eqz v10, :cond_b

    if-gez v14, :cond_4

    goto :goto_6

    :cond_4
    invoke-virtual {v5, v14}, LV1/g;->a(I)I

    move-object/from16 v10, v21

    invoke-virtual {v10, v14}, Lr1/J;->c(I)LN0/c;

    move-result-object v7

    const/16 v17, 0x20

    move-object/from16 v22, v5

    iget-wide v4, v10, Lr1/J;->c:J

    shr-long v4, v4, v17

    long-to-int v4, v4

    int-to-float v4, v4

    iget v5, v7, LN0/c;->a:F

    const/4 v0, 0x0

    invoke-static {v5, v0, v4}, LO3/y3;->d(FFF)F

    move-result v0

    iget v4, v7, LN0/c;->b:F

    invoke-static {v8, v0, v4}, LP3/b0;->a(LN0/c;FF)Z

    move-result v4

    iget v5, v7, LN0/c;->d:F

    invoke-static {v8, v0, v5}, LP3/b0;->a(LN0/c;FF)Z

    move-result v5

    invoke-virtual {v10, v14}, Lr1/J;->a(I)LC1/j;

    move-result-object v14

    if-ne v14, v6, :cond_5

    const/4 v14, 0x1

    goto :goto_2

    :cond_5
    const/4 v14, 0x0

    :goto_2
    if-nez v4, :cond_7

    if-eqz v5, :cond_6

    goto :goto_3

    :cond_6
    const/16 v16, 0x0

    goto :goto_4

    :cond_7
    :goto_3
    const/16 v16, 0x1

    :goto_4
    if-eqz v4, :cond_8

    if-nez v5, :cond_9

    :cond_8
    or-int/lit8 v16, v16, 0x2

    :cond_9
    if-eqz v14, :cond_a

    or-int/lit8 v4, v16, 0x4

    move/from16 v19, v4

    goto :goto_5

    :cond_a
    move/from16 v19, v16

    :goto_5
    iget v4, v7, LN0/c;->b:F

    iget v5, v7, LN0/c;->d:F

    move-object v14, v15

    move-object v7, v15

    move v15, v0

    move/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v5

    invoke-virtual/range {v14 .. v19}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setInsertionMarkerLocation(FFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    goto :goto_7

    :cond_b
    :goto_6
    move-object/from16 v22, v5

    move-object v7, v15

    move-object/from16 v10, v21

    :goto_7
    iget-object v0, v10, Lr1/J;->b:Lr1/o;

    iget v4, v8, LN0/c;->d:F

    iget v5, v8, LN0/c;->b:F

    if-eqz v11, :cond_17

    iget-object v14, v2, Lw1/u;->c:Lr1/M;

    move/from16 v23, v12

    if-eqz v14, :cond_c

    iget-wide v11, v14, Lr1/M;->a:J

    invoke-static {v11, v12}, Lr1/M;->f(J)I

    move-result v11

    goto :goto_8

    :cond_c
    const/4 v11, -0x1

    :goto_8
    if-eqz v14, :cond_d

    iget-wide v14, v14, Lr1/M;->a:J

    invoke-static {v14, v15}, Lr1/M;->e(J)I

    move-result v12

    goto :goto_9

    :cond_d
    const/4 v12, -0x1

    :goto_9
    if-ltz v11, :cond_16

    if-ge v11, v12, :cond_16

    iget-object v2, v2, Lw1/u;->a:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v2, v11, v12}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v7, v11, v2}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setComposingText(ILjava/lang/CharSequence;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    move-object/from16 v2, v22

    invoke-virtual {v2, v11}, LV1/g;->a(I)I

    invoke-virtual {v2, v12}, LV1/g;->a(I)I

    sub-int v14, v12, v11

    mul-int/lit8 v14, v14, 0x4

    new-array v15, v14, [F

    move/from16 v22, v13

    invoke-static {v11, v12}, Lr1/D;->b(II)J

    move-result-wide v13

    invoke-virtual {v0, v13, v14, v15}, Lr1/o;->a(J[F)V

    move v13, v11

    :goto_a
    if-ge v13, v12, :cond_15

    invoke-virtual {v2, v13}, LV1/g;->a(I)I

    sub-int v14, v13, v11

    mul-int/lit8 v14, v14, 0x4

    move-object/from16 v24, v2

    aget v2, v15, v14

    add-int/lit8 v16, v14, 0x1

    move/from16 v25, v11

    aget v11, v15, v16

    add-int/lit8 v16, v14, 0x2

    move/from16 v26, v12

    aget v12, v15, v16

    add-int/lit8 v14, v14, 0x3

    aget v14, v15, v14

    move-object/from16 v16, v15

    iget v15, v8, LN0/c;->a:F

    cmpg-float v15, v15, v12

    move-object/from16 v27, v3

    if-gez v15, :cond_e

    const/4 v15, 0x1

    goto :goto_b

    :cond_e
    const/4 v15, 0x0

    :goto_b
    iget v3, v8, LN0/c;->c:F

    cmpg-float v3, v2, v3

    if-gez v3, :cond_f

    const/4 v3, 0x1

    goto :goto_c

    :cond_f
    const/4 v3, 0x0

    :goto_c
    and-int/2addr v3, v15

    cmpg-float v15, v5, v14

    if-gez v15, :cond_10

    const/4 v15, 0x1

    goto :goto_d

    :cond_10
    const/4 v15, 0x0

    :goto_d
    and-int/2addr v3, v15

    cmpg-float v15, v11, v4

    if-gez v15, :cond_11

    const/4 v15, 0x1

    goto :goto_e

    :cond_11
    const/4 v15, 0x0

    :goto_e
    and-int/2addr v3, v15

    invoke-static {v8, v2, v11}, LP3/b0;->a(LN0/c;FF)Z

    move-result v15

    if-eqz v15, :cond_12

    invoke-static {v8, v12, v14}, LP3/b0;->a(LN0/c;FF)Z

    move-result v15

    if-nez v15, :cond_13

    :cond_12
    or-int/lit8 v3, v3, 0x2

    :cond_13
    invoke-virtual {v10, v13}, Lr1/J;->a(I)LC1/j;

    move-result-object v15

    if-ne v15, v6, :cond_14

    or-int/lit8 v3, v3, 0x4

    :cond_14
    move/from16 v20, v3

    move v3, v14

    move-object v14, v7

    move-object/from16 v28, v16

    move v15, v13

    move/from16 v16, v2

    move/from16 v17, v11

    move/from16 v18, v12

    move/from16 v19, v3

    invoke-virtual/range {v14 .. v20}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->addCharacterBounds(IFFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, v24

    move/from16 v11, v25

    move/from16 v12, v26

    move-object/from16 v3, v27

    move-object/from16 v15, v28

    goto :goto_a

    :cond_15
    move-object/from16 v27, v3

    goto :goto_10

    :cond_16
    move-object/from16 v27, v3

    goto :goto_f

    :cond_17
    move-object/from16 v27, v3

    move/from16 v23, v12

    :goto_f
    move/from16 v22, v13

    :goto_10
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_18

    if-eqz v23, :cond_18

    invoke-static {}, Lo0/i;->j()Landroid/view/inputmethod/EditorBoundsInfo$Builder;

    move-result-object v3

    invoke-static {v9}, LO0/q;->H(LN0/c;)Landroid/graphics/RectF;

    move-result-object v6

    invoke-static {v3, v6}, Lo0/i;->k(Landroid/view/inputmethod/EditorBoundsInfo$Builder;Landroid/graphics/RectF;)Landroid/view/inputmethod/EditorBoundsInfo$Builder;

    move-result-object v3

    invoke-static {v9}, LO0/q;->H(LN0/c;)Landroid/graphics/RectF;

    move-result-object v6

    invoke-static {v3, v6}, Lo0/i;->v(Landroid/view/inputmethod/EditorBoundsInfo$Builder;Landroid/graphics/RectF;)Landroid/view/inputmethod/EditorBoundsInfo$Builder;

    move-result-object v3

    invoke-static {v3}, Lo0/i;->l(Landroid/view/inputmethod/EditorBoundsInfo$Builder;)Landroid/view/inputmethod/EditorBoundsInfo;

    move-result-object v3

    invoke-static {v7, v3}, Lo0/i;->i(Landroid/view/inputmethod/CursorAnchorInfo$Builder;Landroid/view/inputmethod/EditorBoundsInfo;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    :cond_18
    const/16 v3, 0x22

    if-lt v2, v3, :cond_19

    if-eqz v22, :cond_19

    invoke-virtual {v8}, LN0/c;->f()Z

    move-result v2

    if-nez v2, :cond_19

    invoke-virtual {v0, v5}, Lr1/o;->e(F)I

    move-result v2

    invoke-virtual {v0, v4}, Lr1/o;->e(F)I

    move-result v3

    if-gt v2, v3, :cond_19

    :goto_11
    invoke-virtual {v10, v2}, Lr1/J;->e(I)F

    move-result v4

    invoke-virtual {v0, v2}, Lr1/o;->f(I)F

    move-result v5

    invoke-virtual {v10, v2}, Lr1/J;->f(I)F

    move-result v6

    invoke-virtual {v0, v2}, Lr1/o;->b(I)F

    move-result v8

    invoke-static {v7, v4, v5, v6, v8}, LO0/x;->v(Landroid/view/inputmethod/CursorAnchorInfo$Builder;FFFF)V

    if-eq v2, v3, :cond_19

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_19
    invoke-virtual {v7}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->build()Landroid/view/inputmethod/CursorAnchorInfo;

    move-result-object v0

    invoke-virtual {v1}, Lo0/p;->o()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v1

    move-object/from16 v3, v27

    invoke-virtual {v1, v3, v0}, Landroid/view/inputmethod/InputMethodManager;->updateCursorAnchorInfo(Landroid/view/View;Landroid/view/inputmethod/CursorAnchorInfo;)V

    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lo0/s;->e:Z

    :cond_1a
    :goto_12
    return-void
.end method
