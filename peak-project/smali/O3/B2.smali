.class public abstract LO3/B2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Landroid/view/ViewStructure;Lg1/I;Landroid/view/autofill/AutofillId;Ljava/lang/String;Lp1/a;)V
    .locals 35

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lo1/t;->a:Lo1/w;

    sget-object v2, Lo1/i;->a:Lo1/w;

    invoke-virtual/range {p1 .. p1}, Lg1/I;->w()Lo1/j;

    move-result-object v2

    const/4 v7, 0x7

    const/4 v8, 0x2

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v11, 0x8

    const/4 v12, 0x1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    if-eqz v2, :cond_13

    iget-object v2, v2, Lo1/j;->I:LO/L;

    if-eqz v2, :cond_13

    iget-object v14, v2, LO/L;->b:[Ljava/lang/Object;

    iget-object v15, v2, LO/L;->c:[Ljava/lang/Object;

    iget-object v2, v2, LO/L;->a:[J

    array-length v12, v2

    sub-int/2addr v12, v8

    if-ltz v12, :cond_11

    const/4 v8, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    :goto_0
    aget-wide v3, v2, v8

    not-long v5, v3

    shl-long/2addr v5, v7

    and-long/2addr v5, v3

    and-long/2addr v5, v9

    cmp-long v5, v5, v9

    if-eqz v5, :cond_10

    sub-int v5, v8, v12

    not-int v5, v5

    ushr-int/lit8 v5, v5, 0x1f

    rsub-int/lit8 v5, v5, 0x8

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_f

    const-wide/16 v27, 0xff

    and-long v29, v3, v27

    const-wide/16 v25, 0x80

    cmp-long v29, v29, v25

    if-gez v29, :cond_e

    shl-int/lit8 v29, v8, 0x3

    add-int v29, v29, v6

    aget-object v30, v14, v29

    aget-object v9, v15, v29

    move-object/from16 v10, v30

    check-cast v10, Lo1/w;

    sget-object v7, Lo1/t;->q:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, "null cannot be cast to non-null type androidx.compose.ui.autofill.ContentDataType"

    invoke-static {v9, v7}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v18, v9

    check-cast v18, LI0/e;

    goto/16 :goto_2

    :cond_0
    sget-object v7, Lo1/t;->a:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v7, "null cannot be cast to non-null type kotlin.collections.List<kotlin.String>"

    invoke-static {v9, v7}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Ljava/util/List;

    invoke-static {v9}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_d

    invoke-virtual {v0, v7}, Landroid/view/ViewStructure;->setContentDescription(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    :cond_1
    sget-object v7, Lo1/t;->p:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v7, "null cannot be cast to non-null type androidx.compose.ui.autofill.ContentType"

    invoke-static {v9, v7}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v20, v9

    check-cast v20, LI0/n;

    goto/16 :goto_2

    :cond_2
    sget-object v7, Lo1/t;->D:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v7, "null cannot be cast to non-null type androidx.compose.ui.text.AnnotatedString"

    invoke-static {v9, v7}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v24, v9

    check-cast v24, Lr1/g;

    goto/16 :goto_2

    :cond_3
    sget-object v7, Lo1/t;->k:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    const-string v11, "null cannot be cast to non-null type kotlin.Boolean"

    if-eqz v7, :cond_4

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-virtual {v0, v7}, Landroid/view/ViewStructure;->setFocused(Z)V

    goto/16 :goto_2

    :cond_4
    sget-object v7, Lo1/t;->M:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    const-string v7, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v9, v7}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v23, v9

    check-cast v23, Ljava/lang/Integer;

    goto/16 :goto_2

    :cond_5
    sget-object v7, Lo1/t;->I:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    const/16 v17, 0x1

    goto :goto_2

    :cond_6
    sget-object v7, Lo1/t;->w:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    const-string v7, "null cannot be cast to non-null type androidx.compose.ui.semantics.Role"

    invoke-static {v9, v7}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v22, v9

    check-cast v22, Lo1/g;

    goto :goto_2

    :cond_7
    sget-object v7, Lo1/t;->G:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v21, v9

    check-cast v21, Ljava/lang/Boolean;

    goto :goto_2

    :cond_8
    sget-object v7, Lo1/t;->H:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    const-string v7, "null cannot be cast to non-null type androidx.compose.ui.state.ToggleableState"

    invoke-static {v9, v7}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v9

    check-cast v19, Lq1/a;

    goto :goto_2

    :cond_9
    sget-object v7, Lo1/i;->b:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Landroid/view/ViewStructure;->setClickable(Z)V

    goto :goto_2

    :cond_a
    const/4 v7, 0x1

    sget-object v9, Lo1/i;->c:Lo1/w;

    invoke-static {v10, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-virtual {v0, v7}, Landroid/view/ViewStructure;->setLongClickable(Z)V

    goto :goto_2

    :cond_b
    sget-object v9, Lo1/i;->v:Lo1/w;

    invoke-static {v10, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    invoke-virtual {v0, v7}, Landroid/view/ViewStructure;->setFocusable(Z)V

    goto :goto_2

    :cond_c
    sget-object v7, Lo1/i;->j:Lo1/w;

    invoke-static {v10, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    const/16 v16, 0x1

    :cond_d
    :goto_2
    const/16 v7, 0x8

    goto :goto_3

    :cond_e
    move v7, v11

    :goto_3
    shr-long/2addr v3, v7

    const/4 v9, 0x1

    add-int/2addr v6, v9

    move v11, v7

    const/4 v7, 0x7

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto/16 :goto_1

    :cond_f
    move v7, v11

    const/4 v9, 0x1

    if-ne v5, v7, :cond_12

    goto :goto_4

    :cond_10
    const/4 v9, 0x1

    :goto_4
    if-eq v8, v12, :cond_12

    add-int/2addr v8, v9

    const/4 v7, 0x7

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v11, 0x8

    goto/16 :goto_0

    :cond_11
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    :cond_12
    move-object/from16 v2, v19

    move-object/from16 v3, v22

    move-object/from16 v4, v24

    goto :goto_5

    :cond_13
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    :goto_5
    invoke-virtual/range {p1 .. p1}, Lg1/I;->w()Lo1/j;

    move-result-object v5

    if-eqz v5, :cond_17

    iget-boolean v6, v5, Lo1/j;->L:Z

    if-eqz v6, :cond_17

    iget-boolean v6, v5, Lo1/j;->M:Z

    if-eqz v6, :cond_14

    goto :goto_7

    :cond_14
    invoke-virtual {v5}, Lo1/j;->b()Lo1/j;

    move-result-object v5

    new-instance v6, LO/H;

    invoke-virtual/range {p1 .. p1}, Lg1/I;->n()Ljava/util/List;

    move-result-object v7

    check-cast v7, LO/F;

    iget-object v7, v7, LO/F;->J:Ljava/lang/Object;

    check-cast v7, Lx0/b;

    iget v7, v7, Lx0/b;->K:I

    invoke-direct {v6, v7}, LO/H;-><init>(I)V

    invoke-virtual/range {p1 .. p1}, Lg1/I;->n()Ljava/util/List;

    move-result-object v7

    invoke-virtual {v6, v7}, LO/H;->b(Ljava/util/List;)V

    :cond_15
    :goto_6
    invoke-virtual {v6}, LO/H;->h()Z

    move-result v7

    if-eqz v7, :cond_17

    iget v7, v6, LO/H;->b:I

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    invoke-virtual {v6, v7}, LO/H;->j(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lg1/I;

    invoke-virtual {v7}, Lg1/I;->w()Lo1/j;

    move-result-object v8

    if-eqz v8, :cond_15

    iget-boolean v9, v8, Lo1/j;->L:Z

    if-eqz v9, :cond_16

    goto :goto_6

    :cond_16
    invoke-virtual {v5, v8}, Lo1/j;->e(Lo1/j;)V

    iget-boolean v8, v8, Lo1/j;->M:Z

    if-nez v8, :cond_15

    invoke-virtual {v7}, Lg1/I;->n()Ljava/util/List;

    move-result-object v7

    invoke-virtual {v6, v7}, LO/H;->b(Ljava/util/List;)V

    goto :goto_6

    :cond_17
    :goto_7
    if-eqz v5, :cond_1d

    iget-object v5, v5, Lo1/j;->I:LO/L;

    if-eqz v5, :cond_1d

    iget-object v6, v5, LO/L;->b:[Ljava/lang/Object;

    iget-object v7, v5, LO/L;->c:[Ljava/lang/Object;

    iget-object v5, v5, LO/L;->a:[J

    array-length v8, v5

    const/4 v9, 0x2

    sub-int/2addr v8, v9

    if-ltz v8, :cond_1d

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_8
    aget-wide v11, v5, v9

    not-long v14, v11

    const/16 v19, 0x7

    shl-long v14, v14, v19

    and-long/2addr v14, v11

    const-wide v31, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v14, v14, v31

    cmp-long v14, v14, v31

    if-eqz v14, :cond_1c

    sub-int v14, v9, v8

    not-int v14, v14

    ushr-int/lit8 v14, v14, 0x1f

    const/16 v15, 0x8

    rsub-int/lit8 v14, v14, 0x8

    const/4 v15, 0x0

    :goto_9
    if-ge v15, v14, :cond_1b

    const-wide/16 v27, 0xff

    and-long v33, v11, v27

    const-wide/16 v24, 0x80

    cmp-long v22, v33, v24

    if-gez v22, :cond_1a

    shl-int/lit8 v22, v9, 0x3

    add-int v22, v22, v15

    aget-object v26, v6, v22

    move-object/from16 v29, v5

    aget-object v5, v7, v22

    move-object/from16 v22, v6

    move-object/from16 v6, v26

    check-cast v6, Lo1/w;

    move-object/from16 v26, v7

    sget-object v7, Lo1/t;->i:Lo1/w;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_18

    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Landroid/view/ViewStructure;->setEnabled(Z)V

    goto :goto_a

    :cond_18
    sget-object v7, Lo1/t;->z:Lo1/w;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_19

    const-string v6, "null cannot be cast to non-null type kotlin.collections.List<androidx.compose.ui.text.AnnotatedString>"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v10, v5

    check-cast v10, Ljava/util/List;

    :cond_19
    :goto_a
    const/16 v5, 0x8

    goto :goto_b

    :cond_1a
    move-object/from16 v29, v5

    move-object/from16 v22, v6

    move-object/from16 v26, v7

    goto :goto_a

    :goto_b
    shr-long/2addr v11, v5

    const/4 v6, 0x1

    add-int/2addr v15, v6

    move-object/from16 v6, v22

    move-object/from16 v7, v26

    move-object/from16 v5, v29

    goto :goto_9

    :cond_1b
    move-object/from16 v29, v5

    move-object/from16 v22, v6

    move-object/from16 v26, v7

    const/16 v5, 0x8

    const/4 v6, 0x1

    const-wide/16 v24, 0x80

    const-wide/16 v27, 0xff

    if-ne v14, v5, :cond_1e

    goto :goto_c

    :cond_1c
    move-object/from16 v29, v5

    move-object/from16 v22, v6

    move-object/from16 v26, v7

    const/16 v5, 0x8

    const/4 v6, 0x1

    const-wide/16 v24, 0x80

    const-wide/16 v27, 0xff

    :goto_c
    if-eq v9, v8, :cond_1e

    add-int/2addr v9, v6

    move-object/from16 v6, v22

    move-object/from16 v7, v26

    move-object/from16 v5, v29

    goto/16 :goto_8

    :cond_1d
    const/4 v10, 0x0

    :cond_1e
    iget v5, v1, Lg1/I;->J:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lg1/I;->u()Lg1/I;

    move-result-object v6

    if-nez v6, :cond_1f

    const/4 v5, 0x0

    :cond_1f
    if-eqz v5, :cond_20

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :goto_d
    move-object/from16 v6, p2

    goto :goto_e

    :cond_20
    const/4 v5, -0x1

    goto :goto_d

    :goto_e
    invoke-virtual {v0, v6, v5}, Landroid/view/ViewStructure;->setAutofillId(Landroid/view/autofill/AutofillId;I)V

    move-object/from16 v6, p3

    const/4 v7, 0x0

    invoke-virtual {v0, v5, v6, v7, v7}, Landroid/view/ViewStructure;->setId(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v18, :cond_21

    goto :goto_f

    :cond_21
    if-eqz v16, :cond_22

    goto :goto_f

    :cond_22
    if-eqz v2, :cond_23

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    goto :goto_f

    :cond_23
    move-object v13, v7

    :goto_f
    if-eqz v13, :cond_24

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/view/ViewStructure;->setAutofillType(I)V

    :cond_24
    if-eqz v20, :cond_25

    invoke-static/range {v20 .. v20}, LO3/A2;->b(LI0/n;)[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_25

    invoke-virtual {v0, v5}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    :cond_25
    move-object/from16 v5, p4

    iget-object v5, v5, Lp1/a;->a:LF0/A;

    iget v6, v1, Lg1/I;->J:I

    new-instance v7, LI0/o;

    invoke-direct {v7, v0}, LI0/o;-><init>(Landroid/view/ViewStructure;)V

    invoke-virtual {v5, v6, v7}, LF0/A;->j(ILK4/g;)V

    if-eqz v21, :cond_26

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/view/ViewStructure;->setSelected(Z)V

    :cond_26
    const/4 v7, 0x4

    if-eqz v2, :cond_28

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/view/ViewStructure;->setCheckable(Z)V

    sget-object v5, Lq1/a;->I:Lq1/a;

    if-ne v2, v5, :cond_27

    const/4 v2, 0x1

    goto :goto_10

    :cond_27
    const/4 v2, 0x0

    :goto_10
    invoke-virtual {v0, v2}, Landroid/view/ViewStructure;->setChecked(Z)V

    goto :goto_12

    :cond_28
    if-eqz v21, :cond_2a

    if-nez v3, :cond_29

    const/4 v2, 0x0

    goto :goto_11

    :cond_29
    iget v2, v3, Lo1/g;->a:I

    invoke-static {v2, v7}, Lo1/g;->a(II)Z

    move-result v2

    :goto_11
    if-nez v2, :cond_2a

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/ViewStructure;->setCheckable(Z)V

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/ViewStructure;->setChecked(Z)V

    :cond_2a
    :goto_12
    sget-object v2, LI0/n;->a:LI0/m;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, LI0/m;->b:LI0/f;

    invoke-static {v2}, LO3/A2;->b(LI0/n;)[Ljava/lang/String;

    move-result-object v2

    const-string v5, "<this>"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v5, v2

    if-eqz v5, :cond_37

    const/4 v5, 0x0

    aget-object v2, v2, v5

    if-eqz v20, :cond_2c

    invoke-static/range {v20 .. v20}, LO3/A2;->b(LI0/n;)[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2c

    invoke-static {v6, v2}, Ly4/k;->p([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_2b

    const/4 v2, 0x1

    :goto_13
    const/4 v6, 0x1

    goto :goto_14

    :cond_2b
    move v2, v5

    goto :goto_13

    :goto_14
    if-ne v2, v6, :cond_2c

    const/4 v2, 0x1

    goto :goto_15

    :cond_2c
    move v2, v5

    :goto_15
    if-nez v17, :cond_2e

    if-eqz v2, :cond_2d

    goto :goto_16

    :cond_2d
    move v2, v5

    goto :goto_17

    :cond_2e
    :goto_16
    const/4 v2, 0x1

    :goto_17
    if-eqz v2, :cond_2f

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Landroid/view/ViewStructure;->setDataIsSensitive(Z)V

    :cond_2f
    iget-object v6, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v6, v6, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v6}, Lg1/j0;->B1()Z

    move-result v6

    if-eqz v6, :cond_30

    goto :goto_18

    :cond_30
    move v7, v5

    :goto_18
    invoke-virtual {v0, v7}, Landroid/view/ViewStructure;->setVisibility(I)V

    if-eqz v10, :cond_32

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v6

    const-string v7, ""

    move v15, v5

    :goto_19
    if-ge v15, v6, :cond_31

    invoke-interface {v10, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr1/g;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v5, Lr1/g;->J:Ljava/lang/String;

    const/16 v7, 0xa

    invoke-static {v8, v5, v7}, Lk/A;->e(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v7

    const/4 v5, 0x1

    add-int/2addr v15, v5

    goto :goto_19

    :cond_31
    invoke-virtual {v0, v7}, Landroid/view/ViewStructure;->setText(Ljava/lang/CharSequence;)V

    const-string v5, "android.widget.TextView"

    invoke-virtual {v0, v5}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    :cond_32
    invoke-virtual/range {p1 .. p1}, Lg1/I;->n()Ljava/util/List;

    move-result-object v1

    check-cast v1, LO/F;

    invoke-virtual {v1}, LO/F;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_33

    if-eqz v3, :cond_33

    iget v1, v3, Lo1/g;->a:I

    invoke-static {v1}, Lh1/J;->u(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_33

    invoke-virtual {v0, v1}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    :cond_33
    if-eqz v16, :cond_36

    const-string v1, "android.widget.EditText"

    invoke-virtual {v0, v1}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v1, v3, :cond_34

    if-eqz v23, :cond_34

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v0, v1}, LI0/h;->s(Landroid/view/ViewStructure;I)V

    :cond_34
    if-eqz v4, :cond_35

    iget-object v1, v4, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v1}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewStructure;->setAutofillValue(Landroid/view/autofill/AutofillValue;)V

    :cond_35
    if-eqz v2, :cond_36

    const/16 v1, 0x81

    invoke-virtual {v0, v1}, Landroid/view/ViewStructure;->setInputType(I)V

    :cond_36
    return-void

    :cond_37
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Array is empty."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
