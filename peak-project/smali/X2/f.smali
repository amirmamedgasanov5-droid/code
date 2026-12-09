.class public final synthetic LX2/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LX2/f;->I:I

    iput-object p1, p0, LX2/f;->J:Ljava/lang/Object;

    iput-object p3, p0, LX2/f;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    move-object v0, p1

    check-cast v0, Lh0/a;

    move-object v1, p2

    check-cast v1, Landroid/content/Context;

    iget-object p1, p0, LX2/f;->J:Ljava/lang/Object;

    check-cast p1, Lq0/Z;

    iget-object p2, p1, Lq0/Z;->l:Lv0/g0;

    invoke-virtual {p2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {p1}, Lq0/Z;->m()Lr1/g;

    move-result-object p2

    const/4 v3, 0x0

    if-eqz p2, :cond_0

    iget-object p2, p2, Lr1/g;->J:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object p2, v3

    :goto_0
    iget-object v4, p1, Lq0/Z;->v:Lr1/M;

    if-eqz v4, :cond_1

    iget-object v5, p1, Lq0/Z;->b:LV1/g;

    iget-wide v6, v4, Lr1/M;->a:J

    const/16 v4, 0x20

    shr-long v8, v6, v4

    long-to-int v4, v8

    invoke-virtual {v5, v4}, LV1/g;->a(I)I

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    long-to-int v6, v6

    invoke-virtual {v5, v6}, LV1/g;->a(I)I

    invoke-static {v4, v6}, Lr1/D;->b(II)J

    move-result-wide v4

    new-instance v6, Lr1/M;

    invoke-direct {v6, v4, v5}, Lr1/M;-><init>(J)V

    goto :goto_1

    :cond_1
    move-object v6, v3

    :goto_1
    iget-object v4, p1, Lq0/Z;->i:Lq0/r;

    new-instance v5, LE0/f;

    iget-object v7, p0, LX2/f;->K:Ljava/lang/Object;

    check-cast v7, LU4/w;

    const/16 v8, 0x10

    invoke-direct {v5, p1, v7, v1, v8}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object p1, Lq0/s;->a:Lv0/U0;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1c

    if-lt p1, v7, :cond_c

    if-eqz p2, :cond_c

    if-eqz v6, :cond_c

    if-eqz v4, :cond_c

    instance-of p1, v4, Lq0/r;

    if-nez p1, :cond_2

    goto/16 :goto_7

    :cond_2
    iget-object p1, v4, Lq0/r;->e:Lc5/d;

    invoke-virtual {p1, v3}, Lc5/d;->e(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    goto :goto_3

    :cond_3
    iget-object v7, v4, Lq0/r;->g:Lv0/g0;

    invoke-virtual {v7}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lq0/M;

    if-eqz v7, :cond_4

    iget-wide v8, v7, Lq0/M;->b:J

    iget-wide v10, v6, Lr1/M;->a:J

    invoke-static {v10, v11, v8, v9}, Lr1/M;->b(JJ)Z

    move-result v8

    if-eqz v8, :cond_4

    iget-object v8, v7, Lq0/M;->a:Ljava/lang/CharSequence;

    invoke-static {p2, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    iget-object v7, v7, Lq0/M;->c:Landroid/view/textclassifier/TextClassification;

    goto :goto_2

    :cond_4
    move-object v7, v3

    :goto_2
    invoke-virtual {p1, v3}, Lc5/d;->f(Ljava/lang/Object;)V

    move-object v3, v7

    :goto_3
    if-nez v3, :cond_5

    invoke-virtual {v5, v0}, LE0/f;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_5
    invoke-static {v3}, LI0/h;->n(Landroid/view/textclassifier/TextClassification;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    iget-object v4, v4, Lq0/r;->h:Ljava/lang/Object;

    const/4 v7, 0x0

    if-nez p1, :cond_6

    new-instance p1, Li0/h;

    invoke-direct {p1, v4, v3, v7}, Li0/h;-><init>(Ljava/lang/Object;Landroid/view/textclassifier/TextClassification;I)V

    iget-object v8, v0, Lh0/a;->a:LO/H;

    invoke-virtual {v8, p1}, LO/H;->a(Ljava/lang/Object;)V

    goto :goto_4

    :cond_6
    invoke-virtual {v3}, Landroid/view/textclassifier/TextClassification;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_7

    invoke-virtual {v3}, Landroid/view/textclassifier/TextClassification;->getLabel()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_9

    :cond_7
    invoke-virtual {v3}, Landroid/view/textclassifier/TextClassification;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_8

    invoke-virtual {v3}, Landroid/view/textclassifier/TextClassification;->getOnClickListener()Landroid/view/View$OnClickListener;

    move-result-object p1

    if-eqz p1, :cond_9

    :cond_8
    new-instance p1, Li0/h;

    const/4 v8, -0x1

    invoke-direct {p1, v4, v3, v8}, Li0/h;-><init>(Ljava/lang/Object;Landroid/view/textclassifier/TextClassification;I)V

    iget-object v8, v0, Lh0/a;->a:LO/H;

    invoke-virtual {v8, p1}, LO/H;->a(Ljava/lang/Object;)V

    :cond_9
    :goto_4
    invoke-virtual {v5, v0}, LE0/f;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v3}, LI0/h;->n(Landroid/view/textclassifier/TextClassification;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v5

    :goto_5
    if-ge v7, v5, :cond_b

    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/RemoteAction;

    if-lez v7, :cond_a

    new-instance v8, Li0/h;

    invoke-direct {v8, v4, v3, v7}, Li0/h;-><init>(Ljava/lang/Object;Landroid/view/textclassifier/TextClassification;I)V

    iget-object v9, v0, Lh0/a;->a:LO/H;

    invoke-virtual {v9, v8}, LO/H;->a(Ljava/lang/Object;)V

    :cond_a
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_b
    :goto_6
    iget-wide v4, v6, Lr1/M;->a:J

    move-object v3, p2

    invoke-static/range {v0 .. v5}, Lg0/b;->a(Lh0/a;Landroid/content/Context;ZLjava/lang/String;J)V

    goto :goto_8

    :cond_c
    :goto_7
    invoke-virtual {v5, v0}, LE0/f;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_d

    if-eqz v6, :cond_d

    iget-wide v4, v6, Lr1/M;->a:J

    move-object v3, p2

    invoke-static/range {v0 .. v5}, Lg0/b;->a(Lh0/a;Landroid/content/Context;ZLjava/lang/String;J)V

    :cond_d
    :goto_8
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 69

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    iget v2, v1, LX2/f;->I:I

    packed-switch v2, :pswitch_data_0

    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    instance-of v3, v0, Lv0/j;

    iget-object v4, v1, LX2/f;->J:Ljava/lang/Object;

    check-cast v4, LD0/n;

    if-eqz v3, :cond_0

    check-cast v0, Lv0/j;

    iget-object v2, v4, LD0/n;->e:Ljava/util/RandomAccess;

    check-cast v2, Lx0/b;

    invoke-virtual {v2, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    instance-of v3, v0, Lv0/y0;

    iget-object v5, v1, LX2/f;->K:Ljava/lang/Object;

    check-cast v5, Lv0/F0;

    if-eqz v3, :cond_1

    move-object v3, v0

    check-cast v3, Lv0/y0;

    iget-object v6, v3, Lv0/y0;->a:Lv0/x0;

    instance-of v6, v6, Lv0/p;

    if-nez v6, :cond_2

    invoke-static {v5, v2, v0}, Lv0/s;->f(Lv0/F0;ILjava/lang/Object;)V

    invoke-virtual {v4, v3}, LD0/n;->e(Lv0/y0;)V

    goto :goto_0

    :cond_1
    instance-of v3, v0, Lv0/p0;

    if-eqz v3, :cond_2

    invoke-static {v5, v2, v0}, Lv0/s;->f(Lv0/F0;ILjava/lang/Object;)V

    check-cast v0, Lv0/p0;

    invoke-virtual {v0}, Lv0/p0;->d()V

    :cond_2
    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    invoke-direct/range {p0 .. p2}, LX2/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_1
    move-object/from16 v2, p1

    check-cast v2, Le1/i0;

    check-cast v0, LD1/a;

    new-instance v15, Lb0/H;

    iget-object v3, v1, LX2/f;->J:Ljava/lang/Object;

    check-cast v3, Lb0/F;

    invoke-direct {v15, v3, v2}, Lb0/H;-><init>(Lb0/F;Le1/i0;)V

    iget-wide v13, v0, LD1/a;->a:J

    iget-object v0, v1, LX2/f;->K:Ljava/lang/Object;

    check-cast v0, La0/l;

    iget-object v12, v0, La0/l;->a:La0/s;

    iget-object v3, v12, La0/s;->s:Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    iget-boolean v3, v12, La0/s;->b:Z

    if-nez v3, :cond_4

    invoke-interface {v2}, Le1/q;->c0()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    const/16 v25, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    const/16 v25, 0x1

    :goto_2
    sget-object v30, LV/v0;->J:LV/v0;

    sget-object v31, LV/v0;->I:LV/v0;

    iget-boolean v3, v0, La0/l;->b:Z

    if-eqz v3, :cond_5

    move-object/from16 v4, v31

    goto :goto_3

    :cond_5
    move-object/from16 v4, v30

    :goto_3
    invoke-static {v13, v14, v4}, LO3/J3;->a(JLV/v0;)V

    sget-object v9, LD1/m;->I:LD1/m;

    iget-object v4, v0, La0/l;->c:LY/b0;

    if-eqz v3, :cond_6

    invoke-interface {v2}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v5

    invoke-interface {v4, v5}, LY/b0;->b(LD1/m;)F

    move-result v5

    invoke-interface {v2, v5}, LD1/c;->A(F)I

    move-result v5

    goto :goto_5

    :cond_6
    invoke-interface {v2}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v5

    if-ne v5, v9, :cond_7

    invoke-interface {v4, v5}, LY/b0;->b(LD1/m;)F

    move-result v5

    goto :goto_4

    :cond_7
    invoke-interface {v4, v5}, LY/b0;->a(LD1/m;)F

    move-result v5

    :goto_4
    invoke-interface {v2, v5}, LD1/c;->A(F)I

    move-result v5

    :goto_5
    if-eqz v3, :cond_8

    invoke-interface {v2}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v6

    invoke-interface {v4, v6}, LY/b0;->a(LD1/m;)F

    move-result v6

    invoke-interface {v2, v6}, LD1/c;->A(F)I

    move-result v6

    goto :goto_7

    :cond_8
    invoke-interface {v2}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v6

    if-ne v6, v9, :cond_9

    invoke-interface {v4, v6}, LY/b0;->a(LD1/m;)F

    move-result v6

    goto :goto_6

    :cond_9
    invoke-interface {v4, v6}, LY/b0;->b(LD1/m;)F

    move-result v6

    :goto_6
    invoke-interface {v2, v6}, LD1/c;->A(F)I

    move-result v6

    :goto_7
    invoke-interface {v4}, LY/b0;->d()F

    move-result v7

    invoke-interface {v2, v7}, LD1/c;->A(F)I

    move-result v7

    invoke-interface {v4}, LY/b0;->c()F

    move-result v4

    invoke-interface {v2, v4}, LD1/c;->A(F)I

    move-result v4

    add-int v8, v7, v4

    add-int v1, v5, v6

    if-eqz v3, :cond_a

    move/from16 v16, v8

    goto :goto_8

    :cond_a
    move/from16 v16, v1

    :goto_8
    iget-boolean v10, v0, La0/l;->d:Z

    if-eqz v3, :cond_b

    if-nez v10, :cond_b

    move v10, v7

    goto :goto_9

    :cond_b
    if-eqz v3, :cond_c

    if-eqz v10, :cond_c

    move v10, v4

    goto :goto_9

    :cond_c
    if-nez v3, :cond_d

    if-nez v10, :cond_d

    move v10, v5

    goto :goto_9

    :cond_d
    move v10, v6

    :goto_9
    sub-int v32, v16, v10

    neg-int v4, v1

    neg-int v6, v8

    move-object/from16 v16, v12

    invoke-static {v4, v6, v13, v14}, LD1/b;->i(IIJ)J

    move-result-wide v11

    iget-object v4, v0, La0/l;->e:LQ4/g;

    check-cast v4, LZ4/i;

    invoke-interface {v4}, LQ4/g;->get()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, La0/i;

    iget-object v4, v6, La0/i;->c:La0/c;

    move-object/from16 v17, v9

    invoke-static {v11, v12}, LD1/a;->h(J)I

    move-result v9

    move/from16 v18, v10

    invoke-static {v11, v12}, LD1/a;->g(J)I

    move-result v10

    move-object/from16 v19, v15

    iget-object v15, v4, La0/c;->a:Lv0/d0;

    invoke-virtual {v15, v9}, Lv0/d0;->i(I)V

    iget-object v4, v4, La0/c;->b:Lv0/d0;

    invoke-virtual {v4, v10}, Lv0/d0;->i(I)V

    iget-object v15, v0, La0/l;->g:LY/f;

    const-string v20, "null verticalArrangement when isVertical == true"

    iget-object v10, v0, La0/l;->f:LY/h;

    if-eqz v3, :cond_f

    if-eqz v10, :cond_e

    invoke-interface {v10}, LY/h;->a()F

    move-result v4

    goto :goto_a

    :cond_e
    invoke-static/range {v20 .. v20}, LX/a;->b(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_f
    if-eqz v15, :cond_a3

    invoke-interface {v15}, LY/f;->a()F

    move-result v4

    :goto_a
    invoke-interface {v2, v4}, LD1/c;->A(F)I

    move-result v33

    invoke-virtual {v6}, La0/i;->c()I

    move-result v9

    if-eqz v3, :cond_10

    invoke-static {v13, v14}, LD1/a;->g(J)I

    move-result v4

    sub-int/2addr v4, v8

    goto :goto_b

    :cond_10
    invoke-static {v13, v14}, LD1/a;->h(J)I

    move-result v4

    sub-int/2addr v4, v1

    :goto_b
    const/16 v34, 0x20

    const-wide v35, 0xffffffffL

    move-wide/from16 v21, v13

    iget-boolean v13, v0, La0/l;->d:Z

    if-eqz v13, :cond_11

    if-lez v4, :cond_12

    :cond_11
    move v14, v4

    move-object/from16 v23, v6

    goto :goto_e

    :cond_12
    if-eqz v3, :cond_13

    goto :goto_c

    :cond_13
    add-int/2addr v5, v4

    :goto_c
    if-eqz v3, :cond_14

    add-int/2addr v7, v4

    :cond_14
    move v14, v4

    int-to-long v3, v5

    shl-long v3, v3, v34

    move-object/from16 v23, v6

    :goto_d
    int-to-long v5, v7

    and-long v5, v5, v35

    or-long/2addr v3, v5

    move-wide/from16 v26, v3

    goto :goto_f

    :goto_e
    int-to-long v3, v5

    shl-long v3, v3, v34

    goto :goto_d

    :goto_f
    new-instance v7, La0/k;

    iget-object v6, v0, La0/l;->m:LH0/g;

    iget-object v4, v0, La0/l;->a:La0/s;

    iget-boolean v5, v0, La0/l;->b:Z

    iget-object v3, v0, La0/l;->l:LH0/f;

    move-object/from16 v24, v3

    move-object v3, v7

    move-object/from16 v28, v4

    move/from16 v29, v5

    move-wide v4, v11

    move-object/from16 v37, v23

    move-object/from16 v23, v6

    move/from16 v6, v29

    move/from16 v38, v1

    move-object v1, v7

    move-object/from16 v7, v37

    move/from16 v39, v8

    move-object/from16 v8, v19

    move/from16 v40, v9

    move-object/from16 v29, v17

    move-object/from16 v41, v0

    move-object/from16 v42, v10

    move/from16 p1, v18

    const/4 v0, 0x1

    move/from16 v10, v33

    move-wide/from16 v43, v11

    const/4 v12, 0x0

    move-object/from16 v11, v24

    move-object/from16 v45, v1

    move v1, v12

    move-object/from16 v0, v16

    move-object/from16 v12, v23

    move-wide/from16 v46, v21

    move/from16 v48, v14

    move/from16 v14, p1

    move-object/from16 v49, v19

    move-object/from16 v19, v15

    move/from16 v15, v32

    move-wide/from16 v16, v26

    move-object/from16 v18, v28

    invoke-direct/range {v3 .. v18}, La0/k;-><init>(JZLa0/i;Lb0/H;IILH0/f;LH0/g;ZIIJLa0/s;)V

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v3

    if-eqz v3, :cond_15

    invoke-virtual {v3}, LF0/h;->e()LK4/c;

    move-result-object v4

    goto :goto_10

    :cond_15
    const/4 v4, 0x0

    :goto_10
    invoke-static {v3}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v5

    :try_start_0
    iget-object v6, v0, La0/s;->e:LR0/a;

    iget-object v7, v6, LR0/a;->b:Ljava/lang/Object;

    check-cast v7, Lv0/d0;

    invoke-virtual {v7}, Lv0/d0;->h()I

    move-result v7

    iget-object v8, v6, LR0/a;->d:Ljava/lang/Object;

    move-object/from16 v10, v37

    invoke-static {v7, v10, v8}, Lb0/D;->f(ILa0/i;Ljava/lang/Object;)I

    move-result v8

    if-eq v7, v8, :cond_16

    iget-object v11, v6, LR0/a;->b:Ljava/lang/Object;

    check-cast v11, Lv0/d0;

    invoke-virtual {v11, v8}, Lv0/d0;->i(I)V

    iget-object v11, v6, LR0/a;->e:Ljava/lang/Object;

    check-cast v11, Lb0/I;

    iget v12, v11, Lb0/I;->J:I

    if-eq v7, v12, :cond_16

    iput v7, v11, Lb0/I;->J:I

    div-int/lit8 v7, v7, 0x1e

    mul-int/lit8 v7, v7, 0x1e

    add-int/lit8 v12, v7, -0x64

    invoke-static {v12, v1}, Ljava/lang/Math;->max(II)I

    move-result v12

    add-int/lit16 v7, v7, 0x82

    invoke-static {v12, v7}, LO3/y3;->j(II)LP4/e;

    move-result-object v7

    iget-object v11, v11, Lb0/I;->I:Lv0/g0;

    invoke-virtual {v11, v7}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_11

    :catchall_0
    move-exception v0

    goto/16 :goto_7b

    :cond_16
    :goto_11
    iget-object v6, v6, LR0/a;->c:Ljava/lang/Object;

    check-cast v6, Lv0/d0;

    invoke-virtual {v6}, Lv0/d0;->h()I

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v3, v5, v4}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    iget-object v3, v0, La0/s;->o:Lh4/c;

    iget-object v4, v3, Lh4/c;->J:Ljava/lang/Object;

    check-cast v4, Lx0/b;

    iget v4, v4, Lx0/b;->K:I

    if-eqz v4, :cond_17

    const/4 v4, 0x1

    goto :goto_12

    :cond_17
    move v4, v1

    :goto_12
    sget-object v15, Ly4/s;->I:Ly4/s;

    iget-object v5, v0, La0/s;->r:Lb0/K;

    if-nez v4, :cond_18

    iget-object v4, v5, Lb0/K;->I:LF0/v;

    invoke-virtual {v4}, LF0/v;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_18

    move-object v4, v15

    goto/16 :goto_1a

    :cond_18
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v3, Lh4/c;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    iget v6, v3, Lx0/b;->K:I

    if-eqz v6, :cond_20

    new-instance v6, LP4/e;

    iget v7, v3, Lx0/b;->K:I

    const-string v12, "MutableVector is empty."

    if-eqz v7, :cond_1f

    iget-object v13, v3, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v14, v13, v1

    check-cast v14, Lb0/k;

    iget v14, v14, Lb0/k;->a:I

    move v9, v14

    move v14, v1

    :goto_13
    if-ge v14, v7, :cond_1a

    aget-object v16, v13, v14

    move-object/from16 v1, v16

    check-cast v1, Lb0/k;

    iget v1, v1, Lb0/k;->a:I

    if-ge v1, v9, :cond_19

    move v9, v1

    :cond_19
    add-int/lit8 v14, v14, 0x1

    const/4 v1, 0x0

    goto :goto_13

    :cond_1a
    if-ltz v9, :cond_1b

    goto :goto_14

    :cond_1b
    const-string v1, "negative minIndex"

    invoke-static {v1}, LX/a;->a(Ljava/lang/String;)V

    :goto_14
    iget v1, v3, Lx0/b;->K:I

    if-eqz v1, :cond_1e

    iget-object v3, v3, Lx0/b;->I:[Ljava/lang/Object;

    const/4 v7, 0x0

    aget-object v12, v3, v7

    check-cast v12, Lb0/k;

    iget v7, v12, Lb0/k;->b:I

    const/4 v12, 0x0

    :goto_15
    if-ge v12, v1, :cond_1d

    aget-object v13, v3, v12

    check-cast v13, Lb0/k;

    iget v13, v13, Lb0/k;->b:I

    if-le v13, v7, :cond_1c

    move v7, v13

    :cond_1c
    add-int/lit8 v12, v12, 0x1

    goto :goto_15

    :cond_1d
    invoke-virtual {v10}, La0/i;->c()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-direct {v6, v9, v1, v3}, LP4/c;-><init>(III)V

    goto :goto_16

    :cond_1e
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0, v12}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0, v12}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_20
    sget-object v6, LP4/e;->L:LP4/e;

    :goto_16
    iget-object v1, v5, Lb0/K;->I:LF0/v;

    invoke-virtual {v1}, LF0/v;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v1, :cond_23

    invoke-virtual {v5, v3}, Lb0/K;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lb0/J;

    iget-object v9, v7, Lb0/J;->a:Ljava/lang/Object;

    iget v7, v7, Lb0/J;->c:I

    invoke-static {v7, v10, v9}, Lb0/D;->f(ILa0/i;Ljava/lang/Object;)I

    move-result v7

    iget v9, v6, LP4/c;->I:I

    iget v12, v6, LP4/c;->J:I

    if-gt v7, v12, :cond_21

    if-gt v9, v7, :cond_21

    goto :goto_18

    :cond_21
    if-ltz v7, :cond_22

    invoke-virtual {v10}, La0/i;->c()I

    move-result v9

    if-ge v7, v9, :cond_22

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_22
    :goto_18
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_23
    iget v1, v6, LP4/c;->I:I

    iget v3, v6, LP4/c;->J:I

    if-gt v1, v3, :cond_24

    :goto_19
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eq v1, v3, :cond_24

    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_24
    :goto_1a
    invoke-interface {v2}, Le1/q;->c0()Z

    move-result v1

    if-nez v1, :cond_26

    if-nez v25, :cond_25

    goto :goto_1b

    :cond_25
    iget-object v1, v0, La0/s;->w:Lo0/p;

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, LR/m;

    iget-object v1, v1, LR/m;->J:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    goto :goto_1c

    :cond_26
    :goto_1b
    iget v1, v0, La0/s;->h:F

    :goto_1c
    invoke-interface {v2}, Le1/q;->c0()Z

    move-result v9

    iget-object v3, v0, La0/s;->c:La0/n;

    move/from16 v5, p1

    if-ltz v5, :cond_27

    goto :goto_1d

    :cond_27
    const-string v6, "invalid beforeContentPadding"

    invoke-static {v6}, LX/a;->a(Ljava/lang/String;)V

    :goto_1d
    if-ltz v32, :cond_28

    goto :goto_1e

    :cond_28
    const-string v6, "invalid afterContentPadding"

    invoke-static {v6}, LX/a;->a(Ljava/lang/String;)V

    :goto_1e
    sget-object v10, Ly4/t;->I:Ly4/t;

    move-object/from16 v12, v49

    iget-object v13, v12, Lb0/H;->J:Le1/i0;

    iget-object v14, v0, La0/s;->n:Landroidx/compose/foundation/lazy/layout/b;

    move-object/from16 v7, v45

    iget-object v6, v7, La0/k;->b:La0/i;

    move/from16 p1, v11

    move-object/from16 v11, v41

    move-object/from16 v41, v2

    iget-boolean v2, v11, La0/l;->b:Z

    move-object/from16 v16, v4

    iget-boolean v4, v11, La0/l;->d:Z

    move/from16 v45, v4

    iget-object v4, v11, La0/l;->i:LU4/w;

    move-object/from16 v49, v0

    iget-object v0, v11, La0/l;->j:LO0/z;

    move-object/from16 v51, v11

    move-object/from16 v50, v12

    move/from16 v11, v40

    if-gtz v11, :cond_2b

    invoke-static/range {v43 .. v44}, LD1/a;->j(J)I

    move-result v1

    invoke-static/range {v43 .. v44}, LD1/a;->i(J)I

    move-result v3

    new-instance v20, Ljava/util/ArrayList;

    invoke-direct/range {v20 .. v20}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, v6, La0/i;->d:LF0/A;

    const/16 v27, 0x0

    const/16 v17, 0x0

    const/16 v26, 0x0

    move-object/from16 v16, v14

    move/from16 v18, v1

    move/from16 v19, v3

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move/from16 v23, v2

    move/from16 v24, v9

    move-object/from16 v28, v4

    move-object/from16 v29, v0

    invoke-virtual/range {v16 .. v29}, Landroidx/compose/foundation/lazy/layout/b;->c(IIILjava/util/ArrayList;LF0/A;La0/k;ZZZIILU4/w;LO0/z;)V

    if-nez v9, :cond_29

    invoke-virtual {v14}, Landroidx/compose/foundation/lazy/layout/b;->a()J

    move-result-wide v8

    const-wide/16 v11, 0x0

    invoke-static {v8, v9, v11, v12}, LD1/l;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_29

    shr-long v0, v8, v34

    long-to-int v0, v0

    move-wide/from16 v11, v43

    invoke-static {v0, v11, v12}, LD1/b;->g(IJ)I

    move-result v1

    and-long v8, v8, v35

    long-to-int v0, v8

    invoke-static {v0, v11, v12}, LD1/b;->f(IJ)I

    move-result v3

    :cond_29
    new-instance v0, LR/F0;

    const/16 v6, 0xd

    invoke-direct {v0, v6}, LR/F0;-><init>(I)V

    add-int v1, v1, v38

    move-wide/from16 v8, v46

    invoke-static {v1, v8, v9}, LD1/b;->g(IJ)I

    move-result v1

    add-int v3, v3, v39

    invoke-static {v3, v8, v9}, LD1/b;->f(IJ)I

    move-result v3

    invoke-interface {v13, v1, v3, v10, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v8

    neg-int v0, v5

    move/from16 v12, v48

    add-int v17, v12, v32

    if-eqz v2, :cond_2a

    move-object/from16 v20, v31

    goto :goto_1f

    :cond_2a
    move-object/from16 v20, v30

    :goto_1f
    new-instance v1, La0/n;

    move-object v3, v1

    const/4 v10, 0x0

    iget-wide v13, v7, La0/k;->d:J

    const/4 v2, 0x0

    move-object/from16 v43, v4

    move/from16 v40, v45

    move-object v4, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/16 v18, 0x0

    move-object/from16 v11, v43

    move-object/from16 v12, v50

    move/from16 v16, v0

    move/from16 v19, v40

    move/from16 v21, v32

    move/from16 v22, v33

    invoke-direct/range {v3 .. v22}, La0/n;-><init>(La0/o;IZFLe1/M;FZLU4/w;LD1/c;JLjava/util/List;IIIZLV/v0;II)V

    move-object v0, v1

    move-object/from16 v1, v49

    goto/16 :goto_7a

    :cond_2b
    move/from16 v40, v45

    move-wide/from16 v52, v46

    move/from16 v12, v48

    move-object/from16 v45, v13

    move-wide/from16 v67, v43

    move-object/from16 v43, v4

    move-object/from16 v44, v14

    move-wide/from16 v13, v67

    if-lt v8, v11, :cond_2c

    add-int/lit8 v8, v11, -0x1

    const/4 v4, 0x0

    goto :goto_20

    :cond_2c
    move/from16 v4, p1

    :goto_20
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v17

    sub-int v4, v4, v17

    if-nez v8, :cond_2d

    if-gez v4, :cond_2d

    add-int v17, v17, v4

    move-object/from16 p1, v15

    const/4 v4, 0x0

    goto :goto_21

    :cond_2d
    move-object/from16 p1, v15

    :goto_21
    new-instance v15, Ly4/j;

    invoke-direct {v15}, Ly4/j;-><init>()V

    move-object/from16 v46, v10

    neg-int v10, v5

    move-object/from16 v21, v6

    if-gez v33, :cond_2e

    move/from16 v18, v33

    goto :goto_22

    :cond_2e
    const/16 v18, 0x0

    :goto_22
    add-int v6, v10, v18

    add-int/2addr v4, v6

    move/from16 v47, v10

    move-wide/from16 v54, v13

    const/4 v10, 0x0

    :goto_23
    iget-wide v13, v7, La0/k;->d:J

    if-gez v4, :cond_2f

    if-lez v8, :cond_2f

    add-int/lit8 v8, v8, -0x1

    invoke-virtual {v7, v8, v13, v14}, La0/k;->a(IJ)La0/o;

    move-result-object v13

    const/4 v14, 0x0

    invoke-virtual {v15, v14, v13}, Ly4/j;->add(ILjava/lang/Object;)V

    iget v14, v13, La0/o;->s:I

    invoke-static {v10, v14}, Ljava/lang/Math;->max(II)I

    move-result v10

    iget v13, v13, La0/o;->r:I

    add-int/2addr v4, v13

    goto :goto_23

    :cond_2f
    if-ge v4, v6, :cond_30

    sub-int v4, v6, v4

    sub-int v17, v17, v4

    move v4, v6

    :cond_30
    move/from16 v67, v17

    move/from16 v17, v8

    move/from16 v8, v67

    sub-int/2addr v4, v6

    add-int v48, v12, v32

    move-object/from16 v56, v0

    move/from16 v18, v10

    if-gez v48, :cond_31

    const/4 v10, 0x0

    goto :goto_24

    :cond_31
    move/from16 v10, v48

    :goto_24
    neg-int v0, v4

    move/from16 v57, v2

    move/from16 v22, v4

    move/from16 v24, v17

    const/4 v4, 0x0

    const/16 v23, 0x0

    :goto_25
    iget v2, v15, Ly4/j;->K:I

    if-ge v4, v2, :cond_33

    if-lt v0, v10, :cond_32

    invoke-virtual {v15, v4}, Ly4/j;->c(I)Ljava/lang/Object;

    const/16 v23, 0x1

    goto :goto_25

    :cond_32
    add-int/lit8 v24, v24, 0x1

    invoke-virtual {v15, v4}, Ly4/j;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La0/o;

    iget v2, v2, La0/o;->r:I

    add-int/2addr v0, v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    :cond_33
    move/from16 v2, v18

    move/from16 v58, v23

    move/from16 v4, v24

    :goto_26
    if-ge v4, v11, :cond_35

    if-lt v0, v10, :cond_34

    if-lez v0, :cond_34

    invoke-virtual {v15}, Ly4/j;->isEmpty()Z

    move-result v18

    if-eqz v18, :cond_35

    :cond_34
    move/from16 v18, v10

    goto :goto_27

    :cond_35
    move-object/from16 v23, v3

    goto :goto_29

    :goto_27
    invoke-virtual {v7, v4, v13, v14}, La0/k;->a(IJ)La0/o;

    move-result-object v10

    move-object/from16 v23, v3

    iget v3, v10, La0/o;->r:I

    add-int/2addr v0, v3

    if-gt v0, v6, :cond_36

    move/from16 v24, v0

    add-int/lit8 v0, v11, -0x1

    if-eq v4, v0, :cond_37

    add-int/lit8 v0, v4, 0x1

    sub-int v22, v22, v3

    move/from16 v17, v0

    const/16 v58, 0x1

    goto :goto_28

    :cond_36
    move/from16 v24, v0

    :cond_37
    iget v0, v10, La0/o;->s:I

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v15, v10}, Ly4/j;->addLast(Ljava/lang/Object;)V

    move v2, v0

    :goto_28
    add-int/lit8 v4, v4, 0x1

    move/from16 v10, v18

    move-object/from16 v3, v23

    move/from16 v0, v24

    goto :goto_26

    :goto_29
    if-ge v0, v12, :cond_39

    sub-int v3, v12, v0

    sub-int v22, v22, v3

    add-int/2addr v0, v3

    move/from16 v6, v22

    :goto_2a
    if-ge v6, v5, :cond_38

    if-lez v17, :cond_38

    add-int/lit8 v10, v17, -0x1

    move/from16 v18, v4

    invoke-virtual {v7, v10, v13, v14}, La0/k;->a(IJ)La0/o;

    move-result-object v4

    move/from16 v17, v10

    const/4 v10, 0x0

    invoke-virtual {v15, v10, v4}, Ly4/j;->add(ILjava/lang/Object;)V

    iget v10, v4, La0/o;->s:I

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v4, v4, La0/o;->r:I

    add-int/2addr v6, v4

    move/from16 v4, v18

    goto :goto_2a

    :cond_38
    move/from16 v18, v4

    add-int/2addr v3, v8

    if-gez v6, :cond_3a

    add-int/2addr v3, v6

    add-int/2addr v0, v6

    const/4 v6, 0x0

    goto :goto_2b

    :cond_39
    move/from16 v18, v4

    move v3, v8

    move/from16 v6, v22

    :cond_3a
    :goto_2b
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->signum(I)I

    move-result v4

    invoke-static {v3}, Ljava/lang/Integer;->signum(I)I

    move-result v10

    if-ne v4, v10, :cond_3b

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v10

    if-lt v4, v10, :cond_3b

    int-to-float v4, v3

    move v10, v4

    goto :goto_2c

    :cond_3b
    move v10, v1

    :goto_2c
    sub-float/2addr v1, v10

    const/4 v4, 0x0

    if-eqz v9, :cond_3c

    if-le v3, v8, :cond_3c

    cmpg-float v22, v1, v4

    if-gtz v22, :cond_3c

    sub-int/2addr v3, v8

    int-to-float v3, v3

    add-float/2addr v3, v1

    move v1, v3

    goto :goto_2d

    :cond_3c
    move v1, v4

    :goto_2d
    if-ltz v6, :cond_3d

    goto :goto_2e

    :cond_3d
    const-string v3, "negative currentFirstItemScrollOffset"

    invoke-static {v3}, LX/a;->a(Ljava/lang/String;)V

    :goto_2e
    neg-int v3, v6

    invoke-virtual {v15}, Ly4/j;->first()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La0/o;

    if-gtz v5, :cond_40

    if-gez v33, :cond_3e

    goto :goto_2f

    :cond_3e
    move/from16 v26, v2

    :cond_3f
    move-object v2, v8

    move-object/from16 v8, v51

    move/from16 v51, v6

    goto :goto_31

    :cond_40
    :goto_2f
    invoke-virtual {v15}, Ly4/j;->b()I

    move-result v5

    const/4 v4, 0x0

    :goto_30
    if-ge v4, v5, :cond_3e

    invoke-virtual {v15, v4}, Ly4/j;->get(I)Ljava/lang/Object;

    move-result-object v24

    move/from16 v26, v2

    move-object/from16 v2, v24

    check-cast v2, La0/o;

    iget v2, v2, La0/o;->r:I

    if-eqz v6, :cond_3f

    if-gt v2, v6, :cond_3f

    move/from16 v24, v5

    invoke-static {v15}, LP3/v5;->c(Ljava/util/List;)I

    move-result v5

    if-eq v4, v5, :cond_3f

    sub-int/2addr v6, v2

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v15, v4}, Ly4/j;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, La0/o;

    move/from16 v5, v24

    move/from16 v2, v26

    goto :goto_30

    :goto_31
    iget v4, v8, La0/l;->h:I

    sub-int v5, v17, v4

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    move-object/from16 v24, v8

    const/4 v6, 0x1

    add-int/lit8 v8, v17, -0x1

    if-gt v5, v8, :cond_42

    const/4 v6, 0x0

    :goto_32
    if-nez v6, :cond_41

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    :cond_41
    move/from16 v59, v1

    invoke-virtual {v7, v8, v13, v14}, La0/k;->a(IJ)La0/o;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eq v8, v5, :cond_43

    add-int/lit8 v8, v8, -0x1

    move/from16 v1, v59

    goto :goto_32

    :cond_42
    move/from16 v59, v1

    const/4 v6, 0x0

    :cond_43
    invoke-interface/range {v16 .. v16}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v8, -0x1

    add-int/2addr v1, v8

    if-ltz v1, :cond_47

    :goto_33
    add-int/lit8 v17, v1, -0x1

    move-object/from16 v8, v16

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-ge v1, v5, :cond_45

    if-nez v6, :cond_44

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    :cond_44
    invoke-virtual {v7, v1, v13, v14}, La0/k;->a(IJ)La0/o;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_45
    if-gez v17, :cond_46

    goto :goto_34

    :cond_46
    move-object/from16 v16, v8

    move/from16 v1, v17

    const/4 v8, -0x1

    goto :goto_33

    :cond_47
    move-object/from16 v8, v16

    :goto_34
    if-nez v6, :cond_48

    move-object/from16 v6, p1

    :cond_48
    invoke-interface {v6}, Ljava/util/Collection;->size()I

    move-result v1

    move/from16 v16, v3

    move/from16 v5, v26

    const/4 v3, 0x0

    :goto_35
    if-ge v3, v1, :cond_49

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    move/from16 v26, v1

    move-object/from16 v1, v17

    check-cast v1, La0/o;

    iget v1, v1, La0/o;->s:I

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v3, v3, 0x1

    move/from16 v1, v26

    goto :goto_35

    :cond_49
    invoke-static {v15}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/o;

    iget v1, v1, La0/o;->a:I

    add-int/2addr v1, v4

    add-int/lit8 v3, v11, -0x1

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v15}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/o;

    iget v4, v4, La0/o;->a:I

    const/16 v17, 0x1

    add-int/lit8 v4, v4, 0x1

    if-gt v4, v1, :cond_4b

    const/16 v17, 0x0

    :goto_36
    if-nez v17, :cond_4a

    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    :cond_4a
    move/from16 v60, v0

    move/from16 v26, v5

    move-object/from16 v5, v17

    invoke-virtual {v7, v4, v13, v14}, La0/k;->a(IJ)La0/o;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eq v4, v1, :cond_4c

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v17, v5

    move/from16 v5, v26

    move/from16 v0, v60

    goto :goto_36

    :cond_4b
    move/from16 v60, v0

    move/from16 v26, v5

    const/4 v5, 0x0

    :cond_4c
    if-eqz v9, :cond_5f

    if-eqz v23, :cond_5f

    move-object/from16 v0, v23

    iget-object v4, v0, La0/n;->k:Ljava/lang/Object;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v17

    if-nez v17, :cond_5f

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v17

    const/16 v23, 0x1

    add-int/lit8 v17, v17, -0x1

    move-object/from16 v23, v5

    move/from16 v61, v9

    move/from16 v5, v17

    :goto_37
    const/4 v9, -0x1

    if-ge v9, v5, :cond_4f

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v9, v17

    check-cast v9, La0/o;

    iget v9, v9, La0/o;->a:I

    if-le v9, v1, :cond_4e

    if-eqz v5, :cond_4d

    add-int/lit8 v9, v5, -0x1

    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La0/o;

    iget v9, v9, La0/o;->a:I

    if-gt v9, v1, :cond_4e

    :cond_4d
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/o;

    goto :goto_38

    :cond_4e
    add-int/lit8 v5, v5, -0x1

    goto :goto_37

    :cond_4f
    const/4 v5, 0x0

    :goto_38
    invoke-static {v4}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/o;

    if-eqz v5, :cond_55

    iget v9, v4, La0/o;->a:I

    invoke-static {v9, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v5, v5, La0/o;->a:I

    if-gt v5, v3, :cond_55

    move v9, v5

    move-object/from16 v5, v23

    :goto_39
    if-eqz v5, :cond_52

    move/from16 v62, v12

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v12

    move-object/from16 v17, v6

    const/4 v6, 0x0

    :goto_3a
    if-ge v6, v12, :cond_51

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v23

    move/from16 v28, v12

    move-object/from16 v12, v23

    check-cast v12, La0/o;

    iget v12, v12, La0/o;->a:I

    if-ne v12, v9, :cond_50

    goto :goto_3b

    :cond_50
    add-int/lit8 v6, v6, 0x1

    move/from16 v12, v28

    goto :goto_3a

    :cond_51
    const/16 v23, 0x0

    :goto_3b
    check-cast v23, La0/o;

    goto :goto_3c

    :cond_52
    move-object/from16 v17, v6

    move/from16 v62, v12

    const/16 v23, 0x0

    :goto_3c
    if-nez v23, :cond_54

    if-nez v5, :cond_53

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    :cond_53
    invoke-virtual {v7, v9, v13, v14}, La0/k;->a(IJ)La0/o;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_54
    if-eq v9, v3, :cond_56

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v6, v17

    move/from16 v12, v62

    goto :goto_39

    :cond_55
    move-object/from16 v17, v6

    move/from16 v62, v12

    move-object/from16 v5, v23

    :cond_56
    iget v3, v4, La0/o;->p:I

    iget v0, v0, La0/n;->m:I

    sub-int/2addr v0, v3

    iget v3, v4, La0/o;->q:I

    sub-int/2addr v0, v3

    int-to-float v0, v0

    sub-float/2addr v0, v10

    const/4 v3, 0x0

    cmpl-float v3, v0, v3

    if-lez v3, :cond_60

    iget v3, v4, La0/o;->a:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    const/4 v4, 0x0

    :goto_3d
    if-ge v3, v11, :cond_60

    int-to-float v6, v4

    cmpg-float v6, v6, v0

    if-gez v6, :cond_60

    if-gt v3, v1, :cond_59

    invoke-virtual {v15}, Ly4/j;->b()I

    move-result v6

    const/4 v9, 0x0

    :goto_3e
    if-ge v9, v6, :cond_58

    invoke-virtual {v15, v9}, Ly4/j;->get(I)Ljava/lang/Object;

    move-result-object v12

    move/from16 v22, v0

    move-object v0, v12

    check-cast v0, La0/o;

    iget v0, v0, La0/o;->a:I

    if-ne v0, v3, :cond_57

    goto :goto_3f

    :cond_57
    add-int/lit8 v9, v9, 0x1

    move/from16 v0, v22

    goto :goto_3e

    :cond_58
    move/from16 v22, v0

    const/4 v12, 0x0

    :goto_3f
    check-cast v12, La0/o;

    goto :goto_42

    :cond_59
    move/from16 v22, v0

    if-eqz v5, :cond_5c

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v6, 0x0

    :goto_40
    if-ge v6, v0, :cond_5b

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v12, v9

    check-cast v12, La0/o;

    iget v12, v12, La0/o;->a:I

    if-ne v12, v3, :cond_5a

    goto :goto_41

    :cond_5a
    add-int/lit8 v6, v6, 0x1

    goto :goto_40

    :cond_5b
    const/4 v9, 0x0

    :goto_41
    move-object v12, v9

    check-cast v12, La0/o;

    goto :goto_42

    :cond_5c
    const/4 v12, 0x0

    :goto_42
    if-eqz v12, :cond_5d

    add-int/lit8 v3, v3, 0x1

    iget v0, v12, La0/o;->r:I

    :goto_43
    add-int/2addr v4, v0

    move/from16 v0, v22

    goto :goto_3d

    :cond_5d
    if-nez v5, :cond_5e

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    :cond_5e
    invoke-virtual {v7, v3, v13, v14}, La0/k;->a(IJ)La0/o;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    invoke-static {v5}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/o;

    iget v0, v0, La0/o;->r:I

    goto :goto_43

    :cond_5f
    move-object/from16 v23, v5

    move-object/from16 v17, v6

    move/from16 v61, v9

    move/from16 v62, v12

    move-object/from16 v5, v23

    :cond_60
    if-eqz v5, :cond_61

    invoke-static {v5}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/o;

    iget v0, v0, La0/o;->a:I

    if-le v0, v1, :cond_61

    invoke-static {v5}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/o;

    iget v1, v0, La0/o;->a:I

    :cond_61
    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v3, 0x0

    :goto_44
    if-ge v3, v0, :cond_64

    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-le v4, v1, :cond_63

    if-nez v5, :cond_62

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    :cond_62
    invoke-virtual {v7, v4, v13, v14}, La0/k;->a(IJ)La0/o;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_63
    add-int/lit8 v3, v3, 0x1

    goto :goto_44

    :cond_64
    if-nez v5, :cond_65

    move-object/from16 v5, p1

    :cond_65
    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v0

    move/from16 v1, v26

    const/4 v3, 0x0

    :goto_45
    if-ge v3, v0, :cond_66

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/o;

    iget v4, v4, La0/o;->s:I

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_45

    :cond_66
    invoke-virtual {v15}, Ly4/j;->first()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_67

    const/4 v0, 0x1

    goto :goto_46

    :cond_67
    const/4 v0, 0x0

    :goto_46
    if-eqz v57, :cond_68

    move v3, v1

    move-wide/from16 v8, v54

    goto :goto_47

    :cond_68
    move-wide/from16 v8, v54

    move/from16 v3, v60

    :goto_47
    invoke-static {v3, v8, v9}, LD1/b;->g(IJ)I

    move-result v12

    if-eqz v57, :cond_69

    move/from16 v1, v60

    :cond_69
    invoke-static {v1, v8, v9}, LD1/b;->f(IJ)I

    move-result v1

    if-eqz v57, :cond_6a

    move v4, v1

    :goto_48
    move/from16 v6, v62

    goto :goto_49

    :cond_6a
    move v4, v12

    goto :goto_48

    :goto_49
    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    move-wide/from16 v54, v8

    move/from16 v9, v60

    if-ge v9, v3, :cond_6b

    const/4 v3, 0x1

    goto :goto_4a

    :cond_6b
    const/4 v3, 0x0

    :goto_4a
    if-eqz v3, :cond_6d

    if-nez v16, :cond_6c

    goto :goto_4b

    :cond_6c
    const-string v8, "non-zero itemsScrollOffset"

    invoke-static {v8}, LX/a;->c(Ljava/lang/String;)V

    :cond_6d
    :goto_4b
    new-instance v8, Ljava/util/ArrayList;

    invoke-virtual {v15}, Ly4/j;->b()I

    move-result v22

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v23

    add-int v23, v23, v22

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v22

    move/from16 v62, v6

    add-int v6, v22, v23

    invoke-direct {v8, v6}, Ljava/util/ArrayList;-><init>(I)V

    if-eqz v3, :cond_79

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6e

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6e

    goto :goto_4c

    :cond_6e
    const-string v3, "no extra items"

    invoke-static {v3}, LX/a;->a(Ljava/lang/String;)V

    :goto_4c
    invoke-virtual {v15}, Ly4/j;->b()I

    move-result v6

    new-array v5, v6, [I

    const/4 v3, 0x0

    :goto_4d
    if-ge v3, v6, :cond_70

    if-nez v40, :cond_6f

    move-object/from16 v22, v7

    move v7, v3

    goto :goto_4e

    :cond_6f
    sub-int v16, v6, v3

    const/16 v17, 0x1

    add-int/lit8 v16, v16, -0x1

    move-object/from16 v22, v7

    move/from16 v7, v16

    :goto_4e
    invoke-virtual {v15, v7}, Ly4/j;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/o;

    iget v7, v7, La0/o;->q:I

    aput v7, v5, v3

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v7, v22

    goto :goto_4d

    :cond_70
    move-object/from16 v22, v7

    new-array v7, v6, [I

    if-eqz v57, :cond_72

    move-object/from16 v3, v42

    if-eqz v3, :cond_71

    move-object/from16 v42, v2

    move-object/from16 v2, v50

    invoke-interface {v3, v4, v2, v5, v7}, LY/h;->c(ILe1/N;[I[I)V

    move/from16 v16, v4

    move-object/from16 v17, v7

    move/from16 v64, v11

    move-wide/from16 v65, v13

    move/from16 v63, v18

    move-object/from16 v2, v21

    move-object/from16 v60, v22

    move-object/from16 v11, v24

    move-wide/from16 v13, v54

    move/from16 v55, v0

    move/from16 v18, v6

    move-object v0, v8

    goto :goto_4f

    :cond_71
    invoke-static/range {v20 .. v20}, LX/a;->b(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_72
    move-object/from16 v42, v2

    move-object/from16 v2, v50

    if-eqz v19, :cond_78

    move-object/from16 v3, v19

    move/from16 v16, v4

    move/from16 v63, v18

    move-object v4, v2

    move-object/from16 v17, v5

    move/from16 v5, v16

    move-object/from16 v50, v2

    move/from16 v18, v6

    move-object/from16 v2, v21

    move-object/from16 v6, v17

    move-object/from16 v17, v7

    move-object/from16 v60, v22

    move-object/from16 v7, v29

    move/from16 v64, v11

    move-wide/from16 v65, v13

    move-object/from16 v11, v24

    move-wide/from16 v13, v54

    move/from16 v55, v0

    move-object v0, v8

    move-object/from16 v8, v17

    invoke-interface/range {v3 .. v8}, LY/f;->b(Le1/N;I[ILD1/m;[I)V

    :goto_4f
    if-nez v40, :cond_73

    new-instance v3, LP4/e;

    add-int/lit8 v6, v18, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-direct {v3, v4, v6, v5}, LP4/c;-><init>(III)V

    goto :goto_50

    :cond_73
    const/4 v4, 0x0

    const/4 v5, 0x1

    new-instance v3, LP4/e;

    add-int/lit8 v6, v18, -0x1

    invoke-direct {v3, v4, v6, v5}, LP4/c;-><init>(III)V

    neg-int v6, v5

    new-instance v5, LP4/c;

    iget v3, v3, LP4/c;->J:I

    invoke-direct {v5, v3, v4, v6}, LP4/c;-><init>(III)V

    move-object v3, v5

    :goto_50
    iget v4, v3, LP4/c;->I:I

    iget v5, v3, LP4/c;->J:I

    iget v3, v3, LP4/c;->K:I

    if-lez v3, :cond_74

    if-le v4, v5, :cond_75

    :cond_74
    if-gez v3, :cond_7c

    if-gt v5, v4, :cond_7c

    :cond_75
    :goto_51
    aget v6, v17, v4

    if-nez v40, :cond_76

    move v7, v4

    goto :goto_52

    :cond_76
    sub-int v7, v18, v4

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    :goto_52
    invoke-virtual {v15, v7}, Ly4/j;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/o;

    if-eqz v40, :cond_77

    sub-int v6, v16, v6

    iget v8, v7, La0/o;->q:I

    sub-int/2addr v6, v8

    :cond_77
    invoke-virtual {v7, v6, v12, v1}, La0/o;->d(III)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eq v4, v5, :cond_7c

    add-int/2addr v4, v3

    goto :goto_51

    :cond_78
    const-string v0, "null horizontalArrangement when isVertical == false"

    invoke-static {v0}, LX/a;->b(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_79
    move-object/from16 v42, v2

    move-object/from16 v60, v7

    move/from16 v64, v11

    move-wide/from16 v65, v13

    move/from16 v63, v18

    move-object/from16 v2, v21

    move-object/from16 v11, v24

    move-wide/from16 v13, v54

    move/from16 v55, v0

    move-object v0, v8

    invoke-interface/range {v17 .. v17}, Ljava/util/Collection;->size()I

    move-result v3

    move/from16 v6, v16

    const/4 v4, 0x0

    :goto_53
    if-ge v4, v3, :cond_7a

    move-object/from16 v7, v17

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La0/o;

    move/from16 v17, v3

    iget v3, v8, La0/o;->r:I

    sub-int/2addr v6, v3

    invoke-virtual {v8, v6, v12, v1}, La0/o;->d(III)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    move/from16 v3, v17

    move-object/from16 v17, v7

    goto :goto_53

    :cond_7a
    invoke-virtual {v15}, Ly4/j;->b()I

    move-result v3

    move/from16 v4, v16

    const/4 v6, 0x0

    :goto_54
    if-ge v6, v3, :cond_7b

    invoke-virtual {v15, v6}, Ly4/j;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/o;

    invoke-virtual {v7, v4, v12, v1}, La0/o;->d(III)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v7, v7, La0/o;->r:I

    add-int/2addr v4, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_54

    :cond_7b
    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v6, 0x0

    :goto_55
    if-ge v6, v3, :cond_7c

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/o;

    invoke-virtual {v7, v4, v12, v1}, La0/o;->d(III)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v7, v7, La0/o;->r:I

    add-int/2addr v4, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_55

    :cond_7c
    float-to-int v3, v10

    iget-object v4, v2, La0/i;->d:LF0/A;

    move-object/from16 v16, v44

    move/from16 v17, v3

    move/from16 v18, v12

    move/from16 v19, v1

    move-object/from16 v20, v0

    move-object/from16 v21, v4

    move-object/from16 v22, v60

    move/from16 v23, v57

    move/from16 v24, v61

    move/from16 v26, v51

    move/from16 v27, v9

    move-object/from16 v28, v43

    move-object/from16 v29, v56

    invoke-virtual/range {v16 .. v29}, Landroidx/compose/foundation/lazy/layout/b;->c(IIILjava/util/ArrayList;LF0/A;La0/k;ZZZIILU4/w;LO0/z;)V

    if-nez v61, :cond_7f

    invoke-virtual/range {v44 .. v44}, Landroidx/compose/foundation/lazy/layout/b;->a()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    invoke-static {v3, v4, v5, v6}, LD1/l;->a(JJ)Z

    move-result v5

    if-nez v5, :cond_7f

    if-eqz v57, :cond_7d

    move v5, v1

    goto :goto_56

    :cond_7d
    move v5, v12

    :goto_56
    shr-long v6, v3, v34

    long-to-int v6, v6

    invoke-static {v12, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v6, v13, v14}, LD1/b;->g(IJ)I

    move-result v12

    and-long v3, v3, v35

    long-to-int v3, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1, v13, v14}, LD1/b;->f(IJ)I

    move-result v1

    if-eqz v57, :cond_7e

    move v3, v1

    goto :goto_57

    :cond_7e
    move v3, v12

    :goto_57
    if-eq v3, v5, :cond_7f

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_58
    if-ge v5, v4, :cond_7f

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/o;

    iput v3, v6, La0/o;->u:I

    iget v7, v6, La0/o;->i:I

    add-int/2addr v7, v3

    iput v7, v6, La0/o;->w:I

    add-int/lit8 v5, v5, 0x1

    goto :goto_58

    :cond_7f
    invoke-virtual {v15}, Ly4/j;->h()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La0/o;

    if-eqz v3, :cond_80

    iget v3, v3, La0/o;->a:I

    goto :goto_59

    :cond_80
    const/4 v3, 0x0

    :goto_59
    invoke-virtual {v15}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/o;

    if-eqz v4, :cond_81

    iget v4, v4, La0/o;->a:I

    goto :goto_5a

    :cond_81
    const/4 v4, 0x0

    :goto_5a
    iget-object v2, v2, La0/i;->b:La0/g;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, LO/l;->a:LO/x;

    iget-object v5, v11, La0/l;->k:Lb0/h;

    if-eqz v5, :cond_96

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_96

    iget v5, v2, LO/x;->b:I

    if-eqz v5, :cond_96

    sub-int/2addr v4, v3

    if-ltz v4, :cond_86

    if-nez v5, :cond_82

    goto :goto_5d

    :cond_82
    const/4 v4, 0x0

    invoke-static {v4, v5}, LO3/y3;->j(II)LP4/e;

    move-result-object v5

    iget v4, v5, LP4/c;->I:I

    iget v5, v5, LP4/c;->J:I

    if-gt v4, v5, :cond_84

    const/4 v8, -0x1

    :goto_5b
    invoke-virtual {v2, v4}, LO/x;->b(I)I

    move-result v6

    if-gt v6, v3, :cond_83

    invoke-virtual {v2, v4}, LO/x;->b(I)I

    move-result v8

    if-eq v4, v5, :cond_83

    add-int/lit8 v4, v4, 0x1

    goto :goto_5b

    :cond_83
    const/4 v3, -0x1

    goto :goto_5c

    :cond_84
    const/4 v3, -0x1

    const/4 v8, -0x1

    :goto_5c
    if-ne v8, v3, :cond_85

    sget-object v3, LO/l;->a:LO/x;

    goto :goto_5e

    :cond_85
    new-instance v3, LO/x;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, LO/x;-><init>(I)V

    invoke-virtual {v3, v8}, LO/x;->a(I)V

    goto :goto_5e

    :cond_86
    :goto_5d
    move-object v3, v2

    :goto_5e
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v11, 0x0

    :goto_5f
    if-ge v11, v6, :cond_89

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, La0/o;

    iget v8, v8, La0/o;->a:I

    iget-object v13, v2, LO/x;->a:[I

    iget v14, v2, LO/x;->b:I

    move-object/from16 v16, v2

    const/4 v2, 0x0

    :goto_60
    if-ge v2, v14, :cond_88

    move/from16 v17, v6

    aget v6, v13, v2

    if-ne v6, v8, :cond_87

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_61

    :cond_87
    add-int/lit8 v2, v2, 0x1

    move/from16 v6, v17

    goto :goto_60

    :cond_88
    move/from16 v17, v6

    :goto_61
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, v16

    move/from16 v6, v17

    goto :goto_5f

    :cond_89
    iget-object v2, v3, LO/x;->a:[I

    iget v3, v3, LO/x;->b:I

    const/4 v11, 0x0

    :goto_62
    if-ge v11, v3, :cond_95

    aget v6, v2, v11

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    :goto_63
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, La0/o;

    iget v13, v13, La0/o;->a:I

    if-ne v13, v6, :cond_8a

    const/4 v7, -0x1

    goto :goto_64

    :cond_8a
    add-int/lit8 v8, v8, 0x1

    goto :goto_63

    :cond_8b
    const/4 v7, -0x1

    const/4 v8, -0x1

    :goto_64
    if-ne v8, v7, :cond_8c

    move v14, v8

    move-object/from16 v13, v60

    move-wide/from16 v7, v65

    invoke-virtual {v13, v6, v7, v8}, La0/k;->a(IJ)La0/o;

    move-result-object v16

    :goto_65
    move-object/from16 v17, v2

    move-object/from16 v2, v16

    move/from16 v16, v3

    goto :goto_66

    :cond_8c
    move v14, v8

    move-object/from16 v13, v60

    move-wide/from16 v7, v65

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, La0/o;

    goto :goto_65

    :goto_66
    iget v3, v2, La0/o;->r:I

    move-wide/from16 v65, v7

    const/4 v8, -0x1

    if-ne v14, v8, :cond_8d

    move/from16 v60, v9

    const/high16 v8, -0x80000000

    goto :goto_68

    :cond_8d
    const/4 v14, 0x0

    invoke-virtual {v2, v14}, La0/o;->b(I)J

    move-result-wide v18

    iget-boolean v14, v2, La0/o;->c:Z

    if-eqz v14, :cond_8e

    move/from16 v60, v9

    and-long v8, v18, v35

    :goto_67
    long-to-int v8, v8

    goto :goto_68

    :cond_8e
    move/from16 v60, v9

    shr-long v8, v18, v34

    goto :goto_67

    :goto_68
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v14, 0x0

    :goto_69
    if-ge v14, v9, :cond_90

    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v7, v18

    check-cast v7, La0/o;

    iget v7, v7, La0/o;->a:I

    if-eq v7, v6, :cond_8f

    goto :goto_6a

    :cond_8f
    add-int/lit8 v14, v14, 0x1

    goto :goto_69

    :cond_90
    const/16 v18, 0x0

    :goto_6a
    move-object/from16 v6, v18

    check-cast v6, La0/o;

    if-eqz v6, :cond_92

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, La0/o;->b(I)J

    move-result-wide v20

    iget-boolean v6, v6, La0/o;->c:Z

    if-eqz v6, :cond_91

    and-long v6, v20, v35

    :goto_6b
    long-to-int v6, v6

    goto :goto_6c

    :cond_91
    shr-long v6, v20, v34

    goto :goto_6b

    :goto_6c
    const/high16 v7, -0x80000000

    goto :goto_6d

    :cond_92
    const/high16 v6, -0x80000000

    goto :goto_6c

    :goto_6d
    if-ne v8, v7, :cond_93

    move/from16 v8, v47

    move v9, v8

    goto :goto_6e

    :cond_93
    move/from16 v9, v47

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    :goto_6e
    if-eq v6, v7, :cond_94

    sub-int/2addr v6, v3

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v8

    :cond_94
    const/4 v3, 0x1

    iput-boolean v3, v2, La0/o;->t:Z

    invoke-virtual {v2, v8, v12, v1}, La0/o;->d(III)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    move/from16 v47, v9

    move/from16 v3, v16

    move-object/from16 v2, v17

    move/from16 v9, v60

    move-object/from16 v60, v13

    goto/16 :goto_62

    :cond_95
    move-object/from16 v13, v60

    const/4 v3, 0x1

    move/from16 v60, v9

    move/from16 v9, v47

    goto :goto_6f

    :cond_96
    move-object/from16 v13, v60

    const/4 v3, 0x1

    move/from16 v60, v9

    move/from16 v9, v47

    move-object/from16 v4, p1

    :goto_6f
    if-eqz v55, :cond_98

    invoke-static {v0}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La0/o;

    if-eqz v2, :cond_97

    iget v2, v2, La0/o;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_70

    :cond_97
    const/4 v2, 0x0

    goto :goto_70

    :cond_98
    invoke-virtual {v15}, Ly4/j;->h()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La0/o;

    if-eqz v2, :cond_97

    iget v2, v2, La0/o;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_70
    if-eqz v55, :cond_9a

    invoke-static {v0}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/o;

    if-eqz v5, :cond_99

    iget v5, v5, La0/o;->a:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    :goto_71
    move/from16 v6, v63

    move/from16 v11, v64

    goto :goto_72

    :cond_99
    move/from16 v6, v63

    move/from16 v11, v64

    const/4 v5, 0x0

    goto :goto_72

    :cond_9a
    invoke-virtual {v15}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/o;

    if-eqz v5, :cond_99

    iget v5, v5, La0/o;->a:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_71

    :goto_72
    if-lt v6, v11, :cond_9c

    move/from16 v7, v60

    move/from16 v6, v62

    if-le v7, v6, :cond_9b

    goto :goto_73

    :cond_9b
    const/4 v6, 0x0

    goto :goto_74

    :cond_9c
    :goto_73
    move v6, v3

    :goto_74
    new-instance v3, La0/m;

    move-object/from16 v15, v49

    iget-object v7, v15, La0/s;->v:Lv0/Y;

    move/from16 v8, v61

    invoke-direct {v3, v7, v0, v4, v8}, La0/m;-><init>(Lv0/Y;Ljava/util/ArrayList;Ljava/util/List;Z)V

    add-int v12, v12, v38

    move-wide/from16 v7, v52

    invoke-static {v12, v7, v8}, LD1/b;->g(IJ)I

    move-result v12

    add-int v1, v1, v39

    invoke-static {v1, v7, v8}, LD1/b;->f(IJ)I

    move-result v1

    move-object/from16 v8, v45

    move-object/from16 v7, v46

    invoke-interface {v8, v12, v1, v7, v3}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v8

    if-eqz v2, :cond_9d

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_75

    :cond_9d
    const/4 v1, 0x0

    :goto_75
    if-eqz v5, :cond_9e

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_76

    :cond_9e
    const/4 v2, 0x0

    :goto_76
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9f

    move-object/from16 v0, p1

    goto :goto_78

    :cond_9f
    invoke-static {v4}, Ly4/l;->N(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_77
    if-ge v5, v4, :cond_a1

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/o;

    iget v12, v7, La0/o;->a:I

    if-gt v1, v12, :cond_a0

    if-gt v12, v2, :cond_a0

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a0
    add-int/lit8 v5, v5, 0x1

    goto :goto_77

    :cond_a1
    sget-object v0, Lb0/D;->b:LR1/b;

    invoke-static {v3, v0}, Ly4/p;->l(Ljava/util/List;Ljava/util/Comparator;)V

    move-object v0, v3

    :goto_78
    if-eqz v57, :cond_a2

    move-object/from16 v20, v31

    goto :goto_79

    :cond_a2
    move-object/from16 v20, v30

    :goto_79
    new-instance v1, La0/n;

    move-object v3, v1

    iget-wide v13, v13, La0/k;->d:J

    move-object/from16 v4, v42

    move/from16 v5, v51

    move v7, v10

    move v2, v9

    move/from16 v9, v59

    move/from16 v10, v58

    move/from16 v18, v11

    move-object/from16 v11, v43

    move-object/from16 v12, v50

    move-object/from16 p1, v1

    move-object v1, v15

    move-object v15, v0

    move/from16 v16, v2

    move/from16 v17, v48

    move/from16 v19, v40

    move/from16 v21, v32

    move/from16 v22, v33

    invoke-direct/range {v3 .. v22}, La0/n;-><init>(La0/o;IZFLe1/M;FZLU4/w;LD1/c;JLjava/util/List;IIIZLV/v0;II)V

    move-object/from16 v0, p1

    :goto_7a
    invoke-interface/range {v41 .. v41}, Le1/q;->c0()Z

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, La0/s;->f(La0/n;ZZ)V

    return-object v0

    :goto_7b
    invoke-static {v3, v5, v4}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw v0

    :cond_a3
    const-string v0, "null horizontalAlignment when isVertical == false"

    invoke-static {v0}, LX/a;->b(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, Le1/i0;

    check-cast v0, LD1/a;

    new-instance v2, LY/r;

    iget-wide v3, v0, LD1/a;->a:J

    invoke-direct {v2, v1, v3, v4}, LY/r;-><init>(Le1/i0;J)V

    sget-object v3, Lx4/n;->a:Lx4/n;

    new-instance v4, LY/p;

    move-object/from16 v5, p0

    iget-object v6, v5, LX2/f;->K:Ljava/lang/Object;

    check-cast v6, LD0/g;

    const/4 v7, 0x0

    invoke-direct {v4, v6, v7, v2}, LY/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v2, LD0/g;

    const v6, -0x19bf96da

    const/4 v7, 0x1

    invoke-direct {v2, v6, v4, v7}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    invoke-interface {v1, v2, v3}, Le1/i0;->R(LK4/e;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iget-object v3, v5, LX2/f;->J:Ljava/lang/Object;

    check-cast v3, Le1/L;

    iget-wide v6, v0, LD1/a;->a:J

    invoke-interface {v3, v1, v2, v6, v7}, Le1/L;->h(Le1/N;Ljava/util/List;J)Le1/M;

    move-result-object v0

    return-object v0

    :pswitch_3
    move-object v5, v1

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    iget-object v2, v5, LX2/f;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v5, LX2/f;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
