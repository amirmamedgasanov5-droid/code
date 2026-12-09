.class public final Li4/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf3/b;
.implements LX3/d;
.implements LP3/S7;
.implements Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h3;
.implements Lv1/E;
.implements Lz/p;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Li4/b;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(LH1/G;)V
    .locals 0

    const/16 p1, 0xd

    iput p1, p0, Li4/b;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lq/p;)V
    .locals 1

    const/16 v0, 0x13

    iput v0, p0, Li4/b;->I:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    const-class v0, Lt/g;

    .line 5
    invoke-virtual {p1, v0}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object p1

    check-cast p1, Lt/g;

    return-void
.end method

.method public static final o(F[F[F)F
    .locals 7

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result v1

    invoke-static {p1, v0}, Ljava/util/Arrays;->binarySearch([FF)I

    move-result v2

    if-ltz v2, :cond_0

    aget p0, p2, v2

    mul-float/2addr v1, p0

    goto :goto_2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    neg-int v2, v2

    add-int/lit8 v3, v2, -0x1

    array-length v4, p1

    add-int/lit8 v4, v4, -0x1

    const/4 v5, 0x0

    if-lt v3, v4, :cond_2

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget v0, p1, v0

    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    aget p1, p2, p1

    cmpg-float p2, v0, v5

    if-nez p2, :cond_1

    goto :goto_3

    :cond_1
    div-float/2addr p1, v0

    mul-float v5, p1, p0

    goto :goto_3

    :cond_2
    const/4 p0, -0x1

    if-ne v3, p0, :cond_3

    const/4 p0, 0x0

    aget p1, p1, p0

    aget p0, p2, p0

    move p2, p1

    move p1, v5

    move v3, p1

    goto :goto_0

    :cond_3
    aget p0, p1, v3

    aget p1, p1, v2

    aget v3, p2, v3

    aget p2, p2, v2

    move v6, p1

    move p1, p0

    move p0, p2

    move p2, v6

    :goto_0
    cmpg-float v2, p1, p2

    if-nez v2, :cond_4

    move v0, v5

    goto :goto_1

    :cond_4
    sub-float/2addr v0, p1

    sub-float/2addr p2, p1

    div-float/2addr v0, p2

    :goto_1
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    sub-float/2addr p0, v3

    mul-float/2addr p0, p1

    add-float/2addr p0, v3

    mul-float/2addr v1, p0

    :goto_2
    move v5, v1

    :goto_3
    return v5
.end method

.method public static p(Ljava/lang/String;Lv1/y;I)Landroid/graphics/Typeface;
    .locals 2

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lv1/u;->a(II)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lv1/y;->M:Lv1/y;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object p0

    :cond_1
    if-nez p0, :cond_2

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_2
    invoke-static {p0, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    :goto_0
    iget p1, p1, Lv1/y;->I:I

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lv1/u;->a(II)Z

    move-result p2

    invoke-static {p0, p1, p2}, Lq0/k;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public static q()LF0/h;
    .locals 1

    sget-object v0, LF0/q;->b:LB/d;

    invoke-virtual {v0}, LB/d;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LF0/h;

    return-object v0
.end method

.method public static r(LF0/h;)LF0/h;
    .locals 6

    instance-of v0, p0, LF0/I;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, LF0/I;

    iget-wide v2, v0, LF0/I;->t:J

    invoke-static {}, LD0/m;->b()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    iput-object v1, v0, LF0/I;->r:LK4/c;

    goto :goto_0

    :cond_0
    instance-of v0, p0, LF0/J;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, LF0/J;

    iget-wide v2, v0, LF0/J;->i:J

    invoke-static {}, LD0/m;->b()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    iput-object v1, v0, LF0/J;->h:LK4/c;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    invoke-static {p0, v1, v0}, LF0/q;->h(LF0/h;LK4/c;Z)LF0/h;

    move-result-object p0

    invoke-virtual {p0}, LF0/h;->j()LF0/h;

    :goto_0
    return-object p0
.end method

.method public static s(LK4/c;LK4/a;)Ljava/lang/Object;
    .locals 8

    if-nez p0, :cond_0

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v0, LF0/q;->b:LB/d;

    invoke-virtual {v0}, LB/d;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LF0/h;

    instance-of v1, v0, LF0/I;

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, LF0/I;

    iget-wide v2, v1, LF0/I;->t:J

    invoke-static {}, LD0/m;->b()J

    move-result-wide v6

    cmp-long v2, v2, v6

    if-nez v2, :cond_1

    iget-object v2, v1, LF0/I;->r:LK4/c;

    iget-object v3, v1, LF0/I;->s:LK4/c;

    :try_start_0
    move-object v4, v0

    check-cast v4, LF0/I;

    const/4 v6, 0x1

    invoke-static {p0, v2, v6}, LF0/q;->l(LK4/c;LK4/c;Z)LK4/c;

    move-result-object p0

    iput-object p0, v4, LF0/I;->r:LK4/c;

    check-cast v0, LF0/I;

    invoke-static {v5, v3}, LF0/q;->b(LK4/c;LK4/c;)LK4/c;

    move-result-object p0

    iput-object p0, v0, LF0/I;->s:LK4/c;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-object v2, v1, LF0/I;->r:LK4/c;

    iput-object v3, v1, LF0/I;->s:LK4/c;

    return-object p0

    :catchall_0
    move-exception p0

    iput-object v2, v1, LF0/I;->r:LK4/c;

    iput-object v3, v1, LF0/I;->s:LK4/c;

    throw p0

    :cond_1
    if-eqz v0, :cond_4

    instance-of v1, v0, LF0/d;

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    if-nez p0, :cond_3

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-virtual {v0, p0}, LF0/h;->u(LK4/c;)LF0/h;

    move-result-object p0

    goto :goto_3

    :cond_4
    :goto_0
    new-instance v1, LF0/I;

    instance-of v2, v0, LF0/d;

    if-eqz v2, :cond_5

    check-cast v0, LF0/d;

    :goto_1
    move-object v3, v0

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    goto :goto_1

    :goto_2
    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v2, v1

    move-object v4, p0

    invoke-direct/range {v2 .. v7}, LF0/I;-><init>(LF0/d;LK4/c;LK4/c;ZZ)V

    move-object p0, v1

    :goto_3
    :try_start_1
    invoke-virtual {p0}, LF0/h;->j()LF0/h;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-static {v0}, LF0/h;->q(LF0/h;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    invoke-virtual {p0}, LF0/h;->c()V

    return-object p1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-static {v0}, LF0/h;->q(LF0/h;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    invoke-virtual {p0}, LF0/h;->c()V

    throw p1
.end method

.method public static t(LF0/h;LF0/h;LK4/c;)V
    .locals 1

    if-ne p0, p1, :cond_2

    instance-of p1, p0, LF0/I;

    if-eqz p1, :cond_0

    check-cast p0, LF0/I;

    iput-object p2, p0, LF0/I;->r:LK4/c;

    goto :goto_0

    :cond_0
    instance-of p1, p0, LF0/J;

    if-eqz p1, :cond_1

    check-cast p0, LF0/J;

    iput-object p2, p0, LF0/J;->h:LK4/c;

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Non-transparent snapshot was reused: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, LF0/h;->q(LF0/h;)V

    invoke-virtual {p1}, LF0/h;->c()V

    :goto_0
    return-void
.end method


# virtual methods
.method public a(ILv1/y;)Landroid/graphics/Typeface;
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0, p2, p1}, Li4/b;->p(Ljava/lang/String;Lv1/y;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method public b()Lz/A;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public c()Landroid/graphics/Rect;
    .locals 1

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    return-object v0
.end method

.method public d(I)V
    .locals 0

    return-void
.end method

.method public e(I)LW3/a;
    .locals 0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, LC/h;->c(Ljava/lang/Object;)LC/j;

    move-result-object p1

    return-object p1
.end method

.method public f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, Li4/b;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lm4/c;

    iget-object p1, p1, Li4/e;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    return-object p1

    :pswitch_0
    check-cast p1, LP3/j8;

    new-instance v6, Lm4/a;

    iget-object v1, p1, LP3/j8;->I:Ljava/lang/String;

    const-string v4, ""

    const/4 v5, 0x0

    iget-object v2, p1, LP3/j8;->J:Landroid/graphics/Rect;

    iget-object v3, p1, LP3/j8;->K:Ljava/util/ArrayList;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Li4/e;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Landroid/graphics/Matrix;)V

    return-object v6

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_0
    .end packed-switch
.end method

.method public g(Lz/W;)V
    .locals 0

    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 2

    new-instance v0, LB/h;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-direct {v0, v1}, LB/h;-><init>(Ljava/util/concurrent/ExecutorService;)V

    return-object v0
.end method

.method public h(LX3/t;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Li4/b;->I:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lo4/g;

    const-class v1, Li4/g;

    invoke-virtual {p1, v1}, LX3/t;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Li4/g;

    invoke-direct {v0, p1}, Lo4/g;-><init>(Li4/g;)V

    return-object v0

    :pswitch_0
    new-instance v0, Lh4/b;

    const-class v1, Lg4/a;

    invoke-virtual {p1, v1}, LX3/t;->b(Ljava/lang/Class;)Ld4/a;

    move-result-object p1

    invoke-direct {v0, p1}, Lh4/b;-><init>(Ld4/a;)V

    return-object v0

    :pswitch_1
    new-instance v0, Li4/d;

    const-class v1, Li4/h;

    invoke-virtual {p1, v1}, LX3/t;->b(Ljava/lang/Class;)Ld4/a;

    move-result-object p1

    invoke-direct {v0, p1}, Li4/d;-><init>(Ld4/a;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public i(Lv1/A;Lv1/y;I)Landroid/graphics/Typeface;
    .locals 0

    iget-object p1, p1, Lv1/A;->L:Ljava/lang/String;

    invoke-static {p1, p2, p3}, Li4/b;->p(Ljava/lang/String;Lv1/y;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method public j(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a4;

    iget-object p1, p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/a4;->I:Ljava/lang/String;

    return-object p1
.end method

.method public k(Ljava/util/ArrayList;II)LW3/a;
    .locals 0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, LC/h;->c(Ljava/lang/Object;)LC/j;

    move-result-object p1

    return-object p1
.end method

.method public l()V
    .locals 0

    return-void
.end method

.method public m(Lo4/h;)LW3/a;
    .locals 1

    new-instance p1, LN3/v;

    const/16 v0, 0x15

    invoke-direct {p1, v0}, LN3/v;-><init>(I)V

    invoke-static {p1}, LC/h;->c(Ljava/lang/Object;)LC/j;

    move-result-object p1

    return-object p1
.end method

.method public n(Lz/A;)V
    .locals 0

    return-void
.end method
