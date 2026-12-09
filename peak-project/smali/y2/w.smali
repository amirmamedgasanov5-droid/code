.class public final Ly2/w;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Ljava/util/Map;

.field public final synthetic J:Ly2/i;

.field public final synthetic K:LK4/c;

.field public final synthetic L:LK4/c;

.field public final synthetic M:LK4/c;

.field public final synthetic N:Lv0/T0;

.field public final synthetic O:Lv0/Y;


# direct methods
.method public constructor <init>(Ljava/util/Map;Ly2/i;LK4/c;LK4/c;LK4/c;Lv0/T0;Lv0/Y;)V
    .locals 0

    iput-object p1, p0, Ly2/w;->I:Ljava/util/Map;

    iput-object p2, p0, Ly2/w;->J:Ly2/i;

    iput-object p3, p0, Ly2/w;->K:LK4/c;

    iput-object p4, p0, Ly2/w;->L:LK4/c;

    iput-object p5, p0, Ly2/w;->M:LK4/c;

    iput-object p6, p0, Ly2/w;->N:Lv0/T0;

    iput-object p7, p0, Ly2/w;->O:Lv0/Y;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    check-cast p1, LQ/q;

    iget-object v0, p0, Ly2/w;->N:Lv0/T0;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-virtual {p1}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    iget-object v0, v0, Lx2/k;->N:Ljava/lang/String;

    iget-object v1, p0, Ly2/w;->I:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    iget-object v0, v0, Lx2/k;->N:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v2

    :goto_0
    invoke-virtual {p1}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    iget-object v2, v2, Lx2/k;->N:Ljava/lang/String;

    invoke-virtual {p1}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/k;

    iget-object v3, v3, Lx2/k;->N:Ljava/lang/String;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_2

    :cond_1
    iget-object v2, p0, Ly2/w;->J:Ly2/i;

    iget-object v2, v2, Ly2/i;->c:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v2, :cond_3

    iget-object v2, p0, Ly2/w;->O:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    add-float/2addr v0, v3

    goto :goto_2

    :cond_3
    :goto_1
    sub-float/2addr v0, v3

    :goto_2
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {p1}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/k;

    iget-object v3, v3, Lx2/k;->N:Ljava/lang/String;

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, LQ/B;

    iget-object v2, p0, Ly2/w;->K:LK4/c;

    invoke-interface {v2, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LQ/P;

    iget-object v3, p0, Ly2/w;->L:LK4/c;

    invoke-interface {v3, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LQ/Q;

    iget-object v4, p0, Ly2/w;->M:LK4/c;

    invoke-interface {v4, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LQ/Z;

    invoke-direct {v1, v2, v3, v0, p1}, LQ/B;-><init>(LQ/P;LQ/Q;FLQ/Z;)V

    goto :goto_3

    :cond_4
    sget-object p1, LQ/P;->b:LQ/P;

    sget-object v0, LQ/Q;->b:LQ/Q;

    invoke-static {p1, v0}, Landroidx/compose/animation/a;->d(LQ/P;LQ/Q;)LQ/B;

    move-result-object v1

    :goto_3
    return-object v1
.end method
