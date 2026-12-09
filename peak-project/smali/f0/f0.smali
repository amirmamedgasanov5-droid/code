.class public final Lf0/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LO0/q;

.field public final synthetic J:Lf0/T;

.field public final synthetic K:Lw1/u;

.field public final synthetic L:LV1/g;


# direct methods
.method public constructor <init>(LO0/q;Lf0/T;Lw1/u;LV1/g;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/f0;->I:LO0/q;

    iput-object p2, p0, Lf0/f0;->J:Lf0/T;

    iput-object p3, p0, Lf0/f0;->K:Lw1/u;

    iput-object p4, p0, Lf0/f0;->L:LV1/g;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    const p3, -0x5097aed    # -6.4000205E35f

    invoke-virtual {p2, p3}, Lv0/r;->Z(I)V

    sget-object p3, Lh1/n0;->w:Lv0/U0;

    invoke-virtual {p2, p3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    invoke-virtual {p2, p3}, Lv0/r;->g(Z)Z

    move-result v0

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-nez v0, :cond_0

    if-ne v1, v2, :cond_1

    :cond_0
    new-instance v1, Lo0/l;

    invoke-direct {v1, p3}, Lo0/l;-><init>(Z)V

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    move-object v4, v1

    check-cast v4, Lo0/l;

    iget-object p3, p0, Lf0/f0;->I:LO0/q;

    instance-of v0, p3, LO0/S;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    move-object v0, p3

    check-cast v0, LO0/S;

    iget-wide v5, v0, LO0/S;->e:J

    const-wide/16 v7, 0x10

    cmp-long v0, v5, v7

    if-nez v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    :goto_0
    sget-object v3, Lh1/n0;->t:Lv0/U0;

    invoke-virtual {p2, v3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lh1/R0;

    check-cast v3, Lh1/z0;

    iget-object v3, v3, Lh1/z0;->a:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v7, p0, Lf0/f0;->J:Lf0/T;

    invoke-virtual {v7}, Lf0/T;->b()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v6, p0, Lf0/f0;->K:Lw1/u;

    iget-wide v8, v6, Lw1/u;->b:J

    invoke-static {v8, v9}, Lr1/M;->c(J)Z

    move-result v3

    if-eqz v3, :cond_7

    if-eqz v0, :cond_7

    const v0, -0x2a2b68da

    invoke-virtual {p2, v0}, Lv0/r;->Z(I)V

    new-instance v0, Lr1/M;

    invoke-direct {v0, v8, v9}, Lr1/M;-><init>(J)V

    invoke-virtual {p2, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v3, :cond_3

    if-ne v5, v2, :cond_4

    :cond_3
    new-instance v5, Lf0/e0;

    const/4 v3, 0x0

    invoke-direct {v5, v4, v3}, Lf0/e0;-><init>(Lo0/l;LB4/d;)V

    invoke-virtual {p2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v5, LK4/e;

    iget-object v3, v6, Lw1/u;->a:Lr1/g;

    invoke-static {v3, v0, v5, p2}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    invoke-virtual {p2, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    iget-object v3, p0, Lf0/f0;->L:LV1/g;

    invoke-virtual {p2, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    invoke-virtual {p2, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    invoke-virtual {p2, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p3

    or-int/2addr p3, v0

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p3, :cond_5

    if-ne v0, v2, :cond_6

    :cond_5
    new-instance v0, LV/m0;

    iget-object v5, p0, Lf0/f0;->L:LV1/g;

    iget-object v8, p0, Lf0/f0;->I:LO0/q;

    const/4 v9, 0x3

    move-object v3, v0

    invoke-direct/range {v3 .. v9}, LV/m0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v0, LK4/c;

    invoke-static {p1, v0}, Landroidx/compose/ui/draw/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object p1

    invoke-virtual {p2, v1}, Lv0/r;->p(Z)V

    goto :goto_1

    :cond_7
    const p1, -0x2a0caad9

    invoke-virtual {p2, p1}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v1}, Lv0/r;->p(Z)V

    sget-object p1, LH0/n;->a:LH0/n;

    :goto_1
    invoke-virtual {p2, v1}, Lv0/r;->p(Z)V

    return-object p1
.end method
