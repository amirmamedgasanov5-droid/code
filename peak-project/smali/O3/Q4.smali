.class public final synthetic LO3/Q4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public J:Ljava/lang/Object;

.field public K:Ljava/lang/Object;

.field public L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LO3/Q4;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(LO3/R4;Lo0/p;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LO3/Q4;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LO3/Q4;->J:Ljava/lang/Object;

    iput-object p2, p0, LO3/Q4;->K:Ljava/lang/Object;

    iput-object p3, p0, LO3/Q4;->L:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lh3/a;Ld3/b;Ld3/a;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, LO3/Q4;->I:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LO3/Q4;->J:Ljava/lang/Object;

    iput-object p2, p0, LO3/Q4;->K:Ljava/lang/Object;

    iput-object p3, p0, LO3/Q4;->L:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    const/4 v0, 0x4

    iget v1, p0, LO3/Q4;->I:I

    packed-switch v1, :pswitch_data_0

    iget-object v0, p0, LO3/Q4;->J:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lh3/a;

    iget-object v0, p0, LO3/Q4;->K:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ld3/b;

    iget-object v0, v3, Ld3/b;->a:Ljava/lang/String;

    iget-object v1, p0, LO3/Q4;->L:Ljava/lang/Object;

    check-cast v1, Ld3/a;

    sget-object v7, Lh3/a;->f:Ljava/util/logging/Logger;

    const-string v4, "Transport backend \'"

    :try_start_0
    iget-object v5, v2, Lh3/a;->c:Le3/f;

    invoke-virtual {v5, v0}, Le3/f;->a(Ljava/lang/String;)Le3/g;

    move-result-object v5

    if-nez v5, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\' is not registered"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_0
    check-cast v5, Lb3/d;

    invoke-virtual {v5, v1}, Lb3/d;->a(Ld3/a;)Ld3/a;

    move-result-object v4

    iget-object v0, v2, Lh3/a;->e:Lk3/c;

    new-instance v8, LB/d;

    const/16 v5, 0x11

    const/4 v6, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v6}, LB/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    check-cast v0, Lj3/h;

    invoke-virtual {v0, v8}, Lj3/h;->g(Lk3/b;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error scheduling event "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    :goto_1
    return-void

    :pswitch_0
    :try_start_1
    iget-object v1, p0, LO3/Q4;->J:Ljava/lang/Object;

    check-cast v1, LR1/f;

    invoke-virtual {v1}, LR1/f;->call()Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    const/4 v1, 0x0

    :goto_2
    new-instance v2, LC/g;

    iget-object v3, p0, LO3/Q4;->K:Ljava/lang/Object;

    check-cast v3, LH/l;

    invoke-direct {v2, v3, v0, v1}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, p0, LO3/Q4;->L:Ljava/lang/Object;

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_1
    iget-object v1, p0, LO3/Q4;->J:Ljava/lang/Object;

    check-cast v1, LO3/R4;

    iget-object v2, p0, LO3/Q4;->K:Ljava/lang/Object;

    check-cast v2, Lo0/p;

    sget-object v3, LO3/p3;->J:LO3/p3;

    iget-object v4, p0, LO3/Q4;->L:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v2, Lo0/p;->J:Ljava/lang/Object;

    check-cast v5, LB/d;

    iput-object v3, v5, LB/d;->K:Ljava/lang/Object;

    iget-object v3, v5, LB/d;->J:Ljava/lang/Object;

    check-cast v3, LO3/r4;

    if-eqz v3, :cond_1

    sget v5, LO3/V0;->a:I

    iget-object v3, v3, LO3/r4;->d:Ljava/lang/String;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    :cond_1
    const-string v3, "NA"

    :cond_2
    new-instance v5, LD0/n;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iget-object v6, v1, LO3/R4;->a:Ljava/lang/String;

    iput-object v6, v5, LD0/n;->a:Ljava/lang/Object;

    iget-object v6, v1, LO3/R4;->b:Ljava/lang/String;

    iput-object v6, v5, LD0/n;->b:Ljava/lang/Object;

    const-class v6, LO3/R4;

    monitor-enter v6

    :try_start_2
    sget-object v7, LO3/R4;->j:LO3/b5;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v7, :cond_3

    monitor-exit v6

    goto :goto_5

    :cond_3
    :try_start_3
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v7

    new-instance v8, LQ1/c;

    new-instance v9, LQ1/d;

    invoke-direct {v9, v7}, LQ1/d;-><init>(Landroid/os/LocaleList;)V

    invoke-direct {v8, v9}, LQ1/c;-><init>(LQ1/d;)V

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v7, 0x0

    move v9, v7

    :goto_3
    iget-object v10, v8, LQ1/c;->a:LQ1/d;

    iget-object v10, v10, LQ1/d;->a:Landroid/os/LocaleList;

    invoke-virtual {v10}, Landroid/os/LocaleList;->size()I

    move-result v10

    if-ge v7, v10, :cond_7

    iget-object v10, v8, LQ1/c;->a:LQ1/d;

    iget-object v10, v10, LQ1/d;->a:Landroid/os/LocaleList;

    invoke-virtual {v10, v7}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v10

    sget-object v11, Li4/c;->a:Lk/t;

    invoke-virtual {v10}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v11, v9, 0x1

    array-length v12, v0

    if-ge v12, v11, :cond_6

    shr-int/lit8 v13, v12, 0x1

    add-int/2addr v12, v13

    add-int/lit8 v12, v12, 0x1

    if-ge v12, v11, :cond_4

    invoke-static {v9}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v12

    add-int/2addr v12, v12

    :cond_4
    if-gez v12, :cond_5

    const v12, 0x7fffffff

    :cond_5
    invoke-static {v0, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    :cond_6
    aput-object v10, v0, v9

    add-int/lit8 v7, v7, 0x1

    move v9, v11

    goto :goto_3

    :cond_7
    sget-object v7, LO3/Z4;->J:LO3/X4;

    if-nez v9, :cond_8

    sget-object v0, LO3/b5;->M:LO3/b5;

    move-object v7, v0

    goto :goto_4

    :cond_8
    new-instance v7, LO3/b5;

    invoke-direct {v7, v9, v0}, LO3/b5;-><init>(I[Ljava/lang/Object;)V

    :goto_4
    sput-object v7, LO3/R4;->j:LO3/b5;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v6

    :goto_5
    iput-object v7, v5, LD0/n;->e:Ljava/util/RandomAccess;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, v5, LD0/n;->h:Ljava/lang/Object;

    iput-object v3, v5, LD0/n;->d:Ljava/lang/Object;

    iput-object v4, v5, LD0/n;->c:Ljava/lang/Object;

    iget-object v0, v1, LO3/R4;->f:LT3/j;

    invoke-virtual {v0}, LT3/j;->e()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, v1, LO3/R4;->f:LT3/j;

    invoke-virtual {v0}, LT3/j;->c()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_6

    :cond_9
    iget-object v0, v1, LO3/R4;->d:Li4/j;

    invoke-virtual {v0}, Li4/j;->a()Ljava/lang/String;

    move-result-object v0

    :goto_6
    iput-object v0, v5, LD0/n;->f:Ljava/lang/Object;

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v5, LD0/n;->j:Ljava/lang/Object;

    iget v0, v1, LO3/R4;->h:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v5, LD0/n;->k:Ljava/io/Serializable;

    iput-object v5, v2, Lo0/p;->K:Ljava/lang/Object;

    iget-object v0, v1, LO3/R4;->c:LO3/P4;

    invoke-virtual {v0, v2}, LO3/P4;->a(Lo0/p;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
