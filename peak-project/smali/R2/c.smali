.class public final synthetic LR2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:LK4/c;

.field public final synthetic L:LK4/a;


# direct methods
.method public synthetic constructor <init>(ILK4/c;LK4/a;I)V
    .locals 0

    iput p4, p0, LR2/c;->I:I

    iput p1, p0, LR2/c;->J:I

    iput-object p2, p0, LR2/c;->K:LK4/c;

    iput-object p3, p0, LR2/c;->L:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    move-object/from16 v0, p0

    iget v1, v0, LR2/c;->I:I

    move-object/from16 v2, p1

    check-cast v2, LL2/f;

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p2

    check-cast v1, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v4, "$this$FigmaFrame"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v4, v3, 0x6

    if-nez v4, :cond_1

    invoke-virtual {v1, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v3, v4

    :cond_1
    move/from16 v28, v3

    and-int/lit8 v3, v28, 0x13

    const/16 v4, 0x12

    const/4 v5, 0x1

    if-eq v3, v4, :cond_2

    move v3, v5

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    and-int/lit8 v4, v28, 0x1

    invoke-virtual {v1, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v23, LO2/b;->q:Lr1/N;

    sget-wide v29, LO2/a;->i:J

    sget-object v3, LH0/n;->a:LH0/n;

    sget-object v4, LH0/c;->J:LH0/h;

    invoke-virtual {v2, v3, v4}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v3

    const/16 v4, 0xf1

    int-to-float v4, v4

    iget v6, v2, LL2/f;->b:F

    add-float/2addr v4, v6

    const/4 v7, 0x0

    invoke-static {v7, v4, v5, v3}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v4

    const/16 v22, 0x0

    const/16 v25, 0x186

    const-string v3, "What\'s your goal?"

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v26, 0x180000

    const v27, 0xfff8

    move/from16 v31, v6

    move-wide/from16 v5, v29

    move-object/from16 v24, v1

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v7, LO2/b;->v:Lr1/N;

    const/4 v3, 0x6

    int-to-float v10, v3

    const/16 v3, 0x117

    int-to-float v3, v3

    add-float v11, v3, v31

    sget-object v5, LR2/f;->b:LP4/e;

    sget v8, LR2/f;->c:F

    const-string v9, " tr"

    const/4 v12, 0x0

    iget v3, v0, LR2/c;->J:I

    iget-object v4, v0, LR2/c;->K:LK4/c;

    const-string v6, "wk"

    const v14, 0xdb6c00

    const/16 v15, 0x200

    move-object v13, v1

    invoke-static/range {v3 .. v15}, LM2/o0;->a(ILK4/c;LP4/e;Ljava/lang/String;Lr1/N;FLjava/lang/String;FFLH0/q;Lv0/r;II)V

    const/16 v3, 0x32

    int-to-float v4, v3

    sget-object v5, LL2/g;->K:LL2/g;

    and-int/lit8 v3, v28, 0xe

    or-int/lit16 v13, v3, 0xdb0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const-string v3, "Done"

    iget-object v6, v0, LR2/c;->L:LK4/a;

    const-wide/16 v7, 0x0

    const/16 v14, 0x70

    move-object v12, v1

    invoke-static/range {v2 .. v14}, LR2/f;->b(LL2/f;Ljava/lang/String;FLL2/g;LK4/a;JJLK4/a;Lv0/r;II)V

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_2
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p2

    check-cast v1, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v4, "$this$FigmaFrame"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v4, v3, 0x6

    if-nez v4, :cond_5

    invoke-virtual {v1, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/4 v4, 0x4

    goto :goto_3

    :cond_4
    const/4 v4, 0x2

    :goto_3
    or-int/2addr v3, v4

    :cond_5
    move/from16 v28, v3

    and-int/lit8 v3, v28, 0x13

    const/4 v4, 0x1

    const/16 v5, 0x12

    const/4 v6, 0x0

    if-eq v3, v5, :cond_6

    move v3, v4

    goto :goto_4

    :cond_6
    move v3, v6

    :goto_4
    and-int/lit8 v5, v28, 0x1

    invoke-virtual {v1, v5, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_7

    sget-object v23, LO2/b;->q:Lr1/N;

    sget-wide v29, LO2/a;->i:J

    sget-object v3, LH0/n;->a:LH0/n;

    sget-object v5, LH0/c;->J:LH0/h;

    invoke-virtual {v2, v3, v5}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v3

    const/16 v5, 0xe8

    int-to-float v5, v5

    iget v15, v2, LL2/f;->b:F

    add-float/2addr v5, v15

    const/4 v7, 0x0

    invoke-static {v7, v5, v4, v3}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v4

    const/16 v22, 0x0

    const/16 v25, 0x186

    const-string v3, "Select your age"

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v5, 0x0

    move/from16 v31, v15

    move-object v15, v5

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v26, 0x180000

    const v27, 0xfff8

    move-wide/from16 v5, v29

    move-object/from16 v24, v1

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v7, LO2/b;->v:Lr1/N;

    const/4 v3, 0x0

    int-to-float v10, v3

    const/16 v3, 0x110

    int-to-float v3, v3

    add-float v11, v3, v31

    sget-object v5, LR2/f;->a:LP4/e;

    sget v8, LR2/f;->c:F

    const/4 v9, 0x0

    const/4 v12, 0x0

    iget v3, v0, LR2/c;->J:I

    iget-object v4, v0, LR2/c;->K:LK4/c;

    const-string v6, "yo"

    const v14, 0xc36c00

    const/16 v15, 0x240

    move-object v13, v1

    invoke-static/range {v3 .. v15}, LM2/o0;->a(ILK4/c;LP4/e;Ljava/lang/String;Lr1/N;FLjava/lang/String;FFLH0/q;Lv0/r;II)V

    const/16 v3, 0x37

    int-to-float v4, v3

    sget-object v5, LL2/g;->J:LL2/g;

    and-int/lit8 v3, v28, 0xe

    or-int/lit16 v13, v3, 0xdb0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const-string v3, "next"

    iget-object v6, v0, LR2/c;->L:LK4/a;

    const-wide/16 v7, 0x0

    const/16 v14, 0x70

    move-object v12, v1

    invoke-static/range {v2 .. v14}, LR2/f;->b(LL2/f;Ljava/lang/String;FLL2/g;LK4/a;JJLK4/a;Lv0/r;II)V

    goto :goto_5

    :cond_7
    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
