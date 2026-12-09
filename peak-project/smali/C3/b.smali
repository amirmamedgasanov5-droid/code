.class public final LC3/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    packed-switch p2, :pswitch_data_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LC3/b;->a:Landroid/content/Context;

    return-void

    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, LC3/b;->a:Landroid/content/Context;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a(Lv1/F;LD4/c;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Lv1/a;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lv1/a;

    iget v1, v0, Lv1/a;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lv1/a;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, Lv1/a;

    invoke-direct {v0, p0, p2}, Lv1/a;-><init>(LC3/b;LD4/c;)V

    :goto_0
    iget-object p2, v0, Lv1/a;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lv1/a;->O:I

    iget-object v9, p0, LC3/b;->a:Landroid/content/Context;

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lv1/a;->L:Lv1/F;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    return-object p2

    :cond_3
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    instance-of p2, p1, Lv1/F;

    if-eqz p2, :cond_6

    iput-object p1, v0, Lv1/a;->L:Lv1/F;

    iput v3, v0, Lv1/a;->O:I

    new-instance p2, LU4/g;

    invoke-static {v0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v0

    invoke-direct {p2, v4, v0}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {p2}, LU4/g;->p()V

    iget v4, p1, Lv1/F;->a:I

    new-instance v7, Lv1/b;

    invoke-direct {v7, p2, p1}, Lv1/b;-><init>(LU4/g;Lv1/F;)V

    sget-object v0, LM1/l;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v9}, Landroid/content/Context;->isRestricted()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, -0x4

    invoke-virtual {v7, v0}, LM1/b;->a(I)V

    goto :goto_1

    :cond_4
    new-instance v5, Landroid/util/TypedValue;

    invoke-direct {v5}, Landroid/util/TypedValue;-><init>()V

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v3, v9

    invoke-static/range {v3 .. v8}, LM1/l;->a(Landroid/content/Context;ILandroid/util/TypedValue;ILM1/b;Z)Landroid/graphics/Typeface;

    :goto_1
    invoke-virtual {p2}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    check-cast p2, Landroid/graphics/Typeface;

    iget-object p1, p1, Lv1/F;->d:Lv1/x;

    invoke-static {p2, p1, v9}, LP3/R4;->a(Landroid/graphics/Typeface;Lv1/x;Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1

    :cond_6
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown font type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public b(Lv1/F;)Landroid/graphics/Typeface;
    .locals 4

    instance-of v0, p1, Lv1/F;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget v0, p1, Lv1/F;->e:I

    const/4 v2, 0x0

    invoke-static {v0, v2}, LP3/P4;->a(II)Z

    move-result v2

    iget-object v3, p0, LC3/b;->a:Landroid/content/Context;

    if-eqz v2, :cond_0

    invoke-static {p1, v3}, LP3/K4;->a(Lv1/F;Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    goto :goto_2

    :cond_0
    const/4 v2, 0x1

    invoke-static {v0, v2}, LP3/P4;->a(II)Z

    move-result v2

    if-eqz v2, :cond_2

    :try_start_0
    invoke-static {p1, v3}, LP3/K4;->a(Lv1/F;Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_0
    instance-of v2, v0, Lx4/h;

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v0

    :goto_1
    move-object v0, v1

    check-cast v0, Landroid/graphics/Typeface;

    :goto_2
    iget-object p1, p1, Lv1/F;->d:Lv1/x;

    invoke-static {v0, p1, v3}, LP3/R4;->a(Landroid/graphics/Typeface;Lv1/x;Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    goto :goto_3

    :cond_2
    const/4 v1, 0x2

    invoke-static {v0, v1}, LP3/P4;->a(II)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Unsupported Async font load path"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown loading type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lv1/F;->e:I

    invoke-static {p1}, LP3/P4;->b(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    :goto_3
    return-object v1
.end method
