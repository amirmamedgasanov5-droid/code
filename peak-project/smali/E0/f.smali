.class public final synthetic LE0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LV/i;LV/z1;LU4/Y;LV/U0;)V
    .locals 0

    .line 1
    const/4 p2, 0x6

    iput p2, p0, LE0/f;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE0/f;->J:Ljava/lang/Object;

    iput-object p3, p0, LE0/f;->K:Ljava/lang/Object;

    iput-object p4, p0, LE0/f;->L:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p4, p0, LE0/f;->I:I

    iput-object p1, p0, LE0/f;->J:Ljava/lang/Object;

    iput-object p2, p0, LE0/f;->K:Ljava/lang/Object;

    iput-object p3, p0, LE0/f;->L:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    const/16 v0, 0x16

    const/4 v1, 0x0

    check-cast p1, Lq0/N;

    iget-object v2, p0, LE0/f;->J:Ljava/lang/Object;

    check-cast v2, Lf0/J;

    sget-object v3, Lf0/j0;->a:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v2, v3, v2

    iget-object v3, p0, LE0/f;->L:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/q;

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    iget-object v7, p0, LE0/f;->K:Ljava/lang/Object;

    check-cast v7, Lf0/k0;

    packed-switch v2, :pswitch_data_0

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :pswitch_0
    iget-object p1, v7, Lf0/k0;->h:Lf0/w0;

    if-eqz p1, :cond_1b

    iget-object v1, p1, Lf0/w0;->c:Lo0/p;

    if-eqz v1, :cond_0

    iget-object v2, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v2, Lo0/p;

    iput-object v2, p1, Lf0/w0;->c:Lo0/p;

    iget-object v2, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v2, Lw1/u;

    iget-object v3, p1, Lf0/w0;->b:Lo0/p;

    new-instance v4, Lo0/p;

    invoke-direct {v4, v3, v0, v2}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v4, p1, Lf0/w0;->b:Lo0/p;

    iget v0, p1, Lf0/w0;->d:I

    iget-object v2, v2, Lw1/u;->a:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v0

    iput v2, p1, Lf0/w0;->d:I

    iget-object p1, v1, Lo0/p;->K:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, Lw1/u;

    :cond_0
    if-eqz v6, :cond_1b

    iget-object p1, v7, Lf0/k0;->k:LK4/c;

    invoke-interface {p1, v6}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_4

    :pswitch_1
    iget-object v1, v7, Lf0/k0;->h:Lf0/w0;

    if-eqz v1, :cond_1

    iget-wide v2, p1, Lq0/N;->f:J

    iget-object v4, p1, Lq0/N;->g:Lr1/g;

    const/4 v5, 0x4

    iget-object p1, p1, Lq0/N;->h:Lw1/u;

    invoke-static {p1, v4, v2, v3, v5}, Lw1/u;->a(Lw1/u;Lr1/g;JI)Lw1/u;

    move-result-object p1

    invoke-virtual {v1, p1}, Lf0/w0;->a(Lw1/u;)V

    :cond_1
    iget-object p1, v7, Lf0/k0;->h:Lf0/w0;

    if-eqz p1, :cond_1b

    iget-object v1, p1, Lf0/w0;->b:Lo0/p;

    if-eqz v1, :cond_2

    iget-object v2, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v2, Lo0/p;

    if-eqz v2, :cond_2

    iput-object v2, p1, Lf0/w0;->b:Lo0/p;

    iget v3, p1, Lf0/w0;->d:I

    iget-object v4, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v4, Lw1/u;

    iget-object v4, v4, Lw1/u;->a:Lr1/g;

    iget-object v4, v4, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, p1, Lf0/w0;->d:I

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, Lw1/u;

    iget-object v3, p1, Lf0/w0;->c:Lo0/p;

    new-instance v4, Lo0/p;

    invoke-direct {v4, v3, v0, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v4, p1, Lf0/w0;->c:Lo0/p;

    iget-object p1, v2, Lo0/p;->K:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, Lw1/u;

    :cond_2
    if-eqz v6, :cond_1b

    iget-object p1, v7, Lf0/k0;->k:LK4/c;

    invoke-interface {p1, v6}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_4

    :pswitch_2
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    iget-wide v0, p1, Lq0/N;->f:J

    sget v2, Lr1/M;->c:I

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int v0, v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_3
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v1, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    :cond_3
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_4
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p1, v1, v1}, Lq0/N;->q(II)V

    :cond_4
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_5
    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5

    iget-object v0, p1, Lq0/N;->i:Lf0/v0;

    if-eqz v0, :cond_5

    invoke-virtual {p1, v0, v5}, Lq0/N;->h(Lf0/v0;I)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    :cond_5
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_6
    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6

    iget-object v0, p1, Lq0/N;->i:Lf0/v0;

    if-eqz v0, :cond_6

    invoke-virtual {p1, v0, v4}, Lq0/N;->h(Lf0/v0;I)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    :cond_6
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_7
    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_7

    iget-object v0, p1, Lq0/N;->c:Lr1/J;

    if-eqz v0, :cond_7

    invoke-virtual {p1, v0, v5}, Lq0/N;->g(Lr1/J;I)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    :cond_7
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_8
    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8

    iget-object v0, p1, Lq0/N;->c:Lr1/J;

    if-eqz v0, :cond_8

    invoke-virtual {p1, v0, v4}, Lq0/N;->g(Lr1/J;I)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    :cond_8
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_9
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a

    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Lq0/N;->n()V

    goto :goto_0

    :cond_9
    invoke-virtual {p1}, Lq0/N;->o()V

    :cond_a
    :goto_0
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_a
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c

    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lq0/N;->o()V

    goto :goto_1

    :cond_b
    invoke-virtual {p1}, Lq0/N;->n()V

    :cond_c
    :goto_1
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_b
    invoke-virtual {p1}, Lq0/N;->n()V

    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_c
    invoke-virtual {p1}, Lq0/N;->o()V

    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_d
    invoke-virtual {p1}, Lq0/N;->j()V

    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_e
    invoke-virtual {p1}, Lq0/N;->l()V

    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_f
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v1, p1, Lq0/N;->g:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_e

    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v1

    if-eqz v1, :cond_d

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_e

    invoke-virtual {p1}, Lq0/N;->d()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto :goto_2

    :cond_d
    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_e

    invoke-virtual {p1}, Lq0/N;->e()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    :cond_e
    :goto_2
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_10
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v1, p1, Lq0/N;->g:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_10

    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v1

    if-eqz v1, :cond_f

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10

    invoke-virtual {p1}, Lq0/N;->e()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto :goto_3

    :cond_f
    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10

    invoke-virtual {p1}, Lq0/N;->d()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    :cond_10
    :goto_3
    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_11
    invoke-virtual {p1}, Lq0/N;->m()V

    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_12
    invoke-virtual {p1}, Lq0/N;->i()V

    invoke-virtual {p1}, Lq0/N;->p()V

    goto/16 :goto_4

    :pswitch_13
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v2, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1b

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v1, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_14
    iget-boolean p1, v7, Lf0/k0;->e:Z

    if-nez p1, :cond_11

    new-instance p1, Lw1/a;

    const-string v0, "\t"

    invoke-direct {p1, v5, v0}, Lw1/a;-><init>(ILjava/lang/String;)V

    invoke-static {p1}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v7, p1}, Lf0/k0;->a(Ljava/util/List;)V

    goto/16 :goto_4

    :cond_11
    iput-boolean v1, v3, Lkotlin/jvm/internal/q;->I:Z

    goto/16 :goto_4

    :pswitch_15
    iget-boolean p1, v7, Lf0/k0;->e:Z

    if-nez p1, :cond_12

    new-instance p1, Lw1/a;

    const-string v0, "\n"

    invoke-direct {p1, v5, v0}, Lw1/a;-><init>(ILjava/lang/String;)V

    invoke-static {p1}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v7, p1}, Lf0/k0;->a(Ljava/util/List;)V

    goto/16 :goto_4

    :cond_12
    iget-object p1, v7, Lf0/k0;->a:Lf0/T;

    iget-object p1, p1, Lf0/T;->x:Lf0/q;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lf0/q;->J:Lf0/T;

    iget-object p1, p1, Lf0/T;->r:Lf0/P;

    iget v0, v7, Lf0/k0;->l:I

    invoke-virtual {p1, v0}, Lf0/P;->b(I)Z

    move-result p1

    iput-boolean p1, v3, Lkotlin/jvm/internal/q;->I:Z

    goto/16 :goto_4

    :pswitch_16
    new-instance v0, Lf0/i0;

    invoke-direct {v0, v1}, Lf0/i0;-><init>(I)V

    invoke-virtual {p1, v0}, Lq0/N;->a(LK4/c;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {v7, p1}, Lf0/k0;->a(Ljava/util/List;)V

    goto/16 :goto_4

    :pswitch_17
    new-instance v0, LY2/d;

    const/16 v1, 0x1d

    invoke-direct {v0, v1}, LY2/d;-><init>(I)V

    invoke-virtual {p1, v0}, Lq0/N;->a(LK4/c;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {v7, p1}, Lf0/k0;->a(Ljava/util/List;)V

    goto/16 :goto_4

    :pswitch_18
    new-instance v0, LY2/d;

    const/16 v1, 0x1c

    invoke-direct {v0, v1}, LY2/d;-><init>(I)V

    invoke-virtual {p1, v0}, Lq0/N;->a(LK4/c;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {v7, p1}, Lf0/k0;->a(Ljava/util/List;)V

    goto/16 :goto_4

    :pswitch_19
    new-instance v0, LY2/d;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, LY2/d;-><init>(I)V

    invoke-virtual {p1, v0}, Lq0/N;->a(LK4/c;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {v7, p1}, Lf0/k0;->a(Ljava/util/List;)V

    goto/16 :goto_4

    :pswitch_1a
    new-instance v0, LY2/d;

    const/16 v1, 0x1a

    invoke-direct {v0, v1}, LY2/d;-><init>(I)V

    invoke-virtual {p1, v0}, Lq0/N;->a(LK4/c;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {v7, p1}, Lf0/k0;->a(Ljava/util/List;)V

    goto/16 :goto_4

    :pswitch_1b
    new-instance v0, LY2/d;

    const/16 v1, 0x19

    invoke-direct {v0, v1}, LY2/d;-><init>(I)V

    invoke-virtual {p1, v0}, Lq0/N;->a(LK4/c;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {v7, p1}, Lf0/k0;->a(Ljava/util/List;)V

    goto/16 :goto_4

    :pswitch_1c
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v1, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1b

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_1d
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    invoke-virtual {p1, v1, v1}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_1e
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Lq0/N;->n()V

    goto/16 :goto_4

    :cond_13
    invoke-virtual {p1}, Lq0/N;->o()V

    goto/16 :goto_4

    :pswitch_1f
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p1}, Lq0/N;->o()V

    goto/16 :goto_4

    :cond_14
    invoke-virtual {p1}, Lq0/N;->n()V

    goto/16 :goto_4

    :pswitch_20
    invoke-virtual {p1}, Lq0/N;->n()V

    goto/16 :goto_4

    :pswitch_21
    invoke-virtual {p1}, Lq0/N;->o()V

    goto/16 :goto_4

    :pswitch_22
    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    iget-object v0, p1, Lq0/N;->i:Lf0/v0;

    if-eqz v0, :cond_1b

    invoke-virtual {p1, v0, v5}, Lq0/N;->h(Lf0/v0;I)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_23
    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    iget-object v0, p1, Lq0/N;->i:Lf0/v0;

    if-eqz v0, :cond_1b

    invoke-virtual {p1, v0, v4}, Lq0/N;->h(Lf0/v0;I)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_24
    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    iget-object v0, p1, Lq0/N;->c:Lr1/J;

    if-eqz v0, :cond_1b

    invoke-virtual {p1, v0, v5}, Lq0/N;->g(Lr1/J;I)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_25
    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    iget-object v0, p1, Lq0/N;->c:Lr1/J;

    if-eqz v0, :cond_1b

    invoke-virtual {p1, v0, v4}, Lq0/N;->g(Lr1/J;I)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_26
    invoke-virtual {p1}, Lq0/N;->j()V

    goto/16 :goto_4

    :pswitch_27
    invoke-virtual {p1}, Lq0/N;->l()V

    goto/16 :goto_4

    :pswitch_28
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v1, p1, Lq0/N;->g:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1b

    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v1

    if-eqz v1, :cond_15

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    invoke-virtual {p1}, Lq0/N;->d()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :cond_15
    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    invoke-virtual {p1}, Lq0/N;->e()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_29
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v1, p1, Lq0/N;->g:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1b

    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v1

    if-eqz v1, :cond_16

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    invoke-virtual {p1}, Lq0/N;->e()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :cond_16
    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    invoke-virtual {p1}, Lq0/N;->d()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto/16 :goto_4

    :pswitch_2a
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    iget-wide v0, p1, Lq0/N;->f:J

    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {p1}, Lq0/N;->m()V

    goto :goto_4

    :cond_17
    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-wide v0, p1, Lq0/N;->f:J

    invoke-static {v0, v1}, Lr1/M;->e(J)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto :goto_4

    :cond_18
    iget-wide v0, p1, Lq0/N;->f:J

    invoke-static {v0, v1}, Lr1/M;->f(J)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto :goto_4

    :pswitch_2b
    iget-object v0, p1, Lq0/N;->e:Lq0/f0;

    iput-object v6, v0, Lq0/f0;->a:Ljava/lang/Float;

    iget-object v0, p1, Lq0/N;->g:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    iget-wide v0, p1, Lq0/N;->f:J

    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {p1}, Lq0/N;->i()V

    goto :goto_4

    :cond_19
    invoke-virtual {p1}, Lq0/N;->f()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-wide v0, p1, Lq0/N;->f:J

    invoke-static {v0, v1}, Lr1/M;->f(J)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto :goto_4

    :cond_1a
    iget-wide v0, p1, Lq0/N;->f:J

    invoke-static {v0, v1}, Lr1/M;->e(J)I

    move-result v0

    invoke-virtual {p1, v0, v0}, Lq0/N;->q(II)V

    goto :goto_4

    :pswitch_2c
    iget-object p1, v7, Lf0/k0;->b:Lq0/Z;

    invoke-virtual {p1}, Lq0/Z;->f()V

    goto :goto_4

    :pswitch_2d
    iget-object p1, v7, Lf0/k0;->b:Lq0/Z;

    invoke-virtual {p1}, Lq0/Z;->p()V

    goto :goto_4

    :pswitch_2e
    iget-object p1, v7, Lf0/k0;->b:Lq0/Z;

    invoke-virtual {p1, v1}, Lq0/Z;->d(Z)LU4/o0;

    :cond_1b
    :goto_4
    :pswitch_2f
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2f
        :pswitch_2f
    .end packed-switch
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 36

    move-object/from16 v1, p0

    const/high16 v3, -0x40800000    # -1.0f

    const/4 v6, 0x6

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v10, 0x2

    sget-object v12, Lx4/n;->a:Lx4/n;

    iget-object v13, v1, LE0/f;->L:Ljava/lang/Object;

    iget-object v14, v1, LE0/f;->K:Ljava/lang/Object;

    iget-object v15, v1, LE0/f;->J:Ljava/lang/Object;

    const/4 v0, 0x1

    iget v2, v1, LE0/f;->I:I

    packed-switch v2, :pswitch_data_0

    check-cast v15, LO0/q;

    check-cast v14, LO0/j;

    check-cast v13, Lu4/b;

    move-object/from16 v2, p1

    check-cast v2, LQ0/d;

    const-string v0, "$this$record"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2}, LQ0/d;->B0()LB/d;

    move-result-object v0

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    invoke-virtual {v0, v7, v7}, LC/f;->x(FF)V

    :try_start_0
    invoke-interface {v2}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v0

    invoke-interface {v0}, LO0/s;->g()V

    invoke-static {v0, v15, v14}, LP3/v0;->a(LO0/s;LO0/q;LO0/j;)V

    iget-object v4, v13, Lu4/b;->Z:LO0/h;

    invoke-static {v0, v15, v4}, LO0/q;->n(LO0/s;LO0/q;LO0/h;)V

    invoke-interface {v0}, LO0/s;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v2}, LQ0/d;->B0()LB/d;

    move-result-object v0

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    invoke-virtual {v0, v3, v3}, LC/f;->x(FF)V

    return-object v12

    :catchall_0
    move-exception v0

    invoke-interface {v2}, LQ0/d;->B0()LB/d;

    move-result-object v2

    iget-object v2, v2, LB/d;->J:Ljava/lang/Object;

    check-cast v2, LC/f;

    invoke-virtual {v2, v3, v3}, LC/f;->x(FF)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p1

    check-cast v2, Lh0/a;

    sget-object v3, Li0/f;->b:Li0/f;

    iget-object v4, v2, Lh0/a;->a:LO/H;

    invoke-virtual {v4, v3}, LO/H;->a(Ljava/lang/Object;)V

    sget-object v4, Lf0/b0;->L:Lf0/b0;

    check-cast v15, Lq0/Z;

    invoke-virtual {v15}, Lq0/Z;->l()Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v15, Lq0/Z;->l:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    new-instance v5, Lq0/P;

    invoke-direct {v5, v15, v9, v0}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    new-instance v6, LG0/c;

    check-cast v14, LU4/w;

    invoke-direct {v6, v14, v5}, LG0/c;-><init>(LU4/w;LK4/c;)V

    check-cast v13, Landroid/content/Context;

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    new-instance v7, LM2/l;

    invoke-direct {v7, v6, v9, v0}, LM2/l;-><init>(LK4/a;LK4/a;I)V

    iget-object v2, v2, Lh0/a;->a:LO/H;

    if-eqz v4, :cond_1

    sget-object v4, Li0/e;->a:Ljava/lang/Object;

    const v6, 0x1040003

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Li0/d;

    const v11, 0x1010311

    invoke-direct {v6, v4, v5, v11, v7}, Li0/d;-><init>(Ljava/lang/Object;Ljava/lang/String;ILK4/c;)V

    invoke-virtual {v2, v6}, LO/H;->a(Ljava/lang/Object;)V

    :cond_1
    sget-object v4, Lf0/b0;->L:Lf0/b0;

    invoke-virtual {v15}, Lq0/Z;->l()Z

    move-result v4

    new-instance v5, Lq0/P;

    invoke-direct {v5, v15, v9, v10}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    new-instance v6, LG0/c;

    invoke-direct {v6, v14, v5}, LG0/c;-><init>(LU4/w;LK4/c;)V

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    new-instance v7, LM2/l;

    invoke-direct {v7, v6, v9, v0}, LM2/l;-><init>(LK4/a;LK4/a;I)V

    if-eqz v4, :cond_2

    sget-object v4, Li0/e;->b:Ljava/lang/Object;

    const v6, 0x1040001

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Li0/d;

    const v11, 0x1010312

    invoke-direct {v6, v4, v5, v11, v7}, Li0/d;-><init>(Ljava/lang/Object;Ljava/lang/String;ILK4/c;)V

    invoke-virtual {v2, v6}, LO/H;->a(Ljava/lang/Object;)V

    :cond_2
    sget-object v4, Lf0/b0;->L:Lf0/b0;

    iget-object v4, v15, Lq0/Z;->l:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, v15, Lq0/Z;->w:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lh1/h0;

    if-eqz v4, :cond_3

    iget-object v4, v4, Lh1/h0;->a:Landroid/content/ClipData;

    invoke-virtual {v4}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v4

    const-string v5, "text/*"

    invoke-virtual {v4, v5}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result v4

    if-ne v4, v0, :cond_3

    move v4, v0

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_1
    new-instance v5, Lq0/P;

    invoke-direct {v5, v15, v9, v8}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    new-instance v6, LG0/c;

    invoke-direct {v6, v14, v5}, LG0/c;-><init>(LU4/w;LK4/c;)V

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    new-instance v7, LM2/l;

    invoke-direct {v7, v6, v9, v0}, LM2/l;-><init>(LK4/a;LK4/a;I)V

    if-eqz v4, :cond_4

    sget-object v4, Li0/e;->c:Ljava/lang/Object;

    const v6, 0x104000b

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Li0/d;

    const v8, 0x1010313

    invoke-direct {v6, v4, v5, v8, v7}, Li0/d;-><init>(Ljava/lang/Object;Ljava/lang/String;ILK4/c;)V

    invoke-virtual {v2, v6}, LO/H;->a(Ljava/lang/Object;)V

    :cond_4
    sget-object v4, Lf0/b0;->L:Lf0/b0;

    invoke-virtual {v15}, Lq0/Z;->n()Lw1/u;

    move-result-object v4

    iget-wide v4, v4, Lw1/u;->b:J

    invoke-static {v4, v5}, Lr1/M;->d(J)I

    move-result v4

    invoke-virtual {v15}, Lq0/Z;->n()Lw1/u;

    move-result-object v5

    iget-object v5, v5, Lw1/u;->a:Lr1/g;

    iget-object v5, v5, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-eq v4, v5, :cond_5

    move v4, v0

    goto :goto_2

    :cond_5
    const/4 v4, 0x0

    :goto_2
    new-instance v5, Lq0/c0;

    const/4 v6, 0x0

    invoke-direct {v5, v15, v6}, Lq0/c0;-><init>(Lq0/Z;I)V

    new-instance v6, Lq0/c0;

    invoke-direct {v6, v15, v0}, Lq0/c0;-><init>(Lq0/Z;I)V

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    new-instance v8, LM2/l;

    invoke-direct {v8, v6, v5, v0}, LM2/l;-><init>(LK4/a;LK4/a;I)V

    if-eqz v4, :cond_6

    sget-object v4, Li0/e;->d:Ljava/lang/Object;

    const v5, 0x104000d

    invoke-virtual {v7, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Li0/d;

    const v7, 0x101037e

    invoke-direct {v6, v4, v5, v7, v8}, Li0/d;-><init>(Ljava/lang/Object;Ljava/lang/String;ILK4/c;)V

    invoke-virtual {v2, v6}, LO/H;->a(Ljava/lang/Object;)V

    :cond_6
    sget-object v4, Lf0/b0;->L:Lf0/b0;

    iget-object v5, v15, Lq0/Z;->l:Lv0/g0;

    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-virtual {v15}, Lq0/Z;->n()Lw1/u;

    move-result-object v5

    iget-wide v5, v5, Lw1/u;->b:J

    invoke-static {v5, v6}, Lr1/M;->c(J)Z

    move-result v5

    if-eqz v5, :cond_7

    move v11, v0

    goto :goto_3

    :cond_7
    const/4 v11, 0x0

    :goto_3
    new-instance v5, Lq0/c0;

    invoke-direct {v5, v15, v10}, Lq0/c0;-><init>(Lq0/Z;I)V

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    new-instance v7, LM2/l;

    invoke-direct {v7, v5, v9, v0}, LM2/l;-><init>(LK4/a;LK4/a;I)V

    if-eqz v11, :cond_8

    iget-object v0, v4, Lf0/b0;->I:Ljava/lang/Object;

    iget v5, v4, Lf0/b0;->J:I

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Li0/d;

    iget v4, v4, Lf0/b0;->K:I

    invoke-direct {v6, v0, v5, v4, v7}, Li0/d;-><init>(Ljava/lang/Object;Ljava/lang/String;ILK4/c;)V

    invoke-virtual {v2, v6}, LO/H;->a(Ljava/lang/Object;)V

    :cond_8
    invoke-virtual {v2, v3}, LO/H;->a(Ljava/lang/Object;)V

    return-object v12

    :pswitch_1
    move-object/from16 v2, p1

    check-cast v2, La1/r;

    iget-wide v5, v2, La1/r;->c:J

    move-object v8, v14

    check-cast v8, LD/c;

    move-object v3, v15

    check-cast v3, LT3/h;

    iget-object v4, v3, LT3/h;->L:Ljava/lang/Object;

    check-cast v4, Lq0/Z;

    invoke-virtual {v4}, Lq0/Z;->j()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-virtual {v4}, Lq0/Z;->n()Lw1/u;

    move-result-object v7

    iget-object v7, v7, Lw1/u;->a:Lr1/g;

    iget-object v7, v7, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_9

    goto :goto_4

    :cond_9
    iget-object v7, v4, Lq0/Z;->d:Lf0/T;

    if-eqz v7, :cond_b

    invoke-virtual {v7}, Lf0/T;->d()Lf0/v0;

    move-result-object v7

    if-nez v7, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {v4}, Lq0/Z;->n()Lw1/u;

    move-result-object v4

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v8}, LT3/h;->r(Lw1/u;JZLD/c;)J

    move v11, v0

    goto :goto_5

    :cond_b
    :goto_4
    const/4 v11, 0x0

    :goto_5
    if-eqz v11, :cond_c

    invoke-virtual {v2}, La1/r;->a()V

    check-cast v13, Lkotlin/jvm/internal/q;

    iput-boolean v0, v13, Lkotlin/jvm/internal/q;->I:Z

    :cond_c
    return-object v12

    :pswitch_2
    move-object/from16 v2, p1

    check-cast v2, LU/e;

    check-cast v15, Li0/c;

    iget-object v3, v15, Li0/c;->a:Ljava/lang/Object;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_6
    if-ge v5, v4, :cond_17

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Li0/b;

    instance-of v11, v7, Li0/d;

    if-eqz v11, :cond_f

    new-instance v11, LY/F;

    move-object v15, v7

    check-cast v15, Li0/d;

    invoke-direct {v11, v0, v15}, LY/F;-><init>(ILjava/lang/Object;)V

    check-cast v7, Li0/d;

    iget v7, v7, Li0/d;->c:I

    if-nez v7, :cond_d

    goto :goto_7

    :cond_d
    new-instance v7, Lf0/u0;

    invoke-direct {v7, v0, v15}, Lf0/u0;-><init>(ILjava/lang/Object;)V

    new-instance v9, LD0/g;

    const v8, -0x731428a5

    invoke-direct {v9, v8, v7, v0}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    :goto_7
    new-instance v7, LG0/c;

    move-object v8, v13

    check-cast v8, Li0/g;

    const/16 v0, 0x19

    invoke-direct {v7, v15, v0, v8}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v2, v11, v9, v7, v6}, LU/e;->b(LU/e;LK4/e;LD0/g;LK4/a;I)V

    :cond_e
    :goto_8
    const/4 v0, 0x1

    goto/16 :goto_d

    :cond_f
    instance-of v0, v7, Li0/h;

    if-eqz v0, :cond_16

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1c

    if-lt v0, v8, :cond_e

    check-cast v7, Li0/h;

    move-object v0, v14

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_10

    goto :goto_8

    :cond_10
    iget v8, v7, Li0/h;->c:I

    iget-object v7, v7, Li0/h;->b:Landroid/view/textclassifier/TextClassification;

    if-gez v8, :cond_12

    new-instance v8, LY/F;

    invoke-direct {v8, v10, v7}, LY/F;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v7}, Landroid/view/textclassifier/TextClassification;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    if-eqz v9, :cond_11

    new-instance v11, Lf0/u0;

    invoke-direct {v11, v10, v9}, Lf0/u0;-><init>(ILjava/lang/Object;)V

    new-instance v9, LD0/g;

    const v15, -0x42f30a7b

    const/4 v10, 0x1

    invoke-direct {v9, v15, v11, v10}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    goto :goto_9

    :cond_11
    const/4 v9, 0x0

    :goto_9
    new-instance v10, LG0/c;

    const/16 v11, 0x1a

    invoke-direct {v10, v0, v11, v7}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v2, v8, v9, v10, v6}, LU/e;->b(LU/e;LK4/e;LD0/g;LK4/a;I)V

    goto :goto_8

    :cond_12
    invoke-static {v7}, LI0/h;->n(Landroid/view/textclassifier/TextClassification;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/RemoteAction;

    if-nez v8, :cond_13

    const/4 v7, 0x1

    goto :goto_a

    :cond_13
    const/4 v7, 0x0

    :goto_a
    new-instance v8, LY/F;

    const/4 v9, 0x3

    invoke-direct {v8, v9, v0}, LY/F;-><init>(ILjava/lang/Object;)V

    if-nez v7, :cond_15

    invoke-static {v0}, LI0/h;->w(Landroid/app/RemoteAction;)Z

    move-result v7

    if-eqz v7, :cond_14

    goto :goto_b

    :cond_14
    const/4 v9, 0x0

    goto :goto_c

    :cond_15
    :goto_b
    new-instance v7, Lf0/u0;

    invoke-direct {v7, v9, v0}, Lf0/u0;-><init>(ILjava/lang/Object;)V

    new-instance v9, LD0/g;

    const v10, -0x4b2bf918

    const/4 v11, 0x1

    invoke-direct {v9, v10, v7, v11}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    :goto_c
    new-instance v7, LA2/e;

    const/16 v10, 0x18

    invoke-direct {v7, v10, v0}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-static {v2, v8, v9, v7, v6}, LU/e;->b(LU/e;LK4/e;LD0/g;LK4/a;I)V

    goto :goto_8

    :cond_16
    instance-of v0, v7, Li0/f;

    if-eqz v0, :cond_e

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LU/b;->a:LD0/g;

    iget-object v7, v2, LU/e;->a:LF0/v;

    invoke-virtual {v7, v0}, LF0/v;->add(Ljava/lang/Object;)Z

    goto/16 :goto_8

    :goto_d
    add-int/2addr v5, v0

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v10, 0x2

    goto/16 :goto_6

    :cond_17
    return-object v12

    :pswitch_3
    invoke-direct/range {p0 .. p1}, LE0/f;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_4
    move-object/from16 v0, p1

    check-cast v0, Ljava/util/List;

    check-cast v13, Lkotlin/jvm/internal/u;

    iget-object v2, v13, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v2, Lw1/B;

    check-cast v15, Lk/t;

    invoke-virtual {v15, v0}, Lk/t;->t(Ljava/util/List;)Lw1/u;

    move-result-object v0

    if-eqz v2, :cond_18

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Lw1/B;->a(Lw1/u;Lw1/u;)V

    :cond_18
    check-cast v14, Lf0/q;

    invoke-virtual {v14, v0}, Lf0/q;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v12

    :pswitch_5
    move-object/from16 v0, p1

    check-cast v0, LQ0/d;

    check-cast v15, Lf0/T;

    invoke-virtual {v15}, Lf0/T;->d()Lf0/v0;

    move-result-object v2

    if-eqz v2, :cond_27

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v3

    iget-object v0, v15, Lf0/T;->A:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/M;

    iget-wide v8, v0, Lr1/M;->a:J

    iget-object v0, v15, Lf0/T;->B:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/M;

    iget-wide v10, v0, Lr1/M;->a:J

    iget-wide v4, v15, Lf0/T;->z:J

    invoke-static {v8, v9}, Lr1/M;->c(J)Z

    move-result v0

    iget-object v2, v2, Lf0/v0;->a:Lr1/J;

    check-cast v13, LV1/g;

    iget-object v6, v2, Lr1/J;->a:Lr1/I;

    iget-object v15, v15, Lf0/T;->y:LO0/h;

    if-nez v0, :cond_19

    invoke-virtual {v15, v4, v5}, LO0/h;->e(J)V

    invoke-static {v8, v9}, Lr1/M;->f(J)I

    move-result v0

    invoke-virtual {v13, v0}, LV1/g;->a(I)I

    invoke-static {v8, v9}, Lr1/M;->e(J)I

    move-result v4

    invoke-virtual {v13, v4}, LV1/g;->a(I)I

    if-eq v0, v4, :cond_1d

    invoke-virtual {v2, v0, v4}, Lr1/J;->i(II)LO0/j;

    move-result-object v0

    invoke-interface {v3, v0, v15}, LO0/s;->c(LO0/j;LO0/h;)V

    goto :goto_10

    :cond_19
    invoke-static {v10, v11}, Lr1/M;->c(J)Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, v6, Lr1/I;->b:Lr1/N;

    invoke-virtual {v0}, Lr1/N;->b()J

    move-result-wide v4

    new-instance v0, LO0/u;

    invoke-direct {v0, v4, v5}, LO0/u;-><init>(J)V

    const-wide/16 v8, 0x10

    cmp-long v4, v4, v8

    if-nez v4, :cond_1a

    const/4 v9, 0x0

    goto :goto_e

    :cond_1a
    move-object v9, v0

    :goto_e
    if-eqz v9, :cond_1b

    iget-wide v4, v9, LO0/u;->a:J

    goto :goto_f

    :cond_1b
    sget-wide v4, LO0/u;->b:J

    :goto_f
    invoke-static {v4, v5}, LO0/u;->d(J)F

    move-result v0

    const v8, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, v8

    invoke-static {v4, v5, v0}, LO0/u;->b(JF)J

    move-result-wide v4

    invoke-virtual {v15, v4, v5}, LO0/h;->e(J)V

    invoke-static {v10, v11}, Lr1/M;->f(J)I

    move-result v0

    invoke-virtual {v13, v0}, LV1/g;->a(I)I

    invoke-static {v10, v11}, Lr1/M;->e(J)I

    move-result v4

    invoke-virtual {v13, v4}, LV1/g;->a(I)I

    if-eq v0, v4, :cond_1d

    invoke-virtual {v2, v0, v4}, Lr1/J;->i(II)LO0/j;

    move-result-object v0

    invoke-interface {v3, v0, v15}, LO0/s;->c(LO0/j;LO0/h;)V

    goto :goto_10

    :cond_1c
    check-cast v14, Lw1/u;

    iget-wide v8, v14, Lw1/u;->b:J

    invoke-static {v8, v9}, Lr1/M;->c(J)Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-virtual {v15, v4, v5}, LO0/h;->e(J)V

    invoke-static {v8, v9}, Lr1/M;->f(J)I

    move-result v0

    invoke-virtual {v13, v0}, LV1/g;->a(I)I

    invoke-static {v8, v9}, Lr1/M;->e(J)I

    move-result v4

    invoke-virtual {v13, v4}, LV1/g;->a(I)I

    if-eq v0, v4, :cond_1d

    invoke-virtual {v2, v0, v4}, Lr1/J;->i(II)LO0/j;

    move-result-object v0

    invoke-interface {v3, v0, v15}, LO0/s;->c(LO0/j;LO0/h;)V

    :cond_1d
    :goto_10
    invoke-virtual {v2}, Lr1/J;->d()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget v0, v6, Lr1/I;->f:I

    const/4 v4, 0x3

    invoke-static {v0, v4}, LO3/u;->a(II)Z

    move-result v0

    if-nez v0, :cond_1e

    const/4 v11, 0x1

    goto :goto_11

    :cond_1e
    const/4 v11, 0x0

    :goto_11
    if-eqz v11, :cond_1f

    iget-wide v4, v2, Lr1/J;->c:J

    const/16 v0, 0x20

    shr-long v8, v4, v0

    long-to-int v8, v8

    int-to-float v8, v8

    const-wide v9, 0xffffffffL

    and-long/2addr v4, v9

    long-to-int v4, v4

    int-to-float v4, v4

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v13, v5

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    shl-long/2addr v13, v0

    and-long/2addr v4, v9

    or-long/2addr v4, v13

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v4, v5}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object v0

    invoke-interface {v3}, LO0/s;->g()V

    invoke-static {v3, v0}, LO0/s;->s(LO0/s;LN0/c;)V

    :cond_1f
    iget-object v0, v6, Lr1/I;->b:Lr1/N;

    iget-object v0, v0, Lr1/N;->a:Lr1/E;

    iget-object v4, v0, Lr1/E;->m:LC1/l;

    iget-object v5, v0, Lr1/E;->a:LC1/o;

    if-nez v4, :cond_20

    sget-object v4, LC1/l;->b:LC1/l;

    :cond_20
    move-object/from16 v25, v4

    iget-object v4, v0, Lr1/E;->n:LO0/O;

    if-nez v4, :cond_21

    sget-object v4, LO0/O;->d:LO0/O;

    :cond_21
    move-object/from16 v24, v4

    iget-object v0, v0, Lr1/E;->o:LQ0/c;

    if-nez v0, :cond_22

    sget-object v0, LQ0/f;->b:LQ0/f;

    :cond_22
    move-object/from16 v26, v0

    :try_start_1
    invoke-interface {v5}, LC1/o;->d()LO0/q;

    move-result-object v22
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    sget-object v0, LC1/n;->a:LC1/n;

    iget-object v2, v2, Lr1/J;->b:Lr1/o;

    if-eqz v22, :cond_24

    if-eq v5, v0, :cond_23

    :try_start_2
    invoke-interface {v5}, LC1/o;->c()F

    move-result v7

    :cond_23
    move/from16 v23, v7

    goto :goto_12

    :catchall_1
    move-exception v0

    goto :goto_16

    :goto_12
    const/16 v27, 0x3

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    invoke-virtual/range {v20 .. v27}, Lr1/o;->k(LO0/s;LO0/q;FLO0/O;LC1/l;LQ0/c;I)V

    goto :goto_15

    :cond_24
    if-eq v5, v0, :cond_25

    invoke-interface {v5}, LC1/o;->a()J

    move-result-wide v4

    :goto_13
    move-wide/from16 v22, v4

    goto :goto_14

    :cond_25
    sget-wide v4, LO0/u;->b:J

    goto :goto_13

    :goto_14
    const/16 v27, 0x0

    const/16 v28, 0x20

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    invoke-static/range {v20 .. v28}, Lr1/o;->j(Lr1/o;LO0/s;JLO0/O;LC1/l;LQ0/c;II)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_15
    if-eqz v11, :cond_27

    invoke-interface {v3}, LO0/s;->b()V

    goto :goto_17

    :goto_16
    if-eqz v11, :cond_26

    invoke-interface {v3}, LO0/s;->b()V

    :cond_26
    throw v0

    :cond_27
    :goto_17
    return-object v12

    :pswitch_6
    move-object/from16 v0, p1

    check-cast v0, Lw1/u;

    check-cast v14, Lv0/Y;

    invoke-interface {v14, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    check-cast v13, Lv0/Y;

    invoke-interface {v13}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, v0, Lw1/u;->a:Lr1/g;

    iget-object v3, v3, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v0, v0, Lw1/u;->a:Lr1/g;

    iget-object v3, v0, Lr1/g;->J:Ljava/lang/String;

    invoke-interface {v13, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    if-nez v2, :cond_28

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    check-cast v15, LK4/c;

    invoke-interface {v15, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_28
    return-object v12

    :pswitch_7
    move-object/from16 v0, p1

    check-cast v0, Lx2/A;

    const-string v2, "$this$NavHost"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, LZ2/e;

    check-cast v15, Lx2/C;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v15}, LZ2/e;-><init>(ILjava/lang/Object;)V

    new-instance v3, LD0/g;

    const v4, 0x2fae0012

    const/4 v5, 0x1

    invoke-direct {v3, v4, v2, v5}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-string v22, "auth/register"

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v29, 0xfe

    move-object/from16 v21, v0

    move-object/from16 v28, v3

    invoke-static/range {v21 .. v29}, LP3/n5;->a(Lx2/A;Ljava/lang/String;Ljava/util/List;LK4/c;LK4/c;LK4/c;LK4/c;LD0/g;I)V

    new-instance v2, LY2/d;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, LY2/d;-><init>(I)V

    new-instance v4, LY2/d;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, LY2/d;-><init>(I)V

    new-instance v5, LP2/O;

    check-cast v14, LJ2/g;

    invoke-direct {v5, v14, v3, v15}, LP2/O;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v3, LD0/g;

    const v7, 0x2eea7e09

    const/4 v8, 0x1

    invoke-direct {v3, v7, v5, v8}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    const/16 v23, 0x0

    const/16 v26, 0x0

    const-string v21, "home"

    const/16 v22, 0x0

    const/16 v28, 0xce

    move-object/from16 v20, v0

    move-object/from16 v24, v2

    move-object/from16 v25, v4

    move-object/from16 v27, v3

    invoke-static/range {v20 .. v28}, LP3/n5;->a(Lx2/A;Ljava/lang/String;Ljava/util/List;LK4/c;LK4/c;LK4/c;LK4/c;LD0/g;I)V

    new-instance v2, Lx2/e;

    sget-object v3, Lx2/K;->d:Lx2/I;

    new-instance v4, Lx2/f;

    invoke-direct {v4, v3}, Lx2/f;-><init>(Lx2/K;)V

    invoke-direct {v2, v4}, Lx2/e;-><init>(Lx2/f;)V

    invoke-static {v2}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    new-instance v5, LY2/d;

    const/4 v2, 0x4

    invoke-direct {v5, v2}, LY2/d;-><init>(I)V

    new-instance v7, LY2/d;

    const/4 v2, 0x5

    invoke-direct {v7, v2}, LY2/d;-><init>(I)V

    new-instance v8, LY2/d;

    invoke-direct {v8, v6}, LY2/d;-><init>(I)V

    new-instance v9, LY2/d;

    const/4 v2, 0x7

    invoke-direct {v9, v2}, LY2/d;-><init>(I)V

    sget-object v10, LZ2/a;->a:LD0/g;

    const/16 v11, 0x84

    const-string v3, "exercise/{name}"

    move-object v2, v0

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move v10, v11

    invoke-static/range {v2 .. v10}, LP3/n5;->a(Lx2/A;Ljava/lang/String;Ljava/util/List;LK4/c;LK4/c;LK4/c;LK4/c;LD0/g;I)V

    new-instance v5, LY2/d;

    const/16 v2, 0x8

    invoke-direct {v5, v2}, LY2/d;-><init>(I)V

    new-instance v6, LY2/d;

    const/16 v2, 0x14

    invoke-direct {v6, v2}, LY2/d;-><init>(I)V

    new-instance v7, LY2/d;

    const/16 v2, 0x15

    invoke-direct {v7, v2}, LY2/d;-><init>(I)V

    new-instance v8, LI2/h;

    check-cast v13, Lv0/Y;

    const/16 v2, 0x13

    invoke-direct {v8, v13, v2}, LI2/h;-><init>(Lv0/Y;I)V

    new-instance v2, LP2/O;

    const/4 v3, 0x1

    invoke-direct {v2, v15, v3, v13}, LP2/O;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v9, LD0/g;

    const v4, 0x44948d0b

    invoke-direct {v9, v4, v2, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    const-string v3, "workout"

    const/4 v4, 0x0

    const/16 v10, 0x86

    move-object v2, v0

    invoke-static/range {v2 .. v10}, LP3/n5;->a(Lx2/A;Ljava/lang/String;Ljava/util/List;LK4/c;LK4/c;LK4/c;LK4/c;LD0/g;I)V

    return-object v12

    :pswitch_8
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    check-cast v15, LY2/g;

    iget-object v2, v15, LY2/g;->c:Ljava/util/List;

    invoke-static {v2}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/h;

    iget-wide v6, v2, LY2/h;->a:J

    const/16 v3, 0x64

    const/4 v4, 0x1

    invoke-static {v0, v4, v3}, LO3/y3;->e(III)I

    move-result v9

    move-object v3, v14

    check-cast v3, LY2/i;

    iget-wide v4, v15, LY2/g;->a:J

    iget v8, v2, LY2/h;->b:F

    invoke-virtual/range {v3 .. v9}, LY2/i;->j(JJFI)V

    check-cast v13, Lv0/Y;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v13, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v12

    :pswitch_9
    move-object/from16 v0, p1

    check-cast v0, La1/r;

    check-cast v15, LJ/g;

    const-wide/16 v2, 0x0

    invoke-static {v15, v0, v2, v3}, LO3/t4;->a(LJ/g;La1/r;J)V

    check-cast v14, La1/u;

    check-cast v14, La1/H;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v14}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->h0:Lh1/O0;

    invoke-interface {v0}, Lh1/O0;->d()F

    move-result v0

    invoke-static {v0, v0}, LO3/E;->a(FF)J

    move-result-wide v2

    invoke-virtual {v15, v2, v3}, LJ/g;->f(J)J

    move-result-wide v2

    iget-object v0, v15, LJ/g;->J:Ljava/lang/Object;

    check-cast v0, Lb1/c;

    iget-object v4, v0, Lb1/c;->d:[Lb1/a;

    array-length v5, v4

    const/4 v6, 0x0

    invoke-static {v4, v6, v5}, Ly4/k;->l([Ljava/lang/Object;II)V

    iput v6, v0, Lb1/c;->e:I

    iget-object v0, v15, LJ/g;->K:Ljava/lang/Object;

    check-cast v0, Lb1/c;

    iget-object v4, v0, Lb1/c;->d:[Lb1/a;

    array-length v5, v4

    invoke-static {v4, v6, v5}, Ly4/k;->l([Ljava/lang/Object;II)V

    iput v6, v0, Lb1/c;->e:I

    const-wide/16 v4, 0x0

    iput-wide v4, v15, LJ/g;->I:J

    check-cast v13, LV/T;

    iget-object v0, v13, LV/T;->c0:LW4/c;

    if-eqz v0, :cond_2b

    new-instance v4, LV/v;

    sget-object v5, LV/V;->a:LV/U;

    invoke-static {v2, v3}, LD1/q;->b(J)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-eqz v5, :cond_29

    const/4 v5, 0x0

    goto :goto_18

    :cond_29
    invoke-static {v2, v3}, LD1/q;->b(J)F

    move-result v5

    :goto_18
    invoke-static {v2, v3}, LD1/q;->c(J)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-eqz v6, :cond_2a

    const/4 v2, 0x0

    goto :goto_19

    :cond_2a
    invoke-static {v2, v3}, LD1/q;->c(J)F

    move-result v2

    :goto_19
    invoke-static {v5, v2}, LO3/E;->a(FF)J

    move-result-wide v2

    invoke-direct {v4, v2, v3}, LV/v;-><init>(J)V

    invoke-interface {v0, v4}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    return-object v12

    :pswitch_a
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    check-cast v15, LV/i;

    iget-boolean v2, v15, LV/i;->Y:Z

    if-eqz v2, :cond_2c

    move v3, v7

    :cond_2c
    mul-float v2, v3, v0

    iget-object v4, v15, LV/i;->X:LV/X0;

    invoke-virtual {v4, v2}, LV/X0;->h(F)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, LV/X0;->e(J)J

    move-result-wide v5

    check-cast v13, LV/U0;

    iget-object v2, v13, LV/U0;->a:LV/X0;

    iget-object v7, v2, LV/X0;->k:LV/z0;

    const/4 v8, 0x1

    invoke-virtual {v2, v7, v5, v6, v8}, LV/X0;->c(LV/z0;JI)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, LV/X0;->e(J)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, LV/X0;->g(J)F

    move-result v2

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2d

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Scroll animation cancelled because scroll was not consumed ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " < "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v0, 0x29

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v14, LU4/Y;

    new-instance v2, Ljava/util/concurrent/CancellationException;

    invoke-direct {v2, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    invoke-interface {v14, v2}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_2d
    return-object v12

    :pswitch_b
    move-object/from16 v0, p1

    check-cast v0, LT2/b;

    const-string v2, "it"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Lv0/Y;

    invoke-interface {v15, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    check-cast v14, Lv0/Y;

    invoke-interface {v14, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    check-cast v13, Lv0/Y;

    invoke-interface {v13, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v12

    :pswitch_c
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    const-string v2, "$this$DisposableEffect"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, LU2/e;

    check-cast v14, Lv0/d0;

    check-cast v13, Lv0/e0;

    const/4 v2, 0x0

    invoke-direct {v0, v14, v2, v13}, LU2/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    check-cast v15, Landroidx/lifecycle/u;

    invoke-interface {v15}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    new-instance v2, LR/K;

    const/4 v3, 0x4

    invoke-direct {v2, v15, v3, v0}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v2

    :pswitch_d
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    check-cast v15, LJ2/g;

    invoke-virtual {v15, v2}, LJ2/g;->h(F)V

    check-cast v14, LV2/h0;

    iget-object v2, v14, LV2/h0;->d:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    check-cast v13, Lv0/Y;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v13, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v12

    :pswitch_e
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    check-cast v15, Lkotlin/jvm/internal/t;

    iget-wide v4, v15, Lkotlin/jvm/internal/t;->I:J

    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-eqz v0, :cond_4f

    sub-long v4, v2, v4

    long-to-float v0, v4

    const v4, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v4

    check-cast v14, LS2/b;

    iget-boolean v4, v14, LS2/b;->o:Z

    if-eqz v4, :cond_2e

    move-wide/from16 v31, v2

    move-object/from16 v29, v12

    move-object/from16 v30, v13

    move-object/from16 v33, v15

    goto/16 :goto_2a

    :cond_2e
    const v4, 0x3d4ccccd    # 0.05f

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v4, v14, LS2/b;->h:F

    const/4 v5, 0x0

    cmpl-float v8, v4, v5

    if-lez v8, :cond_2f

    const v8, 0x3ee66666    # 0.45f

    goto :goto_1a

    :cond_2f
    move v8, v7

    :goto_1a
    mul-float/2addr v8, v0

    iget v9, v14, LS2/b;->i:F

    add-float/2addr v9, v0

    iput v9, v14, LS2/b;->i:F

    sub-float/2addr v4, v0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v14, LS2/b;->h:F

    iget v4, v14, LS2/b;->g:F

    sub-float/2addr v4, v0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v14, LS2/b;->g:F

    iget v4, v14, LS2/b;->n:F

    sub-float/2addr v4, v0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v14, LS2/b;->n:F

    const/high16 v4, 0x43aa0000    # 340.0f

    mul-float/2addr v4, v0

    iget v5, v14, LS2/b;->b:F

    iget v9, v14, LS2/b;->c:F

    sub-float/2addr v9, v5

    neg-float v10, v4

    invoke-static {v9, v10, v4}, LO3/y3;->d(FFF)F

    move-result v4

    add-float/2addr v4, v5

    const/high16 v5, 0x42e00000    # 112.0f

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v4, v9, v5}, LO3/y3;->d(FFF)F

    move-result v4

    iput v4, v14, LS2/b;->b:F

    iget v4, v14, LS2/b;->j:F

    iget v5, v14, LS2/b;->k:F

    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v5, v10

    iget v11, v14, LS2/b;->x:F

    mul-float/2addr v5, v11

    mul-float/2addr v5, v0

    add-float/2addr v5, v4

    iput v5, v14, LS2/b;->j:F

    iget v4, v14, LS2/b;->i:F

    const v5, 0x3c449ba6    # 0.012f

    mul-float/2addr v4, v5

    add-float/2addr v4, v7

    const v5, 0x40133333    # 2.3f

    invoke-static {v4, v5}, LO3/y3;->b(FF)F

    move-result v4

    iget v5, v14, LS2/b;->s:F

    sub-float/2addr v5, v8

    iput v5, v14, LS2/b;->s:F

    const/16 v16, 0x0

    cmpg-float v5, v5, v16

    iget-object v7, v14, LS2/b;->p:Ljava/util/ArrayList;

    sget-object v9, LS2/o;->M:LS2/o;

    sget-object v6, LS2/o;->L:LS2/o;

    const/high16 v19, 0x42c80000    # 100.0f

    const/high16 v27, 0x3f000000    # 0.5f

    if-gtz v5, :cond_35

    iget v5, v14, LS2/b;->i:F

    const v22, 0x3c343958    # 0.011f

    mul-float v5, v5, v22

    const v22, 0x3f866666    # 1.05f

    sub-float v5, v22, v5

    const v10, 0x3e99999a    # 0.3f

    invoke-static {v5, v10}, LO3/y3;->a(FF)F

    move-result v5

    iget v10, v14, LS2/b;->n:F

    const/16 v16, 0x0

    cmpl-float v10, v10, v16

    if-lez v10, :cond_30

    move/from16 v10, v27

    goto :goto_1b

    :cond_30
    const/high16 v10, 0x3f800000    # 1.0f

    :goto_1b
    mul-float/2addr v5, v10

    sget-object v10, LN4/d;->I:LN4/c;

    invoke-virtual {v10}, LN4/c;->e()F

    move-result v22

    const v23, 0x3ecccccd    # 0.4f

    mul-float v22, v22, v23

    const v24, 0x3f4ccccd    # 0.8f

    add-float v22, v22, v24

    mul-float v5, v5, v22

    iput v5, v14, LS2/b;->s:F

    invoke-virtual {v10}, LN4/c;->e()F

    move-result v5

    cmpg-float v22, v5, v23

    if-gez v22, :cond_31

    move-object v5, v6

    goto :goto_1c

    :cond_31
    const v22, 0x3f266666    # 0.65f

    cmpg-float v22, v5, v22

    if-gez v22, :cond_32

    move-object v5, v9

    goto :goto_1c

    :cond_32
    const v22, 0x3f4ccccd    # 0.8f

    cmpg-float v5, v5, v22

    if-gez v5, :cond_33

    sget-object v5, LS2/o;->N:LS2/o;

    goto :goto_1c

    :cond_33
    sget-object v5, LS2/o;->O:LS2/o;

    :goto_1c
    invoke-virtual {v10}, LN4/c;->e()F

    move-result v22

    mul-float v22, v22, v19

    const/high16 v21, 0x41200000    # 10.0f

    add-float v1, v22, v21

    if-ne v5, v6, :cond_34

    invoke-virtual {v10}, LN4/c;->e()F

    move-result v10

    sub-float v10, v10, v27

    const/high16 v22, 0x42480000    # 50.0f

    mul-float v10, v10, v22

    move-object/from16 v29, v12

    goto :goto_1d

    :cond_34
    move-object/from16 v29, v12

    const/4 v10, 0x0

    :goto_1d
    new-instance v12, LS2/n;

    move-object/from16 v30, v13

    iget v13, v5, LS2/o;->K:F

    mul-float/2addr v13, v4

    invoke-direct {v12, v5, v1, v10, v13}, LS2/n;-><init>(LS2/o;FFF)V

    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_35
    move-object/from16 v29, v12

    move-object/from16 v30, v13

    :goto_1e
    iget v1, v14, LS2/b;->t:F

    sub-float/2addr v1, v8

    iput v1, v14, LS2/b;->t:F

    const/4 v5, 0x0

    cmpg-float v1, v1, v5

    const/high16 v5, 0x40800000    # 4.0f

    if-gtz v1, :cond_37

    sget-object v1, LN4/d;->I:LN4/c;

    invoke-virtual {v1}, LN4/c;->e()F

    move-result v1

    mul-float/2addr v1, v5

    const/high16 v10, 0x41100000    # 9.0f

    add-float/2addr v1, v10

    iput v1, v14, LS2/b;->t:F

    sget-object v1, LN4/d;->J:LN4/a;

    const/4 v10, 0x6

    invoke-virtual {v1, v10}, LN4/a;->f(I)I

    move-result v1

    const/4 v12, 0x0

    :goto_1f
    if-ge v12, v10, :cond_37

    if-eq v12, v1, :cond_36

    new-instance v13, LS2/n;

    int-to-float v10, v12

    const/high16 v22, 0x41a00000    # 20.0f

    mul-float v10, v10, v22

    const/high16 v21, 0x41200000    # 10.0f

    add-float v10, v10, v21

    const/high16 v22, 0x42840000    # 66.0f

    mul-float v5, v4, v22

    move/from16 v22, v1

    const/4 v1, 0x0

    invoke-direct {v13, v6, v10, v1, v5}, LS2/n;-><init>(LS2/o;FFF)V

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_20
    const/4 v5, 0x1

    goto :goto_21

    :cond_36
    move/from16 v22, v1

    const/4 v1, 0x0

    const/high16 v21, 0x41200000    # 10.0f

    goto :goto_20

    :goto_21
    add-int/2addr v12, v5

    move/from16 v1, v22

    const/high16 v5, 0x40800000    # 4.0f

    const/4 v10, 0x6

    goto :goto_1f

    :cond_37
    const/4 v1, 0x0

    iget v4, v14, LS2/b;->u:F

    sub-float/2addr v4, v0

    iput v4, v14, LS2/b;->u:F

    cmpg-float v4, v4, v1

    iget-object v1, v14, LS2/b;->a:LE0/e;

    if-gtz v4, :cond_38

    const/high16 v4, 0x41f00000    # 30.0f

    iput v4, v14, LS2/b;->u:F

    const/high16 v4, 0x41000000    # 8.0f

    iput v4, v14, LS2/b;->n:F

    const/high16 v23, 0x42b40000    # 90.0f

    const-wide v24, 0xffff383cL

    const-string v26, "rival wave"

    const/high16 v22, 0x42700000    # 60.0f

    move-object/from16 v21, v14

    invoke-virtual/range {v21 .. v26}, LS2/b;->a(FFJLjava/lang/String;)V

    sget-object v4, LS2/l;->N:LS2/l;

    invoke-virtual {v1, v4}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_38
    iget v4, v14, LS2/b;->v:F

    sub-float/2addr v4, v8

    iput v4, v14, LS2/b;->v:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    iget-object v5, v14, LS2/b;->q:Ljava/util/ArrayList;

    sget-object v10, LS2/q;->I:LS2/q;

    if-gtz v4, :cond_3b

    sget-object v4, LN4/d;->I:LN4/c;

    invoke-virtual {v4}, LN4/c;->e()F

    move-result v12

    const v13, 0x400ccccd    # 2.2f

    mul-float/2addr v12, v13

    const v13, 0x404ccccd    # 3.2f

    add-float/2addr v12, v13

    iput v12, v14, LS2/b;->v:F

    invoke-virtual {v4}, LN4/c;->e()F

    move-result v12

    const v13, 0x3f3851ec    # 0.72f

    cmpg-float v13, v12, v13

    if-gez v13, :cond_39

    move-object v12, v10

    goto :goto_22

    :cond_39
    const v13, 0x3f5c28f6    # 0.86f

    cmpg-float v12, v12, v13

    if-gez v12, :cond_3a

    sget-object v12, LS2/q;->J:LS2/q;

    goto :goto_22

    :cond_3a
    sget-object v12, LS2/q;->K:LS2/q;

    :goto_22
    new-instance v13, LS2/r;

    invoke-virtual {v4}, LN4/c;->e()F

    move-result v4

    const/high16 v18, 0x42c00000    # 96.0f

    mul-float v4, v4, v18

    const/high16 v18, 0x41400000    # 12.0f

    add-float v4, v4, v18

    invoke-direct {v13, v12, v4}, LS2/r;-><init>(LS2/q;F)V

    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3b
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-string v7, "iterator(...)"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_23
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const/high16 v18, 0x43800000    # 256.0f

    const-string v13, "next(...)"

    move-wide/from16 v31, v2

    if-eqz v12, :cond_44

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12, v13}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, LS2/n;

    iget v13, v12, LS2/n;->c:F

    iget v2, v12, LS2/n;->f:F

    add-float/2addr v2, v8

    iput v2, v12, LS2/n;->f:F

    iget v3, v12, LS2/n;->e:F

    mul-float/2addr v3, v8

    add-float/2addr v3, v13

    iput v3, v12, LS2/n;->c:F

    iget v3, v12, LS2/n;->b:F

    move-object/from16 v33, v15

    iget v15, v12, LS2/n;->d:F

    mul-float/2addr v15, v8

    add-float/2addr v15, v3

    iput v15, v12, LS2/n;->b:F

    iget-object v3, v12, LS2/n;->a:LS2/o;

    if-ne v3, v9, :cond_3c

    const/high16 v21, 0x40800000    # 4.0f

    mul-float v2, v2, v21

    move-object/from16 v34, v9

    iget v9, v12, LS2/n;->g:F

    add-float/2addr v2, v9

    move-object/from16 v35, v10

    float-to-double v9, v2

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v2, v9

    const/high16 v9, 0x42080000    # 34.0f

    mul-float/2addr v2, v9

    mul-float/2addr v2, v8

    add-float/2addr v2, v15

    iput v2, v12, LS2/n;->b:F

    goto :goto_24

    :cond_3c
    move-object/from16 v34, v9

    move-object/from16 v35, v10

    :goto_24
    iget v2, v3, LS2/o;->I:F

    if-ne v3, v6, :cond_3e

    iget v9, v12, LS2/n;->b:F

    cmpg-float v9, v9, v2

    if-gez v9, :cond_3d

    iput v2, v12, LS2/n;->b:F

    iget v9, v12, LS2/n;->d:F

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    iput v9, v12, LS2/n;->d:F

    :cond_3d
    iget v9, v12, LS2/n;->b:F

    const/high16 v10, 0x42f00000    # 120.0f

    sub-float/2addr v10, v2

    cmpl-float v9, v9, v10

    if-lez v9, :cond_3e

    iput v10, v12, LS2/n;->b:F

    iget v9, v12, LS2/n;->d:F

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    neg-float v9, v9

    iput v9, v12, LS2/n;->d:F

    :cond_3e
    iget v9, v12, LS2/n;->c:F

    cmpl-float v9, v9, v18

    if-lez v9, :cond_40

    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    :cond_3f
    :goto_25
    move-wide/from16 v2, v31

    move-object/from16 v15, v33

    move-object/from16 v9, v34

    move-object/from16 v10, v35

    goto/16 :goto_23

    :cond_40
    iget v9, v12, LS2/n;->b:F

    iget v10, v14, LS2/b;->b:F

    sub-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    iget v10, v12, LS2/n;->c:F

    const/high16 v15, 0x43530000    # 211.0f

    sub-float/2addr v10, v15

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v15, 0x40a00000    # 5.0f

    add-float/2addr v2, v15

    cmpg-float v15, v9, v2

    if-gez v15, :cond_43

    iget v3, v3, LS2/o;->J:F

    const/high16 v15, 0x41300000    # 11.0f

    add-float/2addr v3, v15

    cmpg-float v3, v10, v3

    if-gez v3, :cond_43

    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    iget-boolean v2, v14, LS2/b;->f:Z

    if-eqz v2, :cond_42

    const/4 v2, 0x0

    iput-boolean v2, v14, LS2/b;->f:Z

    const v3, 0x3f4ccccd    # 0.8f

    iput v3, v14, LS2/b;->g:F

    iget v2, v14, LS2/b;->b:F

    const-wide v24, 0xff0a84ffL

    const-string v26, "block"

    const/high16 v23, 0x43410000    # 193.0f

    move-object/from16 v21, v14

    move/from16 v22, v2

    invoke-virtual/range {v21 .. v26}, LS2/b;->a(FFJLjava/lang/String;)V

    sget-object v2, LS2/l;->J:LS2/l;

    invoke-virtual {v1, v2}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_41
    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_25

    :cond_42
    const v3, 0x3f4ccccd    # 0.8f

    iget v2, v14, LS2/b;->g:F

    const/4 v9, 0x0

    cmpg-float v2, v2, v9

    if-gtz v2, :cond_41

    iget v2, v14, LS2/b;->e:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v14, LS2/b;->e:I

    const/high16 v10, 0x3f800000    # 1.0f

    iput v10, v14, LS2/b;->k:F

    const v2, 0x3fb33333    # 1.4f

    iput v2, v14, LS2/b;->g:F

    iget v2, v14, LS2/b;->b:F

    const-wide v24, 0xffff383cL

    const-string v26, "-1"

    const/high16 v23, 0x43410000    # 193.0f

    move-object/from16 v21, v14

    move/from16 v22, v2

    invoke-virtual/range {v21 .. v26}, LS2/b;->a(FFJLjava/lang/String;)V

    sget-object v2, LS2/l;->I:LS2/l;

    invoke-virtual {v1, v2}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget v2, v14, LS2/b;->e:I

    if-gtz v2, :cond_3f

    const/4 v2, 0x1

    iput-boolean v2, v14, LS2/b;->o:Z

    sget-object v2, LS2/l;->O:LS2/l;

    invoke-virtual {v1, v2}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_25

    :cond_43
    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v10, 0x3f800000    # 1.0f

    iget-boolean v15, v12, LS2/n;->h:Z

    if-nez v15, :cond_3f

    const/high16 v15, 0x43530000    # 211.0f

    cmpg-float v13, v13, v15

    if-gez v13, :cond_3f

    iget v13, v12, LS2/n;->c:F

    cmpl-float v13, v13, v15

    if-ltz v13, :cond_3f

    const/4 v13, 0x1

    iput-boolean v13, v12, LS2/n;->h:Z

    sub-float/2addr v9, v2

    const/4 v2, 0x0

    cmpg-float v12, v2, v9

    if-gtz v12, :cond_3f

    const/high16 v2, 0x40e00000    # 7.0f

    cmpg-float v2, v9, v2

    if-gtz v2, :cond_3f

    iget v2, v14, LS2/b;->m:I

    add-int/2addr v2, v13

    iput v2, v14, LS2/b;->m:I

    iget v2, v14, LS2/b;->k:F

    const v9, 0x3dcccccd    # 0.1f

    add-float/2addr v2, v9

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v9, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v14, LS2/b;->k:F

    iget v9, v14, LS2/b;->j:F

    const/high16 v12, 0x41c80000    # 25.0f

    mul-float/2addr v2, v12

    add-float/2addr v2, v9

    iput v2, v14, LS2/b;->j:F

    iget v2, v14, LS2/b;->b:F

    const-wide v24, 0xffffa000L

    const-string v26, "close call"

    const/high16 v23, 0x433b0000    # 187.0f

    move-object/from16 v21, v14

    move/from16 v22, v2

    invoke-virtual/range {v21 .. v26}, LS2/b;->a(FFJLjava/lang/String;)V

    sget-object v2, LS2/l;->L:LS2/l;

    invoke-virtual {v1, v2}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_25

    :cond_44
    move-object/from16 v35, v10

    move-object/from16 v33, v15

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-static {v2, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_26
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v13}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, LS2/r;

    iget v4, v3, LS2/r;->c:F

    const/high16 v5, 0x42500000    # 52.0f

    mul-float/2addr v5, v8

    add-float/2addr v5, v4

    iput v5, v3, LS2/r;->c:F

    iget v4, v14, LS2/b;->w:F

    const/4 v5, 0x0

    cmpl-float v6, v4, v5

    iget-object v5, v3, LS2/r;->a:LS2/q;

    if-lez v6, :cond_45

    move-object/from16 v6, v35

    if-ne v5, v6, :cond_46

    iget v9, v3, LS2/r;->b:F

    iget v10, v14, LS2/b;->b:F

    sub-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    iget v10, v3, LS2/r;->c:F

    const/high16 v12, 0x43530000    # 211.0f

    sub-float/2addr v10, v12

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    mul-float v10, v10, v27

    add-float/2addr v10, v9

    cmpg-float v4, v10, v4

    if-gez v4, :cond_46

    iget v4, v3, LS2/r;->b:F

    iget v9, v14, LS2/b;->b:F

    sub-float/2addr v9, v4

    const/high16 v10, 0x40a00000    # 5.0f

    mul-float/2addr v9, v10

    mul-float/2addr v9, v0

    add-float/2addr v9, v4

    iput v9, v3, LS2/r;->b:F

    goto :goto_27

    :cond_45
    move-object/from16 v6, v35

    :cond_46
    :goto_27
    iget v4, v3, LS2/r;->c:F

    cmpl-float v4, v4, v18

    if-lez v4, :cond_48

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    :cond_47
    :goto_28
    move-object/from16 v35, v6

    goto :goto_26

    :cond_48
    iget v4, v3, LS2/r;->b:F

    iget v9, v14, LS2/b;->b:F

    sub-float/2addr v4, v9

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v9, 0x41300000    # 11.0f

    cmpg-float v4, v4, v9

    if-gez v4, :cond_47

    iget v4, v3, LS2/r;->c:F

    const/high16 v10, 0x43530000    # 211.0f

    sub-float/2addr v4, v10

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v12, 0x41900000    # 18.0f

    cmpg-float v4, v4, v12

    if-gez v4, :cond_47

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-eqz v4, :cond_4b

    sget-object v5, LS2/l;->M:LS2/l;

    const/4 v12, 0x1

    if-eq v4, v12, :cond_4a

    const/4 v12, 0x2

    if-ne v4, v12, :cond_49

    const/high16 v4, 0x40800000    # 4.0f

    iput v4, v14, LS2/b;->h:F

    iget v15, v3, LS2/r;->b:F

    iget v3, v3, LS2/r;->c:F

    const/high16 v17, 0x41000000    # 8.0f

    sub-float v23, v3, v17

    const-wide v24, 0xfff2f2f7L

    const-string v26, "slow"

    move-object/from16 v21, v14

    move/from16 v22, v15

    invoke-virtual/range {v21 .. v26}, LS2/b;->a(FFJLjava/lang/String;)V

    invoke-virtual {v1, v5}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :cond_49
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_4a
    move v15, v12

    const/high16 v4, 0x40800000    # 4.0f

    const/4 v12, 0x2

    iput-boolean v15, v14, LS2/b;->f:Z

    iget v15, v3, LS2/r;->b:F

    iget v3, v3, LS2/r;->c:F

    const/high16 v17, 0x41000000    # 8.0f

    sub-float v23, v3, v17

    const-wide v24, 0xff64d2ffL

    const-string v26, "shield"

    move-object/from16 v21, v14

    move/from16 v22, v15

    invoke-virtual/range {v21 .. v26}, LS2/b;->a(FFJLjava/lang/String;)V

    invoke-virtual {v1, v5}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :cond_4b
    const/high16 v4, 0x40800000    # 4.0f

    const/4 v12, 0x2

    iget v5, v14, LS2/b;->l:I

    const/4 v15, 0x1

    add-int/2addr v5, v15

    iput v5, v14, LS2/b;->l:I

    iget v5, v14, LS2/b;->k:F

    const/high16 v17, 0x3e800000    # 0.25f

    add-float v5, v5, v17

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iput v5, v14, LS2/b;->k:F

    mul-float v5, v5, v19

    mul-float/2addr v5, v11

    float-to-int v5, v5

    iget v4, v14, LS2/b;->j:F

    int-to-float v9, v5

    add-float/2addr v4, v9

    iput v4, v14, LS2/b;->j:F

    const-string v4, "+"

    invoke-static {v5, v4}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v26

    iget v4, v3, LS2/r;->b:F

    iget v3, v3, LS2/r;->c:F

    const/high16 v5, 0x41000000    # 8.0f

    sub-float v23, v3, v5

    const-wide v24, 0xff34c759L

    move-object/from16 v21, v14

    move/from16 v22, v4

    invoke-virtual/range {v21 .. v26}, LS2/b;->a(FFJLjava/lang/String;)V

    sget-object v3, LS2/l;->K:LS2/l;

    invoke-virtual {v1, v3}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_28

    :cond_4c
    iget-object v1, v14, LS2/b;->r:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v1, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_4d
    :goto_29
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v13}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, LS2/s;

    iget v3, v2, LS2/s;->e:F

    sub-float/2addr v3, v0

    iput v3, v2, LS2/s;->e:F

    iget v4, v2, LS2/s;->c:F

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v0

    sub-float/2addr v4, v5

    iput v4, v2, LS2/s;->c:F

    const/4 v2, 0x0

    cmpg-float v3, v3, v2

    if-gtz v3, :cond_4d

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_29

    :cond_4e
    :goto_2a
    move-wide/from16 v0, v31

    move-object/from16 v15, v33

    goto :goto_2b

    :cond_4f
    move-object/from16 v29, v12

    move-object/from16 v30, v13

    move-wide v0, v2

    :goto_2b
    iput-wide v0, v15, Lkotlin/jvm/internal/t;->I:J

    sget-object v2, LS2/k;->c:Le0/c;

    move-object/from16 v13, v30

    check-cast v13, Lv0/e0;

    invoke-virtual {v13, v0, v1}, Lv0/e0;->i(J)V

    return-object v29

    :pswitch_f
    move-object/from16 v29, v12

    move-object/from16 v30, v13

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v14, Lv0/Y;

    invoke-interface {v14, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v0, LP2/f0;

    move-object/from16 v13, v30

    check-cast v13, LR/c;

    const/4 v1, 0x0

    invoke-direct {v0, v13, v1}, LP2/f0;-><init>(LR/c;LB4/d;)V

    check-cast v15, LU4/w;

    const/4 v2, 0x3

    invoke-static {v15, v1, v1, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-object v29

    :pswitch_10
    move-object/from16 v30, v13

    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    check-cast v15, LE0/i;

    iget-object v0, v15, LE0/i;->J:LO/L;

    invoke-virtual {v0, v14}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_50

    iget-object v0, v15, LE0/i;->I:Ljava/util/Map;

    invoke-interface {v0, v14}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v15, LE0/i;->J:LO/L;

    move-object/from16 v13, v30

    check-cast v13, LE0/n;

    invoke-virtual {v0, v14, v13}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, LE0/h;

    const/4 v1, 0x0

    invoke-direct {v0, v15, v14, v13, v1}, LE0/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-object v0

    :cond_50
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Key "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " was used multiple times "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
