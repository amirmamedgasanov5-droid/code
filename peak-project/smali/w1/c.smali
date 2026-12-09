.class public final Lw1/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lh1/v;

.field public final b:LB/d;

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

.field public m:LK4/c;

.field public n:LN0/c;

.field public o:LN0/c;

.field public final p:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

.field public final q:[F

.field public final r:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Lh1/v;LB/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw1/c;->a:Lh1/v;

    iput-object p2, p0, Lw1/c;->b:LB/d;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw1/c;->c:Ljava/lang/Object;

    sget-object p1, Lw1/b;->K:Lw1/b;

    iput-object p1, p0, Lw1/c;->m:LK4/c;

    new-instance p1, Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-direct {p1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;-><init>()V

    iput-object p1, p0, Lw1/c;->p:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-static {}, LO0/G;->a()[F

    move-result-object p1

    iput-object p1, p0, Lw1/c;->q:[F

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lw1/c;->r:Landroid/graphics/Matrix;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 29

    move-object/from16 v0, p0

    iget-object v1, v0, Lw1/c;->b:LB/d;

    iget-object v2, v1, LB/d;->K:Ljava/lang/Object;

    invoke-interface {v2}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    :cond_0
    iget-object v3, v0, Lw1/c;->m:LK4/c;

    new-instance v4, LO0/G;

    iget-object v5, v0, Lw1/c;->q:[F

    invoke-direct {v4, v5}, LO0/G;-><init>([F)V

    invoke-interface {v3, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v0, Lw1/c;->a:Lh1/v;

    invoke-virtual {v3, v5}, Lh1/v;->q([F)V

    iget-object v3, v0, Lw1/c;->r:Landroid/graphics/Matrix;

    invoke-static {v3, v5}, LO0/q;->B(Landroid/graphics/Matrix;[F)V

    iget-object v4, v0, Lw1/c;->j:Lw1/u;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v5, v0, Lw1/c;->l:LV1/g;

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v6, v0, Lw1/c;->k:Lr1/J;

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v7, v0, Lw1/c;->n:LN0/c;

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v8, v0, Lw1/c;->o:LN0/c;

    invoke-static {v8}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-boolean v9, v0, Lw1/c;->f:Z

    iget-boolean v10, v0, Lw1/c;->g:Z

    iget-boolean v11, v0, Lw1/c;->h:Z

    iget-boolean v12, v0, Lw1/c;->i:Z

    iget-object v15, v0, Lw1/c;->p:Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-virtual {v15}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->reset()V

    invoke-virtual {v15, v3}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setMatrix(Landroid/graphics/Matrix;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    iget-wide v13, v4, Lw1/u;->b:J

    invoke-static {v13, v14}, Lr1/M;->f(J)I

    move-result v3

    invoke-static {v13, v14}, Lr1/M;->e(J)I

    move-result v13

    invoke-virtual {v15, v3, v13}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setSelectionRange(II)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    sget-object v14, LC1/j;->J:LC1/j;

    const/16 v20, 0x1

    if-eqz v9, :cond_8

    if-gez v3, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-virtual {v5, v3}, LV1/g;->a(I)I

    invoke-virtual {v6, v3}, Lr1/J;->c(I)LN0/c;

    move-result-object v9

    const/16 v16, 0x20

    move-object/from16 v17, v14

    iget-wide v13, v6, Lr1/J;->c:J

    shr-long v13, v13, v16

    long-to-int v13, v13

    int-to-float v13, v13

    iget v14, v9, LN0/c;->a:F

    const/4 v0, 0x0

    invoke-static {v14, v0, v13}, LO3/y3;->d(FFF)F

    move-result v14

    iget v0, v9, LN0/c;->b:F

    invoke-static {v7, v14, v0}, LP3/Y4;->a(LN0/c;FF)Z

    move-result v0

    iget v13, v9, LN0/c;->d:F

    invoke-static {v7, v14, v13}, LP3/Y4;->a(LN0/c;FF)Z

    move-result v13

    invoke-virtual {v6, v3}, Lr1/J;->a(I)LC1/j;

    move-result-object v3

    move-object/from16 v21, v1

    move-object/from16 v1, v17

    if-ne v3, v1, :cond_2

    move/from16 v3, v20

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    if-nez v0, :cond_4

    if-eqz v13, :cond_3

    goto :goto_1

    :cond_3
    const/16 v16, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    move/from16 v16, v20

    :goto_2
    if-eqz v0, :cond_5

    if-nez v13, :cond_6

    :cond_5
    or-int/lit8 v16, v16, 0x2

    :cond_6
    if-eqz v3, :cond_7

    or-int/lit8 v0, v16, 0x4

    goto :goto_3

    :cond_7
    move/from16 v0, v16

    :goto_3
    iget v3, v9, LN0/c;->b:F

    iget v9, v9, LN0/c;->d:F

    move-object/from16 v17, v1

    const/4 v1, 0x0

    move-object v13, v15

    move-object/from16 v1, v17

    move-object/from16 v22, v2

    move-object v2, v15

    move v15, v3

    move/from16 v16, v9

    move/from16 v17, v9

    move/from16 v18, v0

    invoke-virtual/range {v13 .. v18}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setInsertionMarkerLocation(FFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    goto :goto_5

    :cond_8
    :goto_4
    move-object/from16 v21, v1

    move-object/from16 v22, v2

    move-object v1, v14

    move-object v2, v15

    :goto_5
    iget-object v0, v6, Lr1/J;->b:Lr1/o;

    iget v3, v7, LN0/c;->d:F

    iget v9, v7, LN0/c;->b:F

    if-eqz v10, :cond_12

    const/4 v10, -0x1

    iget-object v13, v4, Lw1/u;->c:Lr1/M;

    if-eqz v13, :cond_9

    iget-wide v14, v13, Lr1/M;->a:J

    invoke-static {v14, v15}, Lr1/M;->f(J)I

    move-result v14

    move v15, v14

    goto :goto_6

    :cond_9
    move v15, v10

    :goto_6
    if-eqz v13, :cond_a

    iget-wide v13, v13, Lr1/M;->a:J

    invoke-static {v13, v14}, Lr1/M;->e(J)I

    move-result v10

    :cond_a
    if-ltz v15, :cond_12

    if-ge v15, v10, :cond_12

    iget-object v4, v4, Lw1/u;->a:Lr1/g;

    iget-object v4, v4, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v4, v15, v10}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v2, v15, v4}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setComposingText(ILjava/lang/CharSequence;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-virtual {v5, v15}, LV1/g;->a(I)I

    invoke-virtual {v5, v10}, LV1/g;->a(I)I

    sub-int v4, v10, v15

    mul-int/lit8 v4, v4, 0x4

    new-array v4, v4, [F

    invoke-static {v15, v10}, Lr1/D;->b(II)J

    move-result-wide v13

    invoke-virtual {v0, v13, v14, v4}, Lr1/o;->a(J[F)V

    move v14, v15

    :goto_7
    if-ge v14, v10, :cond_12

    invoke-virtual {v5, v14}, LV1/g;->a(I)I

    sub-int v13, v14, v15

    mul-int/lit8 v13, v13, 0x4

    move-object/from16 v23, v5

    aget v5, v4, v13

    add-int/lit8 v16, v13, 0x1

    move/from16 v24, v10

    aget v10, v4, v16

    add-int/lit8 v16, v13, 0x2

    move-object/from16 v25, v0

    aget v0, v4, v16

    add-int/lit8 v13, v13, 0x3

    aget v13, v4, v13

    move-object/from16 v26, v4

    iget v4, v7, LN0/c;->a:F

    cmpg-float v4, v4, v0

    move/from16 v16, v15

    if-gez v4, :cond_b

    move/from16 v4, v20

    goto :goto_8

    :cond_b
    const/4 v4, 0x0

    :goto_8
    iget v15, v7, LN0/c;->c:F

    cmpg-float v15, v5, v15

    if-gez v15, :cond_c

    move/from16 v15, v20

    goto :goto_9

    :cond_c
    const/4 v15, 0x0

    :goto_9
    and-int/2addr v4, v15

    cmpg-float v15, v9, v13

    if-gez v15, :cond_d

    move/from16 v15, v20

    goto :goto_a

    :cond_d
    const/4 v15, 0x0

    :goto_a
    and-int/2addr v4, v15

    cmpg-float v15, v10, v3

    if-gez v15, :cond_e

    move/from16 v15, v20

    goto :goto_b

    :cond_e
    const/4 v15, 0x0

    :goto_b
    and-int/2addr v4, v15

    invoke-static {v7, v5, v10}, LP3/Y4;->a(LN0/c;FF)Z

    move-result v15

    if-eqz v15, :cond_f

    invoke-static {v7, v0, v13}, LP3/Y4;->a(LN0/c;FF)Z

    move-result v15

    if-nez v15, :cond_10

    :cond_f
    or-int/lit8 v4, v4, 0x2

    :cond_10
    invoke-virtual {v6, v14}, Lr1/J;->a(I)LC1/j;

    move-result-object v15

    if-ne v15, v1, :cond_11

    or-int/lit8 v4, v4, 0x4

    :cond_11
    move/from16 v19, v4

    move v4, v13

    move-object v13, v2

    move/from16 v27, v14

    move/from16 v28, v16

    move v15, v5

    move/from16 v16, v10

    move/from16 v17, v0

    move/from16 v18, v4

    invoke-virtual/range {v13 .. v19}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->addCharacterBounds(IFFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    add-int/lit8 v14, v27, 0x1

    move-object/from16 v5, v23

    move/from16 v10, v24

    move-object/from16 v0, v25

    move-object/from16 v4, v26

    move/from16 v15, v28

    goto :goto_7

    :cond_12
    move-object/from16 v25, v0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_13

    if-eqz v11, :cond_13

    invoke-static {}, Lo0/i;->j()Landroid/view/inputmethod/EditorBoundsInfo$Builder;

    move-result-object v1

    invoke-static {v8}, LO0/q;->H(LN0/c;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-static {v1, v4}, Lo0/i;->k(Landroid/view/inputmethod/EditorBoundsInfo$Builder;Landroid/graphics/RectF;)Landroid/view/inputmethod/EditorBoundsInfo$Builder;

    move-result-object v1

    invoke-static {v8}, LO0/q;->H(LN0/c;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-static {v1, v4}, Lo0/i;->v(Landroid/view/inputmethod/EditorBoundsInfo$Builder;Landroid/graphics/RectF;)Landroid/view/inputmethod/EditorBoundsInfo$Builder;

    move-result-object v1

    invoke-static {v1}, Lo0/i;->l(Landroid/view/inputmethod/EditorBoundsInfo$Builder;)Landroid/view/inputmethod/EditorBoundsInfo;

    move-result-object v1

    invoke-static {v2, v1}, Lo0/i;->i(Landroid/view/inputmethod/CursorAnchorInfo$Builder;Landroid/view/inputmethod/EditorBoundsInfo;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    :cond_13
    const/16 v1, 0x22

    if-lt v0, v1, :cond_14

    if-eqz v12, :cond_14

    invoke-virtual {v7}, LN0/c;->f()Z

    move-result v0

    if-nez v0, :cond_14

    move-object/from16 v0, v25

    invoke-virtual {v0, v9}, Lr1/o;->e(F)I

    move-result v1

    invoke-virtual {v0, v3}, Lr1/o;->e(F)I

    move-result v3

    if-gt v1, v3, :cond_14

    :goto_c
    invoke-virtual {v6, v1}, Lr1/J;->e(I)F

    move-result v4

    invoke-virtual {v0, v1}, Lr1/o;->f(I)F

    move-result v5

    invoke-virtual {v6, v1}, Lr1/J;->f(I)F

    move-result v7

    invoke-virtual {v0, v1}, Lr1/o;->b(I)F

    move-result v8

    invoke-static {v2, v4, v5, v7, v8}, LO0/x;->v(Landroid/view/inputmethod/CursorAnchorInfo$Builder;FFFF)V

    if-eq v1, v3, :cond_14

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_14
    invoke-virtual {v2}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->build()Landroid/view/inputmethod/CursorAnchorInfo;

    move-result-object v0

    invoke-interface/range {v22 .. v22}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    move-object/from16 v2, v21

    invoke-virtual {v1, v2, v0}, Landroid/view/inputmethod/InputMethodManager;->updateCursorAnchorInfo(Landroid/view/View;Landroid/view/inputmethod/CursorAnchorInfo;)V

    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-boolean v1, v0, Lw1/c;->e:Z

    return-void
.end method
