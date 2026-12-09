.class public final synthetic Lv4/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:F

.field public final synthetic K:F

.field public final synthetic L:LO0/q;

.field public final synthetic M:Lv4/d;


# direct methods
.method public synthetic constructor <init>(FFFLO0/q;Lv4/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lv4/c;->I:F

    iput p2, p0, Lv4/c;->J:F

    iput p3, p0, Lv4/c;->K:F

    iput-object p4, p0, Lv4/c;->L:LO0/q;

    iput-object p5, p0, Lv4/c;->M:Lv4/d;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget-object v0, p0, Lv4/c;->L:LO0/q;

    iget-object v1, p0, Lv4/c;->M:Lv4/d;

    check-cast p1, LQ0/d;

    const-string v2, "$this$record"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v2, 0x40000000    # 2.0f

    iget v3, p0, Lv4/c;->I:F

    mul-float/2addr v3, v2

    iget v2, p0, Lv4/c;->J:F

    add-float v4, v3, v2

    iget v5, p0, Lv4/c;->K:F

    add-float/2addr v3, v5

    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object v6

    iget-object v6, v6, LB/d;->J:Ljava/lang/Object;

    check-cast v6, LC/f;

    invoke-virtual {v6, v4, v3}, LC/f;->x(FF)V

    :try_start_0
    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object v6

    invoke-virtual {v6}, LB/d;->j()LO0/s;

    move-result-object v6

    iget-object v1, v1, Lv4/d;->Z:LO0/h;

    invoke-static {v6, v0, v1}, LO0/q;->n(LO0/s;LO0/q;LO0/h;)V

    neg-float v1, v2

    neg-float v7, v5

    invoke-interface {v6, v1, v7}, LO0/s;->q(FF)V

    sget-object v1, Lv4/b;->a:LO0/h;

    invoke-static {v6, v0, v1}, LO0/q;->n(LO0/s;LO0/q;LO0/h;)V

    invoke-interface {v6, v2, v5}, LO0/s;->q(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object p1

    iget-object p1, p1, LB/d;->J:Ljava/lang/Object;

    check-cast p1, LC/f;

    neg-float v0, v4

    neg-float v1, v3

    invoke-virtual {p1, v0, v1}, LC/f;->x(FF)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :catchall_0
    move-exception v0

    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object p1

    iget-object p1, p1, LB/d;->J:Ljava/lang/Object;

    check-cast p1, LC/f;

    neg-float v1, v4

    neg-float v2, v3

    invoke-virtual {p1, v1, v2}, LC/f;->x(FF)V

    throw v0
.end method
