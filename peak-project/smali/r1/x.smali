.class public final synthetic Lr1/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lr1/x;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    iget v1, v0, Lr1/x;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LQ0/d;

    move-object/from16 v2, p2

    check-cast v2, LK4/c;

    const-string v3, "<this>"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "it"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, LC1/s;

    iget v2, v1, LC1/s;->a:I

    new-instance v3, LC1/r;

    invoke-direct {v3, v2}, LC1/r;-><init>(I)V

    sget-object v2, Lr1/C;->a:Lo0/p;

    iget-boolean v1, v1, LC1/s;->b:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, LC1/e;

    iget v1, v1, LC1/e;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, Lr1/v;

    iget-boolean v1, v1, Lr1/v;->a:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sget-object v2, Lr1/C;->a:Lo0/p;

    new-instance v2, Lr1/k;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1

    :pswitch_3
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v2, p2

    check-cast v2, Lr1/K;

    iget-object v3, v2, Lr1/K;->a:Lr1/E;

    sget-object v4, Lr1/C;->h:Lo0/p;

    invoke-static {v3, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v3

    iget-object v5, v2, Lr1/K;->b:Lr1/E;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v5

    iget-object v6, v2, Lr1/K;->c:Lr1/E;

    invoke-static {v6, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v6

    iget-object v2, v2, Lr1/K;->d:Lr1/E;

    invoke-static {v2, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v3, v5, v6, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1

    :pswitch_4
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v2, p2

    check-cast v2, Lr1/E;

    iget-object v3, v2, Lr1/E;->a:LC1/o;

    invoke-interface {v3}, LC1/o;->a()J

    move-result-wide v3

    new-instance v5, LO0/u;

    invoke-direct {v5, v3, v4}, LO0/u;-><init>(J)V

    sget-object v3, Lr1/C;->p:Lr1/B;

    invoke-static {v5, v3, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v6

    new-instance v4, LD1/o;

    iget-wide v7, v2, Lr1/E;->b:J

    invoke-direct {v4, v7, v8}, LD1/o;-><init>(J)V

    sget-object v5, Lr1/C;->q:Lr1/B;

    invoke-static {v4, v5, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v7

    sget-object v4, Lv1/y;->J:Lv1/y;

    sget-object v4, Lr1/C;->m:Lo0/p;

    iget-object v8, v2, Lr1/E;->c:Lv1/y;

    invoke-static {v8, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v8

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v4, LD1/o;

    iget-wide v9, v2, Lr1/E;->h:J

    invoke-direct {v4, v9, v10}, LD1/o;-><init>(J)V

    invoke-static {v4, v5, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v13

    sget-object v4, Lr1/C;->n:Lo0/p;

    iget-object v5, v2, Lr1/E;->i:LC1/a;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v14

    sget-object v4, Lr1/C;->k:Lo0/p;

    iget-object v5, v2, Lr1/E;->j:LC1/p;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v15

    sget-object v4, Ly1/b;->K:Ly1/b;

    sget-object v4, Lr1/C;->s:Lo0/p;

    iget-object v5, v2, Lr1/E;->k:Ly1/b;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v16

    new-instance v4, LO0/u;

    iget-wide v9, v2, Lr1/E;->l:J

    invoke-direct {v4, v9, v10}, LO0/u;-><init>(J)V

    invoke-static {v4, v3, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v17

    sget-object v3, Lr1/C;->j:Lo0/p;

    iget-object v4, v2, Lr1/E;->m:LC1/l;

    invoke-static {v4, v3, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v18

    sget-object v3, LO0/O;->d:LO0/O;

    sget-object v3, Lr1/C;->o:Lo0/p;

    iget-object v4, v2, Lr1/E;->n:LO0/O;

    invoke-static {v4, v3, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v19

    iget-object v9, v2, Lr1/E;->d:Lv1/u;

    iget-object v10, v2, Lr1/E;->e:Lv1/v;

    iget-object v12, v2, Lr1/E;->g:Ljava/lang/String;

    filled-new-array/range {v6 .. v19}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1

    :pswitch_5
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v2, p2

    check-cast v2, Lr1/t;

    iget v3, v2, Lr1/t;->a:I

    new-instance v4, LC1/k;

    invoke-direct {v4, v3}, LC1/k;-><init>(I)V

    new-instance v5, LC1/m;

    iget v3, v2, Lr1/t;->b:I

    invoke-direct {v5, v3}, LC1/m;-><init>(I)V

    new-instance v3, LD1/o;

    iget-wide v6, v2, Lr1/t;->c:J

    invoke-direct {v3, v6, v7}, LD1/o;-><init>(J)V

    sget-object v6, Lr1/C;->q:Lr1/B;

    invoke-static {v3, v6, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v6

    sget-object v3, LC1/q;->c:LC1/q;

    sget-object v3, Lr1/C;->l:Lo0/p;

    iget-object v7, v2, Lr1/t;->d:LC1/q;

    invoke-static {v7, v3, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v7

    sget-object v3, Lr1/D;->a:Lo0/p;

    iget-object v8, v2, Lr1/t;->e:Lr1/v;

    invoke-static {v8, v3, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v8

    sget-object v3, LC1/i;->c:LC1/i;

    sget-object v3, Lr1/C;->u:Lo0/p;

    iget-object v9, v2, Lr1/t;->f:LC1/i;

    invoke-static {v9, v3, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v9

    new-instance v3, LC1/e;

    iget v10, v2, Lr1/t;->g:I

    invoke-direct {v3, v10}, LC1/e;-><init>(I)V

    sget-object v10, Lr1/D;->b:Lo0/p;

    invoke-static {v3, v10, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v10

    new-instance v11, LC1/d;

    iget v3, v2, Lr1/t;->h:I

    invoke-direct {v11, v3}, LC1/d;-><init>(I)V

    sget-object v3, Lr1/D;->c:Lo0/p;

    iget-object v2, v2, Lr1/t;->i:LC1/s;

    invoke-static {v2, v3, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v12

    filled-new-array/range {v4 .. v12}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1

    :pswitch_6
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, Lr1/O;

    iget-object v1, v1, Lr1/O;->a:Ljava/lang/String;

    return-object v1

    :pswitch_7
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, Lr1/P;

    iget-object v1, v1, Lr1/P;->a:Ljava/lang/String;

    return-object v1

    :pswitch_8
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v2, p2

    check-cast v2, Lr1/l;

    iget-object v3, v2, Lr1/l;->a:Ljava/lang/String;

    sget-object v4, Lr1/C;->i:Lo0/p;

    iget-object v2, v2, Lr1/l;->b:Lr1/K;

    invoke-static {v2, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1

    :pswitch_9
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v2, p2

    check-cast v2, Lr1/e;

    iget-object v3, v2, Lr1/e;->a:Ljava/lang/Object;

    instance-of v4, v3, Lr1/t;

    if-eqz v4, :cond_0

    sget-object v3, Lr1/i;->I:Lr1/i;

    goto :goto_0

    :cond_0
    instance-of v4, v3, Lr1/E;

    if-eqz v4, :cond_1

    sget-object v3, Lr1/i;->J:Lr1/i;

    goto :goto_0

    :cond_1
    instance-of v4, v3, Lr1/P;

    if-eqz v4, :cond_2

    sget-object v3, Lr1/i;->K:Lr1/i;

    goto :goto_0

    :cond_2
    instance-of v4, v3, Lr1/O;

    if-eqz v4, :cond_3

    sget-object v3, Lr1/i;->L:Lr1/i;

    goto :goto_0

    :cond_3
    instance-of v4, v3, Lr1/m;

    if-eqz v4, :cond_4

    sget-object v3, Lr1/i;->M:Lr1/i;

    goto :goto_0

    :cond_4
    instance-of v4, v3, Lr1/l;

    if-eqz v4, :cond_5

    sget-object v3, Lr1/i;->N:Lr1/i;

    goto :goto_0

    :cond_5
    instance-of v3, v3, Lr1/G;

    if-eqz v3, :cond_6

    sget-object v3, Lr1/i;->O:Lr1/i;

    :goto_0
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    iget-object v5, v2, Lr1/e;->a:Ljava/lang/Object;

    packed-switch v4, :pswitch_data_1

    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :pswitch_a
    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.text.StringAnnotation"

    invoke-static {v5, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lr1/G;

    iget-object v1, v5, Lr1/G;->a:Ljava/lang/String;

    goto :goto_1

    :pswitch_b
    const-string v4, "null cannot be cast to non-null type androidx.compose.ui.text.LinkAnnotation.Clickable"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lr1/l;

    sget-object v4, Lr1/C;->f:Lo0/p;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :pswitch_c
    const-string v4, "null cannot be cast to non-null type androidx.compose.ui.text.LinkAnnotation.Url"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lr1/m;

    sget-object v4, Lr1/C;->e:Lo0/p;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :pswitch_d
    const-string v4, "null cannot be cast to non-null type androidx.compose.ui.text.UrlAnnotation"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lr1/O;

    sget-object v4, Lr1/C;->d:Lo0/p;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :pswitch_e
    const-string v4, "null cannot be cast to non-null type androidx.compose.ui.text.VerbatimTtsAnnotation"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lr1/P;

    sget-object v4, Lr1/C;->c:Lo0/p;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :pswitch_f
    const-string v4, "null cannot be cast to non-null type androidx.compose.ui.text.SpanStyle"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lr1/E;

    sget-object v4, Lr1/C;->h:Lo0/p;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :pswitch_10
    const-string v4, "null cannot be cast to non-null type androidx.compose.ui.text.ParagraphStyle"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lr1/t;

    sget-object v4, Lr1/C;->g:Lo0/p;

    invoke-static {v5, v4, v1}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v1

    :goto_1
    iget v4, v2, Lr1/e;->b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v2, Lr1/e;->c:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v2, v2, Lr1/e;->d:Ljava/lang/String;

    filled-new-array {v3, v1, v4, v5, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1

    :cond_6
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v1

    :pswitch_11
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, LC1/i;

    iget v2, v1, LC1/i;->a:F

    new-instance v3, LC1/f;

    invoke-direct {v3, v2}, LC1/f;-><init>(F)V

    new-instance v2, LC1/h;

    iget v1, v1, LC1/i;->b:I

    invoke-direct {v2, v1}, LC1/h;-><init>(I)V

    new-instance v1, LC1/g;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    filled-new-array {v3, v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    return-object v1

    :pswitch_12
    move-object/from16 v1, p1

    check-cast v1, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, Ly1/a;

    iget-object v1, v1, Ly1/a;->a:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_12
        :pswitch_11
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

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch
.end method
