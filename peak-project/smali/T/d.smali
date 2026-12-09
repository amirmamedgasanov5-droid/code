.class public final synthetic LT/d;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 7

    .line 1
    iput p7, p0, LT/d;->I:I

    move-object v0, p0

    move v1, p1

    move v2, p6

    move-object v3, p3

    move-object v4, p2

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/h;-><init>(IILjava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(LJ2/g;)V
    .locals 8

    const/4 v0, 0x2

    iput v0, p0, LT/d;->I:I

    .line 2
    const-string v7, "bodyKgAt(J)F"

    const/4 v3, 0x0

    const/4 v2, 0x1

    const-class v4, LJ2/g;

    const-string v6, "bodyKgAt"

    move-object v1, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v7}, Lkotlin/jvm/internal/h;-><init>(IILjava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, LT/d;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LK4/c;

    iget-object v2, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v2, Lh0/a;

    iget-object v2, v2, Lh0/a;->b:LO/H;

    invoke-virtual {v2, v1}, LO/H;->a(Ljava/lang/Object;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LN0/b;

    iget-wide v1, v1, LN0/b;->a:J

    iget-object v3, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v3, Ll0/f;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lm0/g;->a:Lv0/B;

    invoke-static {v3, v4}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm0/f;

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v5, Ll0/d;

    invoke-direct {v5, v3, v1, v2}, Ll0/d;-><init>(Ll0/f;J)V

    invoke-virtual {v3}, LH0/p;->Y0()LU4/w;

    move-result-object v1

    new-instance v2, Ll0/e;

    const/4 v6, 0x0

    invoke-direct {v2, v3, v4, v5, v6}, Ll0/e;-><init>(Ll0/f;Lm0/f;Ll0/d;LB4/d;)V

    const/4 v3, 0x3

    invoke-static {v1, v6, v6, v2, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :goto_0
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, LY0/b;

    iget-object v1, v1, LY0/b;->a:Landroid/view/KeyEvent;

    iget-object v2, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v2, Lf0/k0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_5

    invoke-virtual {v1}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, v2, Lf0/k0;->i:Lf0/D;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v6

    const/high16 v7, -0x80000000

    and-int/2addr v7, v6

    if-eqz v7, :cond_1

    const v7, 0x7fffffff

    and-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v3, Lf0/D;->a:Ljava/lang/Integer;

    move-object v3, v4

    goto :goto_1

    :cond_1
    iget-object v7, v3, Lf0/D;->a:Ljava/lang/Integer;

    if-eqz v7, :cond_4

    iput-object v4, v3, Lf0/D;->a:Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3, v6}, Landroid/view/KeyCharacterMap;->getDeadChar(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    if-nez v3, :cond_2

    move-object v7, v4

    :cond_2
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :cond_3
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_1

    :cond_4
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :goto_1
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lw1/a;

    invoke-direct {v6, v5, v3}, Lw1/a;-><init>(ILjava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v6, v4

    :goto_2
    iget-object v3, v2, Lf0/k0;->f:Lq0/f0;

    iget-boolean v7, v2, Lf0/k0;->d:Z

    const/4 v8, 0x0

    if-eqz v6, :cond_7

    if-eqz v7, :cond_6

    invoke-static {v6}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v2, v1}, Lf0/k0;->a(Ljava/util/List;)V

    iput-object v4, v3, Lq0/f0;->a:Ljava/lang/Float;

    goto :goto_3

    :cond_6
    move v5, v8

    :goto_3
    move v8, v5

    goto :goto_4

    :cond_7
    invoke-static {v1}, LY0/c;->b(Landroid/view/KeyEvent;)I

    move-result v4

    const/4 v6, 0x2

    invoke-static {v4, v6}, LO3/i4;->a(II)Z

    move-result v4

    if-nez v4, :cond_8

    goto :goto_4

    :cond_8
    iget-object v4, v2, Lf0/k0;->j:Lf0/K;

    invoke-interface {v4, v1}, Lf0/K;->a(Landroid/view/KeyEvent;)Lf0/J;

    move-result-object v1

    if-eqz v1, :cond_d

    iget-boolean v4, v1, Lf0/J;->I:Z

    if-eqz v4, :cond_9

    if-nez v7, :cond_9

    goto :goto_4

    :cond_9
    new-instance v4, Lkotlin/jvm/internal/q;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-boolean v5, v4, Lkotlin/jvm/internal/q;->I:Z

    new-instance v6, LE0/f;

    const/16 v7, 0xd

    invoke-direct {v6, v1, v2, v4, v7}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v1, Lq0/N;

    iget-object v7, v2, Lf0/k0;->a:Lf0/T;

    invoke-virtual {v7}, Lf0/T;->d()Lf0/v0;

    move-result-object v7

    iget-object v8, v2, Lf0/k0;->c:Lw1/u;

    iget-object v9, v2, Lf0/k0;->g:LV1/g;

    invoke-direct {v1, v8, v9, v7, v3}, Lq0/N;-><init>(Lw1/u;LV1/g;Lf0/v0;Lq0/f0;)V

    invoke-virtual {v6, v1}, LE0/f;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v6, v1, Lq0/N;->f:J

    iget-wide v9, v8, Lw1/u;->b:J

    invoke-static {v6, v7, v9, v10}, Lr1/M;->b(JJ)Z

    move-result v3

    if-eqz v3, :cond_a

    iget-object v3, v1, Lq0/N;->g:Lr1/g;

    iget-object v6, v8, Lw1/u;->a:Lr1/g;

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    :cond_a
    iget-wide v6, v1, Lq0/N;->f:J

    iget-object v1, v1, Lq0/N;->g:Lr1/g;

    const/4 v3, 0x4

    invoke-static {v8, v1, v6, v7, v3}, Lw1/u;->a(Lw1/u;Lr1/g;JI)Lw1/u;

    move-result-object v1

    iget-object v3, v2, Lf0/k0;->k:LK4/c;

    invoke-interface {v3, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    iget-object v1, v2, Lf0/k0;->h:Lf0/w0;

    if-eqz v1, :cond_c

    iput-boolean v5, v1, Lf0/w0;->f:Z

    :cond_c
    iget-boolean v8, v4, Lkotlin/jvm/internal/q;->I:Z

    :cond_d
    :goto_4
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    iget-object v3, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v3, LJ2/g;

    invoke-virtual {v3, v1, v2}, LJ2/g;->a(J)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    return-object v1

    :pswitch_3
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget-object v2, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v2, LJ2/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    float-to-int v2, v1

    int-to-float v3, v2

    cmpg-float v3, v1, v3

    if-nez v3, :cond_e

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_e
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v3, "%.1f"

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_5
    return-object v1

    :pswitch_4
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Throwable;

    iget-object v2, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v2, LU4/W;

    invoke-interface {v2, v1}, LU4/W;->c(Ljava/lang/Throwable;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_5
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    iget-object v3, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v3, LJ2/g;

    invoke-virtual {v3, v1, v2}, LJ2/g;->a(J)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    return-object v1

    :pswitch_6
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    iget-object v3, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v3, LJ2/g;

    invoke-virtual {v3, v1, v2}, LJ2/g;->a(J)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    return-object v1

    :pswitch_7
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v2, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v2, LT/B;

    if-eqz v1, :cond_f

    invoke-virtual {v2}, LT/B;->q1()V

    goto :goto_8

    :cond_f
    iget-object v1, v2, LT/B;->Y:LW/i;

    iget-object v3, v2, LT/B;->k0:LO/B;

    if-eqz v1, :cond_13

    iget-object v1, v3, LO/B;->c:[Ljava/lang/Object;

    iget-object v4, v3, LO/B;->a:[J

    array-length v5, v4

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_13

    const/4 v7, 0x0

    :goto_6
    aget-wide v8, v4, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_12

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    const/4 v12, 0x0

    :goto_7
    if-ge v12, v10, :cond_11

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_10

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v13, v1, v13

    check-cast v13, LW/k;

    invoke-virtual {v2}, LH0/p;->Y0()LU4/w;

    move-result-object v14

    new-instance v15, LT/j;

    const/4 v6, 0x0

    invoke-direct {v15, v2, v13, v6}, LT/j;-><init>(LT/B;LW/k;LB4/d;)V

    const/4 v13, 0x3

    invoke-static {v14, v6, v6, v15, v13}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_10
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    :cond_11
    if-ne v10, v11, :cond_13

    :cond_12
    if-eq v7, v5, :cond_13

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_13
    invoke-virtual {v3}, LO/B;->a()V

    :goto_8
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
