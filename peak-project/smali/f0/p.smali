.class public final synthetic Lf0/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Lf0/T;

.field public final synthetic J:Z

.field public final synthetic K:Z

.field public final synthetic L:Lw1/v;

.field public final synthetic M:Lw1/u;

.field public final synthetic N:Lw1/k;

.field public final synthetic O:LV1/g;

.field public final synthetic P:Lq0/Z;

.field public final synthetic Q:LU4/w;

.field public final synthetic R:Lc0/b;


# direct methods
.method public synthetic constructor <init>(Lf0/T;ZZLw1/v;Lw1/u;Lw1/k;LV1/g;Lq0/Z;LU4/w;Lc0/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/p;->I:Lf0/T;

    iput-boolean p2, p0, Lf0/p;->J:Z

    iput-boolean p3, p0, Lf0/p;->K:Z

    iput-object p4, p0, Lf0/p;->L:Lw1/v;

    iput-object p5, p0, Lf0/p;->M:Lw1/u;

    iput-object p6, p0, Lf0/p;->N:Lw1/k;

    iput-object p7, p0, Lf0/p;->O:LV1/g;

    iput-object p8, p0, Lf0/p;->P:Lq0/Z;

    iput-object p9, p0, Lf0/p;->Q:LU4/w;

    iput-object p10, p0, Lf0/p;->R:Lc0/b;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    check-cast p1, LM0/u;

    iget-object v3, p0, Lf0/p;->I:Lf0/T;

    invoke-virtual {v3}, Lf0/T;->b()Z

    move-result v0

    invoke-virtual {p1}, LM0/u;->a()Z

    move-result v1

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, LM0/u;->a()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, v3, Lf0/T;->f:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lf0/T;->b()Z

    move-result v0

    iget-object v2, p0, Lf0/p;->M:Lw1/u;

    iget-object v5, p0, Lf0/p;->O:LV1/g;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lf0/p;->J:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lf0/p;->K:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lf0/p;->L:Lw1/v;

    iget-object v1, p0, Lf0/p;->N:Lw1/k;

    invoke-static {v0, v3, v2, v1, v5}, Lf0/O;->t(Lw1/v;Lf0/T;Lw1/u;Lw1/k;LV1/g;)V

    goto :goto_0

    :cond_1
    invoke-static {v3}, Lf0/O;->k(Lf0/T;)V

    :goto_0
    invoke-virtual {p1}, LM0/u;->a()Z

    move-result v0

    const/4 v7, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v3}, Lf0/T;->d()Lf0/v0;

    move-result-object v4

    if-eqz v4, :cond_2

    new-instance v8, Lf0/x;

    const/4 v6, 0x0

    iget-object v1, p0, Lf0/p;->R:Lc0/b;

    move-object v0, v8

    invoke-direct/range {v0 .. v6}, Lf0/x;-><init>(Lc0/b;Lw1/u;Lf0/T;Lf0/v0;LV1/g;LB4/d;)V

    const/4 v0, 0x3

    iget-object v1, p0, Lf0/p;->Q:LU4/w;

    invoke-static {v1, v7, v7, v8, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_2
    invoke-virtual {p1}, LM0/u;->a()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lf0/p;->P:Lq0/Z;

    invoke-virtual {p1, v7}, Lq0/Z;->g(LN0/b;)V

    :cond_3
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
