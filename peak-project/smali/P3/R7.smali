.class public final synthetic LP3/R7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p5, p0, LP3/R7;->I:I

    iput-object p1, p0, LP3/R7;->J:Ljava/lang/Object;

    iput-object p2, p0, LP3/R7;->K:Ljava/lang/Object;

    iput-object p3, p0, LP3/R7;->L:Ljava/lang/Object;

    iput-object p4, p0, LP3/R7;->M:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lq3/i;Lj/d;Lj/i;Lj/h;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, LP3/R7;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/R7;->M:Ljava/lang/Object;

    iput-object p2, p0, LP3/R7;->J:Ljava/lang/Object;

    iput-object p3, p0, LP3/R7;->K:Ljava/lang/Object;

    iput-object p4, p0, LP3/R7;->L:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget v3, p0, LP3/R7;->I:I

    packed-switch v3, :pswitch_data_0

    iget-object v3, p0, LP3/R7;->J:Ljava/lang/Object;

    check-cast v3, Lj/d;

    if-eqz v3, :cond_0

    iget-object v4, p0, LP3/R7;->M:Ljava/lang/Object;

    check-cast v4, Lq3/i;

    iget-object v5, v4, Lq3/i;->J:Ljava/lang/Object;

    check-cast v5, Lj/e;

    iput-boolean v2, v5, Lj/e;->h0:Z

    iget-object v2, v3, Lj/d;->b:Lj/h;

    invoke-virtual {v2, v1}, Lj/h;->c(Z)V

    iget-object v2, v4, Lq3/i;->J:Ljava/lang/Object;

    check-cast v2, Lj/e;

    iput-boolean v1, v2, Lj/e;->h0:Z

    :cond_0
    iget-object v1, p0, LP3/R7;->K:Ljava/lang/Object;

    check-cast v1, Lj/i;

    invoke-virtual {v1}, Lj/i;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lj/i;->hasSubMenu()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, LP3/R7;->L:Ljava/lang/Object;

    check-cast v2, Lj/h;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v0}, Lj/h;->p(Landroid/view/MenuItem;Lj/j;I)Z

    :cond_1
    return-void

    :pswitch_0
    iget-object v0, p0, LP3/R7;->K:Ljava/lang/Object;

    check-cast v0, LV1/H;

    iget-object v1, p0, LP3/R7;->L:Ljava/lang/Object;

    check-cast v1, Lo0/p;

    iget-object v2, p0, LP3/R7;->J:Ljava/lang/Object;

    check-cast v2, Landroid/view/View;

    invoke-static {v2, v0, v1}, LV1/D;->h(Landroid/view/View;LV1/H;Lo0/p;)V

    iget-object v0, p0, LP3/R7;->M:Ljava/lang/Object;

    check-cast v0, Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :pswitch_1
    iget-object v3, p0, LP3/R7;->J:Ljava/lang/Object;

    check-cast v3, LP3/V7;

    iget-object v4, p0, LP3/R7;->K:Ljava/lang/Object;

    check-cast v4, LF0/A;

    iget-object v5, p0, LP3/R7;->L:Ljava/lang/Object;

    check-cast v5, LP3/D5;

    iget-object v6, p0, LP3/R7;->M:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v4, LF0/A;->J:Ljava/lang/Object;

    check-cast v7, LP3/j5;

    iput-object v5, v7, LP3/j5;->J:Ljava/lang/Object;

    iget-object v5, v7, LP3/j5;->I:Ljava/lang/Object;

    check-cast v5, LP3/t7;

    if-eqz v5, :cond_2

    iget-object v5, v5, LP3/t7;->d:Ljava/lang/String;

    invoke-static {v5}, LO3/x3;->b(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-static {v5}, Lu3/s;->f(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    const-string v5, "NA"

    :goto_0
    new-instance v7, LD0/n;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iget-object v8, v3, LP3/V7;->a:Ljava/lang/String;

    iput-object v8, v7, LD0/n;->a:Ljava/lang/Object;

    iget-object v8, v3, LP3/V7;->b:Ljava/lang/String;

    iput-object v8, v7, LD0/n;->b:Ljava/lang/Object;

    const-class v8, LP3/V7;

    monitor-enter v8

    :try_start_0
    sget-object v9, LP3/V7;->k:LP3/B;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v9, :cond_3

    monitor-exit v8

    goto :goto_2

    :cond_3
    :try_start_1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v9

    new-instance v10, LQ1/c;

    new-instance v11, LQ1/d;

    invoke-direct {v11, v9}, LQ1/d;-><init>(Landroid/os/LocaleList;)V

    invoke-direct {v10, v11}, LQ1/c;-><init>(LQ1/d;)V

    new-array v0, v0, [Ljava/lang/Object;

    move v9, v1

    :goto_1
    iget-object v11, v10, LQ1/c;->a:LQ1/d;

    iget-object v11, v11, LQ1/d;->a:Landroid/os/LocaleList;

    invoke-virtual {v11}, Landroid/os/LocaleList;->size()I

    move-result v11

    if-ge v1, v11, :cond_7

    iget-object v11, v10, LQ1/c;->a:LQ1/d;

    iget-object v11, v11, LQ1/d;->a:Landroid/os/LocaleList;

    invoke-virtual {v11, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v11

    sget-object v12, Li4/c;->a:Lk/t;

    invoke-virtual {v11}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v12, v9, 0x1

    array-length v13, v0

    if-ge v13, v12, :cond_6

    shr-int/lit8 v14, v13, 0x1

    add-int/2addr v13, v14

    add-int/2addr v13, v2

    if-ge v13, v12, :cond_4

    invoke-static {v9}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v13

    add-int/2addr v13, v13

    :cond_4
    if-gez v13, :cond_5

    const v13, 0x7fffffff

    :cond_5
    invoke-static {v0, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    :cond_6
    aput-object v11, v0, v9

    add-int/2addr v1, v2

    move v9, v12

    goto :goto_1

    :cond_7
    invoke-static {v9, v0}, LP3/t;->h(I[Ljava/lang/Object;)LP3/B;

    move-result-object v9

    sput-object v9, LP3/V7;->k:LP3/B;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v8

    :goto_2
    iput-object v9, v7, LD0/n;->e:Ljava/util/RandomAccess;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, v7, LD0/n;->h:Ljava/lang/Object;

    iput-object v5, v7, LD0/n;->d:Ljava/lang/Object;

    iput-object v6, v7, LD0/n;->c:Ljava/lang/Object;

    iget-object v0, v3, LP3/V7;->f:LT3/j;

    invoke-virtual {v0}, LT3/j;->e()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, v3, LP3/V7;->f:LT3/j;

    invoke-virtual {v0}, LT3/j;->c()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_3

    :cond_8
    iget-object v0, v3, LP3/V7;->d:Li4/j;

    invoke-virtual {v0}, Li4/j;->a()Ljava/lang/String;

    move-result-object v0

    :goto_3
    iput-object v0, v7, LD0/n;->f:Ljava/lang/Object;

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v7, LD0/n;->j:Ljava/lang/Object;

    iget v0, v3, LP3/V7;->h:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v7, LD0/n;->k:Ljava/io/Serializable;

    iput-object v7, v4, LF0/A;->K:Ljava/lang/Object;

    iget-object v0, v3, LP3/V7;->c:LP3/Q7;

    invoke-virtual {v0, v4}, LP3/Q7;->a(LF0/A;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
