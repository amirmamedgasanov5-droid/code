.class public final Lr0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/x0;
.implements Lr0/s;
.implements LT/c0;


# instance fields
.field public final I:Z

.field public final J:LR0/a;

.field public final K:Z

.field public final L:F

.field public final M:Lv0/Y;

.field public final N:Lv0/Y;

.field public final O:Landroid/view/ViewGroup;

.field public P:Lr0/r;

.field public final Q:Lv0/g0;

.field public final R:Lv0/g0;

.field public S:J

.field public T:I

.field public final U:LH1/G;


# direct methods
.method public constructor <init>(ZFLv0/Y;Lv0/Y;Landroid/view/ViewGroup;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lr0/a;->I:Z

    new-instance v0, LR0/a;

    new-instance v1, Lr0/u;

    const/4 v2, 0x0

    invoke-direct {v1, p4, v2}, Lr0/u;-><init>(Lv0/Y;I)V

    invoke-direct {v0, v1, p1}, LR0/a;-><init>(LK4/a;Z)V

    iput-object v0, p0, Lr0/a;->J:LR0/a;

    iput-boolean p1, p0, Lr0/a;->K:Z

    iput p2, p0, Lr0/a;->L:F

    iput-object p3, p0, Lr0/a;->M:Lv0/Y;

    iput-object p4, p0, Lr0/a;->N:Lv0/Y;

    iput-object p5, p0, Lr0/a;->O:Landroid/view/ViewGroup;

    const/4 p1, 0x0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lr0/a;->Q:Lv0/g0;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lr0/a;->R:Lv0/g0;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lr0/a;->S:J

    const/4 p1, -0x1

    iput p1, p0, Lr0/a;->T:I

    new-instance p1, LH1/G;

    const/16 p2, 0xf

    invoke-direct {p1, p2, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lr0/a;->U:LH1/G;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, Lr0/a;->P:Lr0/r;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lr0/a;->z0()V

    iget-object v1, v0, Lr0/r;->L:Lk/t;

    iget-object v2, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashMap;

    invoke-virtual {v2, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr0/t;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lr0/t;->c()V

    iget-object v3, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    invoke-virtual {v3, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr0/t;

    if-eqz v4, :cond_0

    iget-object v1, v1, Lk/t;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-interface {v1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr0/s;

    :cond_0
    invoke-interface {v3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Lr0/r;->K:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public final b()V
    .locals 0

    return-void
.end method

.method public final c(Lg1/K;)V
    .locals 9

    iget-object v0, p1, Lg1/K;->I:LQ0/b;

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v1

    iput-wide v1, p0, Lr0/a;->S:J

    iget v1, p0, Lr0/a;->L:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v2

    iget-boolean v4, p0, Lr0/a;->K:Z

    invoke-static {p1, v4, v2, v3}, Lr0/q;->a(LD1/c;ZJ)F

    move-result v2

    invoke-static {v2}, LM4/a;->f(F)I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-interface {v0, v1}, LD1/c;->A(F)I

    move-result v2

    :goto_0
    iput v2, p0, Lr0/a;->T:I

    iget-object v2, p0, Lr0/a;->M:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LO0/u;

    iget-wide v6, v2, LO0/u;->a:J

    iget-object v2, p0, Lr0/a;->N:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr0/h;

    iget v8, v2, Lr0/h;->d:F

    invoke-virtual {p1}, Lg1/K;->c()V

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v1

    iget-boolean v3, p0, Lr0/a;->I:Z

    invoke-static {p1, v3, v1, v2}, Lr0/q;->a(LD1/c;ZJ)F

    move-result v1

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v1}, Lg1/K;->o0(F)F

    move-result v1

    :goto_1
    iget-object v2, p0, Lr0/a;->J:LR0/a;

    invoke-virtual {v2, p1, v1, v6, v7}, LR0/a;->d(Lg1/K;FJ)V

    iget-object p1, v0, LQ0/b;->J:LB/d;

    invoke-virtual {p1}, LB/d;->j()LO0/s;

    move-result-object p1

    iget-object v1, p0, Lr0/a;->R:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    iget-object v1, p0, Lr0/a;->Q:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr0/t;

    if-eqz v1, :cond_2

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v4

    move-object v3, v1

    invoke-virtual/range {v3 .. v8}, Lr0/t;->e(JJF)V

    invoke-static {p1}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    :cond_2
    return-void
.end method

.method public final e()V
    .locals 5

    iget-object v0, p0, Lr0/a;->P:Lr0/r;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lr0/a;->z0()V

    iget-object v1, v0, Lr0/r;->L:Lk/t;

    iget-object v2, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashMap;

    invoke-virtual {v2, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr0/t;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lr0/t;->c()V

    iget-object v3, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    invoke-virtual {v3, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr0/t;

    if-eqz v4, :cond_0

    iget-object v1, v1, Lk/t;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-interface {v1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr0/s;

    :cond_0
    invoke-interface {v3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Lr0/r;->K:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public final z0()V
    .locals 2

    iget-object v0, p0, Lr0/a;->Q:Lv0/g0;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method
