.class public final Lg1/Z;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lg1/a0;


# direct methods
.method public synthetic constructor <init>(Lg1/a0;I)V
    .locals 0

    iput p2, p0, Lg1/Z;->I:I

    iput-object p1, p0, Lg1/Z;->J:Lg1/a0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 9

    iget v0, p0, Lg1/Z;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lg1/Z;->J:Lg1/a0;

    iget-object v1, v0, Lg1/a0;->N:Lg1/M;

    invoke-virtual {v1}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    iget-object v1, v1, Lg1/j0;->Y:Lg1/j0;

    iget-object v2, v0, Lg1/a0;->N:Lg1/M;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lg1/Q;->T:Le1/I;

    if-nez v1, :cond_1

    :cond_0
    iget-object v1, v2, Lg1/M;->a:Lg1/I;

    invoke-static {v1}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getPlacementScope()Le1/W;

    move-result-object v1

    :cond_1
    iget-object v3, v0, Lg1/a0;->p0:LK4/c;

    iget-object v4, v0, Lg1/a0;->q0:LR0/c;

    if-eqz v4, :cond_2

    invoke-virtual {v2}, Lg1/M;->a()Lg1/j0;

    move-result-object v2

    iget-wide v5, v0, Lg1/a0;->r0:J

    iget v0, v0, Lg1/a0;->s0:F

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v7, v2, Le1/X;->M:J

    invoke-static {v5, v6, v7, v8}, LD1/j;->d(JJ)J

    move-result-wide v5

    invoke-virtual {v2, v5, v6, v0, v4}, Lg1/j0;->I0(JFLR0/c;)V

    goto :goto_0

    :cond_2
    if-nez v3, :cond_3

    invoke-virtual {v2}, Lg1/M;->a()Lg1/j0;

    move-result-object v2

    iget-wide v3, v0, Lg1/a0;->r0:J

    iget v0, v0, Lg1/a0;->s0:F

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v5, v2, Le1/X;->M:J

    invoke-static {v3, v4, v5, v6}, LD1/j;->d(JJ)J

    move-result-wide v3

    const/4 v1, 0x0

    invoke-virtual {v2, v3, v4, v0, v1}, Le1/X;->H0(JFLK4/c;)V

    goto :goto_0

    :cond_3
    invoke-virtual {v2}, Lg1/M;->a()Lg1/j0;

    move-result-object v2

    iget-wide v4, v0, Lg1/a0;->r0:J

    iget v0, v0, Lg1/a0;->s0:F

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v6, v2, Le1/X;->M:J

    invoke-static {v4, v5, v6, v7}, LD1/j;->d(JJ)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5, v0, v3}, Le1/X;->H0(JFLK4/c;)V

    :goto_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lg1/Z;->J:Lg1/a0;

    iget-object v1, v0, Lg1/a0;->N:Lg1/M;

    invoke-virtual {v1}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    iget-wide v2, v0, Lg1/a0;->k0:J

    invoke-interface {v1, v2, v3}, Le1/K;->q(J)Le1/X;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, Lg1/Z;->J:Lg1/a0;

    iget-object v1, v0, Lg1/a0;->N:Lg1/M;

    const/4 v2, 0x0

    iput v2, v1, Lg1/M;->i:I

    iget-object v1, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->y()Lx0/b;

    move-result-object v1

    iget-object v3, v1, Lx0/b;->I:[Ljava/lang/Object;

    iget v1, v1, Lx0/b;->K:I

    move v4, v2

    :goto_1
    const v5, 0x7fffffff

    if-ge v4, v1, :cond_5

    aget-object v6, v3, v4

    check-cast v6, Lg1/I;

    iget-object v6, v6, Lg1/I;->n0:Lg1/M;

    iget-object v6, v6, Lg1/M;->p:Lg1/a0;

    iget v7, v6, Lg1/a0;->Q:I

    iput v7, v6, Lg1/a0;->P:I

    iput v5, v6, Lg1/a0;->Q:I

    iput-boolean v2, v6, Lg1/a0;->c0:Z

    iget-object v5, v6, Lg1/a0;->T:Lg1/G;

    sget-object v7, Lg1/G;->J:Lg1/G;

    if-ne v5, v7, :cond_4

    sget-object v5, Lg1/G;->K:Lg1/G;

    iput-object v5, v6, Lg1/a0;->T:Lg1/G;

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    iget-object v1, v0, Lg1/a0;->N:Lg1/M;

    iget-object v3, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v3}, Lg1/I;->y()Lx0/b;

    move-result-object v3

    iget-object v4, v3, Lx0/b;->I:[Ljava/lang/Object;

    iget v3, v3, Lx0/b;->K:I

    move v6, v2

    :goto_2
    if-ge v6, v3, :cond_6

    aget-object v7, v4, v6

    check-cast v7, Lg1/I;

    iget-object v7, v7, Lg1/I;->n0:Lg1/M;

    iget-object v7, v7, Lg1/M;->p:Lg1/a0;

    iget-object v7, v7, Lg1/a0;->g0:Lg1/J;

    iput-boolean v2, v7, Lg1/J;->d:Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_6
    invoke-virtual {v0}, Lg1/a0;->p0()Lg1/u;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->b1()Le1/M;

    move-result-object v0

    invoke-interface {v0}, Le1/M;->d()V

    iget-object v0, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->y()Lx0/b;

    move-result-object v1

    iget-object v3, v1, Lx0/b;->I:[Ljava/lang/Object;

    iget v1, v1, Lx0/b;->K:I

    move v4, v2

    :goto_3
    if-ge v4, v1, :cond_9

    aget-object v6, v3, v4

    check-cast v6, Lg1/I;

    iget-object v7, v6, Lg1/I;->n0:Lg1/M;

    iget-object v7, v7, Lg1/M;->p:Lg1/a0;

    iget v7, v7, Lg1/a0;->P:I

    invoke-virtual {v6}, Lg1/I;->v()I

    move-result v8

    if-eq v7, v8, :cond_8

    invoke-virtual {v0}, Lg1/I;->O()V

    invoke-virtual {v0}, Lg1/I;->B()V

    invoke-virtual {v6}, Lg1/I;->v()I

    move-result v7

    if-ne v7, v5, :cond_8

    iget-object v6, v6, Lg1/I;->n0:Lg1/M;

    iget-boolean v7, v6, Lg1/M;->c:Z

    if-eqz v7, :cond_7

    iget-object v7, v6, Lg1/M;->q:Lg1/W;

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v7, v2}, Lg1/W;->P0(Z)V

    :cond_7
    iget-object v6, v6, Lg1/M;->p:Lg1/a0;

    invoke-virtual {v6}, Lg1/a0;->T0()V

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_9
    invoke-virtual {v0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    :goto_4
    if-ge v2, v0, :cond_a

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    iget-object v3, v3, Lg1/I;->n0:Lg1/M;

    iget-object v3, v3, Lg1/M;->p:Lg1/a0;

    iget-object v3, v3, Lg1/a0;->g0:Lg1/J;

    iget-boolean v4, v3, Lg1/J;->d:Z

    iput-boolean v4, v3, Lg1/J;->e:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_a
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
