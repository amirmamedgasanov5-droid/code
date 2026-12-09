.class public final synthetic LM2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LM2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    const/16 v0, 0x3c

    const/16 v1, 0x28

    const/4 v2, 0x0

    const-string v3, "$this$AnimatedContent"

    sget-object v4, Lx4/n;->a:Lx4/n;

    move-object/from16 v5, p0

    iget v6, v5, LM2/d;->I:I

    packed-switch v6, :pswitch_data_0

    move-object/from16 v0, p1

    check-cast v0, LB4/i;

    move-object/from16 v1, p2

    check-cast v1, Landroid/content/Context;

    move-object/from16 v2, p3

    check-cast v2, Lq0/u;

    move-object/from16 v3, p4

    check-cast v3, Ly1/b;

    new-instance v4, Lq0/r;

    invoke-direct {v4, v0, v1, v2, v3}, Lq0/r;-><init>(LB4/i;Landroid/content/Context;Lq0/u;Ly1/b;)V

    return-object v4

    :pswitch_0
    move-object/from16 v0, p1

    check-cast v0, LQ/l;

    move-object/from16 v1, p2

    check-cast v1, Lx2/k;

    move-object/from16 v3, p3

    check-cast v3, Lv0/r;

    move-object/from16 v6, p4

    check-cast v6, Ljava/lang/Integer;

    const-string v6, "$this$composable"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "entry"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lx2/k;->b()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v6, "name"

    invoke-virtual {v0, v6}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_1

    const-string v0, ""

    :cond_1
    sget-object v6, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v3, v6}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v3, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v7, :cond_2

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v8, v7, :cond_5

    :cond_2
    new-instance v7, LP2/b;

    new-instance v8, LY2/l;

    invoke-direct {v8, v6}, LY2/l;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v2}, LY2/l;->b(Z)Ljava/util/List;

    move-result-object v6

    invoke-direct {v7, v6}, LP2/b;-><init>(Ljava/util/List;)V

    iget-object v6, v7, LP2/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, LP2/F;

    iget-object v8, v8, LP2/F;->a:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    move-object v1, v7

    :cond_4
    move-object v8, v1

    check-cast v8, LP2/F;

    invoke-virtual {v3, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v8, LP2/F;

    if-eqz v8, :cond_6

    const v0, -0x380b94dc

    invoke-virtual {v3, v0}, Lv0/r;->Z(I)V

    invoke-static {v8, v3, v2}, LP2/E;->b(LP2/F;Lv0/r;I)V

    :goto_1
    invoke-virtual {v3, v2}, Lv0/r;->p(Z)V

    goto :goto_2

    :cond_6
    const v0, 0x36429b58

    invoke-virtual {v3, v0}, Lv0/r;->Z(I)V

    goto :goto_1

    :goto_2
    return-object v4

    :pswitch_1
    move-object/from16 v0, p1

    check-cast v0, LQ/l;

    move-object/from16 v6, p2

    check-cast v6, Ljava/lang/String;

    move-object/from16 v27, p3

    check-cast v27, Lv0/r;

    move-object/from16 v1, p4

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "text"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0xf

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v10

    sget-object v13, Lv1/y;->N:Lv1/y;

    sget-wide v8, LO0/u;->b:J

    shr-int/lit8 v0, v1, 0x3

    and-int/lit8 v0, v0, 0xe

    const v1, 0x30d80

    or-int v28, v0, v1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/4 v7, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v29, 0xc00

    const v30, 0x1dfd2

    invoke-static/range {v6 .. v30}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    return-object v4

    :pswitch_2
    move-object/from16 v0, p1

    check-cast v0, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    move-object/from16 v27, p3

    check-cast v27, Lv0/r;

    move-object/from16 v6, p4

    check-cast v6, Ljava/lang/Integer;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {v2}, LJ2/e;->f(F)Ljava/lang/String;

    move-result-object v6

    sget-object v7, LO2/b;->b:Lr1/N;

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v10

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v8, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const v21, 0xfffffd

    invoke-static/range {v7 .. v21}, Lr1/N;->a(Lr1/N;JJLv1/y;Lv1/n;JLQ0/g;JLr1/w;LC1/i;I)Lr1/N;

    move-result-object v26

    sget-wide v8, LO2/a;->g:J

    const/16 v25, 0x0

    const/16 v28, 0x180

    const/4 v7, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v29, 0xc00

    const v30, 0xdffa

    invoke-static/range {v6 .. v30}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    return-object v4

    :pswitch_3
    move-object/from16 v0, p1

    check-cast v0, LQ/l;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v27, p3

    check-cast v27, Lv0/r;

    move-object/from16 v2, p4

    check-cast v2, Ljava/lang/Integer;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    cmpl-float v0, v1, v0

    if-lez v0, :cond_7

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {v1}, LJ2/e;->f(F)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "now "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    move-object v6, v0

    goto :goto_4

    :cond_7
    const-string v0, "no records yet"

    goto :goto_3

    :goto_4
    const/16 v0, 0xd

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v10

    sget-wide v8, LO2/a;->j:J

    const/16 v26, 0x0

    const/16 v28, 0xd80

    const/4 v7, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v29, 0x0

    const v30, 0x1fff2

    invoke-static/range {v6 .. v30}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    return-object v4

    :pswitch_4
    move-object/from16 v0, p1

    check-cast v0, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    move-object/from16 v27, p3

    check-cast v27, Lv0/r;

    move-object/from16 v6, p4

    check-cast v6, Ljava/lang/Integer;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {v2}, LJ2/e;->f(F)Ljava/lang/String;

    move-result-object v6

    sget-object v7, LO2/b;->b:Lr1/N;

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v10

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v8, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const v21, 0xfffffd

    invoke-static/range {v7 .. v21}, Lr1/N;->a(Lr1/N;JJLv1/y;Lv1/n;JLQ0/g;JLr1/w;LC1/i;I)Lr1/N;

    move-result-object v26

    sget-wide v8, LO2/a;->g:J

    const/16 v25, 0x0

    const/16 v28, 0x180

    const/4 v7, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v29, 0xc00

    const v30, 0xdffa

    invoke-static/range {v6 .. v30}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    return-object v4

    :pswitch_5
    move-object/from16 v1, p1

    check-cast v1, LQ/l;

    move-object/from16 v6, p2

    check-cast v6, Ljava/lang/Integer;

    move-object/from16 v15, p3

    check-cast v15, Lv0/r;

    move-object/from16 v7, p4

    check-cast v7, Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v6, :cond_8

    const v0, 0x7bf91b67

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    const v0, 0x7f07007d

    invoke-static {v0, v15, v2}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v7

    sget-wide v10, LO0/u;->c:J

    const-string v8, "add"

    const/4 v9, 0x0

    const/16 v13, 0xc30

    const/4 v14, 0x4

    move-object v12, v15

    invoke-static/range {v7 .. v14}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    invoke-virtual {v15, v2}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_8
    const v1, 0x7bfb8748

    invoke-virtual {v15, v1}, Lv0/r;->Z(I)V

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget-object v3, LM2/a0;->b:LR/i0;

    const-string v3, "m"

    if-ge v1, v0, :cond_9

    invoke-static {v1, v3}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_5
    move-object v7, v0

    goto :goto_6

    :cond_9
    div-int/lit8 v6, v1, 0x3c

    rem-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, v0}, LS4/j;->s(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "h "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :goto_6
    sget-object v27, LO2/b;->a:Lr1/N;

    sget-wide v9, LO2/a;->g:J

    const/16 v26, 0x0

    const/16 v29, 0x0

    const/4 v8, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    move-object v1, v15

    move-object v15, v0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    const/16 v25, 0x0

    const/16 v30, 0xc00

    const v31, 0xdffa

    move-object/from16 v28, v1

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    :goto_7
    return-object v4

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
