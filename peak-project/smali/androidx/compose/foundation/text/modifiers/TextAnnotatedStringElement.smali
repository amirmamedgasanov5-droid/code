.class public final Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:Lr1/g;

.field public final b:Lr1/N;

.field public final c:Lv1/m;

.field public final d:LK4/c;

.field public final e:I

.field public final f:Z

.field public final g:I

.field public final h:I

.field public final i:LO0/v;


# direct methods
.method public constructor <init>(Lr1/g;Lr1/N;Lv1/m;LK4/c;IZIILO0/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->a:Lr1/g;

    iput-object p2, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->b:Lr1/N;

    iput-object p3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->c:Lv1/m;

    iput-object p4, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->d:LK4/c;

    iput p5, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->e:I

    iput-boolean p6, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->f:Z

    iput p7, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->g:I

    iput p8, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->h:I

    iput-object p9, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->i:LO0/v;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 3

    new-instance v0, Lp0/h;

    iget-object v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->a:Lr1/g;

    invoke-direct {v0}, LH0/p;-><init>()V

    iput-object v1, v0, Lp0/h;->W:Lr1/g;

    iget-object v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->b:Lr1/N;

    iput-object v1, v0, Lp0/h;->X:Lr1/N;

    iget-object v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->c:Lv1/m;

    iput-object v1, v0, Lp0/h;->Y:Lv1/m;

    iget-object v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->d:LK4/c;

    iput-object v1, v0, Lp0/h;->Z:LK4/c;

    iget v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->e:I

    iput v1, v0, Lp0/h;->a0:I

    iget-boolean v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->f:Z

    iput-boolean v1, v0, Lp0/h;->b0:Z

    iget v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->g:I

    iput v1, v0, Lp0/h;->c0:I

    iget v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->h:I

    iput v1, v0, Lp0/h;->d0:I

    const/4 v1, 0x0

    iput-object v1, v0, Lp0/h;->e0:Ljava/util/List;

    iput-object v1, v0, Lp0/h;->f0:LK4/c;

    iget-object v2, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->i:LO0/v;

    iput-object v2, v0, Lp0/h;->g0:LO0/v;

    iput-object v1, v0, Lp0/h;->h0:LK4/c;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;

    iget-object v1, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->i:LO0/v;

    iget-object v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->i:LO0/v;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->a:Lr1/g;

    iget-object v3, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->a:Lr1/g;

    invoke-virtual {v1, v3}, Lr1/g;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->b:Lr1/N;

    iget-object v3, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->b:Lr1/N;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    const/4 v1, 0x0

    invoke-static {v1, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->c:Lv1/m;

    iget-object v4, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->c:Lv1/m;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->d:LK4/c;

    iget-object v4, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->d:LK4/c;

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->e:I

    iget v4, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->e:I

    invoke-static {v3, v4}, LO3/u;->a(II)Z

    move-result v3

    if-nez v3, :cond_8

    return v2

    :cond_8
    iget-boolean v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->f:Z

    iget-boolean v4, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->f:Z

    if-eq v3, v4, :cond_9

    return v2

    :cond_9
    iget v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->g:I

    iget v4, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->g:I

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->h:I

    iget p1, p1, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->h:I

    if-eq v3, p1, :cond_b

    return v2

    :cond_b
    invoke-static {v1, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    return v2

    :cond_c
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Lp0/h;

    iget-object v2, v1, Lp0/h;->g0:LO0/v;

    iget-object v3, v0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->i:LO0/v;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iput-object v3, v1, Lp0/h;->g0:LO0/v;

    iget-object v3, v0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->b:Lr1/N;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    iget-object v2, v1, Lp0/h;->X:Lr1/N;

    if-eq v3, v2, :cond_0

    iget-object v6, v3, Lr1/N;->a:Lr1/E;

    iget-object v2, v2, Lr1/N;->a:Lr1/E;

    invoke-virtual {v6, v2}, Lr1/E;->b(Lr1/E;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    move v2, v4

    goto :goto_1

    :cond_1
    move v2, v5

    :goto_1
    iget-object v6, v0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->a:Lr1/g;

    iget-object v7, v1, Lp0/h;->W:Lr1/g;

    iget-object v7, v7, Lr1/g;->J:Ljava/lang/String;

    iget-object v8, v6, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    iget-object v8, v1, Lp0/h;->W:Lr1/g;

    iget-object v8, v8, Lr1/g;->I:Ljava/util/List;

    iget-object v9, v6, Lr1/g;->I:Ljava/util/List;

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v7, :cond_3

    if-nez v8, :cond_2

    goto :goto_2

    :cond_2
    move v8, v4

    goto :goto_3

    :cond_3
    :goto_2
    move v8, v5

    :goto_3
    if-eqz v8, :cond_4

    iput-object v6, v1, Lp0/h;->W:Lr1/g;

    :cond_4
    const/4 v6, 0x0

    if-nez v7, :cond_5

    iput-object v6, v1, Lp0/h;->l0:Lp0/g;

    :cond_5
    iget-object v7, v1, Lp0/h;->X:Lr1/N;

    invoke-virtual {v7, v3}, Lr1/N;->c(Lr1/N;)Z

    move-result v7

    xor-int/2addr v7, v5

    iput-object v3, v1, Lp0/h;->X:Lr1/N;

    iget-object v3, v1, Lp0/h;->e0:Ljava/util/List;

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    iput-object v6, v1, Lp0/h;->e0:Ljava/util/List;

    move v7, v5

    :cond_6
    iget v3, v1, Lp0/h;->d0:I

    iget v9, v0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->h:I

    if-eq v3, v9, :cond_7

    iput v9, v1, Lp0/h;->d0:I

    move v7, v5

    :cond_7
    iget v3, v1, Lp0/h;->c0:I

    iget v9, v0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->g:I

    if-eq v3, v9, :cond_8

    iput v9, v1, Lp0/h;->c0:I

    move v7, v5

    :cond_8
    iget-boolean v3, v1, Lp0/h;->b0:Z

    iget-boolean v9, v0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->f:Z

    if-eq v3, v9, :cond_9

    iput-boolean v9, v1, Lp0/h;->b0:Z

    move v7, v5

    :cond_9
    iget-object v3, v1, Lp0/h;->Y:Lv1/m;

    iget-object v9, v0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->c:Lv1/m;

    invoke-static {v3, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    iput-object v9, v1, Lp0/h;->Y:Lv1/m;

    move v7, v5

    :cond_a
    iget v3, v1, Lp0/h;->a0:I

    iget v9, v0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->e:I

    invoke-static {v3, v9}, LO3/u;->a(II)Z

    move-result v3

    if-nez v3, :cond_b

    iput v9, v1, Lp0/h;->a0:I

    move v7, v5

    :cond_b
    invoke-static {v6, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    move v7, v5

    :cond_c
    iget-object v3, v1, Lp0/h;->Z:LK4/c;

    iget-object v9, v0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->d:LK4/c;

    if-eq v3, v9, :cond_d

    iput-object v9, v1, Lp0/h;->Z:LK4/c;

    move v4, v5

    :cond_d
    iget-object v3, v1, Lp0/h;->f0:LK4/c;

    if-eqz v3, :cond_e

    iput-object v6, v1, Lp0/h;->f0:LK4/c;

    move v4, v5

    :cond_e
    invoke-static {v6, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    move v4, v5

    :cond_f
    iget-object v3, v1, Lp0/h;->h0:LK4/c;

    if-eqz v3, :cond_10

    iput-object v6, v1, Lp0/h;->h0:LK4/c;

    goto :goto_4

    :cond_10
    move v5, v4

    :goto_4
    if-nez v8, :cond_11

    if-nez v7, :cond_11

    if-eqz v5, :cond_13

    :cond_11
    invoke-virtual {v1}, Lp0/h;->k1()Lp0/d;

    move-result-object v3

    iget-object v4, v1, Lp0/h;->W:Lr1/g;

    iget-object v9, v1, Lp0/h;->X:Lr1/N;

    iget-object v10, v1, Lp0/h;->Y:Lv1/m;

    iget v11, v1, Lp0/h;->a0:I

    iget-boolean v12, v1, Lp0/h;->b0:Z

    iget v13, v1, Lp0/h;->c0:I

    iget v14, v1, Lp0/h;->d0:I

    iget-object v15, v1, Lp0/h;->e0:Ljava/util/List;

    iput-object v4, v3, Lp0/d;->a:Lr1/g;

    iget-object v4, v3, Lp0/d;->k:Lr1/N;

    invoke-virtual {v9, v4}, Lr1/N;->c(Lr1/N;)Z

    move-result v4

    iput-object v9, v3, Lp0/d;->k:Lr1/N;

    const/16 v16, 0x2

    if-nez v4, :cond_12

    move-object v4, v10

    iget-wide v9, v3, Lp0/d;->q:J

    shl-long v9, v9, v16

    iput-wide v9, v3, Lp0/d;->q:J

    iput-object v6, v3, Lp0/d;->l:LK/d;

    iput-object v6, v3, Lp0/d;->n:Lr1/J;

    const/4 v9, -0x1

    iput v9, v3, Lp0/d;->p:I

    iput v9, v3, Lp0/d;->o:I

    goto :goto_5

    :cond_12
    move-object v4, v10

    :goto_5
    iput-object v4, v3, Lp0/d;->b:Lv1/m;

    iput v11, v3, Lp0/d;->c:I

    iput-boolean v12, v3, Lp0/d;->d:Z

    iput v13, v3, Lp0/d;->e:I

    iput v14, v3, Lp0/d;->f:I

    iput-object v15, v3, Lp0/d;->g:Ljava/util/List;

    iget-wide v9, v3, Lp0/d;->q:J

    shl-long v9, v9, v16

    const-wide/16 v11, 0x2

    or-long/2addr v9, v11

    iput-wide v9, v3, Lp0/d;->q:J

    iput-object v6, v3, Lp0/d;->l:LK/d;

    iput-object v6, v3, Lp0/d;->n:Lr1/J;

    const/4 v4, -0x1

    iput v4, v3, Lp0/d;->p:I

    iput v4, v3, Lp0/d;->o:I

    :cond_13
    iget-boolean v3, v1, LH0/p;->V:Z

    if-nez v3, :cond_14

    goto :goto_6

    :cond_14
    if-nez v8, :cond_15

    if-eqz v2, :cond_16

    iget-object v3, v1, Lp0/h;->k0:Lp0/f;

    if-eqz v3, :cond_16

    :cond_15
    invoke-static {v1}, Lg1/f;->o(Lg1/B0;)V

    :cond_16
    if-nez v8, :cond_17

    if-nez v7, :cond_17

    if-eqz v5, :cond_18

    :cond_17
    invoke-static {v1}, Lg1/f;->n(Lg1/z;)V

    invoke-static {v1}, Lg1/f;->m(Lg1/p;)V

    :cond_18
    if-eqz v2, :cond_19

    invoke-static {v1}, Lg1/f;->m(Lg1/p;)V

    :cond_19
    :goto_6
    return-void
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->a:Lr1/g;

    invoke-virtual {v0}, Lr1/g;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-object v2, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->b:Lr1/N;

    invoke-virtual {v2}, Lr1/N;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    iget-object v0, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->c:Lv1/m;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->d:LK4/c;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    add-int/2addr v0, v3

    mul-int/2addr v0, v1

    iget v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->e:I

    invoke-static {v3, v0, v1}, LA/f;->b(III)I

    move-result v0

    iget-boolean v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->f:Z

    invoke-static {v0, v1, v3}, LA/f;->d(IIZ)I

    move-result v0

    iget v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->g:I

    add-int/2addr v0, v3

    mul-int/2addr v0, v1

    iget v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->h:I

    add-int/2addr v0, v3

    const v3, 0xe1781

    mul-int/2addr v0, v3

    iget-object v3, p0, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;->i:LO0/v;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :cond_1
    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    return v0
.end method
