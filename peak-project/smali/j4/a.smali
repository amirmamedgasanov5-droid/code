.class public Lj4/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LE3/c;
.implements LB4/h;
.implements LX3/d;
.implements Lf3/b;
.implements Ll3/a;
.implements LP3/S7;
.implements Lv1/E;


# static fields
.field public static J:Lj4/a;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lj4/a;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Landroidx/lifecycle/d0;Landroidx/lifecycle/P;I)Landroidx/lifecycle/b0;
    .locals 1

    and-int/lit8 p2, p2, 0x2

    const-string v0, "owner"

    if-eqz p2, :cond_1

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p0, Landroidx/lifecycle/k;

    if-eqz p1, :cond_0

    move-object p1, p0

    check-cast p1, Landroidx/lifecycle/k;

    invoke-interface {p1}, Landroidx/lifecycle/k;->h()Landroidx/lifecycle/Y;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lu2/a;->a:Lu2/a;

    :cond_1
    :goto_0
    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p2, p0, Landroidx/lifecycle/k;

    if-eqz p2, :cond_2

    move-object p2, p0

    check-cast p2, Landroidx/lifecycle/k;

    invoke-interface {p2}, Landroidx/lifecycle/k;->a()Ls2/c;

    move-result-object p2

    goto :goto_1

    :cond_2
    sget-object p2, Ls2/a;->b:Ls2/a;

    :goto_1
    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "factory"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extras"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroidx/lifecycle/b0;

    invoke-interface {p0}, Landroidx/lifecycle/d0;->f()Landroidx/lifecycle/c0;

    move-result-object p0

    invoke-direct {v0, p0, p1, p2}, Landroidx/lifecycle/b0;-><init>(Landroidx/lifecycle/c0;Landroidx/lifecycle/Y;Ls2/b;)V

    return-object v0
.end method

