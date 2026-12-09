.class public final Lo0/h;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/B0;


# instance fields
.field public Y:Lw1/C;

.field public Z:Lw1/u;

.field public a0:Lf0/T;

.field public b0:Z

.field public c0:Z

.field public d0:LV1/g;

.field public e0:Lq0/Z;

.field public f0:Lw1/k;

.field public g0:LM0/r;


# direct methods
.method public static n1(Lf0/T;Ljava/lang/String;ZZ)V
    .locals 4

    const/4 v0, 0x1

    if-nez p2, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lf0/T;->e:Lw1/B;

    iget-object p3, p0, Lf0/T;->v:Lf0/q;

    if-eqz p2, :cond_1

    new-instance v1, Lw1/d;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lw1/a;

    invoke-direct {v2, v0, p1}, Lw1/a;-><init>(ILjava/lang/String;)V

    const/4 p1, 0x2

    new-array p1, p1, [Lw1/g;

    const/4 v3, 0x0

    aput-object v1, p1, v3

    aput-object v2, p1, v0

    invoke-static {p1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object p0, p0, Lf0/T;->d:Lk/t;

    invoke-virtual {p0, p1}, Lk/t;->t(Ljava/util/List;)Lw1/u;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p2, p1, p0}, Lw1/B;->a(Lw1/u;Lw1/u;)V

    invoke-virtual {p3, p0}, Lf0/q;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    new-instance p0, Lw1/u;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {p2, p2}, Lr1/D;->b(II)J

    move-result-wide v0

    const/4 p2, 0x4

    invoke-direct {p0, p2, v0, v1, p1}, Lw1/u;-><init>(IJLjava/lang/String;)V

    invoke-virtual {p3, p0}, Lf0/q;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public final A0()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final O(Lo1/j;)V
    .locals 9

    const/4 v0, 0x6

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Lo0/h;->Z:Lw1/u;

    iget-object v4, v4, Lw1/u;->a:Lr1/g;

    sget-object v5, Lo1/v;->a:[LQ4/h;

    sget-object v5, Lo1/t;->C:Lo1/w;

    sget-object v6, Lo1/v;->a:[LQ4/h;

    const/16 v7, 0x11

    aget-object v7, v6, v7

    invoke-virtual {v5, p1, v4}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    iget-object v4, p0, Lo0/h;->Y:Lw1/C;

    iget-object v4, v4, Lw1/C;->a:Lr1/g;

    sget-object v5, Lo1/t;->D:Lo1/w;

    const/16 v7, 0x12

    aget-object v7, v6, v7

    invoke-virtual {v5, p1, v4}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    iget-object v4, p0, Lo0/h;->Z:Lw1/u;

    iget-wide v4, v4, Lw1/u;->b:J

    sget-object v7, Lo1/t;->E:Lo1/w;

    const/16 v8, 0x13

    aget-object v8, v6, v8

    new-instance v8, Lr1/M;

    invoke-direct {v8, v4, v5}, Lr1/M;-><init>(J)V

    invoke-virtual {v7, p1, v8}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    sget-object v4, LI0/l;->a:LI0/e;

    sget-object v5, Lo1/t;->q:Lo1/w;

    const/16 v7, 0x9

    aget-object v7, v6, v7

    invoke-virtual {v5, p1, v4}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    new-instance v4, Lo0/g;

    invoke-direct {v4, p0, v2}, Lo0/g;-><init>(Lo0/h;I)V

    sget-object v5, Lo1/i;->g:Lo1/w;

    new-instance v7, Lo1/a;

    const/4 v8, 0x0

    invoke-direct {v7, v8, v4}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v5, v7}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    iget-boolean v4, p0, Lo0/h;->c0:Z

    if-nez v4, :cond_0

    sget-object v4, Lo1/t;->i:Lo1/w;

    sget-object v5, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, v4, v5}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    :cond_0
    iget-boolean v4, p0, Lo0/h;->c0:Z

    if-eqz v4, :cond_1

    iget-boolean v4, p0, Lo0/h;->b0:Z

    if-nez v4, :cond_1

    move v2, v3

    :cond_1
    sget-object v4, Lo1/t;->L:Lo1/w;

    const/16 v5, 0x19

    aget-object v5, v6, v5

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v4, p1, v5}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    new-instance v4, Lo0/g;

    invoke-direct {v4, p0, v3}, Lo0/g;-><init>(Lo0/h;I)V

    invoke-static {p1, v4}, Lo1/v;->a(Lo1/j;LK4/c;)V

    if-eqz v2, :cond_2

    new-instance v2, Lo0/g;

    invoke-direct {v2, p0, v1}, Lo0/g;-><init>(Lo0/h;I)V

    sget-object v4, Lo1/i;->j:Lo1/w;

    new-instance v5, Lo1/a;

    invoke-direct {v5, v8, v2}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v4, v5}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    new-instance v2, Lo0/g;

    invoke-direct {v2, p0, p1}, Lo0/g;-><init>(Lo0/h;Lo1/j;)V

    sget-object v4, Lo1/i;->n:Lo1/w;

    new-instance v5, Lo1/a;

    invoke-direct {v5, v8, v2}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v4, v5}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    :cond_2
    new-instance v2, LL2/r;

    invoke-direct {v2, v0, p0}, LL2/r;-><init>(ILjava/lang/Object;)V

    sget-object v4, Lo1/i;->i:Lo1/w;

    new-instance v5, Lo1/a;

    invoke-direct {v5, v8, v2}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v4, v5}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    iget-object v2, p0, Lo0/h;->f0:Lw1/k;

    iget v2, v2, Lw1/k;->e:I

    new-instance v4, Lo0/f;

    invoke-direct {v4, p0, v0}, Lo0/f;-><init>(Lo0/h;I)V

    sget-object v0, Lo1/t;->F:Lo1/w;

    new-instance v5, Lw1/j;

    invoke-direct {v5, v2}, Lw1/j;-><init>(I)V

    invoke-virtual {p1, v0, v5}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    sget-object v0, Lo1/i;->o:Lo1/w;

    new-instance v2, Lo1/a;

    invoke-direct {v2, v8, v4}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v0, v2}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    new-instance v0, Lo0/f;

    const/4 v2, 0x7

    invoke-direct {v0, p0, v2}, Lo0/f;-><init>(Lo0/h;I)V

    invoke-static {p1, v8, v0}, Lo1/v;->b(Lo1/j;Ljava/lang/String;LK4/a;)V

    new-instance v0, Lo0/f;

    invoke-direct {v0, p0, v3}, Lo0/f;-><init>(Lo0/h;I)V

    sget-object v2, Lo1/i;->c:Lo1/w;

    new-instance v3, Lo1/a;

    invoke-direct {v3, v8, v0}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v2, v3}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    iget-object v0, p0, Lo0/h;->Z:Lw1/u;

    iget-wide v2, v0, Lw1/u;->b:J

    invoke-static {v2, v3}, Lr1/M;->c(J)Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Lo0/f;

    invoke-direct {v0, p0, v1}, Lo0/f;-><init>(Lo0/h;I)V

    sget-object v1, Lo1/i;->p:Lo1/w;

    new-instance v2, Lo1/a;

    invoke-direct {v2, v8, v0}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v1, v2}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    iget-boolean v0, p0, Lo0/h;->c0:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lo0/h;->b0:Z

    if-nez v0, :cond_3

    new-instance v0, Lo0/f;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lo0/f;-><init>(Lo0/h;I)V

    sget-object v1, Lo1/i;->q:Lo1/w;

    new-instance v2, Lo1/a;

    invoke-direct {v2, v8, v0}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v1, v2}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    :cond_3
    iget-boolean v0, p0, Lo0/h;->c0:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lo0/h;->b0:Z

    if-nez v0, :cond_4

    new-instance v0, Lo0/f;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Lo0/f;-><init>(Lo0/h;I)V

    sget-object v1, Lo1/i;->r:Lo1/w;

    new-instance v2, Lo1/a;

    invoke-direct {v2, v8, v0}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v1, v2}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    :cond_4
    return-void
.end method
