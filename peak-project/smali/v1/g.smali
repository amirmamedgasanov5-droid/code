.class public final Lv1/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/T0;


# instance fields
.field public final I:Ljava/util/List;

.field public final J:Lv1/I;

.field public final K:LB/d;

.field public final L:LK4/c;

.field public final M:LC3/b;

.field public final N:Lv0/g0;

.field public O:Z


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/Object;Lv1/I;LB/d;LK4/c;LC3/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/g;->I:Ljava/util/List;

    iput-object p3, p0, Lv1/g;->J:Lv1/I;

    iput-object p4, p0, Lv1/g;->K:LB/d;

    iput-object p5, p0, Lv1/g;->L:LK4/c;

    iput-object p6, p0, Lv1/g;->M:LC3/b;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lv1/g;->N:Lv0/g0;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lv1/g;->O:Z

    return-void
.end method


# virtual methods
.method public final b(LD4/c;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    instance-of v2, v0, Lv1/d;

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Lv1/d;

    iget v3, v2, Lv1/d;->R:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lv1/d;->R:I

    goto :goto_0

    :cond_0
    new-instance v2, Lv1/d;

    invoke-direct {v2, v1, v0}, Lv1/d;-><init>(Lv1/g;LD4/c;)V

    :goto_0
    iget-object v0, v2, Lv1/d;->P:Ljava/lang/Object;

    sget-object v3, LC4/a;->I:LC4/a;

    iget v4, v2, Lv1/d;->R:I

    sget-object v5, Lx4/n;->a:Lx4/n;

    const/4 v6, 0x0

    iget-object v7, v1, Lv1/g;->L:LK4/c;

    const/4 v8, 0x2

    const/4 v9, 0x1

    iget-object v10, v1, Lv1/g;->N:Lv0/g0;

    if-eqz v4, :cond_3

    if-eq v4, v9, :cond_2

    if-ne v4, v8, :cond_1

    iget v4, v2, Lv1/d;->O:I

    iget v12, v2, Lv1/d;->N:I

    iget-object v13, v2, Lv1/d;->L:Ljava/util/List;

    :try_start_0
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_3

    :catchall_0
    move-exception v0

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v4, v2, Lv1/d;->O:I

    iget v12, v2, Lv1/d;->N:I

    iget-object v13, v2, Lv1/d;->M:Lv1/F;

    iget-object v14, v2, Lv1/d;->L:Ljava/util/List;

    :try_start_1
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v8, v13

    move-object v13, v14

    goto :goto_2

    :cond_3
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_2
    iget-object v0, v1, Lv1/g;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v4, :cond_8

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lv1/F;

    iget v14, v13, Lv1/F;->e:I

    invoke-static {v14, v8}, LP3/P4;->a(II)Z

    move-result v14

    if-eqz v14, :cond_7

    iget-object v14, v1, Lv1/g;->K:LB/d;

    iget-object v15, v1, Lv1/g;->M:LC3/b;

    new-instance v8, Lk0/f;

    const/4 v11, 0x2

    invoke-direct {v8, v1, v13, v6, v11}, Lk0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;LB4/d;I)V

    iput-object v0, v2, Lv1/d;->L:Ljava/util/List;

    iput-object v13, v2, Lv1/d;->M:Lv1/F;

    iput v12, v2, Lv1/d;->N:I

    iput v4, v2, Lv1/d;->O:I

    iput v9, v2, Lv1/d;->R:I

    invoke-virtual {v14, v13, v15, v8, v2}, LB/d;->A(Lv1/F;LC3/b;Lk0/f;LD4/c;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v3, :cond_4

    return-object v3

    :cond_4
    move-object/from16 v16, v13

    move-object v13, v0

    move-object v0, v8

    move-object/from16 v8, v16

    :goto_2
    if-eqz v0, :cond_5

    iget-object v3, v1, Lv1/g;->J:Lv1/I;

    iget v4, v3, Lv1/I;->d:I

    iget-object v6, v3, Lv1/I;->b:Lv1/y;

    iget v3, v3, Lv1/I;->c:I

    invoke-static {v4, v0, v8, v6, v3}, LP3/Q4;->a(ILjava/lang/Object;Lv1/F;Lv1/y;I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v10, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, v2, LD4/c;->J:LB4/i;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v0}, LU4/y;->o(LB4/i;)Z

    move-result v0

    const/4 v2, 0x0

    iput-boolean v2, v1, Lv1/g;->O:Z

    new-instance v2, Lv1/K;

    invoke-virtual {v10}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lv1/K;-><init>(Ljava/lang/Object;Z)V

    invoke-interface {v7, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v5

    :cond_5
    :try_start_3
    iput-object v13, v2, Lv1/d;->L:Ljava/util/List;

    iput-object v6, v2, Lv1/d;->M:Lv1/F;

    iput v12, v2, Lv1/d;->N:I

    iput v4, v2, Lv1/d;->O:I

    const/4 v8, 0x2

    iput v8, v2, Lv1/d;->R:I

    invoke-static {v2}, LU4/y;->A(Lv1/d;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-ne v0, v3, :cond_6

    return-object v3

    :cond_6
    :goto_3
    move-object v0, v13

    :cond_7
    add-int/2addr v12, v9

    goto :goto_1

    :cond_8
    iget-object v0, v2, LD4/c;->J:LB4/i;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v0}, LU4/y;->o(LB4/i;)Z

    move-result v0

    const/4 v2, 0x0

    iput-boolean v2, v1, Lv1/g;->O:Z

    new-instance v2, Lv1/K;

    invoke-virtual {v10}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lv1/K;-><init>(Ljava/lang/Object;Z)V

    invoke-interface {v7, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v5

    :goto_4
    iget-object v2, v2, LD4/c;->J:LB4/i;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v2}, LU4/y;->o(LB4/i;)Z

    move-result v2

    const/4 v3, 0x0

    iput-boolean v3, v1, Lv1/g;->O:Z

    new-instance v3, Lv1/K;

    invoke-virtual {v10}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Lv1/K;-><init>(Ljava/lang/Object;Z)V

    invoke-interface {v7, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    throw v0
.end method

.method public final c(Lv1/F;LD4/c;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p2, Lv1/e;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lv1/e;

    iget v1, v0, Lv1/e;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lv1/e;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, Lv1/e;

    invoke-direct {v0, p0, p2}, Lv1/e;-><init>(Lv1/g;LD4/c;)V

    :goto_0
    iget-object p2, v0, Lv1/e;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lv1/e;->O:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    iget-object v5, v0, LD4/c;->J:LB4/i;

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lv1/e;->L:Lv1/F;

    :try_start_0
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_2

    :catch_1
    move-exception p1

    goto :goto_3

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    new-instance p2, Lv1/f;

    invoke-direct {p2, p0, p1, v4}, Lv1/f;-><init>(Lv1/g;Lv1/F;LB4/d;)V

    iput-object p1, v0, Lv1/e;->L:Lv1/F;

    iput v3, v0, Lv1/e;->O:I

    const-wide/16 v2, 0x3a98

    invoke-static {v2, v3, p2, v0}, LU4/y;->z(JLK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p2
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    move-object v4, p2

    goto :goto_4

    :goto_2
    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    sget-object v0, LU4/t;->I:LU4/t;

    invoke-interface {v5, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    check-cast v0, LU4/u;

    if-eqz v0, :cond_4

    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to load font "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-interface {v0, v5, v1}, LU4/u;->t(LB4/i;Ljava/lang/Throwable;)V

    goto :goto_4

    :goto_3
    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v5}, LU4/y;->o(LB4/i;)Z

    move-result p2

    if-eqz p2, :cond_5

    :cond_4
    :goto_4
    return-object v4

    :cond_5
    throw p1
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lv1/g;->N:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