.method public static c(Ljava/lang/String;Lv1/y;I)Landroid/graphics/Typeface;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lv1/u;->a(II)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lv1/y;->M:Lv1/y;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object p0

    :cond_1
    invoke-static {p2, p1}, LP3/L4;->a(ILv1/y;)I

    move-result p1

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    goto :goto_1

    :cond_3
    :goto_0
    invoke-static {p1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object p0

    :goto_1
    return-object p0
.end method


# virtual methods
.method public a(ILv1/y;)Landroid/graphics/Typeface;
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0, p2, p1}, Lj4/a;->c(Ljava/lang/String;Lv1/y;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method public d()J
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public e(Landroid/content/Context;Ljava/lang/String;)I
    .locals 0

    invoke-static {p1, p2}, LE3/f;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, Lj4/a;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LP3/O3;

    iget-object v0, p1, LP3/O3;->J:LP3/I0;

    invoke-static {v0}, Lo4/c;->b(LP3/I0;)Ljava/util/List;

    move-result-object v4

    new-instance v0, Lm4/b;

    iget-object v1, p1, LP3/O3;->M:Ljava/lang/String;

    invoke-static {v1}, LO3/x3;->b(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v1, ""

    :cond_0
    move-object v2, v1

    invoke-static {v4}, Lo4/c;->a(Ljava/util/List;)Landroid/graphics/Rect;

    move-result-object v3

    iget-object v1, p1, LP3/O3;->O:Ljava/lang/String;

    invoke-static {v1}, LO3/x3;->b(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v1, "und"

    :cond_1
    move-object v5, v1

    iget-object v1, p1, LP3/O3;->I:[LP3/H6;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v6, Lg4/a;

    const/16 v7, 0x11

    invoke-direct {v6, v7}, Lg4/a;-><init>(I)V

    invoke-static {v1, v6}, LO3/s3;->a(Ljava/util/List;LP3/S7;)Ljava/util/AbstractList;

    iget-object p1, p1, LP3/O3;->J:LP3/I0;

    iget p1, p1, LP3/I0;->M:F

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Li4/e;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Landroid/graphics/Matrix;)V

    return-object v0

    :pswitch_0
    check-cast p1, LP3/f8;

    new-instance v6, Lm4/a;

    iget-object v1, p1, LP3/f8;->I:Ljava/lang/String;

    iget-object v2, p1, LP3/f8;->J:Landroid/graphics/Rect;

    const/4 v5, 0x0

    iget-object v3, p1, LP3/f8;->K:Ljava/util/ArrayList;

    iget-object v4, p1, LP3/f8;->L:Ljava/lang/String;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Li4/e;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Landroid/graphics/Matrix;)V

    iget-object p1, p1, LP3/f8;->O:Ljava/util/ArrayList;

    if-nez p1, :cond_2

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :cond_2
    new-instance v0, Li4/b;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Li4/b;-><init>(I)V

    invoke-static {p1, v0}, LO3/s3;->a(Ljava/util/List;LP3/S7;)Ljava/util/AbstractList;

    return-object v6

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_0
    .end packed-switch
.end method

.method public g(Landroid/content/Context;Ljava/lang/String;Z)I
    .locals 0

    invoke-static {p1, p2, p3}, LE3/f;->d(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public get()Ljava/lang/Object;
    .locals 16

    new-instance v0, LN3/v;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sget-object v2, La3/c;->I:La3/c;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v8

    const-string v9, "Null flags"

    if-eqz v8, :cond_4

    new-instance v10, Li3/c;

    const-wide/16 v4, 0x7530

    const-wide/32 v6, 0x5265c00

    move-object v3, v10

    invoke-direct/range {v3 .. v8}, Li3/c;-><init>(JJLjava/util/Set;)V

    invoke-virtual {v1, v2, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, La3/c;->K:La3/c;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v8

    if-eqz v8, :cond_3

    new-instance v10, Li3/c;

    const-wide/16 v4, 0x3e8

    const-wide/32 v6, 0x5265c00

    move-object v3, v10

    invoke-direct/range {v3 .. v8}, Li3/c;-><init>(JJLjava/util/Set;)V

    invoke-virtual {v1, v2, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, La3/c;->J:La3/c;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    if-eqz v3, :cond_2

    sget-object v3, Li3/e;->I:Li3/e;

    sget-object v4, Li3/e;->J:Li3/e;

    filled-new-array {v3, v4}, [Li3/e;

    move-result-object v3

    new-instance v4, Ljava/util/HashSet;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v15

    if-eqz v15, :cond_1

    new-instance v3, Li3/c;

    const-wide/32 v11, 0x5265c00

    const-wide/32 v13, 0x5265c00

    move-object v10, v3

    invoke-direct/range {v10 .. v15}, Li3/c;-><init>(JJLjava/util/Set;)V

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-static {}, La3/c;->values()[La3/c;

    move-result-object v3

    array-length v3, v3

    if-lt v2, v3, :cond_0

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Li3/b;

    invoke-direct {v2, v0, v1}, Li3/b;-><init>(Ll3/a;Ljava/util/HashMap;)V

    return-object v2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not all priorities have been configured"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v9}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v9}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v9}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0, v9}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public h(LX3/t;)Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lj4/a;->I:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lo4/f;

    const-class v1, Lo4/g;

    invoke-virtual {p1, v1}, LX3/t;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo4/g;

    const-class v2, Li4/d;

    invoke-virtual {p1, v2}, LX3/t;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Li4/d;

    invoke-direct {v0, v1, p1}, Lo4/f;-><init>(Lo4/g;Li4/d;)V

    return-object v0

    :pswitch_0
    new-instance p1, Li4/a;

    invoke-direct {p1}, Li4/a;-><init>()V

    new-instance v0, Li2/l;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Li2/l;-><init>(I)V

    iget-object v1, p1, Li4/a;->a:Ljava/lang/ref/ReferenceQueue;

    new-instance v2, Li4/k;

    iget-object v3, p1, Li4/a;->b:Ljava/util/Set;

    invoke-direct {v2, p1, v1, v3, v0}, Li4/k;-><init>(Li4/a;Ljava/lang/ref/ReferenceQueue;Ljava/util/Set;Li2/l;)V

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    new-instance v0, LC/g;

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2, v3}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v1, Ljava/lang/Thread;

    const-string v2, "MlKitCleaner"

    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-object p1

    :pswitch_1
    new-instance v0, Lj4/a;

    const-class v1, Li4/g;

    invoke-virtual {p1, v1}, LX3/t;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Li4/g;

    const/4 p1, 0x0

    invoke-direct {v0, p1}, Lj4/a;-><init>(I)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public i(Lv1/A;Lv1/y;I)Landroid/graphics/Typeface;
    .locals 4

    iget-object v0, p1, Lv1/A;->L:Ljava/lang/String;

    iget v1, p2, Lv1/y;->I:I

    div-int/lit8 v1, v1, 0x64

    const/4 v2, 0x2

    if-ltz v1, :cond_0

    if-ge v1, v2, :cond_0

    const-string v1, "-thin"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v3, 0x4

    if-gt v2, v1, :cond_1

    if-ge v1, v3, :cond_1

    const-string v1, "-light"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    if-ne v1, v3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x5

    if-ne v1, v2, :cond_3

    const-string v1, "-medium"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    const/4 v2, 0x6

    const/16 v3, 0x8

    if-gt v2, v1, :cond_4

    if-ge v1, v3, :cond_4

    goto :goto_0

    :cond_4
    if-gt v3, v1, :cond_5

    const/16 v2, 0xb

    if-ge v1, v2, :cond_5

    const-string v1, "-black"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_5
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_6

    goto :goto_1

    :cond_6
    invoke-static {v0, p2, p3}, Lj4/a;->c(Ljava/lang/String;Lv1/y;I)Landroid/graphics/Typeface;

    move-result-object v0

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p3, p2}, LP3/L4;->a(ILv1/y;)I

    move-result v3

    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    invoke-static {v2, p2, p3}, Lj4/a;->c(Ljava/lang/String;Lv1/y;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    move-object v2, v0

    :cond_7
    :goto_1
    if-nez v2, :cond_8

    iget-object p1, p1, Lv1/A;->L:Ljava/lang/String;

    invoke-static {p1, p2, p3}, Lj4/a;->c(Ljava/lang/String;Lv1/y;I)Landroid/graphics/Typeface;

    move-result-object v2

    :cond_8
    return-object v2
.end method

.method public j(Ljava/lang/CharSequence;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lj4/a;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_0
    const-string v0, "CompositionErrorContext"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
