.class public final synthetic LV2/b0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LV2/b0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/b0;->J:LK4/a;

    iput-object p2, p0, LV2/b0;->K:Ljava/lang/Object;

    iput-object p3, p0, LV2/b0;->L:Ljava/lang/Object;

    iput-object p4, p0, LV2/b0;->M:Ljava/lang/Object;

    iput-object p5, p0, LV2/b0;->N:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(LV2/h0;LJ2/g;Landroid/content/Context;LK4/a;LU4/w;)V
    .locals 1

    .line 2
    const/4 v0, 0x2

    iput v0, p0, LV2/b0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/b0;->K:Ljava/lang/Object;

    iput-object p2, p0, LV2/b0;->L:Ljava/lang/Object;

    iput-object p3, p0, LV2/b0;->M:Ljava/lang/Object;

    iput-object p4, p0, LV2/b0;->J:LK4/a;

    iput-object p5, p0, LV2/b0;->N:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;LV2/h0;Ljava/lang/String;Landroid/content/Context;LK4/a;)V
    .locals 1

    .line 3
    const/4 v0, 0x1

    iput v0, p0, LV2/b0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/b0;->K:Ljava/lang/Object;

    iput-object p2, p0, LV2/b0;->L:Ljava/lang/Object;

    iput-object p3, p0, LV2/b0;->M:Ljava/lang/Object;

    iput-object p4, p0, LV2/b0;->N:Ljava/lang/Object;

    iput-object p5, p0, LV2/b0;->J:LK4/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 34

    move-object/from16 v0, p0

    sget-object v1, Lv0/n;->a:Lv0/U;

    sget-object v2, Lx4/n;->a:Lx4/n;

    iget-object v3, v0, LV2/b0;->N:Ljava/lang/Object;

    iget-object v4, v0, LV2/b0;->M:Ljava/lang/Object;

    iget-object v5, v0, LV2/b0;->L:Ljava/lang/Object;

    iget-object v6, v0, LV2/b0;->K:Ljava/lang/Object;

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x3

    const/4 v10, 0x2

    iget v11, v0, LV2/b0;->I:I

    packed-switch v11, :pswitch_data_0

    move-object/from16 v11, p1

    check-cast v11, Lv0/r;

    move-object/from16 v12, p2

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    and-int/lit8 v13, v12, 0x3

    if-eq v13, v10, :cond_0

    move v13, v8

    goto :goto_0

    :cond_0
    move v13, v7

    :goto_0
    and-int/2addr v8, v12

    invoke-virtual {v11, v8, v13}, Lv0/r;->R(IZ)Z

    move-result v8

    if-eqz v8, :cond_11

    check-cast v6, LV2/h0;

    iget-object v8, v6, LV2/h0;->c:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_1

    const-string v8, "on"

    :goto_1
    move-object v13, v8

    goto :goto_2

    :cond_1
    const-string v8, "off"

    goto :goto_1

    :goto_2
    invoke-virtual {v11, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    check-cast v5, LJ2/g;

    invoke-virtual {v11, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v8, v12

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v8, :cond_2

    if-ne v12, v1, :cond_3

    :cond_2
    new-instance v12, LG0/c;

    const/16 v8, 0xc

    invoke-direct {v12, v6, v8, v5}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v11, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object/from16 v19, v12

    check-cast v19, LK4/a;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v12, "rival"

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v21, 0xc06

    const/16 v22, 0x74

    move-object/from16 v20, v11

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    sget-object v5, LJ2/a;->a:LJ2/a;

    invoke-static {}, LJ2/a;->c()Z

    move-result v5

    check-cast v4, Landroid/content/Context;

    if-eqz v5, :cond_a

    const v5, -0x2d948f28

    invoke-virtual {v11, v5}, Lv0/r;->Z(I)V

    sget-object v5, LJ2/a;->d:Lv0/g0;

    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "syncing"

    :cond_4
    :goto_3
    move-object v13, v5

    goto :goto_4

    :cond_5
    sget-object v5, LJ2/a;->e:Lv0/g0;

    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_6

    const-string v5, "no internet \u00b7 play"

    goto :goto_3

    :cond_6
    invoke-static {}, LJ2/a;->b()Z

    move-result v5

    if-eqz v5, :cond_7

    sget-object v5, LJ2/a;->f:Lv0/g0;

    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_4

    const-string v5, ""

    goto :goto_3

    :cond_7
    const-string v5, "sign in"

    goto :goto_3

    :goto_4
    invoke-virtual {v11, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    iget-object v6, v0, LV2/b0;->J:LK4/a;

    invoke-virtual {v11, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v5, v8

    check-cast v3, LU4/w;

    invoke-virtual {v11, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v5, v8

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v5, :cond_8

    if-ne v8, v1, :cond_9

    :cond_8
    new-instance v8, LL2/o;

    invoke-direct {v8, v4, v6, v3, v10}, LL2/o;-><init>(Ljava/lang/Object;LK4/a;Ljava/lang/Object;I)V

    invoke-virtual {v11, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    move-object/from16 v19, v8

    check-cast v19, LK4/a;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v12, "cloud backup"

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v21, 0xc06

    const/16 v22, 0x74

    move-object/from16 v20, v11

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    :goto_5
    invoke-virtual {v11, v7}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_a
    const v3, -0x2e1b710a

    invoke-virtual {v11, v3}, Lv0/r;->Z(I)V

    goto :goto_5

    :goto_6
    sget-object v3, LK2/c;->a:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, "en"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v18

    invoke-virtual {v11, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_b

    if-ne v6, v1, :cond_c

    :cond_b
    new-instance v6, LN2/o;

    invoke-direct {v6, v4, v10}, LN2/o;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v11, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object/from16 v19, v6

    check-cast v19, LK4/a;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v12, "English"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v21, 0xc06

    const/16 v22, 0x36

    move-object/from16 v20, v11

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, "ru"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v18

    invoke-virtual {v11, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_d

    if-ne v6, v1, :cond_e

    :cond_d
    new-instance v6, LN2/o;

    invoke-direct {v6, v4, v9}, LN2/o;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v11, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    move-object/from16 v19, v6

    check-cast v19, LK4/a;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v12, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v21, 0xc06

    const/16 v22, 0x36

    move-object/from16 v20, v11

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v5, "az"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v18

    invoke-virtual {v11, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v3, :cond_f

    if-ne v5, v1, :cond_10

    :cond_f
    new-instance v5, LN2/o;

    const/4 v1, 0x4

    invoke-direct {v5, v4, v1}, LN2/o;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v11, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    move-object/from16 v19, v5

    check-cast v19, LK4/a;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v12, "Az\u0259rbaycanca"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v21, 0xc06

    const/16 v22, 0x36

    move-object/from16 v20, v11

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    goto :goto_7

    :cond_11
    invoke-virtual {v11}, Lv0/r;->U()V

    :goto_7
    return-object v2

    :pswitch_0
    move-object/from16 v11, p1

    check-cast v11, Lv0/r;

    move-object/from16 v12, p2

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    and-int/lit8 v13, v12, 0x3

    if-eq v13, v10, :cond_12

    move v13, v8

    goto :goto_8

    :cond_12
    move v13, v7

    :goto_8
    and-int/2addr v8, v12

    invoke-virtual {v11, v8, v13}, Lv0/r;->R(IZ)Z

    move-result v8

    if-eqz v8, :cond_1e

    check-cast v5, LV2/h0;

    invoke-virtual {v11, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v8, :cond_13

    if-ne v12, v1, :cond_14

    :cond_13
    new-instance v12, LV2/S;

    invoke-direct {v12, v5, v10}, LV2/S;-><init>(LV2/h0;I)V

    invoke-virtual {v11, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    move-object/from16 v30, v12

    check-cast v30, LK4/a;

    move-object/from16 v24, v6

    check-cast v24, Ljava/lang/String;

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-string v23, "name"

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v32, 0xc06

    const/16 v33, 0x74

    move-object/from16 v31, v11

    invoke-static/range {v23 .. v33}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    invoke-virtual {v11, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_15

    if-ne v8, v1, :cond_16

    :cond_15
    new-instance v8, LV2/S;

    invoke-direct {v8, v5, v9}, LV2/S;-><init>(LV2/h0;I)V

    invoke-virtual {v11, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    move-object/from16 v30, v8

    check-cast v30, LK4/a;

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-string v23, "username"

    move-object/from16 v24, v4

    check-cast v24, Ljava/lang/String;

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v32, 0xc06

    const/16 v33, 0x74

    move-object/from16 v31, v11

    invoke-static/range {v23 .. v33}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    iget-object v4, v5, LV2/h0;->g:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LO0/g;

    const-string v8, "set"

    if-eqz v6, :cond_17

    const-string v6, "change"

    move-object/from16 v24, v6

    goto :goto_9

    :cond_17
    move-object/from16 v24, v8

    :goto_9
    invoke-virtual {v11, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v6, :cond_18

    if-ne v9, v1, :cond_19

    :cond_18
    new-instance v9, LV2/S;

    const/16 v6, 0x8

    invoke-direct {v9, v5, v6}, LV2/S;-><init>(LV2/h0;I)V

    invoke-virtual {v11, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    move-object/from16 v30, v9

    check-cast v30, LK4/a;

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-string v23, "photo"

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v32, 0xc06

    const/16 v33, 0x74

    move-object/from16 v31, v11

    invoke-static/range {v23 .. v33}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LO0/g;

    if-eqz v4, :cond_1c

    const v4, 0x1cbdd702

    invoke-virtual {v11, v4}, Lv0/r;->Z(I)V

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v11, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v11, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v4, v6

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v4, :cond_1a

    if-ne v6, v1, :cond_1b

    :cond_1a
    new-instance v6, LG0/c;

    const/16 v1, 0xb

    invoke-direct {v6, v3, v1, v5}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v11, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    move-object/from16 v30, v6

    check-cast v30, LK4/a;

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-string v23, "remove photo"

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v32, 0xc06

    const/16 v33, 0x76

    move-object/from16 v31, v11

    invoke-static/range {v23 .. v33}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    :goto_a
    invoke-virtual {v11, v7}, Lv0/r;->p(Z)V

    goto :goto_b

    :cond_1c
    const v1, 0x1c4a6e8e

    invoke-virtual {v11, v1}, Lv0/r;->Z(I)V

    goto :goto_a

    :goto_b
    iget-object v1, v5, LV2/h0;->d:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1d

    sget-object v3, LJ2/e;->a:LJ2/e;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-static {v1}, LJ2/e;->f(F)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v24, v1

    goto :goto_c

    :cond_1d
    move-object/from16 v24, v8

    :goto_c
    const/16 v29, 0x0

    iget-object v1, v0, LV2/b0;->J:LK4/a;

    const-string v23, "weight"

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v32, 0xc06

    const/16 v33, 0x74

    move-object/from16 v30, v1

    move-object/from16 v31, v11

    invoke-static/range {v23 .. v33}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    goto :goto_d

    :cond_1e
    invoke-virtual {v11}, Lv0/r;->U()V

    :goto_d
    return-object v2

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Lv0/r;

    move-object/from16 v11, p2

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    and-int/2addr v9, v11

    if-eq v9, v10, :cond_1f

    move v7, v8

    :cond_1f
    and-int/2addr v8, v11

    invoke-virtual {v1, v8, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_20

    const/16 v21, 0xd86

    const/16 v22, 0x72

    const-string v12, "support"

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    iget-object v7, v0, LV2/b0;->J:LK4/a;

    move-object/from16 v19, v7

    move-object/from16 v20, v1

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    const-string v12, "dodge ball gym"

    move-object/from16 v19, v6

    check-cast v19, LK4/a;

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    const-string v12, "how to"

    move-object/from16 v19, v5

    check-cast v19, LK4/a;

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    const-string v12, "privacy policy"

    move-object/from16 v19, v4

    check-cast v19, LK4/a;

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    const v21, 0x30c06

    const/16 v22, 0x56

    const-string v12, "sign out"

    const/4 v14, 0x0

    const/16 v17, 0x1

    move-object/from16 v19, v3

    check-cast v19, LK4/a;

    invoke-static/range {v12 .. v22}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    goto :goto_e

    :cond_20
    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_e
    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
