.class public final Lf0/T;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final A:Lv0/g0;

.field public final B:Lv0/g0;

.field public a:Lf0/c0;

.field public final b:Lv0/p0;

.field public final c:Lh1/J0;

.field public final d:Lk/t;

.field public e:Lw1/B;

.field public final f:Lv0/g0;

.field public final g:Lv0/g0;

.field public h:Le1/v;

.field public final i:Lv0/g0;

.field public j:Lr1/g;

.field public final k:Lv0/g0;

.field public final l:Lv0/g0;

.field public final m:Lv0/g0;

.field public final n:Lv0/g0;

.field public final o:Lv0/g0;

.field public p:Z

.field public final q:Lv0/g0;

.field public final r:Lf0/P;

.field public final s:Lv0/g0;

.field public final t:Lv0/g0;

.field public u:LK4/c;

.field public final v:Lf0/q;

.field public final w:Lf0/q;

.field public final x:Lf0/q;

.field public final y:LO0/h;

.field public z:J


# direct methods
.method public constructor <init>(Lf0/c0;Lv0/p0;Lh1/J0;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/T;->a:Lf0/c0;

    iput-object p2, p0, Lf0/T;->b:Lv0/p0;

    iput-object p3, p0, Lf0/T;->c:Lh1/J0;

    new-instance p1, Lk/t;

    const/16 p2, 0x1b

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lk/t;-><init>(IZ)V

    new-instance p2, Lw1/u;

    sget-object v0, Lr1/h;->a:Lr1/g;

    sget-wide v1, Lr1/M;->b:J

    const/4 v3, 0x0

    invoke-direct {p2, v0, v1, v2, v3}, Lw1/u;-><init>(Lr1/g;JLr1/M;)V

    iput-object p2, p1, Lk/t;->J:Ljava/lang/Object;

    new-instance v4, Lw1/h;

    iget-wide v5, p2, Lw1/u;->b:J

    invoke-direct {v4, v0, v5, v6}, Lw1/h;-><init>(Lr1/g;J)V

    iput-object v4, p1, Lk/t;->K:Ljava/lang/Object;

    iput-object p1, p0, Lf0/T;->d:Lk/t;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->f:Lv0/g0;

    const/4 p2, 0x0

    int-to-float p2, p2

    new-instance v0, LD1/f;

    invoke-direct {v0, p2}, LD1/f;-><init>(F)V

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->g:Lv0/g0;

    invoke-static {v3}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->i:Lv0/g0;

    sget-object p2, Lf0/G;->I:Lf0/G;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->k:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->l:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->m:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->n:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->o:Lv0/g0;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lf0/T;->p:Z

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->q:Lv0/g0;

    new-instance p2, Lf0/P;

    invoke-direct {p2, p3}, Lf0/P;-><init>(Lh1/J0;)V

    iput-object p2, p0, Lf0/T;->r:Lf0/P;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Lf0/T;->s:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lf0/T;->t:Lv0/g0;

    new-instance p1, LY2/d;

    const/16 p2, 0x18

    invoke-direct {p1, p2}, LY2/d;-><init>(I)V

    iput-object p1, p0, Lf0/T;->u:LK4/c;

    new-instance p1, Lf0/q;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lf0/q;-><init>(Lf0/T;I)V

    iput-object p1, p0, Lf0/T;->v:Lf0/q;

    new-instance p1, Lf0/q;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lf0/q;-><init>(Lf0/T;I)V

    iput-object p1, p0, Lf0/T;->w:Lf0/q;

    new-instance p1, Lf0/q;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Lf0/q;-><init>(Lf0/T;I)V

    iput-object p1, p0, Lf0/T;->x:Lf0/q;

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object p1

    iput-object p1, p0, Lf0/T;->y:LO0/h;

    sget-wide p1, LO0/u;->g:J

    iput-wide p1, p0, Lf0/T;->z:J

    new-instance p1, Lr1/M;

    invoke-direct {p1, v1, v2}, Lr1/M;-><init>(J)V

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lf0/T;->A:Lv0/g0;

    new-instance p1, Lr1/M;

    invoke-direct {p1, v1, v2}, Lr1/M;-><init>(J)V

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lf0/T;->B:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a()Lf0/G;
    .locals 1

    iget-object v0, p0, Lf0/T;->k:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf0/G;

    return-object v0
.end method

.method public final b()Z
    .locals 1

    iget-object v0, p0, Lf0/T;->f:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final c()Le1/v;
    .locals 3

    iget-object v0, p0, Lf0/T;->h:Le1/v;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Le1/v;->T()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    return-object v0
.end method

.method public final d()Lf0/v0;
    .locals 1

    iget-object v0, p0, Lf0/T;->i:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf0/v0;

    return-object v0
.end method

.method public final e(J)V
    .locals 1

    new-instance v0, Lr1/M;

    invoke-direct {v0, p1, p2}, Lr1/M;-><init>(J)V

    iget-object p1, p0, Lf0/T;->B:Lv0/g0;

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final f(J)V
    .locals 1

    new-instance v0, Lr1/M;

    invoke-direct {v0, p1, p2}, Lr1/M;-><init>(J)V

    iget-object p1, p0, Lf0/T;->A:Lv0/g0;

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method
