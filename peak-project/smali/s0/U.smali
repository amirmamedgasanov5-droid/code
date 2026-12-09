.class public final Ls0/U;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public synthetic M:J

.field public final synthetic N:Ls0/Y;


# direct methods
.method public constructor <init>(Ls0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ls0/U;->N:Ls0/Y;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, LV/y0;

    check-cast p2, LN0/b;

    iget-wide p1, p2, LN0/b;->a:J

    check-cast p3, LB4/d;

    new-instance v0, Ls0/U;

    iget-object v1, p0, Ls0/U;->N:Ls0/Y;

    invoke-direct {v0, v1, p3}, Ls0/U;-><init>(Ls0/Y;LB4/d;)V

    iput-wide p1, v0, Ls0/U;->M:J

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, Ls0/U;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-wide v0, p0, Ls0/U;->M:J

    iget-object p1, p0, Ls0/U;->N:Ls0/Y;

    iget-boolean v2, p1, Ls0/Y;->h:Z

    if-eqz v2, :cond_0

    iget-object v2, p1, Ls0/Y;->g:Lv0/d0;

    invoke-virtual {v2}, Lv0/d0;->h()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v1}, LN0/b;->e(J)F

    move-result v0

    sub-float/2addr v2, v0

    goto :goto_0

    :cond_0
    invoke-static {v0, v1}, LN0/b;->e(J)F

    move-result v2

    :goto_0
    iget-object v0, p1, Ls0/Y;->m:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    sub-float/2addr v2, v0

    iget-object p1, p1, Ls0/Y;->n:Lv0/c0;

    invoke-virtual {p1, v2}, Lv0/c0;->i(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
